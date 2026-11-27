#!/usr/bin/env bash
# Play one full duel on the deployed testnet realm, printing every step.
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
RPC=https://rpc.onyx.testnets.gno.land:443
CHAIN=onyx-1
PKG=gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels
PASS='Tavern-Duels-2026!'
STAKE=10000000ugnot

xcall() { # xcall <key> <func> <send|-> <arg>...
  local key=$1 func=$2 send=$3; shift 3
  local sendflag=""
  [ "$send" != "-" ] && sendflag="-send {$send}"
  local argsflags=()
  local a
  for a in "$@"; do argsflags+=("-args" "{$a}"); done
  expect -c "set timeout 90
set pass {$PASS}
spawn gnokey maketx call -pkgpath $PKG -func $func $sendflag ${argsflags[*]} -gas-fee 1000000ugnot -gas-wanted 20000000 -broadcast -chainid $CHAIN -remote $RPC $key
expect -re {password|Password} { send \"\$pass\r\"; exp_continue }
expect eof" > /tmp/tx.log 2>&1
  local err
  err=$(sed -n '/Error =--/,/^--=/p' /tmp/tx.log | head -6)
  if [ -n "$err" ]; then echo "!! $func FAILED"; echo "$err"; else echo "OK: $func"; fi
  grep -E '^\(.*\)|^TX HASH' /tmp/tx.log | head -2
  sed -i 's/OK: \(.*\)/OK: \1/' /tmp/tx.log
}

A_COMMIT=$(printf '%s:%s' 0 hunter2 | sha256sum | cut -d' ' -f1)
B_COMMIT=$(printf '%s:%s' 1 th0r | sha256sum | cut -d' ' -f1)

echo "### 0. fund duelist2 (20 GNOT)"
expect -c "set timeout 90
set pass {$PASS}
spawn gnokey maketx send -to g1wtet0lj67kkrjngrwxtetxlsgy0qpgqv4chrfv -send 20000000ugnot -gas-fee 1000000ugnot -gas-wanted 20000000 -broadcast -chainid $CHAIN -remote $RPC tavern
expect -re {password|Password} { send \"\$pass\r\"; exp_continue }
expect eof" > /tmp/fnd.log 2>&1
grep -E '^(OK!|Error|Data:)' /tmp/fnd.log | head -2

echo "### 1. Alice (tavern key) opens a duel, committed to Ale"
xcall tavern CreateDuel $STAKE "$A_COMMIT" > /tmp/create-out.txt 2>&1 || true
ID=$(grep -oE '\([0-9]+ uint64\)' /tmp/tx.log | grep -oE '[0-9]+' | head -1)
cat /tmp/create-out.txt 2>/dev/null || true
sed -n "1,3p" /tmp/create-out.txt
echo "### duel id = $ID"
echo "### 2. Bob (duelist2) joins with Broom"
xcall duelist2 JoinDuel $STAKE "$ID" "$B_COMMIT"
echo "### 3. Alice reveals Ale"
xcall tavern RevealDuel - "$ID" "0" "hunter2"
echo "### 4. Bob reveals Broom -> resolves and pays"
xcall duelist2 RevealDuel - "$ID" "1" "th0r"
echo "### final balances"
gnokey query bank/balances/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m -remote $RPC > /tmp/b1.txt 2>&1; cat /tmp/b1.txt
gnokey query bank/balances/g1wtet0lj67kkrjngrwxtetxlsgy0qpgqv4chrfv -remote $RPC > /tmp/b2.txt 2>&1; cat /tmp/b2.txt
echo "### duel page"
echo "https://latest.testnets.gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels:duel/$ID"