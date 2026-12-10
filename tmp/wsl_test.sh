cd ~/bl
./brine test tests/integration.br 2>&1 | grep -E "FAILED|panic|test result|AVX2|native release"
BRINE_BACKEND=native ./brine build --release tests/programs/lane_loops.br -o /tmp/ll >/dev/null 2>&1; /tmp/ll | cmp - tests/programs/lane_loops.out && echo "lane_loops same"
objdump -t /tmp/ll | grep -o "brl_[a-z_0-9]*" | sort -u
BRINE_BACKEND=native ./brine build --release bench/mandelbrot.br -o /tmp/mn 2>&1 | tail -1
./brine build --release bench/mandelbrot.br -o /tmp/mc 2>&1 | tail -1
for e in /tmp/mn /tmp/mc; do s=$(date +%s%N); $e; t=$(( ($(date +%s%N)-s)/1000000 )); echo "$e ${t}ms"; done
