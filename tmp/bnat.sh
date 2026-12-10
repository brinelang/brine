# bnat.sh PREFIX [benches...]: build native release with ./brine.exe as tmp/nc/PREFIX_X.exe, time it against c_ (best of 3)
p=$1; shift
bs=${@:-binarytrees fannkuch mandelbrot matmul nbody sieve spectral wordfreq}
cd /c/Users/konar/code/brine
for b in $bs; do
  rm -f tmp/nc/${p}_$b.brine-hash
  BRINE_BACKEND=native ./brine.exe build --release -q bench/$b.br -o tmp/nc/${p}_$b.exe || { echo "$b BUILD FAIL"; continue; }
  cd bench
  n=$(bash ../tmp/t/tm.sh ../tmp/nc/${p}_$b.exe); c=$(bash ../tmp/t/tm.sh ../tmp/nc/c_$b.exe)
  same=$(cmp -s <(../tmp/nc/${p}_$b.exe) <(../tmp/nc/c_$b.exe) && echo same || echo DIFF)
  cd ..
  echo "$b native $n C $c $same"
done
