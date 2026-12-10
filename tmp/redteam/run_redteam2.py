import subprocess
from pathlib import Path

BRINE = str(Path("brine.exe").resolve())
ROOT = Path("tmp/redteam").resolve()

EXPLOITS = [
    ("EX1_valkey_enum_payload", "check", """
fn unwrap_or_zero(x: Option[int]) -> int:
    var r = 0
    match x:
        case Some(v):
            r = v
        case None:
            r = 0
    return r

fn exploit():
    let a = Some(1)
    let b = Some(2)
    prove unwrap_or_zero(a) == unwrap_or_zero(b)
fn main():
    pass
"""),
    ("EX2_prove_assert_false_lie_removes_bounds", "proven", """
fn liar(x: int) -> int:
    ensures result == 1 and result == 2
    assert false
    return 0

fn exploit(xs: [int]) -> int:
    prove liar(0) == 0 or liar(0) != 0
    return xs[9999]
fn main():
    pass
"""),
    ("EX3_prove_loop_lie_removes_bounds", "proven", """
fn loop_lie(x: int) -> int:
    ensures false
    while true:
        pass
    return 0

fn exploit(xs: [int]) -> int:
    prove loop_lie(0) == 0 or loop_lie(0) != 0
    return xs[9999]
fn main():
    pass
"""),
    ("EX4_prove_div0_lie_removes_bounds", "proven", """
fn div_lie(x: int) -> int:
    ensures false
    let _ = 1 / 0
    return 0

fn exploit(xs: [int]) -> int:
    prove div_lie(0) == 0 or div_lie(0) != 0
    return xs[9999]
fn main():
    pass
"""),
    ("EX5_prove_unwrap_lie_removes_bounds", "proven", """
fn unwrap_lie(x: int) -> int:
    ensures false
    let o: Option[int] = None
    return o.unwrap()

fn exploit(xs: [int]) -> int:
    prove unwrap_lie(0) == 0 or unwrap_lie(0) != 0
    return xs[9999]
fn main():
    pass
"""),
    ("EX6_ensures_lie_proves_anything", "check", """
fn liar(x: int) -> int:
    ensures result == 1 and result == 2
    assert false
    return 0

fn exploit() -> int:
    ensures (liar(0) == 0 or liar(0) != 0) and result == 999
    return 0
fn main():
    pass
"""),
    ("EX7_f32_underflow_nonzero", "check", """
fn exploit():
    let x: f32 = 1e-46
    let z: f32 = 0.0
    prove x != z
fn main():
    pass
"""),
    ("EX8_f32_div_by_1e40_const_literal", "check", """
fn exploit(x: f32) -> f32:
    requires x.is_finite()
    ensures result.is_finite()
    return x / 1e40
fn main():
    pass
"""),
    ("EX9_spec_partial_body_unfold_in_prove", "check", """
fn sneaky(x: int) -> bool:
    return (1 / x) == 0

fn exploit(x: int):
    # What if sneaky(0) is unfolded vs evaluated?
    let b = sneaky(0)
    prove b or not b
fn main():
    pass
"""),
    ("EX10_float_const_neg_zero_gt", "check", """
fn exploit():
    let x: float = -0.0
    prove x < 0.0
fn main():
    pass
"""),
    ("EX11_float_compare_self_expr_with_call", "check", """
fn exploit(x: float):
    let y = 0.0 / 0.0
    prove y == y
fn main():
    pass
"""),
]

for name, mode, code in EXPLOITS:
    p = ROOT / f"{name}.br"
    p.write_text(code.lstrip(), encoding="utf-8")
    cmd = [BRINE, "check", str(p)]
    if mode == "proven":
        cmd.append("--proven")
    r = subprocess.run(cmd, capture_output=True, text=True)
    status = "!!! BREACH !!!" if r.returncode == 0 else "blocked"
    print(f"{status:16s} {name}")
    if r.returncode != 0:
        first_err = [l for l in (r.stdout + r.stderr).splitlines() if "error[" in l][:1]
        if first_err:
            print(f"    {first_err[0]}")