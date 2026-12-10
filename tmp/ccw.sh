#!/bin/bash
# wrapper: force the w=2 kernel bodies at every level
args=()
for a in "$@"; do
  if [[ "$a" == *.c && "$a" != *brine_rt.c && "$a" != *brine_cpu.c && "$a" != *brine_math.c ]]; then
    sed 's/#define BRK_W 8/#define BRK_W 2/; s/#define BRK_W 4/#define BRK_W 2/' "$a" > /tmp/w2_$(basename "$a"); args+=("/tmp/w2_$(basename "$a")")
  else args+=("$a"); fi
done
exec gcc "${args[@]}"
