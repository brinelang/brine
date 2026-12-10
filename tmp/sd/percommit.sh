#!/bin/bash
# build and test each commit on its own, in a scratch worktree
set -u
cd /c/Users/konar/code/brine
for c in deae7b3 e14c930 23f46e6; do
  d=/c/Users/konar/code/brine-wt-$c
  rm -rf $d; git worktree prune
  git worktree add -q --detach $d $c || { echo "$c: worktree failed"; continue; }
  cd $d
  /c/Users/konar/code/brine/tmp/seed/brine.exe build compiler/main.br -o b1.exe > b1.log 2>&1 || { echo "$c: build1 failed"; tail -5 b1.log; cd /c/Users/konar/code/brine; continue; }
  ./b1.exe build compiler/main.br -o brine2.exe >/dev/null 2>&1 || { echo "$c: build2 failed"; cd -; continue; }
  ./brine2.exe fmt --check compiler tests/integration.br tests/update_syntax.br >/dev/null 2>&1 && echo "$c: fmt ok" || echo "$c: fmt FAILED"
  ./brine2.exe test tests/integration.br 2>&1 | tail -1 | sed "s/^/$c: /"
  cd /c/Users/konar/code/brine
  git worktree remove --force $d
done
echo done
