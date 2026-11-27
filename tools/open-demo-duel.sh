#!/usr/bin/env bash
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
RPC=https://rpc.onyx.testnets.gno.land:443
CHAIN=onyx-1
PKG=gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels
PASS='Tavern-Duels-2026!'

expect -c "set timeout 90
set pass {$PASS}
spawn gnokey maketx call -pkgpath $PKG -func CreateDuel -args {$(printf '1:demo-open-duel' | sha256sum | cut -d' ' -f1)} -send {5000000ugnot} -gas-fee 1000000ugnot -gas-wanted 20000000 -broadcast -chainid $CHAIN -remote $RPC tavern
expect -re {password|Password} { send \"\$pass\r\"; exp_continue }
expect eof" > /tmp/open.log 2>&1
sed -n '/Error =--/,/^--=/p' /tmp/open.log | head -6
grep -E '^(OK!|\(.*\)|GAS USED|TX HASH)' /tmp/open.log | head -4
echo "(commitment: $(printf '1:demo-open-duel' | sha256sum | cut -d' ' -f1) = sha256(\"1:demo-open-duel\"))"