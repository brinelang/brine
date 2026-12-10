# every tests/programs program, native release, stdout vs .out (with brine.exe = $1, outputs in $2)
B=$1; O=$2; mkdir -p $O; fail=0
for f in tests/programs/*.br; do n=$(basename $f .br); [ -f tests/programs/$n.out ] || continue
  BRINE_BACKEND=native $B build --release $f -o $O/$n >/dev/null 2>&1 || { echo "BUILDFAIL $n"; continue; }
  (cd tests/programs && timeout 60 ../../$O/$n.exe > ../../$O/$n.txt 2>&1)
  cmp -s $O/$n.txt tests/programs/$n.out || { echo "DIFF $n"; fail=1; }
done; echo done fail=$fail
