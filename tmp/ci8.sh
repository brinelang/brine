cd ~/bci
./brine build /mnt/c/Users/konar/code/brine/tmp/ps/min.br -o /tmp/mn >/dev/null 2>&1
BRINE_THREADS=1 gdb -q -batch -ex run -ex 'x/6i $pc-12' -ex 'x/i $pc' -ex 'info registers rax rbx rcx rdx rsi rdi rbp rsp r12 r13 r14 r15' -ex 'disassemble br_reduce_task' /tmp/mn 2>&1 | grep -v '^\[' | head -120
