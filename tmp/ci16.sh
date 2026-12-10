cd ~/bci; ./brine build /mnt/c/Users/konar/code/brine/tmp/ps/min.br -o /tmp/mn >/dev/null 2>&1
cat > /tmp/g.gdb <<'G'
set pagination off
set disable-randomization on
starti
break *(0x555555554000+0x699a)
continue
delete
set scheduler-locking step
set $last = $rsp
set $i = 0
while $i < 2000 && $pc != 0x555555554000+0x6ce7
  if $rsp != $last
    printf "rsp %lx -> %lx at pc %lx\n", $last, $rsp, $pc
    x/i $prevpc
    set $last = $rsp
  end
  set $prevpc = $pc
  nexti
  set $i = $i + 1
end
printf "done i=%d pc=%lx rsp=%lx\n", $i, $pc, $rsp
G
BRINE_THREADS=1 gdb -q -batch -x /tmp/g.gdb /tmp/mn 2>&1 | grep -E 'rsp|done|=>|^ *0x' | head -30
