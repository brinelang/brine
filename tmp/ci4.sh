cd ~/bci
./brine build --debug tests/programs/par_small.br -o psd 2>&1 | tail -1
BRINE_THREADS=1 ./psd > /dev/null 2>&1; echo "debug=$?"
BRINE_BACKEND=c ./brine build tests/programs/par_small.br -o psc 2>&1 | tail -1
BRINE_THREADS=1 ./psc > /dev/null 2>&1; echo "cdev=$?"
./brine build --release tests/programs/par_small.br -o psr 2>&1 | tail -1
BRINE_THREADS=1 ./psr > /dev/null 2>&1; echo "release=$?"
BRINE_THREADS=1 gdb -q -batch -ex run -ex bt -ex 'frame 0' -ex 'info locals' ./psd 2>&1 | grep -v '^\(1\|2\|15\|16\|17\|31\|32\|33\|100\) ' | tail -25
