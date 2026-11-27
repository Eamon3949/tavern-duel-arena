#!/usr/bin/env bash
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
RPC=https://rpc.onyx.testnets.gno.land:443
CHAIN=onyx-1
PKG=gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels
PASS='Tavern-Duels-2026!'
STAKE=10000000ugnot
ID=${1:-1}
B_COMMIT=$(printf '%s:%s' 1 th0r | sha256sum | cut -d' ' -f1)

xcall() { # xcall <key> <func> <send|-> <arg>...
  local key=$1 func=$2 send=$3; shift 3
  local sendflag=""
  [ "$send" != "-" ] && sendflag="-send {$send}"
  local argsflags=()
  local a
  for a in "$@"; do argsflags+=("-args" "{$a}"); done
  for attempt in 1 2 3; do
    expect -c "set timeout 90
set pass {$PASS}
spawn gnokey maketx call -pkgpath $PKG -func $func $sendflag ${argsflags[*]} -gas-fee 1000000ugnot -gas-wanted 20000000 -broadcast -chainid $CHAIN -remote $RPC $key
expect -re {password|Password} { send \"\$pass\r\"; exp_continue }
expect eof" > /tmp/tx.log 2>&1
    if ! grep -q 'Error =--' /tmp/tx.log; then echo "OK: $func (attempt $attempt)"; grep -E '^\(.*\)|^TX HASH' /tmp/tx.log | head -2; return 0; fi
    if grep -q 'context deadline\|unable to call RPC' /tmp/tx.log; then echo "retry $func (rpc timeout)"; sleep 5; continue; fi
    echo "!! $func FAILED"; sed -n '/Error =--/,/^--=/p' /tmp/tx.log | head -8; return 1
  done
  echo "!! $func FAILED after retries"; return 1
}

echo "### Bob joins duel $ID with Broom"
xcall duelist2 JoinDuel $STAKE "$ID" "$B_COMMIT" || exit 1
echo "### Alice reveals Ale"
xcall tavern RevealDuel - "$ID" "0" "hunter2" || exit 1
echo "### Bob reveals Broom -> resolves"
xcall duelist2 RevealDuel - "$ID" "1" "th0r" || exit 1
echo "### balances"
gnokey query bank/balances/g1wtet0lj67kkrjngrwxtetxlsgy0qpgqv4chrfv -remote $RPC > /tmp/b2.txt 2>&1; cat /tmp/b2.txt
gnokey query bank/balances/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m -remote $RPC > /tmp/b1.txt 2>&1; cat /tmp/b1.txt