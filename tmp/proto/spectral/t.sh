#!/bin/bash
# usage: t.sh file.c flags...   (run from repo root)
f=$1; shift
d=tmp/proto/spectral/bin; mkdir -p $d
tag=$(basename $f .c)_$(echo "$*" | tr -c 'a-zA-Z0-9' '_')
gcc -std=c11 -fno-strict-aliasing -w "$@" -Iruntime -c runtime/brine_rt.c -o $d/rt_$tag.o
gcc -std=c11 -fno-strict-aliasing -w "$@" -Iruntime $f $d/rt_$tag.o -o $d/$tag.exe -lws2_32 -lshell32 -lm || exit 1
TIMEFORMAT=%R
best=99
for r in 1 2 3 4 5; do t=$( { time ./$d/$tag.exe >/dev/null; } 2>&1 ); best=$(awk -v a=$t -v b=$best 'BEGIN{print (a<b)?a:b}'); done
echo "$(basename $f) [$*] : $best  out=$(./$d/$tag.exe | tr -d '\r')"
