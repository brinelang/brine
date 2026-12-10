import random, subprocess, sys, math
sys.set_int_max_str_digits(0)
random.seed(int(sys.argv[1]))
LIM = 36000
class TooBig(Exception): pass
class Bad(Exception): pass
def gen(d):
    r = random.random()
    if d == 0 or r < 0.25:
        n = random.choice([random.randint(0, 20), random.randint(0, 10**9), random.randint(0, 10**random.randint(1, 60))])
        return str(n), n
    if r < 0.32:
        s, v = gen(d - 1); return f"-{wrap(s)}", ('neg', v)
    if r < 0.38:
        n = random.randint(0, 60); return f"{n}!", ('fact', n)
    op = random.choice("+-*/%^")
    ls, lv = gen(d - 1)
    if op == '^':
        e = random.randint(0, 40); return f"({ls}) ^ {e}", ('^', lv, e)
    rs, rv = gen(d - 1)
    return f"({ls}) {op} ({rs})", (op, lv, rv)
def wrap(s): return f"({s})"
def ev(t):
    if isinstance(t, int): return t
    k = t[0]
    if k == 'neg': return -ev(t[1])
    if k == 'fact': return math.factorial(t[1])
    a = ev(t[1]); b = ev(t[2])
    if k == '+': return a + b
    if k == '-': return a - b
    if k == '*': return a * b
    if k in '/%':
        if b == 0: raise Bad()
        return a // b if k == '/' else a % b
    if k == '^': return a ** b
bad = 0
for _ in range(int(sys.argv[2])):
    s, t = gen(4)
    try:
        want = str(ev(t))
        if len(want.lstrip('-')) > 30000: continue
    except Bad: want = None
    out = subprocess.run(["./calc-native.exe", s], capture_output=True, text=True).stdout
    got = [l[7:] for l in out.splitlines() if l.startswith("value: ")]
    if want is None:
        ok = "division by zero" in out
    else:
        ok = got == [want] or "36,000 digits" in out
    if not ok:
        bad += 1; print("MISMATCH", s, "\n want", (want or '')[:80], "\n got ", out[:200])
print("mismatches:", bad)
