cd ~/bl
BRINE_BACKEND=native ./brine build --release bench/nbody.br -o /tmp/pn >/dev/null 2>&1
./brine build --release bench/nbody.br -o /tmp/pc >/dev/null 2>&1
/tmp/pn
for e in /tmp/pn /tmp/pc; do b=99999; for k in 1 2 3; do s=$(date +%s%N); $e >/dev/null; t=$(( ($(date +%s%N)-s)/1000000 )); [ $t -lt $b ] && b=$t; done; echo "$e $b"; done
perf stat -e cycles,instructions /tmp/pn 2>&1 >/dev/null | grep -E "cycles|instr"
perf record -q -o /tmp/pn.data /tmp/pn >/dev/null 2>&1
perf report -i /tmp/pn.data --stdio 2>/dev/null | grep -v "^#" | grep -v "^$" | head -5
perf annotate -i /tmp/pn.data --stdio -s brk_main__advance 2>/dev/null | grep -v "^\s*0.00" | awk '$1+0 >= 1.0' | head -40
