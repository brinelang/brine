import os, sys, random, subprocess, tempfile, time, json

BRINE = r"C:\Users\konar\code\brine\brine.exe"

def py_floor_div(a, b):
    return a // b

def py_floor_mod(a, b):
    return a % b

def py_shl(x, s, bits, signed):
    mask = (1 << bits) - 1
    v = (x << s) & mask
    if signed and (v & (1 << (bits - 1))):
        v -= (1 << bits)
    return v

def py_shr(x, s, bits, signed):
    if not signed:
        return (x & ((1 << bits) - 1)) >> s
    return x >> s

def in_range(val, lo, hi):
    return lo <= val <= hi

# ---- Category A: 4,000 Integer Arithmetic + Contracts Differential Cases ----
def gen_cat_a_batch(rng, batch_id, count=100):
    lines = []
    expected = []
    fn_calls = []
    # Mix of widths and operations with provable bounds
    widths = [
        ("int", -9223372036854775808, 9223372036854775807, 64, True),
        ("i32", -2147483648, 2147483647, 32, True),
        ("i16", -32768, 32767, 16, True),
        ("i8",  -128, 127, 8, True),
        ("u8",  0, 255, 8, False),
        ("u16", 0, 65535, 16, False),
        ("u32", 0, 4294967295, 32, False),
        ("u64", 0, 18446744073709551615, 64, False),
    ]
    for k in range(count):
        fn_name = f"fa_{batch_id}_{k}"
        ty, lo, hi, bits, signed = rng.choice(widths)
        # Pick safe sub-range so contracts are provable and arithmetic can be checked
        if signed:
            max_mag = min(50, (hi - 1) // 4)
            a_lo = rng.randint(-max_mag, max_mag // 2)
            a_hi = rng.randint(a_lo, max_mag)
            b_lo = rng.randint(-max_mag, max_mag // 2)
            b_hi = rng.randint(b_lo, max_mag)
        else:
            max_mag = min(50, hi // 4)
            a_lo = rng.randint(0, max_mag // 2)
            a_hi = rng.randint(a_lo, max_mag)
            b_lo = rng.randint(0, max_mag // 2)
            b_hi = rng.randint(b_lo, max_mag)

        op_kind = rng.choice(["add_sub", "mul_const", "div_mod_pos", "div_mod_neg", "shift", "wrap_bit", "branch_contract", "compound"])
        a_val = rng.randint(a_lo, a_hi)
        b_val = rng.randint(b_lo, b_hi)

        if op_kind == "add_sub":
            if not signed:
                # ensure a >= b for unsigned sub
                if a_lo < b_hi:
                    b_hi = a_lo
                    b_lo = min(b_lo, b_hi)
                    b_val = rng.randint(b_lo, b_hi)
            body = f"""
fn {fn_name}(a: {ty}, b: {ty}) -> {ty}:
    requires {ty}({a_lo}) <= a <= {ty}({a_hi})
    requires {ty}({b_lo}) <= b <= {ty}({b_hi})
    let s = a + b
    let d = a - b
    return s - d
"""
            res = (a_val + b_val) - (a_val - b_val)
        elif op_kind == "mul_const":
            c = rng.choice([2, 3, -2, -3] if signed else [2, 3, 4])
            body = f"""
fn {fn_name}(a: {ty}, b: {ty}) -> {ty}:
    requires {ty}({a_lo}) <= a <= {ty}({a_hi})
    requires {ty}({b_lo}) <= b <= {ty}({b_hi})
    let t = a * {ty}({c}) + b
    return t
"""
            res = a_val * c + b_val
        elif op_kind == "div_mod_pos":
            d = rng.choice([2, 3, 5, 7])
            body = f"""
fn {fn_name}(a: {ty}, b: {ty}) -> {ty}:
    requires {ty}({a_lo}) <= a <= {ty}({a_hi})
    requires {ty}({b_lo}) <= b <= {ty}({b_hi})
    let q = a / {ty}({d})
    let r = a % {ty}({d})
    prove q * {ty}({d}) + r == a
    return q + r
"""
            res = py_floor_div(a_val, d) + py_floor_mod(a_val, d)
        elif op_kind == "div_mod_neg" and signed:
            d = rng.choice([-2, -3, -5, -7])
            body = f"""
fn {fn_name}(a: {ty}, b: {ty}) -> {ty}:
    requires {ty}({a_lo}) <= a <= {ty}({a_hi})
    requires {ty}({b_lo}) <= b <= {ty}({b_hi})
    let q = a / {ty}({d})
    let r = a % {ty}({d})
    return q + r
"""
            res = py_floor_div(a_val, d) + py_floor_mod(a_val, d)
        elif op_kind == "shift":
            sh = rng.randint(0, bits - 1)
            body = f"""
fn {fn_name}(a: {ty}, b: {ty}) -> {ty}:
    requires {ty}({a_lo}) <= a <= {ty}({a_hi})
    requires {ty}({b_lo}) <= b <= {ty}({b_hi})
    let x = a << {sh}
    let y = b >> {sh}
    return x ^ y
"""
            sx = py_shl(a_val, sh, bits, signed)
            sy = py_shr(b_val, sh, bits, signed)
            res = sx ^ sy
        elif op_kind == "wrap_bit":
            body = f"""
fn {fn_name}(a: {ty}, b: {ty}) -> {ty}:
    requires {ty}({a_lo}) <= a <= {ty}({a_hi})
    requires {ty}({b_lo}) <= b <= {ty}({b_hi})
    let w1 = a.wrapping_add(b)
    let w2 = w1.wrapping_mul(a.wrapping_sub(b))
    return (w2 ^ a) | (b & a)
"""
            mask = (1 << bits) - 1
            def wrap(v):
                v &= mask
                if signed and (v & (1 << (bits - 1))):
                    v -= (1 << bits)
                return v
            w1 = wrap(a_val + b_val)
            w2 = wrap(w1 * wrap(a_val - b_val))
            res = (w2 ^ a_val) | (b_val & a_val)
        elif op_kind == "branch_contract":
            mid = (a_lo + a_hi) // 2
            body = f"""
fn {fn_name}(a: {ty}, b: {ty}) -> {ty}:
    requires {ty}({a_lo}) <= a <= {ty}({a_hi})
    requires {ty}({b_lo}) <= b <= {ty}({b_hi})
    ensures result >= {ty}({min(a_lo, b_lo)})
    if a >= {ty}({mid}):
        return a if a >= b else b
    else:
        return b if b >= a else a
"""
            res = max(a_val, b_val)
        else: # compound
            if not signed:
                c = rng.randint(1, 5)
                body = f"""
fn {fn_name}(mut a: {ty}, b: {ty}) -> {ty}:
    requires {ty}({a_lo}) <= a <= {ty}({a_hi})
    requires {ty}({b_lo}) <= b <= {ty}({b_hi})
    a += b
    a += {ty}({c})
    a -= b
    return a
"""
                res = a_val + c
            else:
                c = rng.randint(-5, 5)
                body = f"""
fn {fn_name}(mut a: {ty}, b: {ty}) -> {ty}:
    requires {ty}({a_lo}) <= a <= {ty}({a_hi})
    requires {ty}({b_lo}) <= b <= {ty}({b_hi})
    a += b
    a += {ty}({c})
    a -= b
    return a
"""
                res = a_val + c

        lines.append(body)
        fn_calls.append(f'    print("{k}:", {fn_name}({ty}({a_val}), {ty}({b_val})))')
        expected.append(f"{k}: {res}")

    src = "\n".join(lines) + "\nfn main():\n" + "\n".join(fn_calls) + "\n"
    return src, "\n".join(expected) + "\n"

# ---- Category B: 3,000 Arrays, Slices, Dynamic Loops & Invariants ----
def gen_cat_b_batch(rng, batch_id, count=100):
    lines = []
    expected = []
    fn_calls = []
    for k in range(count):
        fn_name = f"fb_{batch_id}_{k}"
        n = rng.randint(1, 20)
        arr = [rng.randint(-50, 50) for _ in range(n)]
        kind = rng.choice(["prefix_sum", "reverse_copy", "slice_sum", "while_scan", "nested_swap"])
        arr_lit = "[" + ", ".join(str(x) for x in arr) + "]"
        if kind == "prefix_sum":
            body = f"""
fn {fn_name}(xs: [int]) -> int:
    requires len(xs) <= 100
    var acc = 0
    for i in 0..len(xs):
        let v = xs[i]
        if -1000 <= v <= 1000 and -1000000 <= acc <= 1000000:
            acc += v
    return acc
"""
            res = sum(arr)
        elif kind == "reverse_copy":
            body = f"""
fn {fn_name}(xs: [int]) -> int:
    let n = len(xs)
    var out = [0] * n
    for i in 0..n:
        invariant len(out) == n
        out[n - 1 - i] = xs[i]
    if n == 0:
        return 0
    return out[0]
"""
            res = arr[-1]
        elif kind == "slice_sum":
            lo = rng.randint(0, n)
            hi = rng.randint(lo, n)
            body = f"""
fn {fn_name}(xs: [int], lo: int, hi: int) -> int:
    requires 0 <= lo <= hi <= len(xs)
    let sl = xs[lo:hi]
    var acc = 0
    for i in 0..len(sl):
        invariant -1001000 <= acc <= 1001000
        let v = sl[i]
        if -1000 <= v <= 1000 and -1000000 <= acc <= 1000000:
            acc += v
    return acc + len(sl)
"""
            res = sum(arr[lo:hi]) + (hi - lo)
            lines.append(body)
            fn_calls.append(f'    print("{k}:", {fn_name}({arr_lit}, {lo}, {hi}))')
            expected.append(f"{k}: {res}")
            continue
        elif kind == "while_scan":
            target = rng.choice(arr + [999])
            body = f"""
fn {fn_name}(xs: [int], target: int) -> int:
    ensures -1 <= result < len(xs)
    var i = 0
    while i < len(xs):
        invariant 0 <= i <= len(xs)
        if xs[i] == target:
            return i
        i += 1
    return -1
"""
            res = arr.index(target) if target in arr else -1
            lines.append(body)
            fn_calls.append(f'    print("{k}:", {fn_name}({arr_lit}, {target}))')
            expected.append(f"{k}: {res}")
            continue
        else: # nested_swap
            body = f"""
fn {fn_name}(mut xs: [int]) -> int:
    let n = len(xs)
    var l = 0
    var r = n - 1
    while l < r:
        invariant 0 <= l <= n
        invariant -1 <= r < n
        invariant len(xs) == n
        xs[l], xs[r] = xs[r], xs[l]
        l += 1
        r -= 1
    if n == 0:
        return 0
    return xs[0]
"""
            res = arr[-1]

        lines.append(body)
        fn_calls.append(f'    print("{k}:", {fn_name}({arr_lit}))')
        expected.append(f"{k}: {res}")

    src = "\n".join(lines) + "\nfn main():\n" + "\n".join(fn_calls) + "\n"
    return src, "\n".join(expected) + "\n"

# ---- Category C: 3,000 Parallel Constructs (`par for`, `par [...]`, `par sum/min/max/first`) ----
def gen_cat_c_batch(rng, batch_id, count=100):
    lines = []
    fn_calls = []
    for k in range(count):
        fn_name = f"fc_{batch_id}_{k}"
        n = rng.randint(1, 64)
        kind = rng.choice(["par_map", "par_sum_f", "par_for_stride", "par_first", "par_fork"])
        seed = rng.randint(1, 10000)
        if kind == "par_map":
            body = f"""
fn {fn_name}(n: int) -> int:
    requires 1 <= n <= 100
    let ys = par [(i * 7 + {seed}) % 97 for i in 0..n]
    var s = 0
    for i in 0..len(ys):
        invariant -1000000 <= s <= 1000000
        let v = ys[i]
        if -1000 <= v <= 1000 and -500000 <= s <= 500000:
            s += v
    return s
"""
        elif kind == "par_sum_f":
            body = f"""
fn {fn_name}(n: int) -> u64:
    requires 1 <= n <= 100
    let s = par sum(float(i + {seed}) * 0.125 for i in 0..n)
    return s.to_bits()
"""
        elif kind == "par_for_stride":
            body = f"""
fn {fn_name}(n: int) -> int:
    requires 1 <= n <= 100
    var out = [0] * (2 * n)
    par for i in 0..n:
        out[2 * i] = i + {seed}
        out[2 * i + 1] = (i * 3) ^ {seed}
    return out[0] ^ out[2 * n - 1]
"""
        elif kind == "par_first":
            modv = rng.randint(2, 13)
            body = f"""
fn {fn_name}(n: int) -> int:
    requires 1 <= n <= 100
    let hit = par first(Some(i) if (i + {seed}) % {modv} == 0 else None for i in 0..n)
    match hit:
        case Some(idx):
            return idx
        case None:
            return -1
"""
        else: # par_fork
            body = f"""
fn {fn_name}(n: int) -> int:
    requires 1 <= n <= 100
    let (a, b) = par(n * 3 + {seed}, (n + {seed}) % 31)
    return a ^ b
"""
        lines.append(body)
        fn_calls.append(f'    print("{k}:", {fn_name}({n}))')

    src = "\n".join(lines) + "\nfn main():\n" + "\n".join(fn_calls) + "\n"
    return src

# ---- Category D: 2,000 Nested Contracts, Struct Invariants, Option/Result ----
def gen_cat_d_batch(rng, batch_id, count=100):
    lines = ["""
struct BoundedVal:
    lo: int
    hi: int
    cur: int
    invariant -10000 <= self.lo <= self.cur <= self.hi <= 10000

    fn bump(ref self, delta: int) -> bool:
        requires -100 <= delta <= 100
        let nxt = self.cur + delta
        if self.lo <= nxt <= self.hi:
            self.cur = nxt
            return true
        return false

fn clamp_i(x: int, lo: int, hi: int) -> int:
    requires lo <= hi
    ensures lo <= result <= hi
    if x < lo:
        return lo
    if x > hi:
        return hi
    return x

fn safe_div(a: int, b: int) -> Option[int]:
    requires -100000 <= a <= 100000
    requires -100000 <= b <= 100000
    if b == 0:
        return None
    return Some(a / b)
"""]
    expected = []
    fn_calls = []
    for k in range(count):
        fn_name = f"fd_{batch_id}_{k}"
        lo = rng.randint(-500, 0)
        hi = rng.randint(lo, 500)
        cur = rng.randint(lo, hi)
        d1 = rng.randint(-100, 100)
        d2 = rng.randint(-100, 100)
        divb = rng.choice([0, 1, -1, 2, -3, 5])
        body = f"""
fn {fn_name}() -> int:
    var b = BoundedVal(lo={lo}, hi={hi}, cur={cur})
    let ok1 = b.bump({d1})
    let ok2 = b.bump({d2})
    let c = clamp_i(b.cur + (1 if ok1 else 0) + (2 if ok2 else 0), {lo}, {hi})
    match safe_div(c, {divb}):
        case Some(q):
            return q
        case None:
            return c
"""
        cval = cur
        ok1 = lo <= cval + d1 <= hi
        if ok1: cval += d1
        ok2 = lo <= cval + d2 <= hi
        if ok2: cval += d2
        cc = max(lo, min(hi, cval + (1 if ok1 else 0) + (2 if ok2 else 0)))
        res = (cc // divb) if divb != 0 else cc
        lines.append(body)
        fn_calls.append(f'    print("{k}:", {fn_name}())')
        expected.append(f"{k}: {res}")

    src = "\n".join(lines) + "\nfn main():\n" + "\n".join(fn_calls) + "\n"
    return src, "\n".join(expected) + "\n"

# ---- Category E: 500 Adversarial Mutated / Malformed Inputs for ICE Hunting ----
def run_ice_hunter(rng, td, count=500):
    templates = [
        'fn main():\n    let x = {e1}\n    print(x)\n',
        'struct S:\n    a: {t1}\n    invariant {e1}\nfn main():\n    let s = S(a={e2})\n',
        'fn f(x: {t1}) -> {t2}:\n    requires {e1}\n    ensures {e2}\n    return {e3}\nfn main():\n    print(f({e4}))\n',
        'fn main():\n    var xs = [{e1}, {e2}]\n    par for i in {e3}:\n        xs[{e4}] = {e1}\n',
        'enum E:\n    A(x: {t1})\n    B\nfn main():\n    match E.A({e1}):\n        case {p1}:\n            print({e2})\n',
    ]
    exprs = [
        "0", "-1", "9223372036854775807", "-9223372036854775808", "18446744073709551615",
        "1 / 0", "1 << 999", "1 << -1", "true + 1", "None", "Some(1)", "Ok(1)", "Err(2)",
        "[1, 2][99]", "\"abc\"[0:99]", "x + y", "a == b == c", "1..10", "range(0, 10, 0)",
        "ref x", "par sum(i for i in 0..10)", "world.rank()", "u128(0) - u128(1)",
        "i8(-128) / i8(-1)", "abs(-9223372036854775807 - 1)", "{}", "[]", "()",
        "(((", ")))", "@@@", "\"unterminated", "0x", "1e999999", "f\"{1+\"",
    ]
    types = ["int", "i8", "u64", "i128", "u128", "float", "f32", "bool", "str", "[int]", "{str: int}", "Option[int]", "()"]
    pats = ["E.A(x)", "E.B", "_", "E.A(1)", "E.A(x) | E.B", "1 | 2"]
    ices = []
    for i in range(count):
        t = rng.choice(templates)
        src = t.format(
            e1=rng.choice(exprs), e2=rng.choice(exprs), e3=rng.choice(exprs), e4=rng.choice(exprs),
            t1=rng.choice(types), t2=rng.choice(types), p1=rng.choice(pats)
        )
        # Random byte/line corruption 20% of the time
        if rng.random() < 0.2 and len(src) > 5:
            pos = rng.randint(0, len(src) - 1)
            src = src[:pos] + rng.choice(["", ":", "\t", "    ", "??", "->"]) + src[pos+1:]
        p = os.path.join(td, f"ice_{i}.br")
        with open(p, "w", encoding="utf-8") as f:
            f.write(src)
        r = subprocess.run([BRINE, "check", "--json", p], capture_output=True, text=True, encoding="utf-8", errors="replace")
        if r.returncode not in (0, 1) or "panic:" in r.stderr or "panic:" in r.stdout:
            ices.append((i, r.returncode, src, r.stdout[:300], r.stderr[:300]))
    return ices

def run_fuzzer():
    rng = random.Random(20261208)
    t0 = time.time()
    total_cases = 0
    proven_cases = 0
    failures = []

    with tempfile.TemporaryDirectory() as td:
        # Category A: 40 batches x 100 = 4,000 cases
        print("Running Category A (4,000 integer arithmetic + contract cases)...", flush=True)
        for b in range(40):
            src, exp = gen_cat_a_batch(rng, b, 100)
            p = os.path.join(td, f"cat_a_{b}.br")
            exe_dev = os.path.join(td, f"cat_a_{b}_dev.exe")
            with open(p, "w", encoding="utf-8") as f: f.write(src)
            chk = subprocess.run([BRINE, "check", "--proven", "--json", p], capture_output=True, text=True)
            total_cases += 100
            if chk.returncode != 0:
                failures.append((f"cat_a_{b}", "CHECK_PROVEN_FAIL", chk.stdout[:400] + chk.stderr[:400]))
                continue
            proven_cases += 100
            bld = subprocess.run([BRINE, "build", p, "-o", exe_dev], capture_output=True, text=True)
            if bld.returncode != 0:
                failures.append((f"cat_a_{b}", "BUILD_FAIL", bld.stderr[:400]))
                continue
            run = subprocess.run([exe_dev], capture_output=True, text=True)
            if run.returncode != 0 or run.stdout.replace("\r\n", "\n") != exp:
                failures.append((f"cat_a_{b}", f"MISMATCH_OR_PANIC rc={run.returncode}", run.stderr[:300] + " OUT: " + run.stdout[:200]))
            # Also verify release C backend on every 8th batch
            if b % 8 == 0:
                exe_rel = os.path.join(td, f"cat_a_{b}_rel.exe")
                subprocess.run([BRINE, "build", "--release", p, "-o", exe_rel], capture_output=True, text=True, check=True)
                run_r = subprocess.run([exe_rel], capture_output=True, text=True)
                if run_r.returncode != 0 or run_r.stdout.replace("\r\n", "\n") != exp:
                    failures.append((f"cat_a_{b}_rel", f"REL_MISMATCH rc={run_r.returncode}", run_r.stderr[:300]))

        # Category B: 30 batches x 100 = 3,000 cases
        print("Running Category B (3,000 array/slice/loop invariant cases)...", flush=True)
        for b in range(30):
            src, exp = gen_cat_b_batch(rng, b, 100)
            p = os.path.join(td, f"cat_b_{b}.br")
            exe_dev = os.path.join(td, f"cat_b_{b}_dev.exe")
            with open(p, "w", encoding="utf-8") as f: f.write(src)
            chk = subprocess.run([BRINE, "check", "--proven", "--json", p], capture_output=True, text=True)
            total_cases += 100
            if chk.returncode != 0:
                failures.append((f"cat_b_{b}", "CHECK_PROVEN_FAIL", chk.stdout[:400] + chk.stderr[:400]))
                continue
            proven_cases += 100
            bld = subprocess.run([BRINE, "build", p, "-o", exe_dev], capture_output=True, text=True)
            if bld.returncode != 0:
                failures.append((f"cat_b_{b}", "BUILD_FAIL", bld.stderr[:400]))
                continue
            run = subprocess.run([exe_dev], capture_output=True, text=True)
            if run.returncode != 0 or run.stdout.replace("\r\n", "\n") != exp:
                failures.append((f"cat_b_{b}", f"MISMATCH_OR_PANIC rc={run.returncode}", run.stderr[:300]))

        # Category C: 30 batches x 100 = 3,000 parallel cases (1T vs 32T vs release)
        print("Running Category C (3,000 parallel par for/map/sum/first cases: 1T vs 32T)...", flush=True)
        for b in range(30):
            src = gen_cat_c_batch(rng, b, 100)
            p = os.path.join(td, f"cat_c_{b}.br")
            exe_dev = os.path.join(td, f"cat_c_{b}_dev.exe")
            with open(p, "w", encoding="utf-8") as f: f.write(src)
            chk = subprocess.run([BRINE, "check", "--proven", "--json", p], capture_output=True, text=True)
            total_cases += 100
            if chk.returncode != 0:
                failures.append((f"cat_c_{b}", "CHECK_PROVEN_FAIL", chk.stdout[:400] + chk.stderr[:400]))
                continue
            proven_cases += 100
            bld = subprocess.run([BRINE, "build", p, "-o", exe_dev], capture_output=True, text=True)
            if bld.returncode != 0:
                failures.append((f"cat_c_{b}", "BUILD_FAIL", bld.stderr[:400]))
                continue
            env1 = dict(os.environ, BRINE_THREADS="1", BRINE_GPU="off", BRINE_LEAKCHECK="1")
            env32 = dict(os.environ, BRINE_THREADS="32", BRINE_GPU="off", BRINE_LEAKCHECK="1")
            r1 = subprocess.run([exe_dev], capture_output=True, text=True, env=env1)
            r32 = subprocess.run([exe_dev], capture_output=True, text=True, env=env32)
            if r1.returncode != 0 or r32.returncode != 0 or r1.stdout != r32.stdout:
                failures.append((f"cat_c_{b}", f"PAR_DIVERGENCE rc1={r1.returncode} rc32={r32.returncode}", r1.stderr[:200] + r32.stderr[:200]))
            if "0 live objects" not in r32.stderr:
                failures.append((f"cat_c_{b}", "MEMORY_LEAK", r32.stderr[:200]))

        # Category D: 20 batches x 100 = 2,000 nested contracts + invariants + Option
        print("Running Category D (2,000 nested contracts + invariants + Option cases)...", flush=True)
        for b in range(20):
            src, exp = gen_cat_d_batch(rng, b, 100)
            p = os.path.join(td, f"cat_d_{b}.br")
            exe_dev = os.path.join(td, f"cat_d_{b}_dev.exe")
            with open(p, "w", encoding="utf-8") as f: f.write(src)
            chk = subprocess.run([BRINE, "check", "--proven", "--json", p], capture_output=True, text=True)
            total_cases += 100
            if chk.returncode != 0:
                failures.append((f"cat_d_{b}", "CHECK_PROVEN_FAIL", chk.stdout[:400] + chk.stderr[:400]))
                continue
            proven_cases += 100
            bld = subprocess.run([BRINE, "build", p, "-o", exe_dev], capture_output=True, text=True)
            if bld.returncode != 0:
                failures.append((f"cat_d_{b}", "BUILD_FAIL", bld.stderr[:400]))
                continue
            run = subprocess.run([exe_dev], capture_output=True, text=True)
            if run.returncode != 0 or run.stdout.replace("\r\n", "\n") != exp:
                failures.append((f"cat_d_{b}", f"MISMATCH_OR_PANIC rc={run.returncode}", run.stderr[:300]))

        # Category E: 500 mutated / malformed inputs for compiler ICEs
        print("Running Category E (500 mutated/malformed programs for ICE hunting)...", flush=True)
        ices = run_ice_hunter(rng, td, 500)

    elapsed = time.time() - t0
    print(f"\n=== FUZZER COMPLETE in {elapsed:.1f}s ===")
    print(f"Total differential cases generated: {total_cases}")
    print(f"Total cases passing `brine check --proven`: {proven_cases}")
    print(f"Differential/soundness failures: {len(failures)}")
    for f in failures[:20]:
        print("  FAIL:", f[0], f[1], f[2][:250])
    print(f"Compiler ICEs (500 mutated inputs): {len(ices)}")
    for ice in ices[:10]:
        print("  ICE:", ice[0], "rc=", ice[1], "err=", ice[4][:200])
        print("  SRC:", repr(ice[2]))

if __name__ == "__main__":
    run_fuzzer()
