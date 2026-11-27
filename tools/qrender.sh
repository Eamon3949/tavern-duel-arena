#!/usr/bin/env bash
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
gnokey query vm/qrender -data "gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels:" -remote https://rpc.onyx.testnets.gno.land:443 > /tmp/qr.log 2>&1
grep -oE 'Waiting for an opponent|Recent results|creator wins|fceaf867' /tmp/qr.log | sort | uniq -c