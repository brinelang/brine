cd ~/bci; ./brine build /mnt/c/Users/konar/code/brine/tmp/ps/min.br -o /tmp/mn >/dev/null 2>&1
cat > /tmp/g.gdb <<'G'
set pagination off
set disable-randomization on
starti
break *(0x555555554000+0x699a)
continue
watch $rsp
continue
x/3i $pc-8
x/2i $pc
bt 2
G
BRINE_THREADS=1 gdb -q -batch -x /tmp/g.gdb /tmp/mn 2>&1 | tail -14
