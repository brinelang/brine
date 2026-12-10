for b in brn brc; do
aarch64-linux-gnu-objdump -d --no-show-raw-insn /mnt/c/Users/konar/code/brine/tmp/arm24/arm-binaries/$b | awk '$2=="<brine_map_set>:"{p=1} p&&/^$/{exit} p' | cut -f2- > /mnt/c/Users/konar/code/brine/tmp/ms_24_$b.dis
aarch64-linux-gnu-objdump -d --no-show-raw-insn /mnt/c/Users/konar/code/brine/tmp/arm24/arm-binaries/$b | awk '$2=="<brine_map_find>:"{p=1} p&&/^$/{exit} p' | cut -f2- > /mnt/c/Users/konar/code/brine/tmp/mf_24_$b.dis
done
wc -l /mnt/c/Users/konar/code/brine/tmp/m?_br?.dis
