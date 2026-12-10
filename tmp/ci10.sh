cd ~/bci; ./brine build /mnt/c/Users/konar/code/brine/tmp/ps/min.br -o /tmp/mn >/dev/null 2>&1
objdump -d --no-show-raw-insn /tmp/mn > /tmp/mn.s
grep -n 'call.*brine_par_reduce' /tmp/mn.s
L=$(grep -n 'call.*brine_par_reduce' /tmp/mn.s | tail -1 | cut -d: -f1)
P=$(grep -n 'call.*brine_par_reduce' /tmp/mn.s | tail -2 | head -1 | cut -d: -f1)
sed -n "$((P-30)),$((P+2))p;" /tmp/mn.s
echo =====
sed -n "$((L-40)),$((L+2))p" /tmp/mn.s
