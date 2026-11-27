#!/usr/bin/env bash
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
export GNOROOT="$HOME/gno"
WORK="/mnt/d/Documents/Default Project/tavern-duels"
cd "$WORK" || exit 1
echo "== fmt =="
gno fmt -w ./... && echo fmt-ok
echo "== lint =="
gno lint ./... && echo lint-ok
echo "== test =="
gno test ./... 2>&1