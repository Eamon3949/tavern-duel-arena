#!/usr/bin/env bash
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
echo "== versions =="
gno version 2>&1
gnokey version 2>&1 | head -5
echo "== keybase =="
ls -la "$HOME/.gnokey" 2>&1 || echo "(no keybase yet)"
echo "== gnokey list =="
gnokey list 2>&1
echo "list-exit=$?"