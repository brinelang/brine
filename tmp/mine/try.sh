#!/bin/bash
# usage: try.sh name flags...
name=$1; shift
gcc -std=c11 -fno-strict-aliasing -w "$@" -Iruntime -c runtime/brine_rt.c -o tmp/mine/rt_$$.o
gcc -std=c11 -fno-strict-aliasing -w "$@" -Iruntime ${SRC:-tmp/rel}/$name.c tmp/mine/rt_$$.o -o tmp/mine/${name}_br -lws2_32 -lshell32 -lm
TIMEFORMAT=%R
best=99
for r in 1 2 3; do t=$( { time ./tmp/mine/${name}_br >/dev/null; } 2>&1 ); best=$(awk -v a=$t -v b=$best 'BEGIN{print (a<b)?a:b}'); done
echo "$name $* : $best $(./tmp/mine/${name}_br | md5sum | cut -c1-6)"
