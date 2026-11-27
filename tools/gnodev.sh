#!/usr/bin/env bash
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
export GNOROOT="$HOME/gno"
WORK="/mnt/d/Documents/Default Project/tavern-duels"
cd "$WORK" || exit 1
# boot a local chain with hot reload, serve gnoweb on :8888
exec gnodev -web-listener 127.0.0.1:8888 "$WORK"