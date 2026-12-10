# Verified Core for Python and C

This example shows how to put safety-critical logic and parallel compute in a
small brine module governed by `RULES.br` and call it directly from Python (or
C/C++/Rust) with zero external dependencies.

It demonstrates:
- Pure user predicates (`fn is_sorted(xs: [int]) -> bool`) unfolded by the prover and enforced at the FFI boundary
- Exported flat structs (`Order`) with automatic runtime `invariant` enforcement across C and Python
- Sound IEEE-754 float finiteness and NaN-freedom proofs (`safe_roots` over `par [sqrt(x) for x in xs]`)
- Zero-copy `BrineArray` buffer-protocol returns (`memoryview(arr)` / `numpy.asarray(arr)`) and bit-exact parallel reductions

## Build and run

```sh
# 1. Inspect the proven rules in plain English
brine rules --explain examples/verified_core/core.br

# 2. Build the verified shared library + C header + typed Python module
brine build --lib --release examples/verified_core/core.br -o examples/verified_core/build/core

# 3. Import and run from Python 3
python3 examples/verified_core/demo.py
```

The build produces:
- `build/core.dll` (Windows), `build/libcore.so` (Linux), or `build/libcore.dylib` (macOS)
- `build/core.h` — C11 header with exported `struct` typedefs and proven contracts documented on every function
- `build/core.py` — zero-dependency typed Python 3 module (`ctypes`, `ctypes.Structure` classes, and zero-copy `BrineArray` buffers)

Note: `build/` is generated output and should not be committed.
