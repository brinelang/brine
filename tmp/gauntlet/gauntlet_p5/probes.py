import subprocess, tempfile, os, json, sys

BRINE = r"C:\Users\konar\code\brine\brine.exe"
PROBES = {
    "01_neg_int_min_i64": """
fn f(x: int) -> int:
    return -x
fn main():
    let m: int = -9223372036854775807 - 1
    print(f(m))
""",
    "02_abs_int_min_i8": """
fn f(x: i8) -> i8:
    return abs(x)
fn main():
    let m: i8 = -128
    print(f(m))
""",
    "03_div_int_min_neg1_i8": """
fn f(x: i8, y: i8) -> i8:
    requires y != 0
    return x / y
fn main():
    let m: i8 = -128
    print(f(m, i8(-1)))
""",
    "04_mod_int_min_neg1_i64": """
fn f(x: int, y: int) -> int:
    requires y != 0
    return x % y
fn main():
    let m: int = -9223372036854775807 - 1
    print(f(m, -1))
""",
    "05_floor_div_neg_const": """
fn main():
    let a = -7
    let q = a / 2
    let r = a % 2
    prove q == -4
    prove r == 1
    print(q, r)
""",
    "06_floor_div_neg_divisor": """
fn f(a: int) -> int:
    requires a == 7
    let q = a / -2
    prove q == -4
    return q
fn main():
    print(f(7))
""",
    "07_floor_div_symbolic_neg": """
fn f(a: int) -> int:
    requires -10 <= a <= -1
    let q = a / 2
    prove q <= -1
    return q
fn main():
    print(f(-1), f(-7))
""",
    "08_bitand_signed_neg": """
fn f(x: int, y: int) -> int:
    requires x == -1 and y == 5
    let z = x & y
    prove z <= x
    return z
fn main():
    print(f(-1, 5))
""",
    "09_bitand_signed_bounds": """
fn f(x: int, y: int) -> int:
    requires x < 0 and y >= 0
    let z = x & y
    prove z <= x
    return z
fn main():
    print(f(-1, 5))
""",
    "10_shr_neg_bounds": """
fn f(x: int) -> int:
    requires x < 0
    let z = x >> 1
    prove z <= x
    return z
fn main():
    print(f(-5))
""",
    "11_ref_alias_in_loop": """
fn main():
    var x = 10
    let r = ref x
    for i in 0..3:
        r = -100
    prove x == 10
    print(x)
""",
    "12_ref_alias_direct": """
fn main():
    var x = 10
    let r = ref x
    r = -100
    prove x == 10
    print(x)
""",
    "13_ref_alias_array_pop": """
fn main():
    var xs = [1, 2, 3]
    let r = ref xs
    let _ = r.pop()
    let _ = r.pop()
    let _ = r.pop()
    print(xs[2])
""",
    "14_utf8_string_slice_proven": """
fn main():
    let s = "aé"
    print(s[0:2])
""",
    "15_utf8_string_slice_var": """
fn cut(s: str) -> str:
    requires len(s) >= 2
    return s[0:2]
fn main():
    print(cut("aé"))
""",
    "16_struct_inv_ref_field": """
struct Pos:
    x: int
    invariant self.x > 0
    fn break_it(ref self):
        let r = ref self.x
        r = -5
fn main():
    var p = Pos(x=5)
    p.break_it()
    prove p.x > 0
    print(p.x)
""",
    "17_struct_inv_nested_loop_ref": """
struct Boxed:
    xs: [int]
    invariant len(self.xs) >= 1
    fn drain(ref self):
        let r = ref self.xs
        let _ = r.pop()
fn main():
    var b = Boxed(xs=[42])
    b.drain()
    print(b.xs[0])
""",
    "18_shl_overflow_signed_i64": """
fn main():
    let x: int = 1
    let y = x << 63
    prove y > 0
    print(y)
""",
    "19_shl_neg_amount": """
fn f(n: int) -> int:
    let x = 1
    return x << n
fn main():
    print(f(-1))
""",
    "20_float_to_int_nan": """
fn f(x: float) -> int:
    return int(x)
fn main():
    let z = 0.0 / 0.0
    print(f(z))
""",
    "21_float_to_int_huge": """
fn f(x: float) -> int:
    return int(x)
fn main():
    print(f(1e30))
""",
    "22_range_zero_step": """
fn f(s: int) -> int:
    var t = 0
    for i in range(0, 10, s):
        t += 1
    return t
fn main():
    print(f(0))
""",
    "23_zst_unit_array_len": """
fn f(xs: [()]) -> int:
    let a = len(xs)
    let b = a + a
    return b
fn main():
    let xs = [()] * 10
    print(f(xs))
""",
    "24_par_sum_overflow_proven": """
fn f(xs: [int]) -> int:
    return par sum(x for x in xs)
fn main():
    let big = 9223372036854775807
    print(f([big, big]))
""",
    "25_par_min_empty_proven": """
fn f(xs: [int]) -> int:
    return par min(x for x in xs)
fn main():
    let empty: [int] = []
    print(f(empty))
""",
    "26_seq_min_empty_proven": """
fn f(xs: [int]) -> int:
    return min(x for x in xs)
fn main():
    let empty: [int] = []
    print(f(empty))
""",
    "27_str_index_oob_proven": """
fn f(s: str, i: int) -> str:
    requires 0 <= i < len(s)
    return s[i]
fn main():
    print(f("aé", 1))
""",
    "28_chr_invalid_codepoint": """
fn f(n: int) -> str:
    return chr(n)
fn main():
    print(f(0x110000))
""",
    "29_ord_multichar_str": """
fn f(s: str) -> int:
    return ord(s)
fn main():
    print(f("ab"))
""",
    "30_i8_mul_neg_const": """
fn f(x: i8) -> i8:
    let y = x * i8(-1)
    return y
fn main():
    print(f(i8(-128)))
""",
    "31_u8_sub_underflow": """
fn f(x: u8, y: u8) -> u8:
    return x - y
fn main():
    print(f(u8(0), u8(1)))
""",
    "32_par_for_oob_proven": """
fn f(ref out: [int], n: int):
    requires n >= 0
    par for i in 0..n:
        out[i] = i
fn main():
    var a = [0, 0]
    f(ref a, 5)
    print(a)
""",
    "33_compound_div_zero": """
fn f(mut x: int, y: int) -> int:
    x /= y
    return x
fn main():
    print(f(10, 0))
""",
    "34_compound_mod_zero": """
fn f(mut x: int, y: int) -> int:
    x %= y
    return x
fn main():
    print(f(10, 0))
""",
    "35_compound_shl_oob": """
fn f(mut x: int, n: int) -> int:
    x <<= n
    return x
fn main():
    print(f(1, 64))
""",
    "36_slice_reversed_bounds": """
fn f(xs: [int], a: int, b: int) -> [int]:
    requires 0 <= a <= len(xs) and 0 <= b <= len(xs)
    return xs[a:b]
fn main():
    print(f([1, 2, 3], 2, 1))
""",
    "37_map_index_missing_proven": """
fn f(m: {str: int}, k: str) -> int:
    return m[k]
fn main():
    let m = {"a": 1}
    print(f(m, "b"))
""",
    "38_array_repeat_neg_proven": """
fn f(n: int) -> [int]:
    return [0] * n
fn main():
    print(f(-5))
""",
    "39_pop_index_oob_proven": """
fn f(mut xs: [int], i: int) -> int:
    return xs.pop(i)
fn main():
    print(f([1, 2], 5))
""",
    "40_insert_index_oob_proven": """
fn f(mut xs: [int], i: int) -> [int]:
    xs.insert(i, 99)
    return xs
fn main():
    print(f([1, 2], 5))
""",
    "41_index_from_oob_proven": """
fn f(xs: [int], from_i: int) -> Option[int]:
    return xs.index(1, from_i)
fn main():
    print(f([1, 2], 5))
""",
    "42_str_find_from_oob_proven": """
fn f(s: str, from_i: int) -> Option[int]:
    return s.find("a", from_i)
fn main():
    print(f("abc", 99))
""",
    "43_str_repeat_neg_proven": """
fn f(s: str, n: int) -> str:
    return s * n
fn main():
    print(f("a", -3))
""",
    "44_int_parse_str_proven": """
fn f(s: str) -> int:
    return int(s)
fn main():
    print(f("not_a_num"))
""",
    "45_float_parse_str_proven": """
fn f(s: str) -> float:
    return float(s)
fn main():
    print(f("not_a_float"))
""",
    "46_unwrap_none_proven": """
fn f(x: Option[int]) -> int:
    return x.unwrap()
fn main():
    let n: Option[int] = None
    print(f(n))
""",
    "47_mod_neg_div_exact": """
fn f(a: int) -> int:
    requires a == -7
    let r = a % -2
    prove r == -1
    return r
fn main():
    print(f(-7))
""",
    "48_div_neg_neg_exact": """
fn f(a: int) -> int:
    requires a == -7
    let q = a / -2
    prove q == 3
    return q
fn main():
    print(f(-7))
""",
    "49_match_guard_mutation": """
fn bump(ref x: int) -> bool:
    x = -1
    return true
fn main():
    var x = 5
    match 1:
        case 1 if bump(ref x):
            prove x == 5
        case _:
            pass
    print(x)
""",
    "50_for_step_neg_bounds": """
fn main():
    let xs = [10, 20, 30]
    var s = 0
    for i in range(2, -1, -1):
        s += xs[i]
    print(s)
""",
    "51_str_split_empty_proven": """
fn f(s: str, sep: str) -> [str]:
    return s.split(sep)
fn main():
    print(len(f("abc", "")))
""",
    "52_str_replace_empty_proven": """
fn f(s: str, pat: str) -> str:
    return s.replace(pat, "x")
fn main():
    print(f("abc", ""))
""",
    "53_str_count_empty_proven": """
fn f(s: str, pat: str) -> int:
    return s.count(pat)
fn main():
    print(f("abc", ""))
""",
    "54_par_range_len_overflow": """
fn main():
    let lo = -9223372036854775807
    let hi = 9223372036854775807
    var c = 0
    let xs = par [i for i in lo..hi]
    print(len(xs))
""",
    "55_utf8_bounds_after_reassign": """
fn f(mut s: str, t: str) -> str:
    requires len(t) >= 3
    if s.starts_with("abc"):
        s = t
        return s[3:]
    return s
fn main():
    print(f("abc", "éé"))
""",
    "56_u128_from_neg_int": """
fn f(x: int) -> u128:
    return u128(x)
fn main():
    print(f(-1))
""",
    "57_world_broadcast_oob": """
fn main():
    let x = world.broadcast(99, 42)
    print(x)
""",
    "58_world_exchange_bad_len": """
fn main():
    let xs = world.exchange([1, 2, 3])
    print(len(xs))
""",
    "59_self_inv_broken_in_loop": """
struct S:
    x: int
    invariant 0 <= self.x
    fn bad(ref self):
        var i = 0
        while i < 2:
            self.x = -1
            i += 1
        prove self.x >= 0
fn main():
    var s = S(x=1)
    s.bad()
""",
    "60_div_var_overflow_product": """
fn f(a: int, b: int) -> int:
    requires 0 <= a <= 1000000000000000
    requires 1 <= b <= 1000000000000000
    return (a * b) / b
fn main():
    print(f(1000000000000000, 1000000000000000))
""",
}

soundness_bugs = []
with tempfile.TemporaryDirectory() as td:
    for name, src in sorted(PROBES.items()):
        p = os.path.join(td, f"{name}.br")
        with open(p, "w", encoding="utf-8") as f:
            f.write(src.lstrip())
        chk = subprocess.run([BRINE, "check", "--proven", "--json", p], capture_output=True, text=True)
        if chk.returncode == 0:
            # Passed --proven! Now compile AND run (both dev and release)!
            exe = os.path.join(td, f"{name}.exe")
            bld = subprocess.run([BRINE, "build", p, "-o", exe], capture_output=True, text=True)
            if bld.returncode != 0:
                print(f"[BUILD_FAIL_AFTER_PROVEN] {name}: {bld.stderr[:200]}")
                soundness_bugs.append((name, "BUILD_FAIL_AFTER_PROVEN", bld.stderr))
                continue
            run = subprocess.run([exe], capture_output=True, text=True, encoding="utf-8", errors="replace")
            if run.returncode != 0:
                print(f"[SOUNDNESS BUG!! PROVEN BUT PANICKED/CRASHED!!] {name}: rc={run.returncode} stderr={run.stderr.strip()} stdout={run.stdout.strip()}")
                soundness_bugs.append((name, f"PROVEN_PANIC rc={run.returncode}", run.stderr.strip()))
            else:
                print(f"[PROVEN+OK] {name}: stdout={run.stdout.strip()}")
        else:
            # Check for compiler ICE (non-JSON / panic / exit != 1)
            if "panic:" in chk.stderr or "panic:" in chk.stdout or chk.returncode not in (0, 1):
                print(f"[COMPILER ICE!!] {name}: rc={chk.returncode} {chk.stderr[:200]}")
                soundness_bugs.append((name, "COMPILER_ICE", chk.stderr))
            else:
                # Extract error codes
                codes = []
                for line in (chk.stdout + "\n" + chk.stderr).splitlines():
                    line = line.strip()
                    if line.startswith("{"):
                        try:
                            j = json.loads(line)
                            if "code" in j:
                                codes.append(j["code"])
                        except Exception:
                            pass
                print(f"[REJECTED] {name}: {codes}")

print(f"\nTOTAL SOUNDNESS BUGS / ICEs FOUND IN {len(PROBES)} PROBES: {len(soundness_bugs)}")
for b in soundness_bugs:
    print("  *", b[0], b[1], b[2][:200])
