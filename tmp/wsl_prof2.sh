cd ~/bl
perf record -q -o /tmp/pc.data /tmp/pc >/dev/null 2>&1
perf annotate -i /tmp/pc.data --stdio -s main__$1 2>/dev/null | grep -v "^\s*0.00 :" | head -150
