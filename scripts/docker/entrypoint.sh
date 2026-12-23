#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -eq 0 ]; then
    echo "Nothing"
    exit 0
fi

exec /usr/local/bin/TransGram "$@"
