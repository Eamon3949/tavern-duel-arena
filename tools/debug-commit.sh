#!/usr/bin/env bash
set -uo pipefail
A_COMMIT=$(printf '%s:%s' 0 hunter2 | sha256sum | cut -d' ' -f1)
echo "len=${#A_COMMIT}"
echo -n "$A_COMMIT" | od -c | head -3