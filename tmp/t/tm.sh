# tm.sh exe: best of 3 wall times
best=999999
for i in 1 2 3; do s=$(date +%s%N); "$@" >/dev/null; e=$(date +%s%N); t=$(( (e-s)/1000000 )); [ $t -lt $best ] && best=$t; done
echo "${best}ms"
