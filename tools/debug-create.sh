#!/usr/bin/env bash
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
PASS='Tavern-Duels-2026!'
RPC=http://127.0.0.1:26657
CHAIN=dev
PKG=gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels
A_COMMIT=$(printf '%s:%s' 0 hunter2 | sha256sum | cut -d' ' -f1)
expect -c "set timeout 90
set pass {$PASS}
spawn gnokey maketx call -pkgpath $PKG -func CreateDuel -args {$A_COMMIT} -send {10000000ugnot} -gas-fee 2000000ugnot -gas-wanted 20000000 -broadcast -chainid $CHAIN -remote $RPC tavern
expect -re {password|Password} { send \"\$pass\r\"; exp_continue }
expect eof" > /tmp/create.log 2>&1
echo "=== log ==="
cat /tmp/create.log
echo "=== parsed ==="
grep -oE '\([0-9]+ uint64\)' /tmp/create.log | head -1