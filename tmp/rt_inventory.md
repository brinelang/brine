# Runtime inventory: what it takes to drop C

Research notes for porting `runtime/` to brine. Line numbers are from the
`perf/nbody-avx512` checkout (HEAD 96da0fa). Sizes: `brine_rt.c` 7334 lines,
`brine_math.c` 4667, `brine_rt.h` 1040, `brine_cpu.c` 58.

How the runtime gets into a program today: `driver.br` embeds the three files
(`RT_H`, `RT_C`, `RT_M`, and `CPU_C` at `compiler/driver.br:28`), writes them
into a cache directory keyed by a hash of their text plus the C compiler and
flags, and runs `cc -std=c11 -fno-strict-aliasing -ffp-contract=off -w -O2|-O3 -c brine_rt.c`
(`compiler/driver.br:729-761`, flags at `:805`). It links with
`-lws2_32 -lshell32` on Windows and `-lm -lpthread -ldl` elsewhere
(`compiler/driver.br:605-606`). The native backends already write their own
COFF or ELF64 objects (`compiler/obj.br:1-3`). Only the runtime object and the
final link still need `cc`. WebAssembly always goes through the C backend and
wasi-sdk clang (`compiler/driver.br:807-823`).

A quick symbol dump makes the dependency concrete. Compiling `brine_rt.c` with
MinGW gcc -O2 gives an object that **exports 483 functions (290 `brine_x_*`,
193 other `brine_*`) and imports**:

- **libgcc**: `__divti3 __modti3 __udivti3 __umodti3 __divmodti4 __udivmodti4`
  (128-bit division), `__fixdfti __fixsfti __fixunsdfti __fixunssfti __floattidf
  __floattisf __floatuntidf __floatuntisf` (128-bit/float conversions),
  `__popcountdi2`, `___chkstk_ms`.
- **C runtime (msvcrt/ucrt)**: `malloc calloc realloc free memcpy memmove memset
  memcmp memchr strlen strcmp strncmp strchr strrchr strstr strpbrk strdup
  wcslen wcschr wcscmp wcsrchr atoi atoll strtod snprintf vsnprintf fprintf
  vfprintf fputs fputc fwrite fread fflush fclose ferror setvbuf getenv exit
  _exit abort signal sqrt sqrtf fmod fmodf round roundf strerror _errno _fileno
  _setmode _putenv _stricmp _wfopen __acrt_iob_func`, plus `main` (the runtime
  calls the program's `main`, see §1.16).
- **kernel32**: 66 functions, listed per section below.

(WSL wasn't usable from this session, so the Linux list below comes from
reading the source.)

---

## 1. Sections of brine_rt.c

| # | Section (`/* ====` header) | Lines | Size |
|---|---|---|---|
| 0 | includes, Winsock lazy-load shims, `_Static_assert`s | 1-99 | 99 |
| 1 | platform layer | 100-219 | 120 |
| 2 | globals | 220-227 | 8 |
| 3 | panics (+ stack overflow) | 228-367 | 140 |
| 4 | memory | 368-706 | 339 |
| 5 | strings | 707-915 | 209 |
| 6 | unicode (+ most string methods, int/float parsing) | 916-1720 | 805 |
| 7 | arrays | 1721-1954 | 234 |
| 8 | maps | 1955-2169 | 215 |
| 9 | string builder (+ float formatting, printing) | 2170-2479 | 310 |
| 10 | misc | 2480-2500 | 21 |
| 11 | thread pool | 2501-2704 | 204 |
| 12 | reductions | 2705-2978 | 274 |
| 13 | GPU | 2979-4359 | 1381 |
| 14 | world: transport | 4360-4830 | 471 |
| 15 | world: API | 4831-5276 | 446 |
| 16 | init / shutdown | 5277-5425 | 149 |
| 17 | files and processes | 5426-5629 | 204 |
| 18 | stdin (+ getenv, `run`) | 5630-5921 | 292 |
| 19 | the os module (+ processes, + native entry points) | 5922-7334 | 1413 |

### 1.0 Header block (1-99)
- Feature macros `_POSIX_C_SOURCE`, `_DEFAULT_SOURCE` (for `MAP_ANONYMOUS`,
  `MAP_NORESERVE`), `_DARWIN_C_SOURCE`.
- Windows: `winsock2.h ws2tcpip.h windows.h winternl.h`. Winsock is **loaded at
  first use** (`br_ws_start`, 54-67): `LoadLibraryA("ws2_32.dll")` and
  `GetProcAddress` for 14 functions, kept as function pointers behind
  `#define`s (31-53). It uses `__typeof__` and `__builtin_bswap16/32` for
  `htons`/`htonl`.
- WASI: defines `BR_WASM` (68-75). POSIX: `pthread dlfcn unistd time signal
  sys/mman sys/socket netinet/in netinet/tcp arpa/inet netdb`.
- `#include "brine_math.c"` (93).
- `_Static_assert`s on the layouts generated code hardcodes (96-98): `brine_arr.data`
  at 48, `brine_map.keys` at 48 and size 88, `brine_map_ty` 80 bytes, `brine_sb` 24 bytes.

### 1.1 Platform layer (100-219)
Mutex, condition variable, thread, ncpu, sleep and socket typedefs.
- Win32: `CRITICAL_SECTION` (`InitializeCriticalSection`, `Enter/Leave/TryEnterCriticalSection`),
  `CONDITION_VARIABLE` (`InitializeConditionVariable`, `SleepConditionVariableCS`,
  `WakeAllConditionVariable`), `CreateThread` with `STACK_SIZE_PARAM_IS_A_RESERVATION`
  and a 64 MiB stack (`BR_STACK`, 104), `WaitForSingleObject`, `CloseHandle`,
  `GetSystemInfo`, `Sleep`.
- POSIX: `pthread_mutex_*`, `pthread_cond_*`, `pthread_attr_setstacksize` +
  `pthread_create`/`pthread_join`, `sysconf(_SC_NPROCESSORS_ONLN)`, `nanosleep`, `close`.
- WASM: no-ops; `br_cond_wait` aborts (151-171).
- Thread start goes through a trampoline (`br_tramp`, malloc'd) that calls
  `br_stack_enter`, then `fn(arg)`, then `br_heap_exit`, then `br_stack_leave`.
  So it needs a **function pointer called from the OS thread entry**, under the
  OS calling convention (`DWORD WINAPI`, or `void*(*)(void*)`).

### 1.2 Globals (220-227)
`br_io_mu`, `br_argc/argv`, `br_rank/size/local_rank`. Mutable process-wide state.

### 1.3 Panics (228-367)
- `brine_panic_at`, `br_panicf` (C **varargs** + `vsnprintf` with `%lld`, `%.*s`),
  `brine_panic_idx/ovf/str`, `brine_assert_fail`, `brine_exit`, `brine_unreachable`.
- The first panic wins through `__atomic_exchange_n(&br_panicking)`. Other
  threads park forever in `br_park` (loops on `br_sleep_ms(1000)`).
- Output: `fprintf(stderr)`, `fflush`, `exit(101)`, `_exit(101)`, `abort`.
- **Stack overflow** (278-351):
  - Win32: `AddVectoredExceptionHandler(1, br_on_exception)`, testing for
    `EXCEPTION_STACK_OVERFLOW`, plus `SetThreadStackGuarantee(64 KiB)` per thread.
    The handler is a `LONG CALLBACK (EXCEPTION_POINTERS*)`.
  - POSIX: `sigaction(SIGSEGV/SIGBUS, SA_SIGINFO|SA_ONSTACK)`, with an alternate
    stack per thread (`sigaltstack`, malloc'd, at least `SIGSTKSZ`). The handler
    reads `siginfo_t.si_addr` and compares it with a **`__thread` stack-top
    pointer** (`br_stack_top`, 312). Otherwise it calls `signal(sig, SIG_DFL)`.
  - WASM: exports `brine_flush` via `__attribute__((export_name))` so the JS
    runner can flush stdout after a trap (306-309).

### 1.4 Memory (368-706): **hot**
A custom small-object allocator: 12 size classes up to 256 bytes (`BR_SMALL`,
`BR_NCLASS`), 64 KiB chunks cut from a 64 GiB reserved range (`BR_RESERVE = 1<<36`).
Each thread has free lists. A thread that frees much more than it allocates
hands batches to a global stack under `br_heap_mu`.
- Reservation: Win32 `VirtualAlloc(MEM_RESERVE, PAGE_NOACCESS)`, then
  `VirtualAlloc(MEM_COMMIT)` per chunk. POSIX: `mmap(PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_NORESERVE)`,
  then `mprotect(PROT_READ|PROT_WRITE)` per chunk. WASM: everything goes to `malloc`.
- Blocks over 256 bytes, and every block when the reservation failed, go to
  libc `malloc`/`realloc`/`free` (`br_big`). `br_free`/`br_realloc` tell the
  two apart with a range check (`br_in_heap`).
- **Thread-local state** `br_heap_th` (free-list heads, counts, bump pointers,
  `in_par`, the `brine_drop` work list):
  - non-MinGW: `static _Thread_local br_heap_th br_th` (429).
  - MinGW gcc: `TlsAlloc`, then `NtCurrentTeb()->TlsSlots[key]` for a one-load
    fast path, falling back to `TlsGetValue`/`TlsSetValue` (406-430). The
    comment says MinGW's emulated TLS costs a library call per access.
- Atomics: `__atomic_fetch_add` on `br_heap_next` (chunk bump), `__atomic_load_n`
  on `br_batches`.
- Inlining control: `BR_HOT` is `always_inline` and `BR_COLD` is `noinline`
  (531-537). The fast paths of `br_alloc`/`br_free` are about 10 instructions
  with no frame.
- `#define free(p) br_free(p)` and `#define realloc` (622-623): from here on,
  every `free` in the file uses the brine heap.
- Exports: `brine_alloc`, `brine_free`, `brine_str_free`, `brine_box_new`,
  `brine_box_free`, `brine_arr_free`, `brine_drop`, `brine_rt_str/rl_str/rt_arr/rl_arr`.
- `brine_drop(p, fn)` (640-672) frees deep structures without deep recursion:
  past 200 nested frees it queues (object, **function pointer**) pairs. It is
  called with generated per-type drop functions.
- `BR_LIVE` leak counter, used only with `BRINE_LEAKCHECK` (`getenv`).

### 1.5 Strings (707-915): **hot**
`brine_str_new/concat/append`, `brine_str_add_byte_slow`, `brine_app_more`
(the appender's slow path), `brine_str_eq_long`, `brine_str_contains`, the
`brine_bytes[256]` table of immortal one-byte strings (812), `brine_str_slice`,
`brine_ord`, `brine_chr` (UTF-8 encode), `brine_s_find`/`find_from`,
`brine_s_split`. All pure computation on the brine heap. libc: `memcpy`,
`memcmp`, `memchr`.

### 1.6 Unicode (916-1720)
- Unicode 16.0 tables (916-1262): `br_case_run` upper/lower runs, special
  cases (`const char *to`, so pointers in static data), alpha and space
  ranges. Static read-only data with pointers, which needs relocations.
- Case mapping and classification, then the string methods: `split_ws`, `join`,
  `starts/ends_with`, `strip/lstrip/rstrip`, `replace`, `upper/lower`, `lines`,
  `count`, `bytes`, `chars`, `repeat`, `is_digit/alpha/space/alnum`.
- `brine_hash_long` (1514; wyhash-style `br_mum`, a 64×64→128 multiply through `__int128`).
- `brine_str_cmp`; integer parsing (`br_parse_128`, `brine_parse_i64/i128/u128`,
  `brine_try_parse_int`), using `__int128` arithmetic.
- **Float parsing** (1606-1720): Clinger's fast path (`br_dec_fast` with an
  exact powers-of-ten table). Everything else goes to **libc `strtod`**
  (1697), which is correctly rounded but differs by platform library.
- Pure computation apart from `strtod`.

### 1.7 Arrays (1721-1954)
`brine_arr_new` (small data in the brine heap, else `calloc`), `brine_bytes_new`
(16 bytes of slack for the byte idioms), `brine_bits_new`, `brine_arr_unique`
(copy on write, calls the element `retain` function pointer), `br_arr_reserve`,
`push/pop/pop_at/insert/extend/concat/reverse/clear/slice`, `brine_cstr`, and
`brine_arr_sort`: a merge sort with a generated `int (*cmp)(const void*, const void*)`
comparator (1919-1940). Pure apart from `memcpy`/`memmove`/`calloc`.

### 1.8 Maps (1955-2169)
An insertion-ordered open-addressing map: `new/free/reindex/resize/unique/lookup/find/at/at_mut/
val_mut_slow/set/remove/keys/values/eq`. Calls the hash, key-eq, value-eq and
retain/release **function pointers** from `brine_map_ty`. Pure.

### 1.9 String builder (2170-2479): **hot (printing)**
- `brine_sb_init/cat/str/repr_str/i64/u64/i128/u128/f64/f32/bool/fmt_*`, `pad`,
  `group`, `finish`.
- **Integer formatting goes through `snprintf("%lld")`/`"%llu"`/`"%llx"`**
  (2214-2219, 2347, 2362). 128-bit values use a hand-written loop.
- **Float formatting** `br_fmt_float` (2253-2329): the shortest form that reads
  back, Python `repr` style. It tries precisions 15..17 (6..9 for f32) with
  **`snprintf("%.*e")`** and reads each back with `br_dec_fast` or **`strtod`**
  (`br_digits`, 2255-2272). So it relies on libc's correctly rounded `%e` and
  `strtod`. `{:f}`, `{:e}`, `{:g}` with a precision use `snprintf("%.*f"/"%.*e"/"%.*g")`
  into a 400-byte buffer (2370-2386). A port needs an exact float-to-decimal
  algorithm (Ryū or Grisu with a fallback, or a bignum `%f` for large values)
  and an exact decimal-to-float one (Eisel-Lemire plus a big-decimal fallback).
- Output: `brine_out_sb`/`err_sb`/`print_sb`/`eprint_sb`/`flush` write through
  **C stdio** (`fwrite(stdout)` into a 64 KiB `setvbuf` buffer, `fflush`) under
  `br_io_mu`. Line flushing happens when stdout is a pipe or terminal
  (`br_stdout_streams`: Win32 `GetStdHandle`, `GetFileType`, `GetConsoleMode`;
  POSIX `fstat`, `S_ISFIFO`/`S_ISSOCK`, `isatty`).

### 1.10 Misc (2480-2500)
`brine_clock`: Win32 `QueryPerformanceFrequency/Counter`, POSIX
`clock_gettime(CLOCK_MONOTONIC)`. `brine_arg`, `brine_args`.

### 1.11 Thread pool (2501-2704)
- One global job slot, workers that spin (20000× `pause` on x86 via
  `__builtin_ia32_pause`, or `yield` inline asm on AArch64, 2555-2561) and then
  sleep on a condition variable. Many `__atomic_*` operations with SEQ_CST, ACQUIRE
  and RELEASE ordering.
- `brine_par_run(lo, hi, nchunks, fn, ctx)`, `brine_par_tasks`,
  `brine_first_stopped/found`, `brine_par_chunks`, `brine_mt` (a global int that
  generated code reads to choose locked or plain refcount updates), and the
  `BRINE_THREADS` env var.
- The callbacks are generated `brine_chunk_fn(ctx, chunk, lo, hi)` and
  `brine_task_fn(ctx, idx)`.

### 1.12 Reductions (2705-2978)
Deterministic tree folds for `par sum/product/min/max/any/all`. A C macro
expands combine functions per value kind (`BR_COMB_INT/FLOAT/ORD`, 2714-2755),
`br_comb_pick(op, vk)` picks one, and the folding calls generated
`brine_leaf_fn` callbacks. Uses checked `brine_add_*`/`brine_mul_*` from the
header. Pure apart from the pool.

### 1.13 GPU (2979-4359)
- Shared policy (2979-3118): `getenv(BRINE_GPU, BRINE_GPU_LOG)`, logging with
  `vfprintf`, and `snprintf` of `%.3f`/`%.0f` in messages.
- **Metal** (3119-3439, `__APPLE__`): `dlopen("/usr/lib/libobjc.A.dylib")` plus
  the Foundation and Metal frameworks, then `dlsym` for `objc_getClass`,
  `sel_registerName`, `objc_msgSend`, `objc_autoreleasePoolPush/Pop` and
  `MTLCreateSystemDefaultDevice` (3188-3201). Each Objective-C message is
  **`objc_msgSend` cast to a different function-pointer type** (`BR_OBJC`
  macro, 3155): the call ABI varies by argument and return types, including
  struct arguments (`br_mtl_size`) passed by value.
- **CUDA** (3440-3603): `LoadLibraryA("nvcuda.dll")`/`GetProcAddress`, or
  `dlopen("libcuda.so.1")`/`dlsym`, for 20 driver entry points (`cuInit`,
  `cuModuleLoadDataEx`, `cuMemAlloc_v2`, `cuLaunchKernel`, ...), all called
  through function pointers. `cuLaunchKernel` takes 11 arguments, so stack
  arguments are needed under both ABIs.
- Device startup runs on a background thread (`br_gpu_init_main`), and
  `br_gpu_settle` waits for it before exit (3604-3669).
- copies (3670-3948), policy (3949-4177; cost model, timing with `brine_clock`),
  GPU reductions (4178-4359). Pure logic plus `memcpy`.
- Exports `brine_par_for(k, ctx, n, fn)` and `brine_par_reduce(...)`. The
  kernels themselves (PTX, MSL) are already generated in brine (`ptx.br`, `msl.br`).

### 1.14 World: transport (4360-4830)
Multi-process `world` over TCP. Message queues per peer, with a **receiver
thread per peer** (4823).
- Sockets: `getaddrinfo/freeaddrinfo/socket/connect/bind/listen/accept/
  setsockopt(TCP_NODELAY, SO_SNDBUF, SO_RCVBUF)/send/recv/close(socket)`. On
  Windows they are lazy-loaded Winsock pointers; `send` uses `MSG_NOSIGNAL`
  where it exists (4444-4450).
- `signal(SIGABRT, br_abort_flush)` and `signal(SIGPIPE, SIG_IGN)` (4736-4740).
  stderr gets a `setvbuf` buffer when there is more than one rank.
- Env: `BRINE_RANK`, `BRINE_WORLD_SIZE`, `BRINE_PEERS`, removed again with
  `unsetenv`, or `_putenv` + `SetEnvironmentVariableA` on Windows (4708-4716).
- WASM: one rank only (4658-4665).

### 1.15 World: API (4831-5276)
`brine_world_rank/size/barrier/shift/shift_edge/exchange/bcast/gather/
reduce_i64/reduce_f64/reduce_arr` and `br_world_finish`. Encodes and decodes
values described by type strings (`const char *d`/`ed`). Pure on top of 1.14.

### 1.16 Init / shutdown (5277-5425)
- Windows: its own `CommandLineToArgvW` (`br_split_cmdline`, 5284-5340, to
  avoid loading shell32), `GetCommandLineW`, `WideCharToMultiByte(CP_UTF8)`,
  `_setmode(_fileno(stdout/stderr), _O_BINARY)` and `SetConsoleOutputCP(CP_UTF8)`.
- **`main` runs twice**: `brine_rt_init` (5377) first starts a 64 MiB thread
  whose body calls the program's **`main(argc, argv)` again** and then `exit()`s
  the process (5364-5390). On that second entry it sets up the heap, the
  mutexes, the GPU, stdout buffering (`setvbuf` 64 KiB), line mode and the world.
- `brine_rt_shutdown`: frees process handles, flushes, settles the GPU,
  finishes the world, and prints the leak count.

### 1.17 Files and processes (5426-5629)
`br_grow`, `br_cstr`, `br_strf` (**varargs + vsnprintf**),
`brine_str_from_utf8` (validation, pure), `brine_read_file`,
`brine_os_read_bytes`, `brine_write_file`, `append_file`, `write_bytes`,
`append_bytes`. Uses C stdio `fopen`/`_wfopen` (Windows, after
`MultiByteToWideChar`), `fread`, `fwrite`, `fclose`, `ferror`, `stat`, and
`errno`/`strerror` for messages.

### 1.18 Stdin (5630-5921)
- Its own stdin buffer. It reads with `read(0)`, or on Windows with `ReadFile`, or
  with `ReadConsoleW` for a console (UTF-16 to UTF-8, carrying surrogate pairs
  across reads).
- `brine_input`, `brine_read_stdin`, `brine_file_exists` (`GetFileAttributesW` or `stat`),
  `brine_getenv` (`GetEnvironmentVariableW` or `getenv`).
- `brine_run(argv, &code, &err)`: Win32 `CreateProcessW` + `WaitForSingleObject`
  + `GetExitCodeProcess`, building the command line with its own quoting.
  POSIX: `posix_spawnp`, `waitpid` and `environ`.

### 1.19 The os module (5922-7160) and native entry points (7161-7334)
- Directory listing: `FindFirstFileExW(FindExInfoBasic)/FindNextFileW/FindClose`,
  or `opendir/readdir/closedir`. Also `is_dir/is_file` (`GetFileAttributesW`/`stat`),
  `make_dir` (`CreateDirectoryW`/`mkdir`), `remove_file` (`DeleteFileW`/`unlink`),
  `rename` (`MoveFileExW`/`rename`), `cwd`/`set_cwd` (`Get/SetCurrentDirectoryW`, or
  `getcwd`/`chdir`), `exe_path` (`GetModuleFileNameW`; `_NSGetExecutablePath`
  + `realpath`; `readlink("/proc/self/exe")`), `temp_dir` (`GetTempPathW`/`TMPDIR`),
  `abs_path` (`CreateFileW` + `GetFinalPathNameByHandleW`, or `realpath`).
- `os_name`/`os_arch` come from compile-time `#if`s (6383-6430).
  `pid`/`cpu_count`/`thread_count`, `sleep` (`Sleep` in pieces, or `nanosleep`
  retried on `EINTR`). `is_terminal` (`GetConsoleMode`, an MSYS pty check through
  `GetFileInformationByHandleEx(FileNameInfo)`, `isatty`). `enable_ansi`
  (`SetConsoleMode`). `free_ports` (bind to port 0, then `getsockname`).
- Processes (6577-7160): `brine_os_spawn`, `wait`, `poll`, `kill` and `output`.
  Win32: `CreateProcessW` with inherited handles, temp files for captured output
  (`CreateFileW`, `SetFilePointer`, `ReadFile`), `DuplicateHandle`,
  `TerminateProcess`, `GetEnvironmentStringsW`, `GetTickCount`,
  `GetSystemDirectoryW`/`GetWindowsDirectoryW` (to find executables),
  `CompareStringOrdinal`, `FormatMessageW`. POSIX: `posix_spawnp` with
  `posix_spawn_file_actions_addopen` and `posix_spawnattr_setsigdefault/setflags`,
  `waitpid(WNOHANG)`, `kill`, `poll`, `pipe`.
- **Native entry points** (7161-7334): ordinary non-inline copies (`brine_x_<name>`)
  of every `static inline` helper in `brine_rt.h`, plus 128-bit helpers that
  take values by pointer (`BR_X_COMMON128`, `BR_X_W128`). This block exists
  because native code can't call into C header inlines; it should disappear in a
  brine runtime that the native backends can inline.

---

## 2. ABI surface: what generated code calls

Mechanism: the IR has `Op.Call` with `b = 1` marking a "runtime helper"
(`compiler/ir.br:165-172`). `FB.rt`/`rt_void` emit it (`compiler/ir.br:736-742`);
`FB.call`/`call_void` emit ordinary calls (`:727-735`). The C backend calls
`brine_<name>` (a header inline). The x86-64 and AArch64 backends call
`brine_x_<name>` (`compiler/x64.br:1199-1200`, `compiler/a64.br:727`), and pass
i128/u128 values by pointer (`wide_rt_helpers`, `compiler/x64.br:229-239`).

There are **230 distinct `"brine_..."` string literals** across `compiler/*.br`:
172 in `lower.br`, 30 in `x64.br`, 19 in `a64.br`, 13 in `ra.br`. On top of
those come the formatted names `f"brine_{op}_{ty}"`, `f"brine_conv_{a}_from_{b}"`,
`f"brine_f_{name}{suf}"`, `f"brine_os_{f}"` and `f"brine_world_reduce_{..}"`
(`compiler/lower.br:4923, 5344-5360, 5931-5993, 6308-6378, 6409, 6598`), and the
string methods named in `compiler/types.br:227-300` (`brine_s_find`, `split`, ...).
The runtime exports 483 functions.

### 2a. Header inlines, called as `brine_x_*` natively (b = 1). 290 wrappers.
| Group | Names | Count |
|---|---|---|
| refcount | `str_retain/release`, `arr_retain/release`, `map_retain/release`, `box_retain`, `box_dec` | 8 (**inlined by x64** and a64, `inline_rc`, `compiler/x64.br:1097-1157`; only the free call goes out to `brine_str_free/arr_free/map_free`) |
| strings | `str_add`, `str_add_byte`, `str_reset`, `str_eq`, `str_at`, `str_byte`, `app_open/byte/close`, `hash_str` | 10 |
| arrays | `arr_push_in/pop_in/clear_in`, `arr_shl/copy/rotl`, `bytes_rev/shl/rotl/copy` (`bytes_rev/rev0/rotl/copy` inlined by x64, 1181-1191; `arr_unique` inlined, 2748) | 10 |
| maps | `map_probe`, `map_val`, `map_val_mut`, `map_has`, `hash_u64/mix/u128` | 7 |
| checked ints | `add/sub/mul/shl/shr/div/mod/fdiv/fmod/abs/neg` × 8 widths, of which 105 exported (most `add/sub/mul` become `AddO/SubO/MulO` IR ops; `/` and `%` are inlined by x64 `int_div`, PR #20) | 105 |
| conversions | `conv_<T>_from_{i64,u64,i128,u128,f64}` | 50 |
| 128-bit | `i128_/u128_{add,sub,mul,div,rem,shl,shr,neg,cmp,from_*,to_*}`, `parse_i128/u128`, `sb_i128/u128`, `sb_fmt_i128/u128` | 30 + 6 |
| math | `f_{sqrt,sin,...,fabs}{,f}`, `f_pow/atan2/hypot{,f}`, `f_fmod{,f}`, `f_fmin/fmax{,f}` (`sqrt` inlined as `sqrtsd`) | 56 |
| bits/misc | `popcnt/clz/ctz_u64/u128`, `idx`, `par_plan` | 8 |

### 2b. Out-of-line runtime functions (ordinary calls), by section
- **memory** (8): `brine_alloc`, `brine_free`, `brine_box_new`, `brine_box_free`,
  `brine_str_free`, `brine_arr_free`, `brine_map_free`, `brine_drop`; plus the
  element callbacks `brine_rt_str/rl_str/rt_arr/rl_arr/rt_map/rl_map` taken as
  **addresses** (stored in `brine_arr.retain/release` and `brine_map_ty`).
- **panics** (6): `panic_at`, `panic_idx`, `panic_ovf` (from `IdxChk`/`AddO` cold stubs in
  x64/a64), `panic_str`, `assert_fail`, `unreachable`, `exit`.
- **strings** (~35): `str_new`, `str_concat`, `str_contains`, `str_cmp`,
  `str_slice`, `str_from_utf8`, `ord`, `chr`, `cstr`, `cstr_free`, `start_chk`,
  `s_*` (24 methods), `parse_i64/f64`, `try_parse_int/float`.
- **arrays** (13): `arr_new`, `bits_new`, `bytes_new`, `arr_unique`, `arr_push`, `arr_pop_at`,
  `arr_insert`, `arr_extend`, `arr_concat`, `arr_reverse`, `arr_sort`, `arr_slice`.
- **maps** (7): `map_new`, `map_find`, `map_set`, `map_remove`, `map_keys`,
  `map_values`, `map_eq` (plus `map_at`, `map_at_mut`, `map_val_mut_slow` through the inlines).
- **string builder / IO** (~22): `sb_init/cat/str/repr_str/i64/u64/f64/f32/bool/
  fmt_i64/fmt_u64/fmt_f64/group/pad/finish`, `out_sb`, `err_sb`, `print_sb`,
  `eprint_sb`, `flush`, `input`, `read_stdin`.
- **parallel / GPU** (7): `par_run`, `par_tasks`, `par_chunks`,
  `first_stopped/found`, `par_for`, `par_reduce`.
- **world** (11): `world_rank/size/barrier/shift/shift_edge/exchange/bcast/gather/
  reduce_i64/reduce_f64/reduce_arr`.
- **files / os / process** (~35): `read_file`, `write_file`, `append_file`,
  `file_exists`, `getenv`, `run`, `clock`, `arg`, `args`, `os_*` (25).
- **init** (2): `rt_init`, `rt_shutdown` (generated `main`, `compiler/lower.br:664-676`).
- **data symbols** generated code references: `brine_mt` (an int, read inline by
  x64 refcounting, `compiler/x64.br:1137`) and `brine_bytes` (the 256 one-byte
  strings, behind `str_byte`/`str_at`). Native code also calls `memcpy`/`memset`
  for large `Copy`/`Zero` (`compiler/x64.br:3286, 3316`; `a64.br:1696, 1721`).

### 2c. Callbacks the runtime makes into generated code
All are C-ABI function pointers:
- `brine_elem_fn(void*)`: array and map element retain/release.
- the `brine_drop` finisher.
- the `arr_sort` comparator `int(*)(const void*, const void*)`.
- `brine_hash_fn`, `brine_eq_fn`, `brine_fmt_fn` (`br_hk_`, `br_kq_`, `br_vq_`,
  `br_kf_` helpers, `compiler/lower.br:2521-2541`).
- `brine_chunk_fn`, `brine_task_fn`, `brine_leaf_fn`.
- `main` itself (§1.16).

### 2d. Hot in typical programs
- **refcounting**: already inline in native code. The free path is a call.
- **allocation**: `brine_alloc`, `box_new`/`box_free`, `str_free`, `arr_free`,
  `drop`. binarytrees is bound by these (memory notes: 620 ms native against 477
  ms for C release).
- **string building**: `str_add_byte`, `app_byte` (the appender's fast path is
  in the header, so native code pays a call for every byte), `str_add`,
  `str_concat`, `sb_cat`, `sb_str`, `sb_i64` (which goes through `snprintf`).
- **maps**: `map_probe` through `brine_x_map_probe` with an indirect `keq`
  call. The C backend inlines `br_mf_*` with `keq` known. Also `hash_str` and
  `map_set`. wordfreq is bound by these (57 ms against 43 ms).
- **arrays**: `arr_push_in` (a header inline, so a call natively), growth
  through `br_arr_reserve`, `arr_unique` (inlined).
- **printing**: `print_sb`/`out_sb` take a lock and call `fwrite` and
  `memchr` on every line, plus `sb_f64`, whose shortest-repr loop makes up to
  three `snprintf` + `strtod` round trips per float.
- **math**: `f_sin/exp/log/pow` (an out-of-line musl copy; nbody uses `sqrt`, which is inline).

---

## 3. Shared data layouts (brine_rt.h, lower.br)

All 64-bit little-endian. On wasm32 a pointer sits in an 8-byte slot (`BR_P`,
`brine_rt.h:33-49`). Generated code hardcodes the offsets: `lower.br` loads
`arr.data` at 48 in about 20 places (`compiler/lower.br:640, 2103, 2259, 4174, ...`)
and `map.used` at 16 / `map.keys` at 48 (`:2128-2129, 5890-5891`). The debug
types repeat them (`:1589-1624`).

| Type | Layout (offset: field) | Notes |
|---|---|---|
| `brine_str` (`h:58-62`) | 0 rc (i64; <0 immortal), 8 len, 16 data[len+1] (NUL) | Block size `brine_str_size(n)` rounds up by at most 1/4 (`h:279-284`). The data can be read up to the end of the 8-byte word holding the NUL. Literals: rc = -1 (`compiler/lower.br:911-920`), padded the same way. |
| `brine_str1` (`h:368-372`) | rc, len, d[2] | The 256-entry `brine_bytes` table of immortal one-byte strings. |
| `brine_arr` (`h:66-74`) | 0 rc, 8 len, 16 cap, 24 esz, 32 retain fn, 40 release fn, 48 data | Constant arrays: rc = 1<<62, retain/release 0, data points just past the header (+56) (`compiler/lower.br:968-985`). Byte arrays (`narrow.br`) keep 16 bytes of slack. Stack arrays: header and elements in one frame slot (`:1977-2012`). |
| `brine_map_ty` (`h:85-96`) | 0 ksz, 8 vsz, 16 hash, 24 keq, 32 veq, 40 kfmt, 48 kretain, 56 krelease, 64 vretain, 72 vrelease | 80 bytes. Emitted as read-only data with relocations to `br_hk_/br_kq_/br_vq_/br_kf_` and the element functions (`compiler/lower.br:2509-2564`). |
| `brine_map` (`h:100-112`) | 0 rc, 8 len, 16 used, 24 cap, 32 nidx, 40 ty, 48 keys, 56 vals, 64 hashes (u64[]), 72 live (bool[]), 80 index (i64[]; -1 empty, -2 removed) | 88 bytes. Separate allocations for keys, vals, hashes, live and index. |
| `brine_box` (`h:115-118`) | 0 rc (<0 immortal), 8 tag, 16 union of variant fields | Recursive or large enums with payloads. Small ones are `{tag, union}` stored inline; payload-free enums are i32 (`compiler/lower.br:14-17, 1278-1301`). |
| `brine_sb` (`h:120-123`) | 0 p, 8 len, 16 cap | 24 bytes, a stack temporary. `p` comes from `brine_alloc`. |
| `brine_app` (`h:338-343`) | 0 data, 8 len, 16 room, 24 lim, 32 w0 | 40 bytes, the appender in a stack slot. The slow path returns `brine_app_st` (40 bytes) **by value** (a hidden sret pointer in both ABIs). |
| `brine_kernel` (`h:600-616`) | ptx, entry, where, kind, op, vk, ctx_size, ptrs, cost, cost64, comb, state, why | Emitted by `gpu_emit` (`compiler/lower.br:7475`). `state` is runtime-owned and mutable. |
| structs/tuples | C struct rules (`struct_lay`, `compiler/lower.br:1304-1317`) | i128/u128 align to 16. |
| Option / Result | Ordinary prelude enums (inline `{tag, union}` or boxed) | The runtime never sees them. Runtime calls that can fail return `bool` with out-pointers (`brine_read_file(path, &out)`, `brine_write_file(..., &err)`, `brine_try_parse_*(..., void *out)`), and lowering builds the Option or Result. |

Reference counting (`h:149-227`): a plain load+store increment when
`brine_mt == 0`, otherwise `lock xadd`/`lock sub`. A release frees without a
locked instruction when the count is 1. Native code copies this inline.

---

## 4. What brine can't express yet

Working assumption: the runtime would be "brine with a privileged dialect",
compiled only from `runtime/*.br`. Today's status:

1. **Raw pointers, address arithmetic, loads and stores of any width.**
   *Language:* none. `Ty` (`compiler/types.br:122-137`) has no pointer or
   function type. *IR:* everything is there already: `K.Ptr`, `Load`/`Store`
   with kind and offset, `Elem` (a + b·n), `SlotAddr`, `Global` (the address of
   a data or function symbol), `Copy`, `Zero` (`compiler/ir.br:150-164`). The
   lowering's own helpers already generate pointer code with them
   (`start_helper`, `fn_ptr`, `self.ld`; `compiler/lower.br:2521-2557`). So the
   missing piece is a surface syntax and checker rules (an internal `ptr`/`*T`
   type and `load[T](p, off)`/`store`), not backend work.
2. **Calling OS functions.** `extern fn` exists (`docs/QUICKREF.md:790-800`) but
   takes only ints, floats, bools and `str`, and returns ints, floats, bools or
   nothing (`compiler/check.br:458-497`, E0311). A `str` argument is copied to a
   NUL-terminated buffer by `brine_cstr` and freed with `brine_cstr_free`
   (`compiler/lower.br:5463-5492`), which is a runtime call itself. The OS API
   needs pointer arguments and results, out-parameters, structs by pointer,
   wide strings (UTF-16 for `*W` APIs), `__stdcall` (only a 32-bit issue; Win64
   has one convention), and on Linux `errno` (a TLS location through
   `__errno_location`). Linking: extern symbols are undefined symbols that `cc`
   resolves today. Without `cc`, the planned linker has to bind them to
   kernel32/ws2_32 imports (`__imp_` + IAT) or libc.so/libSystem.
3. **Function pointers and callbacks.** No function values in the language. The IR
   has `Global` of a function symbol plus `CallInd`, and lowering emits them
   for `elem_fns`, `map_ty`, par chunk functions and `drop`. The runtime needs
   to call through pointers it receives (comparators, chunk functions, map
   hooks, CUDA and Objective-C entry points from `GetProcAddress`/`dlsym`) and to
   hand brine functions to the OS (`CreateThread`/`pthread_create` entry,
   `AddVectoredExceptionHandler`, `sigaction` with `SA_SIGINFO`). Signal
   handlers on POSIX run on the alternate stack with only async-signal-safe
   calls.
4. **Atomics.** None in the language or the IR. The only atomic code natively
   is the inline refcount (`lock inc/dec`, `compiler/x64.br:1143-1148`). The
   runtime uses `load` (relaxed/acquire), `store` (relaxed/release), `exchange`,
   `fetch_add/sub`, `add_fetch`/`sub_fetch` and SEQ_CST loads, on i32 and i64
   (pool, heap, panics, GPU state, refcounts). AArch64 needs `ldar/stlr/ldadd`
   or LL/SC. New IR ops are needed (an `AtomicRMW`, a load and store with an
   ordering), plus the CPU spin hint (`pause`/`yield`).
5. **Thread-local storage.** None. Runtime uses: `br_th` (the per-thread heap,
   on the alloc/free fast path), `br_stack_top`, and errno. Options: an ELF TLS
   section (`PT_TLS`, `%fs:` relative under the local-exec model; the planned
   linker must support it), Windows implicit TLS (`_tls_index` +
   `gs:[0x58]`), or what MinGW does today: a `TlsAlloc` slot read from
   `TEB.TlsSlots` at `gs:[0x1480 + 8·k]`, one load. Native x64 code doesn't
   emit `fs:`/`gs:` segment prefixes today.
6. **Inline asm / CPU instructions.** `brine_cpu.c` uses `__get_cpuid`,
   `__get_cpuid_count` and `xgetbv` to choose `brine_main_base/v3/v4`. The x64
   backend already emits `cpuid` and `xgetbv` inline for its vector kernels
   (`cpu_level`, `compiler/x64.br:2101-2160`, cached in `__brx_cpu`), so a
   compiler intrinsic is straightforward. Also needed: `pause`/`yield`, and
   `NtCurrentTeb` (a `gs:[0x30]` load). `popcnt/clz/ctz` and `bswap` are already
   handled.
7. **Struct layout control.** brine structs already follow C rules
   (`struct_lay`), which is enough for most OS structs (`WIN32_FIND_DATAW`,
   `STARTUPINFOW`, `PROCESS_INFORMATION`, `struct stat`, `sigaction`,
   `addrinfo`, `posix_spawn_file_actions_t`). Missing: fixed-size inline arrays
   (`WCHAR name[MAX_PATH]`, `char sa_data[14]`), unions (`siginfo_t`,
   `sigaction`), opaque blobs of platform-dependent size
   (`pthread_mutex_t` is 40 bytes on glibc x86-64, 64 on macOS;
   `CRITICAL_SECTION` is 40), and per-OS layouts of `struct stat` and `dirent`
   (they differ between glibc and macOS, and between architectures).
   Runtime-owned headers (`brine_arr`, `brine_map`) are fine, since brine
   defines them.
8. **Varargs.** Only for C's own formatting (`br_panicf`, `br_strf`,
   `br_gpu_logf`; `vsnprintf`/`vfprintf`). The ported runtime can build messages
   with brine f-strings and the brine string builder, so no varargs are needed.
   The one variadic OS entry point that matters is `objc_msgSend`, which is not
   variadic at the ABI level (it's cast per call). Linux `open` with `O_CREAT`
   is variadic but needs nothing special on x86-64/AArch64 SysV for int
   arguments. On Darwin arm64, though, variadic arguments go on the stack, so a
   native macOS port has to match the prototype there.
9. **Mutable global state.** The language has only `const` at top level
   (`docs/QUICKREF.md:102-103`). The runtime object has 63 data/BSS symbols (heap
   base and next pointer, the class table `br_chunk_class[1<<20]` (a 1 MiB
   zeroed BSS array), the pool, the GPU state, `brine_mt`, `br_panicking`, the
   stdin buffer, and so on). The native objects already have `.data` (`SEC_DATA`,
   `compiler/obj.br:10`), but nothing in the language maps to it. BSS needs
   zero-fill support so the executable doesn't carry 1 MiB of zeros.
10. **Control over inlining and placement.** The allocator fast paths rely on
    `always_inline`/`noinline` and `__builtin_expect` (`brine_rt.c:531-537`,
    `brine_rt.h:19-27`). The perf goal requires the hot helpers (alloc and free
    fast paths, `app_byte`, `str_add_byte`, `arr_push_in`, `map_probe` with `keq`
    known) to be **inlined into user code across modules**. Today the native
    backend can't inline runtime code: it calls the `brine_x_` wrappers
    (memory notes: "fixed by the runtime port (inline brine helpers)").
11. **128-bit arithmetic without libgcc.** The runtime itself calls
    `__udivti3`/`__umodti3`/`__floatuntidf`/... (see the import list above).
    Native code calls `brine_x_u128_div`, which then calls libgcc. A brine
    runtime needs its own 128/64 and 128/128 division (`div` with an rdx:rax
    dividend on x86 works for 128/64) and its own conversions.
12. **No C runtime underneath.**
    - Windows: brine has to own the process entry (`mainCRTStartup` equivalent),
      stdio buffering, `exit` flushing, `malloc` for large blocks
      (`HeapAlloc`/`VirtualAlloc`), `memcpy`/`memset`/`memmove` (native code
      calls them, see §2b), `___chkstk_ms` for frames over 4 KiB (the x64
      backend emits no stack probes today; frame size is capped by
      `STACK_FN = 4096`, `compiler/lower.br:7983`, but the runtime may want
      bigger frames), and `strtod`/`snprintf` replacements.
    - Linux/macOS: libc is the system interface, so calling it is fine, but
      without a C toolchain there is no `crt1.o`/`crti.o`. brine needs its own
      `_start` that calls `__libc_start_main` (glibc) or relies on dyld's `LC_MAIN`
      (macOS), and must produce `PT_INTERP`/`DT_NEEDED`/PLT/GOT, or go fully
      static with raw syscalls (feasible on Linux, not on macOS).

---

## 5. brine_math.c

- **Contents**: musl 1.2.5 libm, double precision only, public names
  `brine_m_{exp, exp2, log, log2, pow, sin, cos, tan, atan, atan2, asin, acos,
  expm1, sinh, cosh, tanh, log10, log1p, hypot, cbrt}` (20 functions;
  `scripts/gen_math.py:7-8`). Private helpers: `scalbn`, `__sin/__cos/__tan`
  kernels, `__rem_pio2`, `__rem_pio2_large` (Payne-Hanek), `__expo2`,
  `__math_{oflow,uflow,xflow,divzero,invalid}`. Data tables: `__exp_data`,
  `__log_data`, `__log2_data`, `__pow_log_data` (`gen_math.py:11-30`). f32
  variants go through f64 (`brine_rt.h:759-788`).
- **Not in it**: `sqrt`, `floor`, `ceil`, `round`, `fabs`, `fmod` come from the
  platform libm (`BR_MATH1`, `brine_rt.h:750-757`; `fmod` at `:790-791`;
  imported as `sqrt sqrtf fmod fmodf round roundf`). These are exactly
  specified by IEEE (sqrt) or easy to write (`floor`/`ceil`/`round`/`fabs` with
  SSE4.1 `roundsd` or bit tricks; `fmod` needs an exact loop as in musl
  `fmod.c`). **No float formatting or parsing** lives here; that is in
  `brine_rt.c` and uses libc (§1.6, §1.9).
- **Generation**: `python scripts/gen_math.py <musl>/src/math runtime/brine_math.c`.
  It concatenates nine groups of musl files in order, strips includes, renames
  public, internal and file-static names (`br_m_<file>_<name>`) with
  `#define`/`#undef`, makes `hidden` functions and data `static`, sets
  `BR_M_FMA 0`/`WANT_ROUNDING 1`/`TOINT_INTRINSICS 0`, and adds a prelude of
  musl's `libm.h` macros (`asuint64`/`asdouble` through unions, `EXTRACT_WORDS`,
  `fp_barrier`/`fp_force_eval` through `volatile`, `predict_true`) plus
  `#pragma ... fp-contract=off` (`gen_math.py:96-200`).
- **Portability to brine**: pure computation. No OS calls, no allocation, no
  global mutable state; only read-only tables. Constructs that need a mapping:
  - bit casts double↔u64 and float↔u32 (unions; brine needs `f64.bits()`/`f64.from_bits()`
    or equivalent intrinsics, which the IR's `FConst`/`Load` can already do through memory).
  - `goto` (4 uses: `recompute` in `__rem_pio2_large`, `medium` in `__rem_pio2`)
    has to become loops.
  - signed and unsigned 32/64-bit wrapping arithmetic and shifts (brine checks
    overflow by default; the port must use wrapping ops).
  - `volatile` barriers (`fp_barrier`, `FORCE_EVAL`) exist to raise FP
    exceptions and stop constant folding. brine doesn't expose FP flags, so they
    can mostly be dropped, as long as brine's own optimizer never folds or
    reorders float arithmetic (it must keep `fp-contract=off` semantics: no
    FMA, no reassociation).
  - arrays of structs in rodata (`exp_data.tab`, `pow_log_data.tab`) and the
    `int32_t ipio2[]`/`double PIo2[]` tables in `__rem_pio2_large`.
  - `double_t` = `double` (no x87 excess precision).

  Bit-exact results against the current C build are testable. Speed should be
  about equal if brine's native code gets scalar f64 right; the musl code is
  table-driven, branchy, with no vectorization.

---

## 6. WebAssembly and GPU parts

### WebAssembly (`BR_WASM`, `__wasi__`)
- Built by wasi-sdk clang with `--target=wasm32-wasip1` and 128-bit SIMD
  (`compiler/driver.br:807-823`). The generated program is C (`ir_c.br`); the
  native backends don't target wasm.
- 25 `#if`s in `brine_rt.c`: one thread (locks are no-ops, `par` runs inline,
  `br_cond_wait` aborts), no reserved heap (everything goes to wasi-libc
  `malloc`), no sockets, no processes or spawn (`brine_run`/`os.spawn` fail), a
  single `world` rank, `brine_wasm_flush` exported for the JS runner, `nanosleep`.
- WASI preview-1 imports the JS runners implement (`runtime/brine_web.js`,
  `runtime/brine_wasi.mjs`): `args_get`, `args_sizes_get`, `environ_get`,
  `environ_sizes_get`, `clock_res_get`, `clock_time_get`, `fd_close`,
  `fd_fdstat_get`, `fd_fdstat_set_flags`, `fd_prestat_get`,
  `fd_prestat_dir_name`, `fd_read`, `fd_seek`, `fd_write`, `poll_oneoff`,
  `proc_exit`, `random_get`, `sched_yield`. The file APIs used through
  wasi-libc (`fopen`, `stat`, `opendir`, ...) map to `path_open`,
  `path_filestat_get` and friends, which the web runner doesn't implement
  (opening a file fails there).
- Pointers are 4 bytes; generated layouts keep 8-byte pointer slots (`BR_P`).
  A brine runtime for wasm would need the planned brine wasm backend (plan step
  5), with the same 8-byte-slot convention, and direct `wasi_snapshot_preview1`
  imports instead of wasi-libc. The libc pieces used under wasm are malloc,
  stdio and strtod/snprintf.

### GPU (CUDA, Metal)
- The device code is already brine-generated text: PTX (`compiler/ptx.br`) and MSL
  (`compiler/msl.br`), embedded as strings in `brine_kernel.ptx`. No C there.
- The host side (§1.13, ~1400 lines) needs:
  - dynamic loading: `LoadLibraryA`/`GetProcAddress` (nvcuda.dll) or
    `dlopen`/`dlsym` (libcuda.so.1, libobjc, Foundation, Metal). On Linux that
    means linking libdl/libc dynamically.
  - **calls through function pointers loaded at run time**, with C ABI
    signatures: up to 11 arguments for `cuLaunchKernel`; `void **` argument
    arrays; out-pointers.
  - Metal: `objc_msgSend` cast to many signatures, including by-value
    `MTLSize` structs (3× u64, 24 bytes). On arm64 that goes in x0-x7 by
    composite rules; on x86-64 macOS it goes on the stack, and that path is
    `#if __APPLE__` only. Also NSString round-trips (`stringWithUTF8String:`,
    `UTF8String`), autorelease pools, and `gpuAddress` (Metal 3).
  - a background init thread, a mutex and condition variable, `brine_clock`, `memcpy`.
- Everything else (cost model, policy, copies, reduction trees, logging) is
  ordinary logic and portable once the language has pointers and atomics.

---

## Biggest obstacles

1. **Cross-module inlining of runtime fast paths into user code.** The perf bar
   (C release, where gcc inlines the header) is unreachable while native code
   calls `brine_x_*` for `app_byte`, `str_add_byte`, `arr_push_in`,
   `map_probe`+`keq`, and `brine_alloc`/`box_new`/`box_free`. The runtime must
   be IR the backends can inline (with `always_inline`/cold hints), not a
   separately compiled object.
2. **A privileged low-level dialect**: pointers and typed loads and stores, function
   pointers (taking addresses, calling them, exporting brine functions as C-ABI
   callbacks for threads and exception or signal handlers), mutable globals and
   BSS, unions and fixed arrays in structs, and wrapping arithmetic. The IR
   already supports most of this; the front end has none of it.
3. **Atomics and TLS** need new IR ops and backend codegen on x64 and a64
   (lock-prefixed RMW, xchg, orderings, `ldar/stlr`), plus TLS access (`fs:`/`gs:`
   segment loads, ELF `PT_TLS` or Windows TLS slots) on the allocator's fast
   path. The current MinGW TEB-slot trick is the cheapest on Windows.
4. **Float formatting and parsing without libc**: shortest round-trip printing
   (Ryū or similar), `%.Nf`/`%.Ne`/`%.Ng` for any precision, and correctly
   rounded `strtod` (Eisel-Lemire + a bignum fallback). Output must stay
   byte-identical to today's, which follows glibc/ucrt `printf` semantics, on
   every platform. This is the largest pure-algorithm chunk and easy to get
   subtly wrong.
5. **OS binding without a C toolchain**: a richer `extern` (pointers, structs,
   UTF-16, `errno`), per-OS struct layouts (`stat`, `dirent`, `sigaction`,
   `pthread_*` sizes, `siginfo_t`), and the planned linker producing PE imports
   (kernel32, lazy ws2_32), ELF dynamic linking against glibc with its own
   `_start`/`__libc_start_main`, and later Mach-O/libSystem. On Windows brine
   must also own process startup, stdio buffering, large-block `malloc`,
   `memcpy`/`memset`, and stack probes (`___chkstk_ms`) for big frames.
6. **libgcc replacements**: 128-bit division and remainder, and i128↔float
   conversions, are used by the runtime and indirectly by native code.
7. **Platform callback machinery**: the vectored exception handler and
   `SetThreadStackGuarantee` on Windows; `sigaction` + `sigaltstack` + a TLS stack
   top on POSIX; the thread trampoline under the OS ABI; `main` re-entered on a
   64 MiB thread (`brine_rt_init`).
8. **GPU host code**: run-time-loaded C entry points with up to 11 arguments, and
   `objc_msgSend` with per-call signatures including by-value structs. Lower
   priority, since it is optional at run time and macOS native isn't there yet.
9. **WebAssembly** stays on the C path until there is a brine wasm backend (plan
   step 5). Until then the runtime needs two implementations, or the C one
   stays for wasm only.
