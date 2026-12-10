cd ~/bci; ./brine build /mnt/c/Users/konar/code/brine/tmp/ps/min.br -o /tmp/mn >/dev/null 2>&1
objdump -d --no-show-raw-insn /tmp/mn > /tmp/mn.s
awk '/<br_par_main__main_5>:/{p=1} /<br_pel_main__main_5>:/{p=0} p' /tmp/mn.s | head -150
