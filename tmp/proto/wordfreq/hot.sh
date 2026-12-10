#!/bin/bash
# usage: hot.sh func : annotated disassembly of func from last prof run
f=$1
awk '{print $1}' samples.txt | sort | uniq -c | awk '{printf "%s %d\n", $2, $1}' > addr_counts.txt
objdump -d --no-show-raw-insn prof.exe --disassemble=$f | awk 'NR==FNR{c[$1]=$2; next} /^ *1400/{a=$1; sub(":","",a); printf "%6d %s\n", c[a]+0, $0; next} {print}' addr_counts.txt -
