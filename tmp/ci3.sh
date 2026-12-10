cd ~/bci
for t in 1 2 4; do BRINE_THREADS=$t ./ps > out$t.txt 2>&1; echo "t$t=$? lines=$(wc -l < out$t.txt)"; done
tail -2 out1.txt
which gdb && BRINE_THREADS=1 gdb -q -batch -ex run -ex bt -ex 'info registers rip' ./ps 2>&1 | tail -25
