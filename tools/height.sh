#!/usr/bin/env bash
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
gnokey query "blocks/latest" -remote https://rpc.onyx.testnets.gno.land:443 > /tmp/blk.txt 2>&1
head -c 400 /tmp/blk.txt
echo
grep -oE 'height[^0-9]*[0-9]+' /tmp/blk.txt | head -3