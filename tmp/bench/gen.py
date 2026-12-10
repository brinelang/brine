import random, json, math, sys
sys.set_int_max_str_digits(0)
random.seed(int(sys.argv[1]))
B = 10**9
def rnd(limbs):
    kind = random.random()
    if kind < 0.15:  # top limb small
        top = random.randint(1, 9)
    elif kind < 0.3:  # top limb near BASE
        top = B - random.randint(1, 3)
    else:
        top = random.randint(1, B - 1)
    x = top
    for _ in range(limbs - 1):
        r = random.random()
        x = x * B + (0 if r < 0.1 else B - 1 if r < 0.2 else random.randint(0, B - 1))
    return x
def fd(a, b): return a // b
cases = []
for _ in range(400):
    nb = random.choice([1, 1, 2, 2, 3, 5, 17, 60])
    na = nb + random.choice([0, 0, 1, 2, 3, 10, 50])
    b = rnd(nb)
    a = random.choice([rnd(na), b * rnd(max(1, na - nb + 1)), b * rnd(max(1, na - nb + 1)) - 1, b * rnd(max(1, na - nb + 1)) + b - 1, b, b - 1, rnd(max(1, nb - 1))])
    if a < 0: a = 0
    sa, sb = random.choice([1, -1]), random.choice([1, -1])
    A, Bv = sa * a, sb * b
    for op in '/%':
        exp = A // Bv if op == '/' else A % Bv
        e = f"({'-' if sa < 0 else ''}{a}) {op} ({'-' if sb < 0 else ''}{b})"
        if len(e) > 0: cases.append([e, str(exp)])
for n in random.sample(range(0, 9400), 25) + [0, 1, 2, 12, 13, 20, 21, 1000, 1001]:
    cases.append([f"{n}!", str(math.factorial(n))])
json.dump(cases, open('cases.json', 'w'))
print(len(cases))
