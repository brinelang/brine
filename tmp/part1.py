# Commit 1 (values on failed proofs) from origin/main's files plus the final ones.
import subprocess, sys, tarfile, io
root = sys.argv[1]
final = {}
with tarfile.open(sys.argv[2]) as t:
    for m in t.getmembers():
        final[m.name] = t.extractfile(m).read().decode('utf-8')

def main_text(path):
    return subprocess.run(['git', '-C', root, 'show', 'origin/main:' + path], capture_output=True, check=True).stdout.decode('utf-8')

def write(path, s):
    open(root + '/' + path, 'w', encoding='utf-8', newline='\n').write(s)

def rep(s, a, b):
    assert s.count(a) == 1, (s.count(a), a[:200])
    return s.replace(a, b)

def between(s, start, end):
    i = s.index(start)
    j = s.index(end, i)
    return s[i:j]

# everything else back to main
for path in final:
    write(path, main_text(path))
write('compiler/solver.br', final['compiler/solver.br'])
write('compiler/dev_solver.br', final['compiler/dev_solver.br'])

fv = final['compiler/verify.br']
v = main_text('compiler/verify.br')
v = rep(v, "from solver import Lin, F, AtomSet, prove_, prove_full, GAVE_UP,",
        "from solver import Lin, F, AtomSet, prove_, prove_full, counterexample, GAVE_UP,")
# fail(): the values note
old_fail = between(v, "            if self.live:\n                var all = self.st.facts\n                all.extend(self.defs)\n                if prove_full(", "        self.diags.push(d)\n")
new_fail = between(fv, "            if self.live:\n                var all = self.st.facts\n                all.extend(self.defs)\n                let gave_up", "        self.diags.push(d)\n")
v = rep(v, old_fail, new_fail)
note = between(fv, "    # Values of the goal's names that satisfy every known fact but not the", "    fn fail(ref self")
v = rep(v, "    fn fail(ref self", note + "    fn fail(ref self")
write('compiler/verify.br', v)

ft = final['tests/integration.br']
t = main_text('tests/integration.br')
test = between(ft, 'test "failed proofs show values the prover can\'t rule out":', 'test "proven projects')
t = rep(t, "# false claims the prover once accepted\n", test + "# false claims the prover once accepted\n")
write('tests/integration.br', t)

q = main_text('docs/QUICKREF.md')
q = rep(q, '''* `requires`, `ensures`, `invariant` and `prove e` **must** be proven at compile
  time; if the prover can't, it's an error listing the facts it knew.''', '''* `requires`, `ensures`, `invariant` and `prove e` **must** be proven at compile
  time; if the prover can't, it's an error listing the facts it knew and, when
  it finds some, values it can't rule out (`len(xs) = 0`): either the code is
  wrong for them, or it needs a fact that excludes them.''')
write('docs/QUICKREF.md', q)

d = main_text('docs/DESIGN.md')
d = rep(d, '''  never be disabled). `brine check --report` lists every remaining runtime check so they
  can be eliminated by adding facts.
''', '''  never be disabled). `brine check --report` lists every remaining runtime check so they
  can be eliminated by adding facts.

When a claim isn't proven, the error shows the facts the prover knew, the goal, and,
when the prover finds them, values it can't rule out (`len(xs) = 0`). They come from
the case its search couldn't close: Fourier–Motzkin elimination run forward, then
values picked in reverse elimination order, each as close to 0 as its bounds allow.
Integer tightening isn't exact, so every candidate is checked by evaluating the facts
and the goal with it, and only values that pass are shown.
''')
d = rep(d, '''reasoning, nonlinear facts (`i * j`), counterexamples on proof failure.''',
        '''reasoning, nonlinear facts (`i * j`), running a failed proof's values through the code
to tell a bug from a missing fact.''')
write('docs/DESIGN.md', d)

a = main_text('compiler/templates/AGENTS.md.txt')
a = rep(a, '''  If the prover can't, the error lists the known facts; add an `invariant`,
  a `requires`, or an `assert` (runtime check that becomes a known fact).''', '''  If the prover can't, the error lists the known facts and often values it
  can't rule out: fix the code if they can happen, else add the fact that
  excludes them (an `invariant`, a `requires`, or an `assert`, a runtime check
  that becomes a known fact). Never weaken a contract just to make it pass.''')
write('compiler/templates/AGENTS.md.txt', a)
