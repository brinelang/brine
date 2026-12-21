# Production Interop Example (`examples/interop`)

Drop a verified Brine module ([`ledger.br`](ledger.br), backed by [`RULES.br`](RULES.br))
into existing **C**, **Python**, **Rust**, **TypeScript/Bun**, and **WebAssembly**
codebases with zero manual glue code.

Every `export fn` gets an auto-generated runtime boundary wrapper at the FFI edge:
untrusted host inputs are checked against `struct` invariants and `requires` clauses
at the door (`BRINE_PRECONDITION_FAILED = 2`), while everything inside the module is
statically proven at compile time (`--proven`).

## 1. Shared library + C11 header + Python + Rust + TypeScript/Bun

```sh
brine build --lib --proven --emit-c-header --emit-rust --emit-ts \
  examples/interop/ledger.br -o target/interop/ledger
```

This produces:
- `ledger.dll` / `libledger.so` / `libledger.dylib` (plus `ledger.lib` import lib on Windows)
- `ledger.h` — C11 header with `typedef struct` definitions and contract comments
- `ledger.py` — zero-dependency typed Python 3 `ctypes` bindings
- `ledger.rs` — safe zero-dependency Rust `#[repr(C)]` + `extern "C"` bindings
- `ledger.ts` — typed TypeScript/Bun (`bun:ffi`) bindings

### Run the callers

```sh
# C (shared library)
cc examples/interop/c/main.c -I target/interop -L target/interop -lledger -o target/interop/c_demo
./target/interop/c_demo

# Python 3
python3 examples/interop/python/demo.py target/interop

# Rust (linking against shared library — copy main.rs next to generated ledger.rs)
cp examples/interop/rust/main.rs target/interop/main.rs
rustc --edition=2024 target/interop/main.rs -L target/interop -l dylib=ledger -o target/interop/rust_demo
./target/interop/rust_demo

# TypeScript / Bun
bun run examples/interop/typescript/demo.ts target/interop
```

## 2. Static library archive (`.a`) + C11 header + Rust

```sh
brine build --lib --static --proven --emit-c-header --emit-rust \
  examples/interop/ledger.br -o target/interop-static/libledger.a

# Link statically into C
cc examples/interop/c/main.c target/interop-static/libledger.a \
  -I target/interop-static -lpthread -lm -ldl -o target/interop-static/c_static
```
(On Windows MinGW, replace `-lpthread -lm -ldl` with `-lws2_32 -lshell32`.)

## 3. Standalone WebAssembly + TypeScript loader (Browser / Edge / Node / Bun)

```sh
brine build --target wasm --proven --emit-ts \
  examples/interop/ledger.br -o target/interop-wasm/ledger.wasm

bun run examples/interop/typescript/wasm_demo.ts target/interop-wasm
```
