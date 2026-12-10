cd ~/bl
BRINE_BACKEND=native ./brine build --release bench/$1.br -o /tmp/pn >/dev/null 2>&1
./brine build --release bench/$1.br -o /tmp/pc >/dev/null 2>&1
for e in /tmp/pn /tmp/pc; do s=$(date +%s%N); $e >/dev/null; t=$(( ($(date +%s%N)-s)/1000000 )); echo "$e ${t}ms"; done
perf record -q -o /tmp/pn.data /tmp/pn >/dev/null 2>&1
perf record -q -o /tmp/pc.data /tmp/pc >/dev/null 2>&1
echo NATIVE; perf report -i /tmp/pn.data --stdio 2>/dev/null | grep -v "^#" | grep -v "^$" | head -14
echo C; perf report -i /tmp/pc.data --stdio 2>/dev/null | grep -v "^#" | grep -v "^$" | head -14
