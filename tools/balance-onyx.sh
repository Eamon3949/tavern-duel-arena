#!/usr/bin/env bash
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
gnokey query bank/balances/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m -remote https://rpc.onyx.testnets.gno.land:443 > /tmp/bal.out 2>&1
cat /tmp/bal.out