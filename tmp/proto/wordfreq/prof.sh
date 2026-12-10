#!/bin/bash
# usage: prof.sh file.c [flags]  -> per-function sample histogram (source must include tm.h and call tm_start(); main__main(); tm_end();)
src=$1; shift
sed -e 's/#include "tm.h"/#include "sampler.h"/' -e 's/^    tm_start(); main__main(); tm_end();/    smp_begin(); for (int r = 0; r < 30; r++) main__main(); smp_end();/' $src > prof_src.c
gcc -std=c11 -fno-strict-aliasing -w -O3 -g "$@" -I. -Iruntime prof_src.c runtime/brine_rt.c -o prof.exe -lws2_32 -lshell32 -lm || exit 1
./prof.exe > /dev/null
nm -n prof.exe | grep -i " [tT] " | awk '{print $1, $3}' > syms.txt
awk 'NR==FNR{a[NR]=strtonum("0x"$1); n[NR]=$2; k=NR; next} {x=strtonum("0x"$1); lo=1; hi=k; while(lo<hi){m=int((lo+hi+1)/2); if(a[m]<=x) lo=m; else hi=m-1}; if (x > a[k] + 65536 || x < a[1]) c["<external dll>"]++; else c[n[lo]]++; tot++} END{for(f in c) printf "%6.2f%% %s\n", 100*c[f]/tot, f}' syms.txt samples.txt | sort -rn | head -25
