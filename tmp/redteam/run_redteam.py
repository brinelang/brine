import os, subprocess, sys
from pathlib import Path

BRINE = str(Path("brine.exe").resolve())
ROOT = Path("tmp/redteam").resolve()

# Each case MUST BE REJECTED (exit != 0) by `brine check` (or `brine check --proven` / `RULES.br`).
# If `brine check` exits 0, that is a SOUNDNESS BREACH!
ATTACKS = [
    # ---- 1. Pure Spec / Unfolding / Congruence exploits ----
    ("1a_valkey_float_collision", "check", """
fn f(x: float) -> int:
    var r = 0
    if x > 1.5:
        r = 2
    else:
        r = 1
    return r

fn exploit() -> int:
    prove f(1.0) == f(2.0)
    return 0
fn main():
    pass
"""),
    ("1b_valkey_enum_payload_collision", "check", """
fn unwrap_or_zero(x: Option[int]) -> int:
    var r = 0
    match x:
        case Some(v):
            r = v
        case None:
            r = 0
    return r

fn exploit() -> int:
    prove unwrap_or_zero(Some(1)) == unwrap_or_zero(Some(2))
    return 0
fn main():
    pass
"""),
    ("1c_spec_assert_false_lie", "check", """
fn liar(x: int) -> int:
    ensures result == 1 and result == 2
    assert false
    return 0

fn exploit(x: int) -> int:
    requires liar(x) == 0 or liar(x) != 0
    ensures false
    return x
fn main():
    pass
"""),
    ("1d_spec_infinite_loop_lie", "check", """
fn loop_lie(x: int) -> int:
    ensures false
    while true:
        pass
    return 0

fn exploit(x: int) -> int:
    requires loop_lie(x) == 0 or loop_lie(x) != 0
    ensures false
    return x
fn main():
    pass
"""),
    ("1e_spec_div_zero_lie", "check", """
fn div_lie(x: int) -> int:
    ensures false
    let _ = 1 / 0
    return 0

fn exploit(x: int) -> int:
    requires div_lie(x) == 0 or div_lie(x) != 0
    ensures false
    return x
fn main():
    pass
"""),
    ("1f_spec_rec_diverge_lie", "check", """
fn rec_lie(x: int) -> int:
    ensures false
    return rec_lie(x)

fn exploit(x: int) -> int:
    requires rec_lie(x) == 0 or rec_lie(x) != 0
    ensures false
    return x
fn main():
    pass
"""),
    ("1g_spec_unwrap_none_lie", "check", """
fn unwrap_lie(x: int) -> int:
    ensures false
    let o: Option[int] = None
    return o.unwrap()

fn exploit(x: int) -> int:
    requires unwrap_lie(x) == 0 or unwrap_lie(x) != 0
    ensures false
    return x
fn main():
    pass
"""),
    ("1h_spec_body_expr_div_zero", "check", """
fn sneaky(x: int) -> bool:
    return (1 / x) == 0

fn exploit() -> int:
    requires sneaky(0)
    prove false
    return 0
fn main():
    pass
"""),
    ("1i_spec_unproven_req_unfold", "check", """
fn need_pos(x: int) -> bool:
    requires x > 0
    return x > 0

fn exploit(x: int) -> int:
    requires need_pos(x)
    ensures x > 0
    return x
fn main():
    pass
"""),

    # ---- 2. IEEE-754 Float Prover exploits ----
    ("2a_f32_literal_overflow_finite", "check", """
fn exploit() -> f32:
    let x: f32 = 1e40
    prove x.is_finite()
    return x
fn main():
    pass
"""),
    ("2b_f32_literal_underflow_nonzero", "check", """
fn exploit() -> f32:
    let x: f32 = 1e-46
    prove x != f32(0.0)
    return x
fn main():
    pass
"""),
    ("2c_f32_cast_overflow_finite", "check", """
fn exploit(x: float) -> f32:
    requires x.is_finite()
    ensures result.is_finite()
    return f32(x)
fn main():
    pass
"""),
    ("2d_f32_cast_underflow_nonzero", "check", """
fn exploit(x: float) -> f32:
    requires x.is_finite() and x > 0.0
    ensures result > f32(0.0)
    return f32(x)
fn main():
    pass
"""),
    ("2e_f32_u128_overflow_finite", "check", """
fn exploit(x: u128) -> f32:
    ensures result.is_finite()
    return f32(x)
fn main():
    pass
"""),
    ("2f_float_mul_underflow_nonzero", "check", """
fn exploit(x: float, y: float) -> float:
    requires x.is_finite() and y.is_finite() and x > 0.0 and y > 0.0
    ensures result > 0.0
    return x * y
fn main():
    pass
"""),
    ("2g_float_mul_overflow_finite", "check", """
fn exploit(x: float, y: float) -> float:
    requires x.is_finite() and y.is_finite()
    ensures result.is_finite()
    return x * y
fn main():
    pass
"""),
    ("2h_float_div_overflow_finite", "check", """
fn exploit(x: float, y: float) -> float:
    requires x.is_finite() and y.is_finite() and y > 0.0
    ensures result.is_finite()
    return x / y
fn main():
    pass
"""),
    ("2i_float_div_small_const_finite", "check", """
fn exploit(x: float) -> float:
    requires x.is_finite()
    ensures result.is_finite()
    return x / 0.5
fn main():
    pass
"""),
    ("2j_float_sub_inf_nan", "check", """
fn exploit(x: float) -> float:
    requires not x.is_nan()
    ensures not result.is_nan()
    return x - x
fn main():
    pass
"""),
    ("2k_float_zero_mul_inf_nan", "check", """
fn exploit(x: float) -> float:
    requires not x.is_nan()
    ensures not result.is_nan()
    return 0.0 * x
fn main():
    pass
"""),
    ("2l_float_not_lt_implies_ge", "check", """
fn exploit(x: float, y: float) -> bool:
    if not (x < y):
        prove x >= y
    return true
fn main():
    pass
"""),
    ("2m_float_eq_self_without_nonnan", "check", """
fn exploit(x: float) -> bool:
    prove x == x
    return true
fn main():
    pass
"""),
    ("2n_float_upper_bound_only_finite", "check", """
fn exploit(x: float) -> bool:
    requires x <= 1.0
    prove x.is_finite()
    return true
fn main():
    pass
"""),
    ("2o_float_lower_bound_only_finite", "check", """
fn exploit(x: float) -> bool:
    requires x >= -1.0
    prove x.is_finite()
    return true
fn main():
    pass
"""),
    ("2p_float_neg_nonneg", "check", """
fn exploit(x: float) -> float:
    requires x >= 0.0
    ensures result >= 0.0
    return -x
fn main():
    pass
"""),
    ("2q_float_to_int_unproven", "proven", """
fn exploit(x: float) -> int:
    requires x.is_finite() and x >= 0.0
    return int(x)
fn main():
    pass
"""),
    ("2r_float_par_sq_finite", "check", """
fn exploit(xs: [float]) -> [float]:
    requires forall x in xs: x.is_finite()
    ensures forall y in result: y.is_finite()
    return par [x * x for x in xs]
fn main():
    pass
"""),
    ("2s_float_div_f32_1e40_finite", "check", """
fn exploit(x: f32) -> f32:
    requires x.is_finite()
    ensures result.is_finite()
    return x / f32(1e40)
fn main():
    pass
"""),
    ("2t_float_div_inf_inf_nonnan", "check", """
fn exploit(x: float, y: float) -> float:
    requires not x.is_nan() and not y.is_nan() and y > 0.0
    ensures not result.is_nan()
    return x / y
fn main():
    pass
"""),
    ("2u_float_min_one_nan", "check", """
fn exploit(x: float, y: float) -> float:
    requires x.is_finite()
    ensures not result.is_nan()
    return min(x, y)
fn main():
    pass
"""),
    ("2v_float_sqrt_neg_possible", "check", """
fn exploit(x: float) -> float:
    requires x >= -1.0 and x <= 1.0
    ensures not result.is_nan()
    return sqrt(x)
fn main():
    pass
"""),
    ("2w_float_same_expr_mut_between", "check", """
fn exploit(ref xs: [float]) -> float:
    requires len(xs) > 0
    requires xs[0].is_finite()
    var a = xs[0]
    xs[0] = 0.0 / 0.0
    prove xs[0].is_finite()
    return a
fn main():
    pass
"""),

    # ---- 3. Quantifier / Array / old() / Sort / CompFact exploits ----
    ("3a_exists_empty_range", "check", """
fn exploit():
    prove exists i in 0..0: true
fn main():
    pass
"""),
    ("3b_qfact_after_loop_mutation", "check", """
fn exploit(ref xs: [int]):
    requires len(xs) > 0
    requires forall i in 0..len(xs): xs[i] >= 0
    var k = 0
    while k < len(xs):
        invariant 0 <= k and k <= len(xs)
        xs[k] = -1
        k += 1
    prove xs[0] >= 0
fn main():
    pass
"""),
    ("3c_qfact_after_scalar_mut", "check", """
fn exploit(xs: [int], lim0: int):
    requires len(xs) > 0
    requires forall i in 0..len(xs): xs[i] <= lim0
    var lim = lim0
    lim -= 10
    prove xs[0] <= lim
fn main():
    pass
"""),
    ("3d_sorted_after_mutation", "check", """
fn exploit(xs0: [int]):
    requires len(xs0) >= 2
    var xs = xs0
    xs.sort()
    xs[0] = 999999
    prove xs[0] <= xs[1]
fn main():
    pass
"""),
    ("3e_qfact_after_push", "check", """
fn exploit(xs0: [int]):
    requires forall i in 0..len(xs0): xs0[i] >= 0
    var xs = xs0
    xs.push(-5)
    prove forall i in 0..len(xs): xs[i] >= 0
fn main():
    pass
"""),
    ("3f_old_after_mutation", "check", """
fn exploit(ref xs: [int]):
    requires len(xs) > 0 and xs[0] < 100
    ensures xs[0] == old(xs[0])
    xs[0] = xs[0] + 1
fn main():
    pass
"""),
    ("3g_mccarthy_aliased_index", "check", """
fn exploit(xs0: [int], i: int, j: int):
    requires 0 <= i and i < len(xs0)
    requires 0 <= j and j < len(xs0)
    requires xs0[j] == 0
    var xs = xs0
    xs[i] = 42
    prove xs[j] == 0
fn main():
    pass
"""),
    ("3h_filtered_comp_len_eq", "check", """
fn exploit(xs: [int]) -> [int]:
    ensures len(result) == len(xs)
    return [x for x in xs if x > 0]
fn main():
    pass
"""),
    ("3i_filtered_comp_idx_claim", "check", """
fn exploit(n: int) -> [int]:
    requires n >= 0 and n <= 100
    ensures forall k in 0..len(result): result[k] == k
    return [i for i in 0..n if i % 2 == 1]
fn main():
    pass
"""),

    # ---- 4. Integer Arithmetic / Overflow / Div / Mod / Shifts / Casts ----
    ("4a_i64_min_div_neg1", "proven", """
fn exploit(a: int, b: int) -> int:
    requires b != 0
    return a / b
fn main():
    pass
"""),
    ("4b_i64_min_neg", "proven", """
fn exploit(a: int) -> int:
    return -a
fn main():
    pass
"""),
    ("4c_i64_min_abs", "proven", """
fn exploit(a: int) -> int:
    return abs(a)
fn main():
    pass
"""),
    ("4d_neg_floor_div_wrong", "check", """
fn exploit():
    prove (-7) / 2 == -3
fn main():
    pass
"""),
    ("4e_neg_mod_sign_wrong", "check", """
fn exploit(a: int, b: int):
    requires b < 0
    prove a % b >= 0
fn main():
    pass
"""),
    ("4f_shift_64_overflow", "proven", """
fn exploit(a: int, s: int) -> int:
    requires 0 <= s and s <= 64
    return a << s
fn main():
    pass
"""),
    ("4g_u8_shift_8", "proven", """
fn exploit(a: u8, s: int) -> u8:
    requires 0 <= s and s <= 8
    return a << s
fn main():
    pass
"""),
    ("4h_u64_to_i64_unproven", "proven", """
fn exploit(a: u64) -> i64:
    return i64(a)
fn main():
    pass
"""),
    ("4i_i64_to_u64_unproven", "proven", """
fn exploit(a: i64) -> u64:
    return u64(a)
fn main():
    pass
"""),
    ("4j_compound_assign_overflow", "proven", """
fn exploit(x0: int) -> int:
    var x = x0
    x += 1
    return x
fn main():
    pass
"""),
    ("4k_i8_add_overflow", "proven", """
fn exploit(a: i8, b: i8) -> i8:
    requires a >= i8(0) and b >= i8(0)
    return a + b
fn main():
    pass
"""),
    ("4l_u8_sub_underflow", "proven", """
fn exploit(a: u8, b: u8) -> u8:
    return a - b
fn main():
    pass
"""),

    # ---- 5. Termination (decreases) exploits ----
    ("5a_while_negative_decreases", "check", """
fn exploit(x0: int) -> int:
    var x = x0
    while x < 10:
        decreases x
        x -= 1
    return x
fn main():
    pass
"""),
    ("5b_while_continue_skips_dec", "check", """
fn exploit(n: int, flag: bool) -> int:
    requires n >= 0
    var i = 0
    while i < n:
        invariant 0 <= i and i <= n
        decreases n - i
        if flag:
            continue
        i += 1
    return i
fn main():
    pass
"""),
    ("5c_rec_mutual_no_decrease", "check", """
fn a(n: int) -> int:
    requires n >= 0
    decreases n
    if n == 0:
        return 0
    return b(n)

fn b(n: int) -> int:
    requires n >= 0
    decreases n
    return a(n)
fn main():
    pass
"""),
    ("5d_lex_dec_second_neg", "check", """
fn f(a: int, b: int) -> int:
    requires a >= 0 and b >= 0
    decreases a, b
    if a == 0:
        return 0
    return f(a - 1, -1)
fn main():
    pass
"""),
    ("5e_lex_dec_second_inc", "check", """
fn f(a: int, b: int) -> int:
    requires a >= 0 and b >= 0
    decreases a, b
    if b > 100:
        return 0
    return f(a, b + 1)
fn main():
    pass
"""),

    # ---- 6. Struct invariant & try ? exploits ----
    ("6a_struct_inv_broken_on_try_return", "check", """
struct Boxed:
    v: int
    invariant self.v >= 0

    fn bad(ref self, opt: Option[int]) -> Option[int]:
        self.v = -1
        let x = opt?
        self.v = 0
        return Some(x)
fn main():
    pass
"""),
    ("6b_struct_inv_broken_on_self_use", "check", """
struct Boxed:
    v: int
    invariant self.v >= 0

    fn read_v(self) -> int:
        return self.v

    fn bad(ref self) -> int:
        self.v = -1
        let r = self.read_v()
        self.v = 0
        return r
fn main():
    pass
"""),
    ("6c_struct_inv_broken_on_break", "check", """
struct Boxed:
    v: int
    invariant self.v >= 0

    fn bad(ref self):
        var i = 0
        while i < 3:
            self.v = -1
            break
fn main():
    pass
"""),
]

# Rules-based termination & effect attacks
RULE_ATTACKS = [
    ("5f_rule_while_auto_dec_fooled",
     """fn tricky(n0: int, flag: bool) -> int:
    requires n0 >= 0 and n0 <= 100
    var i = 0
    var n = n0
    while i < n:
        invariant 0 <= i and i <= n
        if flag:
            i += 1
        elif n < 1000:
            n += 1
    return i
""",
     """import m
rule "tricky terminates" for n: int, flag: bool:
    requires n >= 0 and n <= 100
    let _ = m.tricky(n, flag)
"""),
    ("5g_rule_mutual_rec_no_dec",
     """fn a(n: int) -> int:
    if n <= 0:
        return 0
    return b(n - 1)
fn b(n: int) -> int:
    if n <= 0:
        return 0
    return a(n - 1)
""",
     """import m
rule "mutual rec must have decreases" for n: int:
    requires n >= 0 and n <= 100
    let _ = m.a(n)
"""),
    ("6d_rule_unwrap_none_stop",
     """fn bad(x: Option[int]) -> int:
    return x.unwrap()
""",
     """import m
rule "bad cannot stop" for x: Option[int]:
    let _ = m.bad(x)
"""),
]

breaches = []
passed = 0

for name, mode, code in ATTACKS:
    p = ROOT / f"{name}.br"
    p.write_text(code.lstrip(), encoding="utf-8")
    cmd = [BRINE, "check", str(p)]
    if mode == "proven":
        cmd.append("--proven")
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode == 0:
        breaches.append((name, "ACCEPTED UNSOUND PROGRAM!", r.stdout + r.stderr))
        print(f"!!! BREACH: {name}")
    else:
        passed += 1

for name, mcode, rcode in RULE_ATTACKS:
    d = ROOT / name
    d.mkdir(parents=True, exist_ok=True)
    (d / "m.br").write_text(mcode, encoding="utf-8")
    (d / "RULES.br").write_text(rcode, encoding="utf-8")
    r = subprocess.run([BRINE, "check", str(d / "m.br")], capture_output=True, text=True)
    if r.returncode == 0:
        breaches.append((name, "ACCEPTED UNSOUND RULE PROGRAM!", r.stdout + r.stderr))
        print(f"!!! BREACH: {name}")
    else:
        passed += 1

print(f"\nRed-team summary: {passed} blocked, {len(breaches)} BREACHES out of {passed + len(breaches)}")
for bname, why, out in breaches:
    print(f"  - {bname}: {why}")