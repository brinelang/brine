cd ~/bl
for p in "pn brk_main__advance" "pc brine_main_v4"; do set -- $p
objdump -d --no-show-raw-insn /tmp/$1 | awk -v fn="<$2>:" '$2==fn{f=1;next} f&&/^$/{exit} f' | cut -f2- > /tmp/$1.dis
echo "== $1 $2 $(wc -l < /tmp/$1.dis) insns"; awk '{print $1}' /tmp/$1.dis | sort | uniq -c | sort -rn | head -25 | tr '\n' ' '; echo
grep -c zmm /tmp/$1.dis; grep -c ymm /tmp/$1.dis; grep -c xmm /tmp/$1.dis
done
