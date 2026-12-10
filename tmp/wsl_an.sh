for b in brn brc; do for s in brine_arr_new brine_alloc brine_free; do
echo "=== $b $s"
aarch64-linux-gnu-objdump -d --no-show-raw-insn /mnt/c/Users/konar/code/brine/tmp/arm22/arm-binaries/$b | awk -v s="<$s>:" '$2==s{p=1} p&&/^$/{exit} p' | cut -f2- | head -90
done; done > /mnt/c/Users/konar/code/brine/tmp/an.dis
