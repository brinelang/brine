cd ~/bl
BRINE_BACKEND=native ./brine build --release bench/$1.br -o /tmp/pn >/dev/null 2>&1
./brine build --release bench/$1.br -o /tmp/pc >/dev/null 2>&1
for e in /tmp/pn /tmp/pc; do s=$(date +%s%N); $e >/dev/null; t=$(( ($(date +%s%N)-s)/1000000 )); echo "$e ${t}ms"; done
perf record -q -o /tmp/pn.data /tmp/pn >/dev/null 2>&1
perf annotate -i /tmp/pn.data --stdio -s main__$1 2>/dev/null | grep -v "^\s*0.00" | awk '$1+0 >= 0.4' | head -80
