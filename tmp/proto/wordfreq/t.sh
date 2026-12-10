#!/bin/bash
# usage: t.sh file.c [flags...] : build with ./runtime, in-process ms best of 11, output
src=$1; shift
out=${src%.c}.exe
gcc -std=c11 -fno-strict-aliasing -w -O3 "$@" -I. -Iruntime $src runtime/brine_rt.c -o $out -lws2_32 -lshell32 -lm || exit 1
best=$(for r in 1 2 3 4 5 6 7 8 9 10 11; do ./$out 2>&1 >/dev/null; done | sort -n | head -1)
echo "$src $* : ${best}ms  [$(./$out 2>/dev/null)]"
