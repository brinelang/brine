set -e
rm -rf ~/bw && mkdir -p ~/bw
cd /mnt/c/Users/konar/code/brine && git archive HEAD | tar -x -C ~/bw
cd ~/bw
cc -std=c11 -O2 -fno-strict-aliasing -w -Iruntime bootstrap/brinec.c runtime/brine_rt.c -o brine -lm -lpthread -ldl
./brine build compiler/main.br -o brine >/dev/null 2>&1
./brine build compiler/main.br -o brine >/dev/null 2>&1
./brine test tests/integration.br 2>&1 | tail -1
BRINE_SSA=1 ./brine test tests/integration.br 2>&1 | tail -1
for b in fannkuch sieve nbody; do
  BRINE_BACKEND=native ./brine build --release bench/$b.br -o /tmp/bw_$b >/dev/null 2>&1
  s=$(date +%s%N); /tmp/bw_$b >/dev/null; e=$(date +%s%N)
  echo $b $(( (e-s)/1000000 ))ms
done
