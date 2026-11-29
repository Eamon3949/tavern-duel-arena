#!/usr/bin/env bash
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
RPC=https://rpc.onyx.testnets.gno.land:443
PKG=gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels

echo "===== HOME ====="
gnokey query vm/qrender -data "$PKG:" -remote "$RPC" > /tmp/home.txt 2>&1
cat /tmp/home.txt

for id in 1 2 3 4 5; do
  echo "===== DUEL $id ====="
  gnokey query vm/qrender -data "$PKG:duel/$id" -remote "$RPC" > /tmp/d$id.txt 2>&1
  if grep -qi "not found\|does not exist" /tmp/d$id.txt; then
    echo "(none)"
  else
    cat /tmp/d$id.txt
  fi
done

echo "===== CURRENT HEIGHT ====="
gnokey query "blocks/latest" -remote "$RPC" > /tmp/h.txt 2>&1
grep -oE '"height":[0-9]+' /tmp/h.txt | head -1