set -o pipefail
rm -rf ~/bci2 && mkdir ~/bci2 && cd /mnt/c/Users/konar/code/brine && { git ls-files -co --exclude-standard -- compiler runtime bootstrap tests examples docs scripts | grep -v '^tmp/' | tar -cf - -T - ; } | tar -xf - -C ~/bci2 && cd ~/bci2
cc -std=c11 -O2 -fno-strict-aliasing -w -Iruntime bootstrap/brinec.c runtime/brine_rt.c -o seed -lm -lpthread -ldl
./seed build compiler/main.br -o brine1 2>&1 | tail -1 && ./brine1 build compiler/main.br -o brine 2>&1 | tail -1 || exit 1
./brine build /mnt/c/Users/konar/code/brine/tmp/ps/min.br -o /tmp/mn >/dev/null 2>&1; BRINE_THREADS=1 /tmp/mn; echo "min=$?"
./brine test tests/integration.br 2>&1 | grep -vE ' ok$' | tail -30
