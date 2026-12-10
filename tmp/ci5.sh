cd ~/bci
for i in $(seq 0 12); do ./brine build /mnt/c/Users/konar/code/brine/tmp/ps/v$i.br -o /tmp/v$i >/dev/null 2>&1; BRINE_THREADS=1 /tmp/v$i > /tmp/o 2>&1; c=$?; echo "v$i=$c $(head -c 300 /mnt/c/Users/konar/code/brine/tmp/ps/v$i.br | sed -n 6p)"; done
