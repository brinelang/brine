import random, json, sys
B = 10**9
def limbs(x):
    r = []
    while x: r.append(x % B); x //= B
    return r
def hits(a, b):
    A, Bl = limbs(a), limbs(b); n = len(Bl)
    if len(A) < n or n < 2: return False
    f = B // (Bl[-1] + 1)
    v, u = limbs(b * f), limbs(a * f)
    u += [0] * (len(A) + 1 - len(u))
    for j in range(len(A) - n, -1, -1):
        num = u[j+n] * B + u[j+n-1]
        qh, rh = num // v[n-1], num % v[n-1]
        while qh >= B or (rh < B and qh * v[n-2] > rh * B + u[j+n-2]):
            qh -= 1; rh += v[n-1]
        U = sum(u[j+i] * B**i for i in range(n+1)); V = sum(v[i] * B**i for i in range(n))
        rem = U - qh * V
        hit = rem < 0
        if hit: qh -= 1; rem += V
        for i in range(n+1): u[j+i] = rem % B; rem //= B
        if hit: return True
    return False
random.seed(7)
found = []
pats = [0, 1, 2, B//2, B//2 - 1, B//2 + 1, B - 1, B - 2]
tries = 0
while len(found) < 12 and tries < 3_000_000:
    tries += 1
    nb = random.choice([2, 3])
    b = 0
    for i in range(nb): b = b * B + (random.choice(pats[1:]) if i == 0 else random.choice(pats))
    a = 0
    for i in range(nb + random.choice([1, 2])): a = a * B + random.choice(pats)
    if a and hits(a, b): found.append((a, b))
print(tries, 'tries', len(found), 'found', file=sys.stderr)
cases = [[f"{a} / {b}", str(a // b)] for a, b in found] + [[f"{a} % {b}", str(a % b)] for a, b in found] + [[f"(-{a}) / {b}", str(-a // b)] for a, b in found] + [[f"(-{a}) % {b}", str(-a % b)] for a, b in found]
json.dump(cases, open('cases.json', 'w'))
for a, b in found[:3]: print(a, b, file=sys.stderr)
