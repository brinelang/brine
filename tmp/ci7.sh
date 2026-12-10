cd ~/bci
D=/mnt/c/Users/konar/code/brine/tmp/ps
for v in m m2; do ./brine build $D/$v.br -o /tmp/$v >/dev/null 2>&1; for t in 1 2 8; do BRINE_THREADS=$t /tmp/$v; echo "$v t$t=$?"; done; done 2>&1
grep -n 'br_reduce_task' -A40 runtime/brine_rt.c | head -80
