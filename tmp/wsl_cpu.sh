cd ~/bl
BRINE_BACKEND=native ./brine build --release bench/nbody.br -o /tmp/pn >/dev/null 2>&1
./brine build --release bench/nbody.br -o /tmp/pc >/dev/null 2>&1
for c in base v3 v4; do b=99999; for k in 1 2 3; do s=$(date +%s%N); BRINE_CPU=$c /tmp/pc >/dev/null; t=$(( ($(date +%s%N)-s)/1000000 )); [ $t -lt $b ] && b=$t; done; echo "C $c $b"; done
b=99999; for k in 1 2 3; do s=$(date +%s%N); /tmp/pn >/dev/null; t=$(( ($(date +%s%N)-s)/1000000 )); [ $t -lt $b ] && b=$t; done; echo "native $b"
perf stat -e cycles,instructions /tmp/pn 2>&1 >/dev/null | grep -E "cycles|instr"
BRINE_CPU=base perf stat -e cycles,instructions /tmp/pc 2>&1 >/dev/null | grep -E "cycles|instr"
perf record -q -o /tmp/pn.data /tmp/pn >/dev/null 2>&1
perf annotate -i /tmp/pn.data --stdio -s brk_main__advance 2>/dev/null | grep -v "^\s*0.00" | awk '$1+0 >= 0.8' | head -60
