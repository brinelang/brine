cd ~/bci
D=/mnt/c/Users/konar/code/brine/tmp/ps
./brine build $D/full.br -o /tmp/full >/dev/null 2>&1; BRINE_THREADS=1 /tmp/full >/dev/null 2>&1; echo "full=$?"
for i in $(seq 0 12); do ./brine build $D/d$i.br -o /tmp/d$i >/tmp/b 2>&1 || cat /tmp/b | head -3; BRINE_THREADS=1 /tmp/d$i > /dev/null 2>&1; echo "without $i: $?"; done
