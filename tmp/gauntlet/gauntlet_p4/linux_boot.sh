#!/usr/bin/env bash
set -e
cd /mnt/c/Users/konar/code/brine
OUT=/tmp/brine_p4_linux
rm -rf "$OUT" && mkdir -p "$OUT"
echo "=== Linux Stage 1: build from bootstrap/brinec.c ==="
gcc -std=c11 -O2 -fno-strict-aliasing -w -Iruntime bootstrap/brinec.c runtime/brine_rt.c -o "$OUT/stage1" -lm -lpthread -ldl
echo "=== Linux Stage 2 (dev native) ==="
"$OUT/stage1" build compiler/main.br -o "$OUT/stage2_dev"
echo "=== Linux Stage 3 (dev native) ==="
"$OUT/stage2_dev" build compiler/main.br -o "$OUT/stage3_dev"
echo "=== Linux Stage 4 (dev native) ==="
"$OUT/stage3_dev" build compiler/main.br -o "$OUT/stage4_dev"
echo "=== Linux SHA-256 ==="
sha256sum "$OUT/stage2_dev" "$OUT/stage3_dev" "$OUT/stage4_dev"
