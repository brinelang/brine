# brine quick reference

brine is a compiled, verified, natively parallel language with Python-like syntax.
Blocks use `:` plus 4-space indentation. Comments start with `#`.

## Programs and commands

```
brine new hello && cd hello    # create a project (brine.toml, src/main.br, RULES.br, AGENTS.md)
brine run                      # build + run          brine run file.br -- args
brine build --lib --release f  # verified shared library (.dll/.so/.dylib) + .h + .py
brine check                    # type-check + prove   brine check --report
brine check --typed            # also require a written type on every variable
brine check --proven           # also require every runtime check to be proven away
brine test                     # run test blocks      brine test "name filter"
brine fmt                      # format               brine fmt --check
brine lsp                      # Language Server Protocol server over stdio JSON-RPC
brine spec-diff --base main    # which specs got weaker since a git revision
brine run --ranks 4            # 4 cooperating processes (world module)
brine debug file.br            # debug build in gdb/lldb: break file.br:12, step, print x
                               # (it also stops at a panic, once it is printed; gdb
                               # selects the frame that panicked; with no terminal it runs the
                               # commands piped in, or runs to the panic and prints `bt`)
brine explain E0601            # explain any error code
brine run --target wasm        # WebAssembly, run with Node.js (needs wasi-sdk, $WASI_SDK_PATH)
brine build --target web -o d  # d/: index.html + brine.js + program.wasm, for a browser
```
Add `--json` to any command for one JSON object per line; `brine run --json`
also reports a panic, running out of memory or `main`'s `Err` that way, with the
fields of a build error (`code` is `null`, the call chain is in `notes`), and
ends with `{"exit": N}`; the program's own output stays as it is. `brine test
--json` ends with a summary object. `brine fmt` leaves
lines between `# fmt: off` and `# fmt: on` comments, and number tables written
in rows that don't fit on one line, as they are.
Builds are cached (`target/cache`; for files outside a project, brine-cache in
the temp directory); `BRINE_CACHE_SIZE=500M` caps the cache (default `2G`, `0`:
no limit), deleting what was used least recently.
WebAssembly runs on one thread (`par` runs in order, same results) and as one
`world` rank; in a browser there are no files or processes.

## Values and types

| Type | Examples |
|---|---|
| `int` (= `i64`), `i8 i16 i32 i128 u8 u16 u32 u64 u128` | `42`, `1_000_000`, `0xff`, `0b1010` |
| `float` (= `f64`), `f32` | `3.14`, `1e-9` |
| `bool` | `true`, `false` |
| `str` | `"hi\n"`, `f"x = {x}, pi = {pi:.3f}"` |
| arrays `[T]` | `[1, 2, 3]`, `[0.0] * n`, `[i * i for i in 0..n if i % 2 == 0]` |
| maps `{K: V}` | `{"ann": 31, "bob": 27}`, `{w: len(w) for w in words}`, `var m: {str: int} = {}` |
| tuples `(A, B)` | `(1, "one")`, `pair.0` |
| structs | `Point(x=1, y=2)`, `Point(1, 2)`, `Point(..base, x=9)` |
| type aliases | `type UserId = u64`, `type Pair[T] = (T, T)` |

* No implicit conversions. Convert explicitly: `float(i)`, `int(x)` (truncates),
  `i32(n)` (checked), `str(v)`, `int("42")` (parses), `float("2.5")`. A literal
  takes the type it is converted to: `u64(0xcbf29ce484222325)` is fine, `u8(300)`
  is a compile-time error.
* Literals adapt to context: `let b: u8 = 200`, `let f: f32 = 1`,
  `let big: i128 = 10_000_000_000_000_000_000_000`. Integer literals go up to
  `u128`'s maximum (2^128 - 1); above `i128`'s maximum only a `u128` holds them.
* `i128` and `u128` need a 64-bit target. The prover removes their overflow
  checks like those of other integers (`requires 0 <= a < 1_000_000` proves
  `a + 1`), except for bounds at the very edge of their range.
* Integer overflow, out-of-range conversions, division by zero and
  out-of-bounds indexing stop the program with a clear message (a *panic*),
  unless the compiler proved they can't happen, in which case the check is removed.
  The message has the values involved (`integer overflow in addition:
  9223372036854775807 + 1`, `integer conversion out of range for u8: 300`) and
  the source location. In native code (x86-64 and AArch64; not the C
  backend), the functions the panic came through follow, innermost first, each
  at the line it was at (`in at (app.br:9)`, `called from main (app.br:14)`),
  functions the compiler inlined included. A chain
  ends at a `par` body or task, since the thread that ran it varies.
  Only the first panic is reported, even when many `par` threads fail at once:
  that is the first one to fail in time, not necessarily the lowest index, so
  which failing iteration a `par` loop reports can change from run to run.
* Every thread, `main` included, has a 64 MB stack; recursion deeper than that
  panics with "stack overflow (recursion too deep)". `brine run` gives
  WebAssembly the same; in a browser the engine allows less (about 10,000 to
  100,000 calls, depending on the frames).
* Integer `/` rounds down like Python's `//` (`-7 / 2 == -4`), and `%` takes the sign of
  the right side (`-7 % 2 == 1`). Use `float(a) / float(b)` for a fractional result.
* Bit operators on integers: `&` (and), `|` (or), `^` (xor), `~` (not), `<<`, `>>`.
  Unlike `+` and `*`, `<<` doesn't check for overflow: bits shifted past the type's
  width are dropped (`u64(1) << 63` is 2^63, `3 << 63` is `-2^63`). `>>` keeps the
  sign of signed types (`-8 >> 1 == -4`) and fills unsigned ones with zeros. A shift
  by a negative amount or by the type's width or more panics. Each has a compound
  assignment: `x &= m`, `x |= m`, `x ^= m`, `x <<= 2`, `x >>= 2`.
* Methods of integers (any width; the result has the receiver's type):
  `a.wrapping_add(b)`, `wrapping_sub`, `wrapping_mul` and `a.wrapping_neg()` wrap
  around instead of panicking (hashes, random number generators); `-x` on an
  unsigned type is an error, `x.wrapping_neg()` is the two's complement.
  `x.rotate_left(n)` / `rotate_right(n)` rotate the bits (`n` modulo the width).
  `x.count_ones()`, `x.leading_zeros()`, `x.trailing_zeros()` give an `int`
  (the width for 0: `u64(0).trailing_zeros() == 64`).
  Endian bytes (any integer width): `x.to_le_bytes()` and `x.to_be_bytes()`
  return `[u8]` of length `bits / 8`; `u32.from_le_bytes(bs)` /
  `u32.from_be_bytes(bs)` (and the same for `i8..i128`, `u8..u128`, `int`) decode
  back (panicking if `len(bs)` doesn't match unless proven).
* Float bits: `x.to_bits()` is the IEEE 754 encoding of a `float` as a `u64` (of
  an `f32` as a `u32`); `float.from_bits(u)` and `f32.from_bits(u)` go back.
* `<`, `<=`, `>`, `>=` work on numbers, strings (byte order), enums without data
  (declaration order) and tuples and structs whose parts all support them (not
  on `bool`: write `a and not b` for `b < a`). Those
  compare part by part, in field order, like Python: `(1, "b") < (2, "a")`. A NaN
  makes `<` false, so in a tuple it's false whenever the NaN part decides. The same
  types work with `sort()` (stable; NaN sorts after every number), `min`/`max` of
  two (ties keep the first) and `min(... for ...)`/`max(...)`; `par min`/`par max`
  need numbers.
* Values are **values**: `let b = a` copies (cheaply, copy-on-write). Changing `b`
  never changes `a`. To share a variable on purpose, use `ref` (see Functions).

## Bindings

```python
let x = 10              # immutable
var total = 0           # mutable
total += x
let (q, r) = (17 / 5, 17 % 5)   # tuple unpacking
let (a, (b, c)) = (1, (2, 3))   # nests
u, v = v, u % v         # assign several `var` places at once; parentheses optional
xs[i], xs[j] = xs[j], xs[i]     # every value is computed first, then stored
lo, _ = bounds          # `_` drops a value
var names: [str] = []   # annotate when the type can't be inferred
let n: i32 = 7          # ...or whenever you like
for k: int in 0..3:     # loop variables too: `for k: str, v: int in m.items():`
    total += k
const LIMIT = 100       # compile-time constant (top level); untyped, it adapts
                        # like the literal: `x | LIMIT` with `x: u64` is fine
const MASK = u64(0xff)  # conversions are computed (and checked) at compile time
const BASE = [3, 4, 5, 6]       # read-only arrays too; `len(BASE)` is a constant
```
In `x, y = ...` a variable or field can't be assigned twice, and an index can't
read a variable the same line assigns (`i, xs[i] = ...` is error E0405): the
result would depend on the order of the stores. Two elements of one array may
turn out to be the same element (`xs[i], xs[j] = 1, 2` with `i == j`); then the
stores run left to right, so the last one wins.

Types are optional, Python style. To require them, put `typed = true` under
`[check]` in brine.toml (or pass `--typed`): then every `let`, `var` and `for`
variable needs a written type (error E0337 tells you which one to add).
No shadowing: a name can't be declared again while it is in scope, even in an
inner block (E0207). Separate `if`/`else` arms, one loop after another, and code
after a block may reuse a name, since the first one has ended. `_` ignores a
value (`let (q, _) = ...`, `for _ in 0..n:`); it may repeat and can't be read.

## Control flow

```python
if x < 0:
    print("negative")
elif x == 0:
    print("zero")
else:
    print("positive")

let sign = "neg" if x < 0 else "non-neg"   # conditional expression

if let Some(val) = opt: # pattern-matching branch (`elif let`, `elif`, `else` work too)
    print(val)

let Some(found) = opt else: # guard-let: `else:` must diverge (`return`/`break`/`continue`/`panic`)
    return Err("missing")

while let Some(item) = next_item():
    pass

for i in 0..n:          # 0, 1, ..., n-1        (also: 0..=n, range(a, b, step))
    pass
for v in xs:            # iterates over a snapshot of xs
    pass
for i, v in enumerate(xs):  # unpack tuples: (0, xs[0]), (1, xs[1]), ...
    pass
for a, b in zip(xs, ys):    # pairs up to min(len(xs), len(ys))
    pass
for i, (k, v) in enumerate(pairs):  # nested tuples too (also in comprehensions)
    pass
for c in "héllo":       # each UTF-8 character, as a one-character str
    pass
while j < n:
    j += 1              # break / continue work as usual
```
Comparisons chain: `0 <= i < n`. Logic is `and`, `or`, `not`.

## Functions

```python
fn area(w: float, h: float = 1.0) -> float:  # default parameter values
    return w * h

fn fill(ref xs: [int], v: int):      # `ref` param: changes the caller's variable
    for i in 0..len(xs):
        xs[i] = v

fn countdown(mut n: int):            # `mut` param: a local copy the function may change
    while n > 0:
        n -= 1

fn main():
    let a = area(3.0)                # uses h = 1.0
    let b = area(h=2.0, w=3.0)       # keyword arguments in any order
    print(a, b)
    var data = [0] * 10
    fill(ref data, 7)                # the caller says `ref` too
    let d = ref data                 # `d` is another name for `data`
    d[0] = 1                         # changes `data`
```
`let r = ref p.field` names a field the same way (`let b = ref self.board` in a
method: no copy, and changes go to `self.board`). A `let` reference names a
variable or a field path, not an element (`let r = ref xs[i]`) or a function's
result; an element can be passed to a `ref` parameter: `fill_one(ref xs[i])`.
Arguments are passed by value (cheaply: arrays and strings are copy-on-write).
`x = f(x)` (also `xs[i] = f(xs[i])`, `x = x.step()`) moves x's value into `f`, so
an `f` that starts with `var t = x` changes it in place instead of copying it
(unless something else shares the value).
References can't be stored in structs or arrays or returned, so they never dangle.
`main` may return `int` (the exit code) or a `Result` (see below). Parameter types are required;
local types are inferred.

## Structs and methods

```python
struct Particle:
    pos: float = 0.0                 # default field values
    vel: float = 0.0

    fn step(ref self, dt: float):    # method that modifies its receiver
        self.pos += self.vel * dt

    fn energy(self) -> float:
        return 0.5 * self.vel * self.vel

    fn at_rest(pos: float) -> Particle:   # no `self`: call as Particle.at_rest(1.0)
        return Particle(pos=pos, vel=0.0)

var p = Particle(vel=2.0)            # pos defaults to 0.0
let q = Particle(..p, pos=1.0)       # functional update: copies other fields from `p`
p.step(0.1)
print(p, q, p.energy())              # Particle(pos=0.2, vel=2.0) ... 2.0
```

An `invariant` in a struct is a fact about `self` that every value of the type
keeps. It is proven where a value is built and where a `ref self` method
returns (or uses `self` whole); everywhere else it is a known fact. Only the
struct's own methods change what its invariants read, through `self`
(E0406); other fields anyone can change, and so the elements of an array
when an invariant reads only its `len`. Inside a method, a loop that changes
`self` only through its `ref self` methods (or fields no invariant reads) keeps
the invariant. Build values from untrusted input behind a check:

```python
struct Ring:
    items: [int]
    cap: int
    invariant 0 < self.cap
    invariant len(self.items) <= self.cap

    fn push(ref self, x: int) -> bool:
        if len(self.items) == self.cap:
            return false                 # without this check: E0609
        self.items.push(x)
        return true

fn new_ring(cap: int) -> Result[Ring, str]:
    if cap <= 0:
        return Err("the capacity must be positive")
    return Ok(Ring(items=[], cap=cap))   # proven here

fn room(r: Ring) -> int:
    ensures result >= 0                  # from the invariant: no `requires` needed
    return r.cap - len(r.items)
```

## Enums and `match`

```python
enum Color:            # no data: a plain tag
    Red
    Green

enum Shape:
    Circle(radius: float)
    Rect(w: float, h: float)
    Empty

    fn area(self) -> float:          # enums can have methods
        match self:
            case Shape.Circle(r):
                return 3.14 * r * r
            case Shape.Rect(w, h):
                return w * h
            case Shape.Empty:
                return 0.0

enum Expr:                           # recursive enums are fine
    Num(value: int)
    Add(left: Expr, right: Expr)

let s = Shape.Rect(w=2.0, h=3.0)     # positional or keyword fields
print(s, s.area(), s == Shape.Empty) # Shape.Rect(w=2.0, h=3.0) 6.0 false

print(int(Color.Green))              # 1: an enum without data converts to its position
print(Color.from_int(0), Color.from_int(7))   # Some(Color.Red) None
```

Patterns: `_`, a name (captures), int/str/bool literals, tuples `(a, 0)`,
alternatives `1 | 2 | 3`, and variants `Shape.Rect(w, _)` / `Expr.Add(left=l)`
(nested to any depth). A guard adds a condition: `case x if x < 0:`.
A constant matches its value: `case OP_ADD:` (integer, string and bool constants).
Alternatives may bind names when each binds the same ones with the same types:
`case Shape.Circle(n) | Shape.Square(n):` (E0321 otherwise). With a guard,
each alternative is tried in turn: `case (x, _) | (_, x) if x > 5:` matches `(1, 9)`.
Every `match` must handle every value (error E0320 shows one it misses);
end with `case _:` when listing values isn't possible. `match` can also be used
as an expression (`let x = match v: case A: 1 ...`), with single-line or block
arms (diverging arms like `return`/`break`/`panic` match any type). Variant data
is read with `match`, `if let`, or `let ... else`, never with `.field`.

Cost: an enum whose variants hold at most 64 bytes and that can't contain itself
(`Shape`, `Option[int]`, `Result[int, str]`) is stored in place, like a struct: making
one allocates nothing. A recursive enum (`Expr`) or a bigger one is a pointer to a
shared, reference-counted box. `match (a, b)` on variables doesn't copy them. A `match`
whose cases test one value against four or more close-together integers or
variants jumps straight to the right case, in every kind of build.

## Generics, `Option` and `Result`

```python
struct Pair[A, B]:
    first: A
    second: B

fn first[T](xs: [T]) -> Option[T]:     # type parameters in brackets
    if len(xs) == 0:
        return None
    return Some(xs[0])

fn parse_bit(s: str) -> Result[int, str]:
    if s == "0":
        return Ok(0)
    if s == "1":
        return Ok(1)
    return Err(f"not a bit: {s}")

let p = Pair(first=1, second="one")     # type arguments are inferred...
let q = Pair[int, str](first=2, second="two")   # ...or written out
let none: Option[int] = None           # `None` alone needs a known type
match first([3, 4]):
    case Some(x):
        print(x)
    case None:
        print("empty")
print(parse_bit("1").unwrap(), parse_bit("x").unwrap_or(-1))   # 1 -1
```

`x?` unwraps an `Option` or `Result`: it gives the value inside `Some`/`Ok`, or
returns the `None`/`Err` from the current function at once (the function must
return `Option[...]`, or `Result[..., E]` with the same `E`):

```python
fn load(path: str) -> Result[int, str]:
    let text = read_file(path)?          # Err(...) is returned to the caller
    return parse_bit(text.strip())

fn main() -> Result[(), str]:           # an Err prints "error: ..." and exits with 1
    print(load("bit.txt")?)
    return Ok(())
```
When `main` returns `Err(e)`, brine prints `error: ` and `e` to stderr and the
program exits with code 1. `main` may also return `Result[int, E]`: `Ok(n)`
exits with code `n`.

`Option[T]` (`Some(value)`, `None`) and `Result[T, E]` (`Ok(value)`, `Err(error)`)
are always available. Methods: `is_some()`, `is_none()`, `is_ok()`, `is_err()`,
`unwrap()` (panics on `None`, and on `Err` with the error), `unwrap_or(default)`,
`ok_or(err)` (Option to Result), `ok()`, `err()`, and `unwrap_err()` (Result).
Type aliases (`type Name = Type`, `type Pair[T] = (T, T)`) give short names to
existing types and work across module imports.
Each use of a generic function or type with new type arguments makes a
specialized copy, so generic code is as fast as hand-written code. A generic
function's body is checked for each set of type arguments it's used with:
`largest[T]` that compares with `>` works for `int`, `str` or a tuple, and is an
error for a struct with an array field. In the same way, `T(x)` converts to what `T` stands for, like
`int(x)` or `f32(x)`: `fn mean[E](xs: [E]) -> E` can return `total / E(len(xs))`.

Methods can have type parameters of their own, next to their type's:

```python
struct Box[T]:
    v: T

    fn pair[U](self, u: U) -> (T, U):
        return (self.v, u)

let b = Box(v=1)
print(b.pair("x"), b.pair[float](2.5))   # (1, "x") (1, 2.5)
```

## Arrays

```python
var xs = [3, 1, 2]
xs.push(5)              # append
let last = xs.pop()     # remove and return the last element (xs.pop(i): at i)
xs.insert(0, 9)         # put 9 at index 0, shifting the rest right
xs.extend([7, 8])       # append every element
xs.sort()               # anything `<` works on; stable
xs.reverse()
print(len(xs), xs == [3, 1, 2], 3 in xs, xs.index(3))  # index: Option[int]
print([3, 1, 3].index(3, 1))    # Some(2): searching from index 1 (0 to len, else a panic)
print(xs.contains(3))   # the same as `3 in xs`
print(xs[1:3], xs[:2], xs[2:])   # slices are copies; out of range panics
let both = xs + [4, 5]  # a new array; `xs += ys` extends xs in place
xs.clear()              # now empty: `xs[0]` here would be an error (E0614)
```
There are no negative indexes: write `xs[len(xs) - 1]`. A statement can't both
change a variable and read it elsewhere (`print(xs.pop(), xs)` is an error), so
evaluation order never matters. A call in another call's arguments runs first
(`t.add(t.leaf(1), 2)` is fine), and different fields are different places
(`both(ref self.a, ref self.b)`, `self.items[self.rng.below(n)]`).

In release builds, a `for j in lo..hi` loop that indexes arrays at `j`, `j + x`,
`x + j` or `j - x` (`x` a literal or a variable the loop doesn't change), calls
no functions of the program and doesn't change those arrays' lengths checks the first and last index once,
before the loop, and then runs without per-element checks, so the compiler can
vectorize it. If that test fails the loop runs checked as written, panicking at
the same element it always would.

Cost: an empty array allocates nothing for its elements until the first push, so
taking an inner array out to change it (`var w = xss[i]; xss[i] = []`, then
`xss[i] = w`) costs one small allocation. A local `var a = [x] * n` with `n` a
literal (at most 1 KB of numbers or `bool`s; 4 KB per function), in a function
without `par`, that is only indexed, assigned at an index and measured with `len`
lives in the stack frame: no allocation at all (a traversal stack, a histogram).

## Strings

Strings are immutable UTF-8. `len(s)`, `s[i]` and slices count **bytes**;
`s[i]` is the character that starts at byte `i` (`"aé"[1]` is `"é"`, 2 bytes
long), so step through text with `i += len(s[i])` and compare with ASCII
(`s[i] == " "`). Like a slice, it must not start inside a character:
`"aé"[2]` and `"aé"[0:2]` panic. To look at single bytes (scanning backwards,
peeking at a fixed offset of text that may not be ASCII), use `s.bytes()`.
`for c in s` / `s.chars()` walk the characters.

Escapes in string literals: `\n`, `\t`, `\r`, `\0`, `\\`, `\"`, `\'`, `\{` and `\}`
(literal braces, also in f-strings, where `{{` and `}}` work too), and `\u{e9}`
for any Unicode character by its hex code point. There is no `\xNN`: a `str` is
UTF-8, so `"\u{ff}"` is `ÿ`, two bytes; write raw bytes as a `[u8]`
(`let b: [u8] = [0xff, 0x01]`). Strings may also be written between `'` quotes.

```python
let s = "hello, brine"
print(s[0], s[7:], s + "!", "ri" in s, s.contains("ri"), f"{s} has {len(s)} bytes")
print(s.find("brine"))                    # Some(7); None if absent
print(s.find("e", 2))                     # Some(11): searching from byte 2 (0 to len(s))
print(s.split(", "), "a b  c".split())    # ["hello", "brine"], ["a", "b", "c"]
print("-".join(["a", "b"]), "ab".repeat(3), "ab" * 3, s.replace("l", "L"))
print(s.starts_with("he"), s.ends_with("!"), s.count("l"))
print("  x ".strip(), "  x".lstrip(), "x  ".rstrip(), s.upper(), s.lower())
print("a\nb".lines(), s.chars(), s.bytes())  # [str], [str], [u8]
print("42".is_digit(), "ab".is_alpha(), " ".is_space(), "a1".is_alnum())
print(ord("a"), chr(97))                   # 97 "a"
```
Text over several lines goes between `"""` quotes (also `f"""..."""`). A line
break right after the opening quotes is dropped, and so is the indentation all
the lines share (the closing quotes' line counts, blank lines don't); `\` at the
end of a line joins it with the next:

```python
fn usage(name: str) -> str:
    return f"""
        usage: {name} [--verbose] FILE
          --verbose   say more
        """
# usage("app") == "usage: app [--verbose] FILE\n  --verbose   say more\n"
```
An f-string field holds any expression, strings included: `f"{d["key"]}"`,
`f"{", ".join(names)}"`.

Case conversion and `is_alpha`/`is_space` follow Unicode, as in Python
(`"straße".upper()` is `"STRASSE"`); `is_digit` is `0`-`9`, the digits `int()`
reads. `str(x)` converts any
printable value; `int("42")` and `float("2.5")` parse (and panic on bad input).
For text from outside, `s.to_int()` and `s.to_float()` give `None` instead:

```python
match line.to_int():                      # Option[int]; blanks around it are fine
    case Some(n):
        print(n + 1)
    case None:
        print("not a number")
"200".to_int[u8]()                        # Some(200): other types; None if out of range
"2.5".to_float[f32]()                     # Some(2.5)
str.from_utf8(bytes)                      # Result[str, str]: Err names the bad byte
```
Both accept `_` between digits (`"1_000"`), as `int()` and `float()` do, and read
decimal only: `"0x10".to_int()` and `"0x10".to_float()` are `None`. Floats also read
`inf` and `nan` (in any case, with a sign).

Format specs in f-strings, as in Python: `{x:.2f}` (fixed), `{x:.3e}`
(scientific), `{x:g}` / `{x:.10g}` (general: the shorter of the two, trailing
zeros dropped), `{n:,}` / `{x:,.2f}` (thousands separators: `1,234,567.89`),
`{n:x}` / `{n:b}` (hex, binary), a width `{n:8}` (in characters: strings align
left and numbers right unless `<8` or `>8` says otherwise; `08` pads with zeros)
and combinations like `{x:>12,.2f}`.

## Maps

```python
var ages = {"ann": 31, "bob": 27}   # {str: int}; remembers insertion order
ages["cy"] = 40                     # insert or replace
ages["ann"] += 1                    # missing keys panic: check with `in` first
if "bob" in ages:
    print(ages["bob"])
print(ages.get("zed"))              # Option[int]: None
print(ages.get("zed", 0))           # 0 (default)
ages.remove("bob")                  # true if it was there
for name in ages:                   # keys, in insertion order (a snapshot:
    print(name, ages[name])         # the loop body may change the map)
print(ages.keys(), ages.values(), ages.items(), len(ages))
```

Keys can be integers, `bool`, `str`, enums, or arrays/tuples/structs of those
(not floats). Maps are values like everything else: `let b = a` copies (lazily).

## Built-ins

`print(a, b, ...)` (`sep=" "` goes between the values and `end="\n"` after
them: `print(x, end="")`), `len`, `abs`, `min(a, b)`, `max(a, b)`, `sqrt`, `sin`, `cos`,
`tan`, `asin`, `acos`, `atan`, `atan2(y, x)`, `sinh`, `cosh`, `tanh`, `exp`, `exp2`,
`log`, `log2`, `log10`, `cbrt`, `pow(x, y)`, `hypot(x, y)` (on `float` or `f32`),
`floor`, `ceil`, `round` (these three return a float; `round` rounds halves away
from zero: `round(2.5) == 3.0`, `round(-2.5) == -3.0`), `clock()` (seconds),
`args()` (the command-line arguments as `[str]`, without the program's name:
`brine run app.br -- a b` gives `["a", "b"]`), `exit(code)` (a code outside
32 bits is a panic; only 0 to 255 mean the same everywhere), `panic(msg)`,
`eprint(...)` (print to stderr), `ord(c)`, `chr(n)`, `enumerate(xs)`, `zip(xs, ys)`, `flush()`.
On floats, `min` and `max` ignore a NaN (the other argument wins; both NaN gives
NaN) and order `-0.0` below `0.0`, the same on every target.

The math functions give the same bits on every platform, natively and in
WebAssembly: brine has its own math library (from musl) rather than the C
library's, whose last bits differ between systems. Like musl's, its results
are not always the nearest float (`atan2`, for example, is 1 ulp from glibc's in
about one case in five), so compare with another library's with a tolerance.

`print` output to a terminal or a pipe is written at the end of each line; to a
file it is buffered (and written at exit, or when `eprint`, `run` or `flush()`
needs it out). `flush()` writes out what is buffered, such as a prompt printed
with `end=""`.

Standard input, from a terminal, a pipe or a file:

```python
while true:
    match input("> "):                  # Option[str]: a line without its "\n"
        case Some(line):                # (or "\r\n"), None at the end of input
            print(line.upper())
        case None:
            break
let all = read_stdin()                  # Result[str, str]: everything that is left
```
`input(prompt)` writes the prompt first. Text that isn't UTF-8 becomes U+FFFD in
`input()` and an `Err` from `read_stdin()`. On Windows a console's input is read
as UTF-8 too. A web page has no stdin: `input()` gives `None` there.

Files and processes (all failures are values, never crashes):

```python
match read_file("in.txt"):              # Result[str, str]; text must be UTF-8
    case Ok(text):
        print(len(text.lines()))
    case Err(e):
        eprint(e)                       # "cannot read in.txt: No such file or directory"
write_file("out.txt", "hi\n")          # Result[(), str]
append_file("log.txt", "one more\n")   # Result[(), str]: creates the file if needed
file_exists("out.txt")                  # bool
getenv("HOME")                          # Option[str]
run(["cc", "-O2", "-o", "app", "app.c"])  # Result[int, str]: Ok(exit code), Err if it can't start
```
`write_file`, `append_file`, `run`, `input` and `read_stdin` can't be used inside
`par` (their effects would happen in an unpredictable order), nor can a function
that calls one of them, directly or through other functions. `exit` can't be
used in a `par` body either.

The `os` module (built in, no import; errors are `Err` values with the OS's
message, e.g. `"The system cannot find the file specified. (os error 2)"`):

```python
os.list_dir(path)       # Result[[str], str]: entry names (not paths), sorted, no "." / ".."
os.is_dir(path), os.is_file(path)            # bool
os.make_dir(path)       # Result[(), str]: creates missing parents; Ok if it exists
os.remove_file(path), os.rename(src, dst)    # Result[(), str]; rename replaces dst
os.cwd(), os.temp_dir() # str (temp_dir has no trailing separator)
os.set_cwd(path)        # Result[(), str]: change the working directory
os.write_bytes(path, b) # Result[(), str]: write a [u8] as a binary file
os.append_bytes(path, b)                     # Result[(), str]: add to the end
os.read_bytes(path)     # Result[[u8], str]: a file's bytes, whatever they are
os.exe_path()           # str: the absolute path of the running program
os.abs_path(path)       # Result[str, str]: canonical; on Windows `\\?\C:\...`
os.name(), os.arch()    # "windows"/"macos"/"linux"..., "x86_64"/"aarch64"...
os.pid(), os.cpu_count()                     # int (cpu_count >= 1)
os.thread_count()       # int: threads `par` uses (BRINE_THREADS / --threads; 1 on wasm)
os.sleep(0.5)           # seconds
os.is_terminal(2)       # is fd 1 (stdout) / 2 (stderr) / 0 a terminal?
os.enable_ansi()        # Windows: let the console show color codes
os.free_ports(n)        # Result[[int], str]: n distinct free localhost TCP ports
let p = os.spawn(["cc", "x.c"], {"LANG": "C"}, true, false)?  # Result[int, str]: a handle
#   env: added to this process's environment; capture: collect stdout/stderr;
#   stdin: false gives the child an empty stdin. cmd[0] is searched on PATH.
os.wait(p)              # int: exit code (101 if killed by a signal)
os.poll(p)              # Option[int]: exit code if it has exited
os.kill(p)              # stop it
let (out, err) = os.output(p)   # captured text once it has exited ("" if not captured)
```
`os.spawn`, `wait`, `poll`, `kill`, `make_dir`, `remove_file`, `rename`,
`set_cwd`, `write_bytes`, `append_bytes`, `sleep` and `enable_ansi` can't be used
inside `par`, directly or through a function. Results of `os` calls (except
`os.name()`/`os.arch()`) count as rank-dependent for `world` deadlock checks.

`embed("help.txt")` is a `str` with the file's contents, read when the program is
compiled (path: a string literal, relative to the file containing the call;
`\r\n` becomes `\n`). It works in `const`s too: `const HELP = embed("help.txt")`.
Reductions over generators: `sum(x * x for x in xs)`, `product`, `min`, `max`,
`any(x < 0 for x in xs)`, `all(...)`. `min`/`max` of an empty sequence panic.
`first(Some(x) if p(x) else None for x in xs)` is the first `Some` of a generator
of options (or of an array of them), or `None`; it stops at that element.

## Parallelism (data-race free by construction)

```python
let ys = par [f(x) for x in xs]              # parallel map
let evens = par [i * 2 for i in 0..n if i % 2 == 0]  # parallel filter-map (deterministic order)
let total = par sum(x * x for x in xs)        # parallel reduction
let at = par first(Some(i) if ok(i) else None for i in 0..n)  # parallel search
var out = [0.0] * n
par for i in 0..n:                            # parallel loop
    out[i] = xs[i] * 2.0                      # outer arrays: only out[i] (or out[k*i + c])
let (a, b) = par(work(1), work(2))            # fork-join
```
Rules: inside a `par` body, outer variables are read-only, except that
`par for i in lo..hi` (over a range) may write `arr[i]` (exactly the loop
variable) of an outer array, or `arr[k * i + c]` with integer constants
`k >= 1` and `c`: every write of `arr` in the loop uses the same `k`, and its
offsets `c` aren't a multiple of `k` apart, so no two iterations write the same
element. The loop may also read `arr[k * i + c]` at an element it writes, or at
one no iteration writes. So in-place red-black sweeps work:
```python
par for i in 0..n:
    a[2 * i + 1] = 0.5 * (a[2 * i] + a[2 * i + 2])   # odd from even
```
A `par` body also can't do what would happen in a different order on each run,
even through a function it calls (E0503): write files (`write_file`,
`append_file`, `os.write_bytes`, ...), run processes, read stdin, call `exit`
or communicate with `world`. The full list is under Built-ins.

Reductions are deterministic: same result bits on any machine and thread count.
They fold leaves of 16 consecutive elements left to right, then combine the leaves
in a balanced pairwise tree (so `par sum` of floats can differ in the last bits from
a sequential `sum`, usually by being more accurate). Integer overflow of any partial
result in that order traps. Only the scheduling adapts: a reduction over a few
expensive elements still uses all the threads. `par any`/`par all` stop
starting new work once an element decides the result; the elements before it
always run, so a panic the sequential loop would reach still happens.
`par first(...)` is the lowest-index `Some`, like `first`, on any thread count;
the elements before it all run, those after it may not.
`BRINE_THREADS=n` or `brine run --threads n` sets the thread count.
Cost: reference counts use locked (atomic) instructions only while a `par` construct
is running; the rest of the program updates them with plain ones. In `par for i`,
`out[i] = f(out[i])` hands `out[i]` to `f` without copying it, as outside `par`.

**GPUs.** `par for`, `par [...]` and `par` reductions also run on a GPU (NVIDIA
through CUDA, Apple silicon through Metal) when the runtime expects that to be
faster (big constructs with much work per byte copied; every inner array of a
`[[T]]` is a copy of its own, so loops over many small ones stay on the CPU); the results are the same
bits, and a failing check panics as on the CPU. On Apple GPUs, f64 code stays on
the CPU (they have no f64).
Nothing to write or install beyond the driver: the compiler makes a kernel of every
body that only uses int/float arithmetic, comparisons, branches, loops, structs,
tuples, reads of outer arrays and scalars, `out[i]` writes, `sqrt`, `abs`, `floor`,
`ceil`, `round`, `min`, `max`, and calls to functions that do the same (which may
use local arrays kept in the stack frame, see Arrays); on NVIDIA GPUs also
`i128`/`u128` arithmetic (except reductions of them, conversions to and from
floats, and passing them to functions). Strings, maps, other new arrays, printing,
`sin`/`exp`/`log`/`pow` and the like keep a body on the CPU.
`BRINE_GPU=off|on|auto` (default `auto`; `on` uses the GPU whenever it can),
`BRINE_GPU_LOG=1` prints where each construct ran, why, and how long deciding took. With `--ranks`, the
k-th rank on a machine uses its k-th GPU and the ranks beyond its GPUs stay on the
CPU (ranks sharing a GPU queue for it); `on` shares the GPUs out instead.

## Multiple processes and machines: `world`

```python
fn main():
    let rank = world.rank()           # 0 .. world.size()-1
    let local = sum(i for i in 0..1000 if i % world.size() == rank)
    let total = world.sum(local)      # every rank gets the total
    if rank == 0:
        print(total)
    let left = world.shift(rank, 1)       # send to rank + 1, receive from rank - 1
    let up = world.shift(rank, 1, -1)     # no wrapping around: rank 0 gets -1
    let inbox = world.exchange([rank] * world.size())   # xs[j] goes to rank j
    let sums = world.sum([1.0, float(rank)])            # element by element
    let done = world.all(rank >= 0)                     # also world.any
```
API: `rank()`, `size()`, `barrier()`, `broadcast(root, v)`, `sum(v)`, `min(v)`,
`max(v)` (on `int`, `float`, `[int]`, `[float]`), `any(b)`, `all(b)`,
`gather_all(v) -> [T]`, `shift(v, by)`, `shift(v, by, edge)`, `exchange(xs) -> [T]`.
Message types: integers and floats of any width (`[u8]` travels as bytes), `bool`,
`str`, and arrays of those (`[[float]]`, ...). A float `sum` adds the ranks'
values in a fixed tree: the same result on every rank and every run.
Run with `brine run --ranks N` (each rank gets cores / N `par` threads unless
`--threads` says otherwise). Without it, `world.size() == 1`. If a rank fails
(it panics, or calls `exit` with a code other than 0), `brine run` stops the
others and exits with that rank's exit code.

Across machines, start the built program once per rank yourself, with three
environment variables (what `--ranks` sets for local ranks):
`BRINE_RANK` (this process's rank, 0 to N - 1), `BRINE_WORLD_SIZE` (N) and
`BRINE_PEERS`, the same comma-separated `host:port` list on every rank, entry
`r` being where rank `r` listens:
```sh
brine build --release sim.br -o sim
# on host a and host b (the same list on both):
BRINE_RANK=0 BRINE_WORLD_SIZE=2 BRINE_PEERS=a:7000,b:7000 ./sim
BRINE_RANK=1 BRINE_WORLD_SIZE=2 BRINE_PEERS=a:7000,b:7000 ./sim
```
Each rank listens on its own port (on all interfaces, unless every entry is a
loopback address), connects to the lower ranks, retrying for 30 s while they
start, and accepts the higher ones. The connections are plain TCP, with no
encryption or authentication: use a trusted network. Without `brine run`
around them, a rank that fails doesn't stop the others; they panic at their
next `world` call with that rank, saying it stopped.

**No deadlocks, by construction.** Every rank takes part in every `world` call,
and the compiler checks that all ranks make the same calls in the same order:
a call under a condition that depends on `world.rank()` (or received values,
`clock()`, ...), or after a rank-dependent `return`, `break` or `exit`, is an
error (E0510). Results of `sum`/`min`/`max`/`any`/`all`/`broadcast`/
`gather_all` are the same on every rank, so loops like
`while world.max(err) > tol:` are fine. So are branches that make the same
calls in the same order (`world.sum(10)` in one, `world.sum(1)` in the other),
and code that only runs with one rank (`... if world.size() > 1 else v`). At run time, each message also carries
its call site, so a mismatch is a clear panic naming both calls.

## Proofs: rules that can't be broken

```python
fn clamp(x: int, lo: int, hi: int) -> int:
    requires lo <= hi                 # every caller must prove this
    ensures lo <= result <= hi        # proven for every return
    if x < lo:
        return lo
    if x > hi:
        return hi
    return x

fn index_of(xs: [int], target: int) -> int:
    ensures -1 <= result < len(xs)
    var lo = 0
    var hi = len(xs)
    while lo < hi:
        invariant 0 <= lo <= hi <= len(xs)     # holds before every iteration
        let mid = lo + (hi - lo) / 2
        if xs[mid] == target:                  # bounds check proven: removed
            return mid
        if xs[mid] < target:
            lo = mid + 1
        else:
            hi = mid
    return -1
```
* `requires`, `ensures`, `invariant`, `decreases` and `prove e` **must** be
  proven at compile time; if the prover can't, it's an error listing the facts
  it knew and, when it finds some, values it can't rule out (`len(xs) = 0`):
  either the code is wrong for them, or it needs a fact that excludes them.
* A function's `requires` must be able to hold together: `requires n > 0` and
  `requires n < 0` is an error (E0608), since every claim in the body would be
  proven without meaning anything.
* `assert e` checks at runtime (always, in every build) and is a known fact
  afterwards. Use it to hand the prover a fact it can't derive itself. When
  `assert a == b` (or another single comparison) fails, the panic shows both
  values (`left: 6`, `right: 10`).
* Specs may use arithmetic, comparisons, `and`/`or`/`not`, `if`/`else`,
  `forall`/`exists` over ranges and arrays (`forall i in 0..len(xs): ...`,
  `exists x in xs: ...`), `old(expr)` inside `ensures` (the pre-call value of
  parameters and `ref` arguments), `len`, `abs`, `min`, `max`, `sqrt`,
  float predicates (`x.is_nan()`, `x.is_inf()`, `x.is_finite()`), `Option`/`Result`
  queries (`is_some()`, `is_none()`, `is_ok()`, `is_err()`, `unwrap()`), fields,
  indexing, constants, `result`, and pure user functions (no I/O, `extern`,
  `ref` parameters, `assert`, or `panic`/`exit`; every function called in a
  spec must also be proven panic-free and terminating).
* `decreases e1, e2, ...` on a `while` loop or recursive function proves
  termination (E0615): each component must stay `>= 0` and strictly decrease
  lexicographically on every iteration or recursive call.
* In `for i in a..b` loops, invariants may mention `i`: they must hold at the start
  of each iteration (and with `i = b` after the loop).
* Of what a loop changes (down to the fields and array elements it writes), the
  prover knows only what the invariants say; everything else it still knows. A
  call forgets only what the function may change in its `ref` arguments.
* The prover handles linear integer arithmetic (`+ - ` and multiplication or
  division by constants), products of bounded values (`x * y <= 100` when
  `0 <= x <= 10` and `0 <= y <= 10`), IEEE-754 float finiteness / NaN / sign
  propagation, McCarthy array writes/pushes/repeats/sorting, and quantified
  properties over ranges, arrays and `par [...]` comprehensions. It never
  accepts a false claim.
* What the prover doesn't see, so a claim that depends on it fails however true
  it is:
  - maps: nothing about their contents or length, so `k in m` in a spec can't
    be proven;
  - general non-linear arithmetic or unannotated opaque loops without `invariant`.
* `brine check --report` lists the runtime checks that remain, `assert`s outside
  `test` blocks included, then the proven checks that still run (marked "proven,
  still runs"; a slice always checks its bounds). With `proven = true` under
  `[check]` in brine.toml (or `--proven`), each remaining one is an error (E0607):
  outside `test` blocks, the program can't stop on a failed check. That covers
  every operation that can panic: also `int(s)`/`float(s)` (use `s.to_int()`),
  a string slice that may split a character (slice `s.bytes()`), `unwrap()`,
  `min`/`max` of an empty array, `sum` overflow and `find`/`index` start offsets.
* A check that fails every time it runs (`xs[5]` on a 2-element array) is an
  error (E0614), and the proofs after it still have to hold. Code that can't run
  (after `panic(...)`, a false branch) isn't reported; an `assert false` is
  allowed, and `--report` says it "always fails".
* A proof means only what its spec says. `brine spec-diff` compares every
  `requires`, `ensures` and struct `invariant` with a git revision (`--base`,
  default `HEAD`) by asking the prover, so `0 <= i < n` and `i >= 0 and i < n`
  are the same spec. It fails when one promises less: an `ensures` or
  `invariant` that no longer follows, or a `requires` that asks more of callers.
  A renamed, moved or retyped function or struct is compared with what it was
  (paired by name, body or fields, signature, or as the only one changed); one
  removed with its promises, or a spec the prover can't compare (generic code,
  new code that doesn't compile), counts as weaker. The diff comes before the
  new code's errors. It also counts the runtime checks left before and after.
  Run it in CI against the base branch, so a reviewer sees each weaker spec.

## Rules: RULES.br, what the program promises

`RULES.br` says what the program must do: a project's (next to `brine.toml`) is
for the main files in `src/`, and otherwise one next to the main file is. Building
a program checks the rules about the modules it imports; `brine check` and
`brine rules` check every rule, also one about a module nothing imports. A file
elsewhere (`repros/`, `tools/`) has no rules. People write it; agents write the code that keeps it. **Every build,
run, test and check proves every rule, or nothing is built.**

```python
# RULES.br
from pump import Pump, new_pump, dose_for     # the code the rules check
from rules.dosing import Settings             # rules/dosing.br: owned with the rules

rule "a dose is never negative and never more than one bolus" for p: Pump, reading: int:
    let d = dose_for(p, reading)
    prove 0 <= d <= p.settings.max_bolus

rule "a new pump has delivered nothing" for s: Settings:
    requires s.daily_limit > 0                # the inputs the rule is about
    let p = new_pump(s)                       # a claim can't call a function,
    prove p.delivered_today == 0              # so name the result first

rule "dosing never touches files, the network, processes or the clock":
    effects pump: none            # or `effects pump: console, clock`

rule "a sensor glitch can never crash the controller":
    proven pump.dose_for          # a module, `m.f`, or a method `m.Type.f`
```
* A rule is a block like a `test` whose inputs (`for x: T, ...`) can be any
  value of their types that meets its `requires`; struct invariants hold for
  them, as everywhere. Its body is checked and proven like a function's.
* **The code a rule covers can't stop the program or loop forever.** That is
  everything its body and its `proven` lines call, directly or not: every
  runtime check there must be proven away (E0607), it can't reach `panic`,
  `exit` or `unwrap()` (E0611), and every `while` loop and recursive cycle must
  be proven to terminate (E0615; simple loop bounds prove automatically, others
  use `decreases`).
* `effects m: ...` is decided over everything `m` calls (E0612). The effects
  are `files`, `console`, `processes`, `clock`, `environment`, `network`, `world`
  and `extern` (C code); `none` allows none of them. `environment` is
  `args()`, `getenv`, `os.pid()` and the CPU counts; `os.name()` and `os.arch()`
  are constants of the build, not effects.
* `brine rules approve` records the owner's approval in RULES.lock: a hash of
  each rule, of RULES.br's own definitions and of each file in `rules/`. An
  approved rule or file that changes or goes away (E0613) stops `--release`
  builds, `brine rules` and CI (the `CI` environment variable is set, as GitHub
  Actions and GitLab do) until it's approved again; dev builds, `check` and
  `test` only warn, so the owner can draft rules. A new rule only warns (W0003).
  Put RULES.br, `rules/` and RULES.lock under CODEOWNERS, so only the owner can
  approve.
* Imports of `rules.x` load `rules/x.br` next to RULES.br, from every module, so
  the code can use the owner's types (`Settings`) too.
* `brine rules` lists every rule as proven or not and approved or not (`--json`
  for tools). `--explain` renders the rules in plain English, mechanically, for
  the owner to check they say what was meant. `--receipt` writes a summary for a
  pull request, and `--base main` adds what the change approved.
* What's not covered: running out of memory or stack, and `extern fn` C code,
  which is trusted (and listed in the receipt).

## Modules

```python
import geometry            # loads geometry.br next to the main file
import util.strings as s   # loads util/strings.br
import ..common            # loads common.br from the directory above

let a = geometry.area(2.0, 3.0)
let p = geometry.Point(x=1, y=2)

from geometry import Point, area   # use these names directly
let q = Point(x=3, y=4)
```

Every module path starts at the main file's directory, in whichever module the
`import` is written. Each leading `..` goes one directory up: `import ..common`,
`from ..common import Thing`, `import ....shared.util` (two up), and the module
is named after its last part (`common`, `util`).

`from m import x` takes an item `m` defines or itself imports with `from`, so
a module can gather names for others (`m.x` finds the same item). Modules `m`
loads with `import` aren't passed on. A name can't be both
imported and defined in the same module.

## Tests

```python
test "clamp keeps values in range":
    assert clamp(15, 0, 10) == 10
    assert clamp(-5, 0, 10) == 0
```
`test` is a keyword only at the start of a top-level line (and `case` only at
the start of a line in a `match`), so both are fine as names elsewhere.
In a project, `brine test` runs the tests of every `.br` file next to the main
file and below, imported or not: the files `brine check` checks. `brine test
file.br` runs the tests of that file and of the modules it imports.
`brine test` runs each test in its own process, in parallel. `$BRINE` is set to the
`brine` running the tests, so a test can run the compiler. A test that runs longer
than 300 seconds is stopped and fails (`brine test --timeout <seconds>`; 0: no limit).

## C and Python interop

Calling out to C:

```python
extern fn rand() -> i32     # declare a C standard library function
extern fn puts(s: str) -> i32
```
Extern functions take integers, floats, bools and strings, and return integers,
floats, bools or nothing; the types must match the C declaration (`int` is
`i32`, `size_t` is `u64` on 64-bit targets and `u32` in WebAssembly). A `str`
reaches C as a NUL-terminated `const char *` copy that lives until the call
returns (a string containing a NUL byte panics). Strings can't be returned.

Exporting a verified brine library to Python, C, or Rust:

```python
export fn clamp_batch(xs: [int], lo: int, hi: int) -> [int]:
    requires lo <= hi
    ensures len(result) == len(xs)
    ensures forall i in 0..len(result): lo <= result[i] <= hi
    return par [max(lo, min(hi, x)) for x in xs]
```
Build with `brine build --lib --release file.br -o out/core` (or `--target lib`).
This emits a self-contained shared library (`.dll`/`.so`/`.dylib`, plus `.lib`
import library on Windows), a C11 header (`core.h`), and a zero-dependency typed
Python 3 module (`core.py`). Add `--static` for a static archive (`.a`),
`--emit-c-header` to explicitly request `.h`, `--emit-rust` for safe Rust edition
2024 bindings (`core.rs`), or `--emit-ts` for TypeScript/Bun FFI bindings (`core.ts`).
For browser, Edge, Node.js, or Bun WebAssembly modules, run
`brine build --target wasm --emit-ts file.br -o out/core.wasm` to emit a standalone
WASI reactor `.wasm` and typed TypeScript loader (`core.ts`). Supported types are
scalars (`i8..i64`, `u8..u64`, `int`, `f32`, `float`, `bool`), `str`, flat structs
of scalar fields (`Order`), flat arrays `[T]` (including `[Order]`), `()`, and
`Result[T, str]` return values (`E0710` otherwise). Every `struct invariant` and
`requires` clause (including pure predicates and `forall`) is enforced automatically
at the FFI boundary, input arrays are passed as zero-copy copy-on-write views,
returned arrays come back as zero-copy `BrineArray` buffers (`memoryview` /
`__array_interface__` / `Sequence`), and native `--lib` builds isolate panics
(including in `par` workers) into status `3` without killing the host (on
`wasm32-wasip1`, where C `setjmp` is unavailable, unverified panics abort via
WASI `proc_exit` and are caught as a JS `Error` by the generated TypeScript
loader).

## Spec locking & agent workflows

- `brine check --proven --json --fail-fast`: fast incremental proof check (~10 ms warm) emitting flat schema-v1 JSONL (`error_code`, `file`, `line`, `col`, `rule_id`, `obligation_kind`, `counterexample_witness`, `suggested_fix`).
- `brine check --report --json` and `brine explain <CODE> --json`: structured proof coverage and error documentation.
- `brine lock` / `brine verify-lock`: compute and verify SHA-256 digests of `RULES.br`, `rules/`, `# @locked` contract surfaces, and `# @locked-start`..`# @locked-end` blocks in `brine.lock` (`E0616`).
