cd ~/bci; ./brine build /mnt/c/Users/konar/code/brine/tmp/ps/min.br -o /tmp/mn >/dev/null 2>&1
cat > /tmp/g.gdb <<'G'
set pagination off
set disable-randomization on
starti
break *(0x555555554000+0x6995)
break *(0x555555554000+0x699a)
break *(0x555555554000+0x6ce7)
break *(0x555555554000+0x5aec)
continue
p/x $rsp
continue
p/x $rsp
continue
p/x $rsp
continue
p/x $rsp
continue
G
BRINE_THREADS=1 gdb -q -batch -x /tmp/g.gdb /tmp/mn 2>&1 | grep -E '^\$|SIG|Breakpoint [0-9],' | head -20
