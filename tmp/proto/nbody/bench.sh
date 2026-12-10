#!/bin/bash
# usage: bench.sh file.c  -> times for baseline / v3 / v4, and whether the state hash matches v0_ref
f=$1; b=${f%.c}
cd "$(dirname "$0")"
ref=$(DUMP=1 ./v0_ref_base.exe 2>/dev/null | md5sum | cut -c1-8)
TIMEFORMAT=%R
for m in base v3 v4; do
  case $m in base) fl="";; v3) fl="-march=x86-64-v3";; v4) fl="-march=x86-64-v4";; esac
  rm -f ${b}_$m.exe; gcc -std=c11 -O3 -fno-strict-aliasing -fno-math-errno -w -Wa,-muse-unaligned-vector-move $fl $f -o ${b}_$m.exe -lm 2>&1 | head -5; [ -f ${b}_$m.exe ] || { echo "$m: build failed"; continue; }
  best=99; for r in 1 2 3; do t=$( { time ./${b}_$m.exe >/dev/null; } 2>&1 ); best=$(awk -v a=$t -v b=$best 'BEGIN{print (a<b)?a:b}'); done
  h=$(DUMP=1 ./${b}_$m.exe | md5sum | cut -c1-8); ok=$([ "$h" = "$ref" ] && echo identical || echo DIFFERENT)
  echo "$b $m: $best $ok"
done
