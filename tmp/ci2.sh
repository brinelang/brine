cd ~/bci
./brine run tests/programs/hello.br -q --threads 2 2>&1 | head -3; echo "hello=$?"
ls tests/programs/ | grep -i hello | head -2
./brine build tests/programs/par_small.br -o ps 2>&1 | tail -1
BRINE_THREADS=1 ./ps | head -2; echo "env1=${PIPESTATUS[0]}"
./ps | head -1; echo "plain=${PIPESTATUS[0]}"
grep -n 'BRINE_THREADS\|"--threads"' compiler/driver.br compiler/main.br | head
