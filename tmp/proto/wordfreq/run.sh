#!/bin/bash
# usage: run.sh file.c [flags...]  -> builds with ./runtime, prints best of 5 + output
src=$1; shift
out=${src%.c}.exe
gcc -std=c11 -fno-strict-aliasing -w -O3 "$@" -Iruntime $src runtime/brine_rt.c -o $out -lws2_32 -lshell32 -lm || exit 1
TIMEFORMAT=%R
best=99
for r in 1 2 3 4 5; do t=$( { time ./$out >/dev/null; } 2>&1 ); best=$(awk -v a=$t -v b=$best 'BEGIN{print (a<b)?a:b}'); done
echo "$src $* : $best  [$(./$out)]"
