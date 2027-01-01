#!/bin/sh
# Tests and builds Canary. Needs Coal 0.7 or newer: https://github.com/wasselnl77-hash/coal
# --any makes it run on every 64-bit PC, not only on this one.
set -e
cd "$(dirname "$0")"
for file in reading computer processes services network startup looks motion soft; do coal test $file.coal; done
coal build main.coal -o canary --any
