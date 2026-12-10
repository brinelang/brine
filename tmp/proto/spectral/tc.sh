#!/bin/bash
# plain C reference: tc.sh file.c flags...
f=$1; shift
d=tmp/proto/spectral/bin; mkdir -p $d
tag=c_$(basename $f .c)_$(echo "$*" | tr -c 'a-zA-Z0-9' '_')
gcc "$@" $f -o $d/$tag.exe -lm || exit 1
TIMEFORMAT=%R
best=99
for r in 1 2 3 4 5; do t=$( { time ./$d/$tag.exe >/dev/null; } 2>&1 ); best=$(awk -v a=$t -v b=$best 'BEGIN{print (a<b)?a:b}'); done
echo "C $(basename $f) [$*] : $best  out=$(./$d/$tag.exe | tr -d '\r')"
