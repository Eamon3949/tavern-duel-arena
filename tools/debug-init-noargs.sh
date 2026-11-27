#!/usr/bin/env bash
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
PASS='Tavern-Duels-2026!'
RPC=http://127.0.0.1:26657
CHAIN=dev
PKG=gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels

echo "### A: no -args at all"
expect -c "set timeout 90
set pass {$PASS}
spawn gnokey maketx call -pkgpath $PKG -func Init -gas-fee 2000000ugnot -gas-wanted 20000000 -broadcast -chainid $CHAIN -remote $RPC tavern
expect -re {password|Password} { send \"\$pass\r\"; exp_continue }
expect eof" > /tmp/t-stdin.log 2>&1
grep -E '^(OK!|Error|Data:|recovered)' /tmp/t-stdin.log | head -4