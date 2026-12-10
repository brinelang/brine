cd ~/bci; ./brine build /mnt/c/Users/konar/code/brine/tmp/ps/min.br -o /tmp/mn >/dev/null 2>&1
objdump -d --no-show-raw-insn /tmp/mn > /tmp/mn.s
P=$(grep -n 'call.*brine_par_reduce' /tmp/mn.s | sed -n 6p | cut -d: -f1)
L=$(grep -n 'call.*brine_par_reduce' /tmp/mn.s | sed -n 7p | cut -d: -f1)
sed -n "${P},${L}p" /tmp/mn.s | grep -nE 'push|pop|rsp|call|ret|jmp' | head -40
