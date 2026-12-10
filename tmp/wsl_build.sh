set -e
rm -rf ~/bl && mkdir ~/bl
cd /mnt/c/Users/konar/code/brine
git ls-files > /tmp/files.txt
printf '' >> /tmp/files.txt
while read f; do mkdir -p ~/bl/$(dirname "$f"); cp "$f" ~/bl/"$f"; done < /tmp/files.txt
cd ~/bl
git init -q && git add -A && git -c user.email=a@b -c user.name=t commit -qm x
cc -std=c11 -O2 -fno-strict-aliasing -w -Iruntime bootstrap/brinec.c runtime/brine_rt.c -o brine -lm -lpthread -ldl
./brine build compiler/main.br -o brine 2>&1 | tail -1
./brine build compiler/main.br -o brine 2>&1 | tail -1
echo BUILT
