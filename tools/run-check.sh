#!/usr/bin/env bash
set -uo pipefail
SELF="$(cd "$(dirname "$0")" && pwd)"
bash "$SELF/check.sh" > "$SELF/check-output.txt" 2>&1
echo "exit=$?"
tail -80 "$SELF/check-output.txt"