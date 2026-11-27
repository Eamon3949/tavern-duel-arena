#!/usr/bin/env bash
# Deploy the Tavern Duel Arena realm to the Gno.land Onyx testnet (onyx-1).
# Requires the deployer key "tavern" in the gnokey keybase and test GNOT
# from https://faucet.gno.land
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
PASS='Tavern-Duels-2026!'
RPC=https://rpc.onyx.testnets.gno.land:443
CHAIN=onyx-1
PKG=gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels
WORK="/mnt/d/Documents/Default Project/tavern-duels"

echo "=== balance before ==="
gnokey query bank/balances/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m -remote $RPC > /tmp/onyx-bal.txt 2>&1
cat /tmp/onyx-bal.txt

echo "=== addpkg (deploy the realm) ==="
expect -c "set timeout 180
set pass {$PASS}
spawn gnokey maketx addpkg -pkgpath $PKG -pkgdir {$WORK} -gas-fee 10000000ugnot -gas-wanted 100000000 -broadcast -chainid $CHAIN -remote $RPC tavern
expect -re {password|Password} { send \"\$pass\r\"; exp_continue }
expect eof" > /tmp/deploy.log 2>&1
sed -n '/Error =--/,/^--=/p' /tmp/deploy.log | head -10
grep -E '^(OK!|GAS USED|STORAGE|TX HASH|PKGPATH)' /tmp/deploy.log

echo "=== Init (record the admin = deployer) ==="
expect -c "set timeout 120
set pass {$PASS}
spawn gnokey maketx call -pkgpath $PKG -func Init -gas-fee 10000000ugnot -gas-wanted 100000000 -broadcast -chainid $CHAIN -remote $RPC tavern
expect -re {password|Password} { send \"\$pass\r\"; exp_continue }
expect eof" > /tmp/init-onyx.log 2>&1
sed -n '/Error =--/,/^--=/p' /tmp/init-onyx.log | head -10
grep -E '^(OK!|GAS USED|TX HASH)' /tmp/init-onyx.log

echo "=== live checks ==="
gnokey query vm/qrender -data "$PKG:" -remote $RPC > /tmp/qrender.log 2>&1
grep -E "data:|error" /tmp/qrender.log | head -5
gnokey query bank/balances/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m -remote $RPC > /tmp/onyx-bal2.txt 2>&1
cat /tmp/onyx-bal2.txt