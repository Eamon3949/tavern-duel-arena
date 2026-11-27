#!/usr/bin/env bash
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
{
  echo "== gno fmt -h =="
  gno fmt -h 2>&1 || true
  echo "== gno lint -h =="
  gno lint -h 2>&1 || true
  echo "== gno test -h =="
  gno test -h 2>&1 || true
  echo "== gno modelist =="
  gno mod help 2>&1 | head -20 || true
} > /tmp/gnohelp.txt 2>&1
cat /tmp/gnohelp.txt