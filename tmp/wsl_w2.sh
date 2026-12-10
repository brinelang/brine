cd ~/bl
cp /mnt/c/Users/konar/code/brine/tmp/ccw.sh /tmp/ccw.sh; chmod +x /tmp/ccw.sh
BRINE_CC=/tmp/ccw.sh ./brine build --release bench/nbody.br -o /tmp/pw >/dev/null 2>&1 || echo FAIL
for c in base v3 v4; do b=99999; for k in 1 2 3; do s=$(date +%s%N); BRINE_CPU=$c /tmp/pw >/dev/null; t=$(( ($(date +%s%N)-s)/1000000 )); [ $t -lt $b ] && b=$t; done; echo "C-w2 $c $b"; done
