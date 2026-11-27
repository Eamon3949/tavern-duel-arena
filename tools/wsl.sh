#!/usr/bin/env bash
# Run inside WSL. Usage: bash wsl.sh <script-name>
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
WORK=/mnt/d/Documents/Default\ Project/tavern-duels
cd "$WORK" 2>/dev/null || { echo "workdir missing"; exit 1; }
exec bash "$WORK/tools/$1.sh" "${@:2}"