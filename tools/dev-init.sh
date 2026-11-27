#!/usr/bin/env bash
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
PASS='Tavern-Duels-2026!'
expect -c "set timeout 90
set pass {$PASS}
spawn gnokey maketx call -pkgpath gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels -func Init -gas-fee 1000000ugnot -gas-wanted 3000000 -broadcast -chainid dev -remote http://127.0.0.1:26657 tavern
expect -re {password|Password} { send \"\$pass\r\"; exp_continue }
expect eof" > /tmp/init.log 2>&1
echo "---- full log ----"
cat /tmp/init.log
echo "---- greps ----"
grep -o 'panic: [^\"]*' /tmp/init.log | head -5
grep -o 'Exception:[^\"]*' /tmp/init.log | head -3