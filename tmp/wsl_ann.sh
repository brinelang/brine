cd ~/blw
perf stat -e cycles,instructions,branch-misses,L1-dcache-load-misses /tmp/pn 2>&1 >/dev/null | grep -E "cycles|instr|miss"
perf stat -e cycles,instructions,branch-misses,L1-dcache-load-misses /tmp/pc 2>&1 >/dev/null | grep -E "cycles|instr|miss"
perf record -q -F 20000 -o /tmp/pn.data /tmp/pn >/dev/null 2>&1
perf annotate -i /tmp/pn.data --stdio -s main__main 2>/dev/null | grep -v "^\s*0.00" | awk '$1+0 > 0.6' | head -60
