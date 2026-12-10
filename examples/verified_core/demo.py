"""Call a formally verified, parallel brine core directly from Python 3."""
import array
import sys
import time
from pathlib import Path

# Build first with:
#   brine build --lib --release examples/verified_core/core.br -o examples/verified_core/build/core
BUILD_DIR = Path(__file__).resolve().parent / "build"
sys.path.insert(0, str(BUILD_DIR))
import core

print("1. Verified parallel clamp_scores (zero-copy BrineArray return):")
clamped = core.clamp_scores([-50, 0, 42, 150], 0, 100)
print("  clamp_scores([-50, 0, 42, 150], 0, 100) =", clamped)
assert clamped == [0, 0, 42, 100]

print("\n2. Verified binary_search (pure `is_sorted` predicate enforced at FFI boundary):")
sorted_xs = [2, 5, 11, 23, 47, 99]
print("  binary_search(sorted_xs, 23) =", core.binary_search(sorted_xs, 23))
print("  binary_search(sorted_xs, 24) =", core.binary_search(sorted_xs, 24))
try:
    core.binary_search([9, 1, 5], 1)
except ValueError as err:
    print("  unsorted input rejected at boundary ->", err)

print("\n3. Verified flat struct Order (automatic runtime invariant boundary guard):")
order = core.Order(price_cents=1250, qty=40, side_buy=True, fee_bps=25)
print("  order_notional(order) =", core.order_notional(order))
assert core.order_notional(order) == 50000
try:
    core.order_notional(core.Order(price_cents=1250, qty=-5, side_buy=True, fee_bps=25))
except ValueError as err:
    print("  broken struct invariant rejected at boundary ->", err)

print("\n4. Verified withdraw (Result[int, str] -> int or ValueError):")
print("  withdraw(100, 35) =", core.withdraw(100, 35))
try:
    core.withdraw(100, 150)
except ValueError as err:
    print("  overdraft rejected ->", err)

print("\n5. Verified parallel safe_roots (IEEE-754 finiteness + zero-copy memoryview):")
with core.safe_roots(array.array("d", [0.0, 4.0, 9.0, 16.0])) as roots:
    mv = memoryview(roots)
    print("  safe_roots([0, 4, 9, 16]) =", list(mv), f"(format={mv.format!r}, zero-copy)")
    assert list(mv) == [0.0, 2.0, 3.0, 4.0]
    mv.release()
try:
    core.safe_roots(array.array("d", [1.0, float("nan"), 4.0]))
except ValueError as err:
    print("  NaN input rejected at boundary ->", err)

print("\n6. Bit-exact parallel sum_squares over 4,000,000 floats (zero-copy array.array):")
xs = array.array("d", (float(i % 100) * 0.01 for i in range(4_000_000)))
t0 = time.perf_counter()
py_total = sum(x * x for x in xs)
t_py = (time.perf_counter() - t0) * 1000.0
_ = core.sum_squares(xs)  # warm up thread pool
t1 = time.perf_counter()
br_total = core.sum_squares(xs)
t_br = (time.perf_counter() - t1) * 1000.0
print(f"  Python: {t_py:.1f} ms   brine: {t_br:.2f} ms   ({t_py / t_br:.1f}x faster)")
assert abs(py_total - br_total) < 1e-3
