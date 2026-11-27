#!/usr/bin/env bash
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
export GNOROOT="$HOME/gno"
RPC=http://127.0.0.1:26657
CHAIN=dev
PKG=gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels
PASS='Tavern-Duels-2026!'
STAKE=10000000ugnot

# xcall <key> <func> <send-amount|-> <arg>...
xcall() {
  local key=$1 func=$2 send=$3; shift 3
  local sendflag=""
  [ "$send" != "-" ] && sendflag="-send {$send}"
  local argsflags=()
  local a
  for a in "$@"; do argsflags+=("-args" "{$a}"); done
  expect -c "set timeout 90
set pass {$PASS}
spawn gnokey maketx call -pkgpath $PKG -func $func $sendflag ${argsflags[*]} -gas-fee 2000000ugnot -gas-wanted 20000000 -broadcast -chainid $CHAIN -remote $RPC $key
expect -re {password|Password} { send \"\$pass\r\"; exp_continue }
expect eof" > /tmp/xcall.log 2>&1
  echo "--- $func ---"
  sed -n '/Error =--/,/^--=/p' /tmp/xcall.log | head -8
  grep -E '^(OK!|TX HASH|GAS USED|\(.*\))' /tmp/xcall.log | head -4
}

key_exists() { gnokey list 2>/dev/null | grep -q "$1"; }
if ! key_exists tavern; then expect "$PWD/add-wallet.exp" "$PWD" >/dev/null 2>&1 || true; fi
if ! key_exists duelist2; then expect -c '
  set timeout 60
  set pass {'"$PASS"'}
  spawn gnokey add duelist2
  expect -re {passphrase} { send "$pass\r"; exp_continue }
  expect eof' >/dev/null 2>&1 || true; fi

D2=$(gnokey list | grep duelist2 | grep -o 'g1[a-z0-9]*' | head -1)
echo "duelist2 addr: $D2"

echo "=== fund duelist2 from tavern (50 GNOT) ==="
expect -c "set timeout 90
set pass {$PASS}
spawn gnokey maketx send -to $D2 -send 50000000ugnot -gas-fee 2000000ugnot -gas-wanted 20000000 -broadcast -chainid $CHAIN -remote $RPC tavern
expect -re {password|Password} { send \"\$pass\r\"; exp_continue }
expect eof" > /tmp/fund.log 2>&1
grep -E '^(OK!|Error|TX HASH)' /tmp/fund.log | head -3

A_COMMIT=$(printf '%s:%s' 0 hunter2 | sha256sum | cut -d' ' -f1)
B_COMMIT=$(printf '%s:%s' 1 th0r | sha256sum | cut -d' ' -f1)

echo "=== Init (already initialized is fine) ==="
xcall tavern Init -
echo "=== Alice creates the duel (Ale) ==="
xcall tavern CreateDuel $STAKE "$A_COMMIT"
ID=$(grep -oE '\([0-9]+ uint64\)' /tmp/xcall.log | grep -oE '[0-9]+' | head -1)
echo "created duel id: [$ID]"
echo "=== Bob joins (Broom) ==="
xcall duelist2 JoinDuel $STAKE "$ID" "$B_COMMIT"
echo "=== Alice reveals ==="
xcall tavern RevealDuel - "$ID" "0" "hunter2"
echo "=== Bob reveals -> resolves ==="
xcall duelist2 RevealDuel - "$ID" "1" "th0r"
echo "--- render duel $ID ---"
curl -s "http://127.0.0.1:8888/duel/$ID" | grep -o "creator wins" | head -1
echo "--- balances ---"
gnokey query bank/balances/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m -remote "$RPC" 2>&1 | tail -2
gnokey query bank/balances/$D2 -remote "$RPC" 2>&1 | tail -2