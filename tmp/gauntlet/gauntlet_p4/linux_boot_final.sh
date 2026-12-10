#!/usr/bin/env bash
set -euo pipefail
REPO=/mnt/c/Users/konar/code/brine
OUT=/tmp/brine_p4_final
rm -rf "$OUT"
mkdir -p "$OUT"
cd "$REPO"

echo "=== Linux Environment ==="
uname -a
gcc --version | head -n 1

echo "=== Linux Stage 0 (GCC seed) ==="
t0=$(date +%s%N)
gcc -std=c11 -O2 -fno-strict-aliasing -w -Iruntime bootstrap/brinec.c runtime/brine_rt.c -o "$OUT/stage0" -lm -lpthread -ldl
t1=$(date +%s%N)
echo "Stage 0 built in $(( (t1 - t0) / 1000000 )) ms"

echo "=== Linux Dev Stage 1 -> 2 -> 3 ==="
"$OUT/stage0" build compiler/main.br -o "$OUT/stage1_dev"
"$OUT/stage1_dev" build compiler/main.br -o "$OUT/stage2_dev"
"$OUT/stage2_dev" build compiler/main.br -o "$OUT/stage3_dev"
h2d=$(sha256sum "$OUT/stage2_dev" | awk '{print $1}')
h3d=$(sha256sum "$OUT/stage3_dev" | awk '{print $1}')
echo "LINUX DEV Stage 2 SHA256: $h2d"
echo "LINUX DEV Stage 3 SHA256: $h3d"
test "$h2d" = "$h3d" && echo "LINUX DEV BIT-EXACT: TRUE" || echo "LINUX DEV BIT-EXACT: FALSE"

echo "=== Linux Release Stage 1 -> 2 -> 3 ==="
"$OUT/stage0" build --release compiler/main.br -o "$OUT/stage1_rel"
"$OUT/stage1_rel" build --release compiler/main.br -o "$OUT/stage2_rel"
"$OUT/stage2_rel" build --release compiler/main.br -o "$OUT/stage3_rel"
h2r=$(sha256sum "$OUT/stage2_rel" | awk '{print $1}')
h3r=$(sha256sum "$OUT/stage3_rel" | awk '{print $1}')
echo "LINUX REL Stage 2 SHA256: $h2r"
echo "LINUX REL Stage 3 SHA256: $h3r"
test "$h2r" = "$h3r" && echo "LINUX REL BIT-EXACT: TRUE" || echo "LINUX REL BIT-EXACT: FALSE"
