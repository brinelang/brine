#!/bin/bash
# usage: t.sh file.c flags...  (from repo root)
src=$1; shift
d=tmp/proto/fannkuch
tag=$(echo "$*" | tr -c 'a-z0-9' '_')
gcc -std=c11 -fno-strict-aliasing -w -O3 "$@" -Iruntime -c runtime/brine_rt.c -o $d/rt_$tag.o
exe=$d/$(basename $src .c)_$tag.exe
gcc -std=c11 -fno-strict-aliasing -w -O3 "$@" -Iruntime $src $d/rt_$tag.o -o $exe -lws2_32 -lshell32 -lm || exit 1
TIMEFORMAT=%R
best=99
for r in 1 2 3; do t=$( { time ./$exe >/dev/null; } 2>&1 ); best=$(awk -v a=$t -v b=$best 'BEGIN{print (a<b)?a:b}'); done
out=$(./$exe | md5sum | cut -c1-6)
echo "$(basename $src) [$*] : $best $out"
