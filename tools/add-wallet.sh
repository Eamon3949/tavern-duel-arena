#!/usr/bin/env bash
set -uo pipefail
export PATH="$HOME/.gno/bin:$PATH"
cd "$(dirname "$0")/.."
mkdir -p keys
PASS='Tavern-Duels-2026!'
if gnokey list 2>/dev/null | grep -q tavern; then
  echo "wallet 'tavern' exists"
else
  expect "$(pwd)/tools/add-wallet.exp" "$(pwd)" > keys/tavern-mnemonic.txt 2>&1
fi
echo "== key creation log =="
cat keys/tavern-mnemonic.txt
chmod 600 keys/tavern-mnemonic.txt
echo "== list =="
echo "$PASS" | gnokey list