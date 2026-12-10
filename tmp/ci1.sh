cd ~/bci
for t in 1 3 8; do ./brine run tests/programs/par_small.br -q --threads $t > o$t.txt 2>&1; echo "t$t=$?"; diff o$t.txt tests/programs/par_small.out | head -5; done
