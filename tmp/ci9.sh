cd ~/bci; ./brine build /mnt/c/Users/konar/code/brine/tmp/ps/min.br -o /tmp/mn >/dev/null 2>&1
cat > /tmp/g.gdb <<'G'
set pagination off
break brine_par_reduce
commands
silent
p/x $rsp
continue
end
run
G
BRINE_THREADS=1 gdb -q -batch -x /tmp/g.gdb /tmp/mn 2>&1 | grep -E '^\$|SIG' | head -20
gdb -q -batch -ex "disassemble 'main.main'" /tmp/mn 2>&1 | head -30
