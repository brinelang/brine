# Developer pain points with today's systems languages, and how brine fits (as of late October 2026)

Scope note: this covers Rust, C/C++, Go, Zig, Swift and Mojo, and value-semantics languages (Hylo, Vale, Swift-style refcounting). Odin, Carbon, Roc/Koka (Perceus) and Lobster turned up no usable 2024–2026 sources within the search budget; see Gaps. The "brine fit" judgments are my inferences from the brine design summary in the assignment, not from sources.

## 1. Rust: what do the official surveys and community posts say?

### Takeaway
Compile and build performance is the top productivity complaint in every recent official survey, and the dedicated 2025 compiler-performance survey makes it concrete: incremental rebuilds, linking and IDE/check latency. Complexity is a standing worry: language growth, async, traits. The loudest qualitative critique, LogLog Games on game dev, targets iteration speed: refactors forced by the borrow checker, lifetimes spreading through context structs, no hot reload, the orphan rule, and proc macros used as a stand-in for reflection.

### Cited Findings
- **2025 State of Rust Survey** (10th edition): ran 17 Nov–17 Dec 2025, 7,156 responses, published 2 Mar 2026. "Resource usage (slow compile times and storage usage) is still at the top" of factors limiting productivity. Debugging dropped from 2nd to 4th place (~2pp). The most-wanted unstable features are now "generic const expressions" and "improved trait methods". Async closures, stabilized in 2025, are "very popular and often used". Worries persist that the language is becoming more complex and that maintainers are not properly supported. There is a ~3pp dip in community learning-space attendance, which "hints at some people moving their questions to LLM tooling"; Zed had a "remarkable jump" in editor preference. — [Rust Blog, 2025 survey results](https://blog.rust-lang.org/2026/03/02/2025-State-Of-Rust-Survey-results)
- 2025 survey figures from the press: 91.7% used Rust in 2025 (92.5% in 2024); 55.1% use it daily or nearly daily (53.4%); 56.8% feel productive (53.5%); 84.8% of work users say it helps them reach their goals. Linux is the dev OS for 75.2% and the target for 88.4%. The three big worries are not enough industry usage, too much complexity, and unsupported maintainers. — [InfoWorld](https://www.infoworld.com/article/4139528/rust-developers-have-three-big-worries-survey.html); [The New Stack](https://thenewstack.io/rust-enterprise-developers/)
- **2024 State of Rust Survey** (published Feb 2025): "slow compilation" was the top productivity limit, followed by "subpar debugging support" and high disk usage from build artifacts. "One of the top answers remained the worry that Rust will become too complex." Async is "an all-time favourite" struggle in the open answers. 53% considered themselves productive (47% in 2023) and 20% can write only simple programs. Only 7% want Rust to slow down feature work; more than a quarter want it faster. — [Rust Blog, 2024 survey results](https://blog.rust-lang.org/2025/02/13/2024-State-Of-Rust-Survey-results/)
- **Rust Compiler Performance Survey 2025** (published Sep 2025):
  - Respondents: over 3,700. Average satisfaction with build performance is 6/10.
  - **About 45% of respondents who stopped using Rust cited long compile times** as one reason.
  - About 55% wait more than 10 s to rebuild their worst project. Incremental rebuilds after a small change are "by far the most common complaint".
  - Bottlenecks: unnecessary rebuilds of workspace crates, linking (always runs from scratch) and slow single-crate incremental builds.
  - About 87% rely on inline IDE annotations, and ~33% of them call the wait a big blocker. Over 35% say the IDE and Cargo blocking each other is a big problem.
  - About 20% call clean builds a significant blocker; about 25% of CI users call CI performance a big blocker.
  - Derive proc-macro expansion is not cached.

  — [Rust Blog, compiler performance survey](https://blog.rust-lang.org/2025/09/10/rust-compiler-performance-survey-2025-results/)
- **LogLog Games, "Leaving Rust gamedev after 3 years"** (26 Apr 2024, older than 2025 but still the reference critique):
  - "the borrow checker _forces_ a refactor at the most inconvenient times"
  - Indirection through event queues or command buffers: "What would be 3 lines of code in C# suddenly becomes 30 lines of Rust split into two places."
  - Hot reload is "more important for iteration speed than people give it credit for", and hot-lib-reloader was unreliable.
  - "Global state is annoying/inconvenient for the wrong reasons, games are single threaded."
  - `RefCell` and ECS queries give runtime double-borrow crashes after refactors.
  - Storing references in context structs spreads lifetime parameters through the codebase.
  - Data gets cloned every frame just to satisfy the borrow checker.
  - The orphan rule should be optional for application crates.
  - Proc macros are slow and are no substitute for compile-time reflection, which has stalled.
  - About 8 s to compile ~1,600 lines of serde structs.
  - Poor GUI options. Most of ECS's benefit really comes from generational arenas.

  — [LogLog Games](https://loglog.games/blog/leaving-rust-gamedev/)
- **Async and function coloring:**
  - without.boats frames fallibility and asynchrony as "effects" with the same coloring problem. — [Rust internals thread](https://internals.rust-lang.org/t/zig-colourless-async-in-rust/15607)
  - Pin is "one of the least accessible and most misunderstood elements of async Rust" (without.boats post, republished 2024). — [without.boats tag index](https://without.boats/tags/rust/page/2)
  - A Substack critique argues async splits the language in half, because sync code can't call async code without a runtime. — [kinbox Substack](https://kinbox.substack.com/p/improving-on-rusts-async-model)
  - A 2024 r/rust thread says you effectively can't write executor-agnostic async code, so everything depends on tokio. — [r/rust mirror](https://redlib.hbubli.cc/r/rust/comments/1ahnu7n/why_is_async_rust_controvercial)
- **Admiration:** Rust is again the most admired language in the Stack Overflow 2025 survey (72%), followed by Gleam (70%), Elixir (66%) and Zig (64%). — [Stack Overflow Developer Survey 2025](https://survey.stackoverflow.co/2025/technology/)

### Inferences
- Rust's pains rank roughly as follows: (1) build and iteration latency, measured and the most frequent; (2) complexity (async, Pin, traits, lifetimes in structs), loud in qualitative posts and a standing survey worry; (3) debugging; (4) ecosystem constraints such as the orphan rule, proc macros and no reflection.
- **Brine already solves:**
  - Lifetimes in structs, and the borrow checker forcing refactors. There are no stored refs, so there is nothing to annotate.
  - The orphan rule. There are no traits yet. It will come back the moment traits/interfaces are added, so the coherence rules need designing early.
  - Pin and self-referential futures. Brine has no async.
- **Brine could solve, with work:**
  - Incremental build latency. The native backend is a fast dev path, but no incremental or caching story was described.
  - Hot reload and compile-time reflection. Brine has neither today.
  - Trait complexity. Missing traits is a gap, not a solution.
- **Brine may cause pain:**
  - LogLog's "clone every frame" and "3 lines become 30" complaints map directly onto value semantics plus no stored references. Shared mutable game state (entity references, back-pointers, observer lists) has to become indices or handles into arenas. The best evidence suggests that is the pattern that works anyway (generational arenas), but brine must make it ergonomic, ideally with built-in typed handles or a generational-arena standard type.
  - Brine's no-async-yet "native parallelism" avoids coloring only if its concurrency model never introduces an async/sync split.

### Gaps
- The exact percentages behind the 2025 State of Rust charts (worries, productivity limits, wanted features) are not in the article text. They are only in charts and the PDF.
- I found no 2025–2026 primary post by without.boats specifically on coloring or Pin. The coloring citations above are older (2020–2024).
- No 2025–2026 follow-up to LogLog Games was found, such as a "Rust gamedev in 2026" retrospective or Bevy-specific survey data.

## 2. C/C++: memory-safety pressure, build systems, headers and modules, UB, and the Safe C++ vs. profiles outcome

### Takeaway
Regulatory pressure is real but non-binding. CISA/FBI asked vendors for a public memory-safety roadmap by 1 Jan 2026, and by 2026 the question was showing up in procurement security questionnaires. WG21 chose incremental "profiles" over Sean Baxter's borrow-checked Safe C++ (Hagenberg poll, Feb 2025: 19 profiles / 9 Safe C++ / 11 both). C++26 (finalized Croydon, Mar 2026) shipped contracts, a hardened standard library and reflection, but deferred profiles to C++29. Day-to-day pain remains CMake and dependency management.

### Cited Findings
- CISA/FBI "Product Security Bad Practices" (Oct 2024): manufacturers of products in memory-unsafe languages were asked to publish a memory-safety roadmap by **1 January 2026**. Products with an announced end of support before 1 Jan 2030 are exempt. — [IC3/CISA PDF](https://www.ic3.gov/CSA/2024/241016-2.pdf); [TechRepublic](https://www.techrepublic.com/article/cisa-fbi-memory-safety-recommendations/); [The New Stack](https://thenewstack.io/feds-critical-software-must-drop-c-c-by-2026-or-face-risk/)
- The guidance was never legally binding, but by H1 2026 memory-safety questions were appearing in enterprise vendor security questionnaires. The EU Cyber Resilience Act places comparable obligations on software sold in the EU. — [RunSafe Security](https://runsafesecurity.com/blog/cisa-memory-safety-ot-leaders/); [WroCpp, "C++ Safety State of the Union: May 2026"](https://wrocpp.github.io/posts/cpp-safety-state-of-the-union-may-2026/)
- Stroustrup (Feb 2025 WG21 note) described "unprecedented, serious attacks on C++": "unless we act now and get C++ onto a track supporting a flexible framework of profiles, we risk a painful decline." — [The Register](https://www.theregister.com/2025/03/02/c_creator_calls_for_action/); [WroCpp](https://wrocpp.github.io/posts/cpp-safety-state-of-the-union-may-2026/)
- **Committee outcome**, according to WroCpp (May 2026):
  - SG23 poll at Hagenberg (Feb 2025): 19 for Profiles, 9 for Safe C++, 11 for both.
  - C++26 at Croydon (Mar 2026) shipped:
    - P2900R14 Contracts. The poll was 114-12-3, but the feature was "contested".
    - P3471R4 hardened standard library. OOB `vector::operator[]`, null `unique_ptr` dereference and `string` overruns become contract violations.
    - P2996R12 reflection.
  - `[[profiles::enforce]]` was deferred to C++29. Follow-up papers: P3589 (framework), D3984R0 (Stroustrup's type-safety profile, Jan 2026), P3970R0 (timeline) and P5000R1 (names safety as the headline C++29 axis).
  - Safe C++ "had real implementation and proof it works", but it doesn't compose with the existing ecosystem the way profiles do.

  — [WroCpp](https://wrocpp.github.io/posts/cpp-safety-state-of-the-union-may-2026/). Caveat: this is a community blog. I did not verify against WG21 mailings.
- Industry data from the same overview: memory bugs are about 70% of high-severity Chromium security bugs and over 60% of Android's. MiraclePtr cut use-after-free bugs by about 57%. Google's libc++ hardening costs about 0.3% performance across hundreds of millions of lines. MTE is on by default for system services on Pixel 8 and later. — [WroCpp](https://wrocpp.github.io/posts/cpp-safety-state-of-the-union-may-2026/)
- **Build and dependencies:**
  - JetBrains State of C++ 2025 (1,800 developers): CMake is used by 59%, VS projects by 34% and Makefiles by 27%. Libraries come mostly from system package managers (36%) and vendored source (35%); vcpkg is used by 11% and Conan by 6%. — [JetBrains](https://lp.jetbrains.com/the-state-of-cpp-2025/)
  - The ISO C++ surveys list managing libraries, build times and managing CMake projects among the top frustrations. — [isocpp 2023 summary](https://isocpp.org/files/papers/CppDevSurvey-2023-summary.pdf); [isocpp 2024 summary](https://isocpp.org/files/papers/CppDevSurvey-2024-summary.pdf)
  - CppCon 2024 says dependency management is "consistently cited as a top pain point" in the ISO surveys. — [CppCon 2024](https://cppcon2024.sched.com/event/1gZgU/10-problems-large-companies-have-with-managing-c-dependencies-and-how-to-solve-them)

### Inferences
- **Brine already solves**, by construction:
  - Memory safety: no null, no `unsafe`, refcounted values freed at scope exit, refs that can't escape.
  - Integer overflow UB: it always traps.
  - Header/module problems, and "contracts" as something bolted on later: `requires`/`ensures` are built in and proved, which is stronger than C++26's runtime-checked contracts.
  - For the regulatory story, brine counts as a memory-safe language under the CISA framing. This is a marketing point. Note, though, that the guidance is aimed at vendors migrating away from C/C++, and adopters will weigh maturity.
- **Brine could solve, with a feature:**
  - CMake and dependency pain. There is no package manager yet. Copy Cargo/Zig-style single-tool build-and-fetch rather than C++'s fragmented ecosystem.
  - C interop. It is limited to scalar and string `extern fn`, which is the #1 blocker for C/C++ shops considering incremental migration. Rust's and Zig's main selling point to C shops is calling and being called by existing C.
- **Brine deliberately can't:** "no unsafe" means no escape hatch for MMIO, custom allocators, intrusive lists or hand-written lock-free code. Kernel, embedded and driver authors (a core C constituency) will hit this. The lowest-cost mitigation is a trusted-FFI boundary: put the unsafe parts in C and call them through a richer FFI.

### Gaps
- Safe C++'s formal status (explicitly withdrawn, or just not pursued) is not stated in the article body I read.
- I couldn't find 2025 ISO C++ survey frustration percentages. The 2026 survey was open as of April 2026.
- No 2025–2026 data on C++ modules adoption or pain was found within budget. The often-cited C++20 modules tooling problems are not sourced here.

## 3. Zig, Odin, Go, Swift and Mojo: what draws people in, and what frustrates them

### Takeaway
- Go's top complaint for years has been error-handling verbosity, and in June 2025 the Go team officially stopped pursuing syntax changes for it.
- Swift 6's strict data-race checking produced a backlash ("too far, too fast"). Swift 6.2's "Approachable Concurrency" (default MainActor isolation, `nonisolated(nonsending)`, `@concurrent`) was the climb-down.
- Zig is admired (64%, 4th in Stack Overflow 2025) but breaks code between releases. Writergate in 0.15 made people pin 0.14.
- Mojo's "closed source" complaint is largely resolved: 1.0 shipped on 11 Aug 2026, and the compiler went Apache-2.0 on 18 Aug 2026 after Qualcomm acquired Modular.

### Cited Findings
- **Go:**
  - "[On | No] syntactic support for error handling" (Robert Griesemer, 3 Jun 2025): "For the foreseeable future, the Go team will stop pursuing syntactic language changes for error handling."
  - "Lack of better error handling support remains the top complaint in our user surveys", and such complaints "have topped our annual user surveys for years".
  - Proposals tried and dropped: check/handle (2018, too complicated), `try` (2019, hid control flow, strong opposition) and `?` (2024, Ian Lance Taylor, never got broad support).

  — [Go Blog](https://go.dev/blog/error-syntax)
- **Swift 6 concurrency:**
  - InfoQ reports the Swift 6 model "opened a wide range of issues". A long Swift Forums thread asked whether it had moved "too far or too fast", too fast for an ecosystem that wasn't ready and too far for mobile apps, which are mostly simple.
  - Swift 6.2's Approachable Concurrency makes the compiler "more predictable, reducing the number of errors and warnings". It adds inferred isolated conformances and `nonisolated(nonsending)` by default. Default MainActor isolation (SE-0466) is a separate setting.

  — [InfoQ, Aug 2025](https://www.infoq.com/news/2025/08/swift62-approachable-concurrency); [Swift Forums vision thread](https://forums.swift.org/t/prospective-vision-improving-the-approachability-of-data-race-safety/76183?page=9)
  - A blog describes Swift 6 as having a "brutal learning curve" with "incomprehensible errors even for simple, single-threaded code". `@concurrent` addresses async methods implicitly hopping to the global executor and causing send-safety errors when no parallelism was intended. — [Atelier Socle](https://www.atelier-socle.com/en/articles/swift-6-2-news) (blog, secondary)
- **Zig:**
  - A Ziggit migration report on 0.15's "Writergate" (new non-generic `std.Io.Writer`/`Reader` with the buffer in the interface, explicit buffers and flushes) called the change subtle, difficult and extensive. The author reverted to 0.14 because there were no compatibility shims. — [Ziggit](https://ziggit.dev/t/writergate-migration-experience/12095)
  - FreeBSD ports had to pin Zig 0.14 because 0.15 broke builds. A commenter asked for per-minor-version packages while Zig is pre-1.0. — [FreeBSD Bugzilla 289011](https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=289011); [FreeBSD review D54132](https://reviews-dev.freebsd.org/D54132)
  - The official Zig source now lives on Codeberg. — [Codeberg](https://codeberg.org/ziglang/zig)
  - Zig is 4th most admired in Stack Overflow 2025 (64%). — [Stack Overflow 2025](https://survey.stackoverflow.co/2025/technology/)
- **Mojo:**
  - 1.0 was announced on 11 Aug 2026 (Modular 26.5), with warnings that some fundamental components may still change.
  - The compiler, tooling and build sources were released under Apache 2.0 with LLVM exceptions on 18 Aug 2026.
  - Outside compiler contributions are not accepted yet (planned by end of 2026). Standard library contributions have been accepted since 2024.
  - Qualcomm's acquisition closed on 29 Jul 2026, and Windows support is in progress. One Spanish source gives a conflicting acquisition month (June).

  — [Modular blog](https://modular.com/blog/mojo-open-source); [Phoronix](https://www.phoronix.com/news/Modular-Mojo-Open-Source); [Wikipedia](https://en.wikipedia.org/wiki/Mojo_(programming_language))

### Inferences
- Brine already has the thing Go users ask for: `?` on Result/Option. It also has no nil, which is another Go complaint, though that one is not sourced here.
- Brine should avoid Swift 6's mistake. If its "natively parallel" model checks data races strictly, simple single-threaded code must never pay with confusing errors. Swift's eventual fix was "single-threaded by default, opt into concurrency".
- Brine is pre-1.0 (0.6) and self-hosted, so Zig's Writergate experience is a direct warning. Breaking changes without migration shims, or a `brine fix`-style automatic rewriter, push users onto pinned old versions and frustrate distro packagers. AGENTS.md already demands `BREAKING CHANGE:` notes; an automated migration tool would go further.
- Mojo no longer works as an example of closed-source pain. It now shows a 1.0 shipped with "may still change" caveats.

### Gaps
- **Odin:** I found no 2024–2026 primary-source complaints or praise within the tool budget. A common claim is that people come for its simplicity, built-in arrays/SoA, allocator context and game-dev libraries, but I could not source it.
- **Carbon:** no current status was found. It is still experimental, but I could not source a 2026 update.
- **Go:** I found no quantitative 2025 Go survey numbers on error handling. The blog cites surveys but gives no figures.
- **Swift:** compile-time complaints, such as the type checker being slow on expressions, are not sourced here.
- **Zig:** I found no sourced "why people choose Zig" data (comptime, `zig cc` cross-compilation, fast builds) beyond the admiration ranking.

## 4. Which features do developers most often say they wish existed?

### Takeaway
The best-sourced wishes are about iteration speed: faster incremental rebuilds, faster linking, an IDE that doesn't block builds, and hot reload. After that come expressiveness gaps: compile-time reflection, generic const expressions, better trait methods, and simpler error handling. Debugging quality is a persistent second-tier ask. I could not find survey-grade data on cross-compilation, single static binaries, C interop or arenas in this pass.

### Cited Findings
- Rust 2025: the most-wanted unstable features are "generic const expressions" and "improved trait methods". — [Rust Blog 2025 survey](https://blog.rust-lang.org/2026/03/02/2025-State-Of-Rust-Survey-results)
- Rust 2024: the most-requested features were async closures and if-let/while-let chains, followed by generators (sync and async) and more powerful generic const expressions. — [Rust Blog 2024 survey](https://blog.rust-lang.org/2025/02/13/2024-State-Of-Rust-Survey-results/)
- Rust build performance:
  - Faster incremental rebuilds, linking (LLD becoming the default on x86_64 Linux) and non-blocking IDE checks are what users ask for.
  - About 25% of non-debugger users still want full debuginfo by default.
  - Switching to `line-tables-only` debuginfo gave a 2–30% speedup.

  — [Rust compiler performance survey](https://blog.rust-lang.org/2025/09/10/rust-compiler-performance-survey-2025-results/)
- Hot reload and compile-time reflection ("reflection has stalled"; proc macros are "no substitute") are LogLog Games' top wishes. — [LogLog Games](https://loglog.games/blog/leaving-rust-gamedev/)
- C++ users wanted reflection enough that it shipped in C++26 (P2996R12). — [WroCpp](https://wrocpp.github.io/posts/cpp-safety-state-of-the-union-may-2026/)
- Debugging: the Rust 2024 survey lists "subpar debugging support" as the #2 productivity limit; in 2025 it fell to #4. — [Rust Blog 2024](https://blog.rust-lang.org/2025/02/13/2024-State-Of-Rust-Survey-results/); [Rust Blog 2025](https://blog.rust-lang.org/2026/03/02/2025-State-Of-Rust-Survey-results)

### Inferences
- **Brine already provides:**
  - A fast dev backend, its own native codegen with no LLVM, which addresses clean-build latency.
  - Compile-time contracts.
  - `?` error handling.
  - Single-binary output, because the C runtime is embedded. This should be verified.
  - Cross-compilation potential through the C backend and the AArch64 target.
- **Brine is missing, and these rank high in what people ask for:**
  - Incremental compilation and caching. The most common Rust complaint is incremental rebuilds, not clean builds.
  - An LSP with fast, non-blocking diagnostics. The ~87% IDE-annotation reliance shows how central this is.
  - Debugger support: DWARF/PDB from the native backend.
  - Hot reload.
  - Compile-time execution or reflection, which would replace macros and derive.
  - A package manager.
  - A rich C FFI: structs, pointers, callbacks.
  - SIMD.
- **Register allocation and the C backend.** No register allocation means slow native dev builds at runtime. That matters for games and simulations even in debug, and LogLog's "debug builds too slow" theme is common in game dev. The C backend covers release builds.

### Gaps
- I found no 2025–2026 survey ranking cross-compilation, single static binaries, arenas/allocators or C-interop ease as wishes. The Zig- and Go-style appeal of these is widely asserted but not sourced in this pass.
- I found no sourced data on debugger-experience satisfaction outside Rust.

## 5. How do value-semantics languages handle graphs, shared mutable state and cycles, and what are the criticisms?

### Takeaway
Mutable-value-semantics languages deliberately rule out reference cycles and shared mutable aliasing. Graphs become "the container owns nodes, and edges are indices or keys" (Racordon 2025, which argues this can even outperform pointer-based graphs). The main critiques:
- Refcount-based MVS (Swift-style) makes accidental large copies easy and needs sophisticated optimizations to avoid copy-on-write checks.
- Second-class references rule out generic iterators and escaping closures over references.
- Static MVS (Hylo) adds annotation burden and early inexpressiveness, like early Rust.
- Vale's generational references are the alternative pitched for observers, back-references and graphs.

### Cited Findings
- **Racordon (EPFL), OASIcs Programming 2025:**
  - The paper builds graph-like structures under mutable value semantics without references.
  - "Systems enforcing full ownership guarantees such as Rust leave many users frustrated with the inability to represent notionally self-referential data structures."
  - Its approach: "Instead of each node containing references representing edges in the graph, the graph itself contains edge relationships."
  - It claims this can beat reference-based designs on performance. The examples are in Swift.

  — [Dagstuhl OASIcs PDF](https://drops.dagstuhl.de/storage/01oasics/oasics-vol134-programming2025/OASIcs.Programming.2025.25/OASIcs.Programming.2025.25.pdf)
- **Jamie Brandon, "Ruminating about mutable value semantics"** (3 Jun 2024), the most directly relevant critique for brine:

  — [scattered-thoughts.net](https://www.scattered-thoughts.net/writing/ruminating-about-mutable-value-semantics)
  - Refcounted MVS "makes it easy to accidentally copy a large value when you meant to mutate it in place".
  - Every mutation checks the refcount and may copy defensively, and removing that "requires sophisticated optimizations".
  - In one example, a closure captured a refcounted list, a later mutation triggered a copy, and the closure silently read the stale version ("returns the wrong result!").
  - With second-class references (mutable borrows only as function arguments), you can't write generic iterators. There is no way to store or close over mutable references, and closures can't escape the lifetime of the references they capture.
  - Passing `x.big` alongside `x` creates hidden aliasing, which must be rejected or turned into an explicit copy.
  - Static MVS (Hylo) means more annotations and more rejected programs, and is likely "frustratingly inexpressive" early on. Adding moves tends to drag in borrows, and with them Rust-level complexity.
- r/ProgrammingLanguages (2024): MVS gives "both mutable data and the non-circularity property". Cycles must be modeled indirectly. — [r/ProgrammingLanguages mirror](https://redlib.hbubli.cc/r/ProgrammingLanguages/comments/192xfb5/deleted_by_user)
- **Vale generational references:**
  - Each reference stores a generation number, checked at runtime unless static analysis, linear style or regions remove the check.
  - Vale claims they support "observers, higher RAII, the dependency injection pattern, delegates, back-references, graphs".
  - In Vale's own v1 terrain-generator benchmark, refcounting cost ~25% and generational references ~10.8% versus unsafe code. A later post says 2–10.84%. These are author-run, single-workload numbers.

  — [Vale blog: generational references](https://vale.dev/blog/generational-references); [Vale v1 post](https://vale.dev/blog/generational-references-v1); [vale.dev/memory-safe](https://vale.dev/memory-safe)
- LogLog Games independently concludes that many of the benefits attributed to ECS really come from generational arenas. — [LogLog Games](https://loglog.games/blog/leaving-rust-gamedev/)

### Inferences
- Brine is "swiftlet-like": copy-on-write plus atomic refcounting plus second-class refs. Brandon's critiques therefore apply nearly one-for-one:
  - **Hidden large copies.** Mitigations: a lint or diagnostic when a mutation triggers a copy of a shared buffer, and uniqueness-based in-place update (Perceus-style reuse; unsourced here).
  - **Atomic refcount overhead on every copy and drop.** Atomic operations are costlier than non-atomic ones, and Vale's numbers put refcounting at ~25% (unverified, author-run). Non-atomic counts for values the compiler proves are thread-local would help.
  - **No generic iterators or escaping closures over refs.** This collides with brine's "missing closures" item: closures will have to capture by value, or be non-escaping when they capture refs.
- **Graphs, trees and doubly linked structures:**
  - Trees with owned children work naturally as recursive enums or values.
  - Parent pointers, DAG sharing, cyclic graphs, observers and LRU caches need an index or handle into a container, which is Racordon's pattern.
  - Brine "could solve" this ergonomically with a standard-library typed arena or slotmap with generational handles (Vale/LogLog-style), plus prover support for handle validity. It "deliberately can't" offer raw pointers.
- **Low-level work without `unsafe`:** intrusive data structures, custom allocators/arenas, MMIO and lock-free code can't be written in brine itself. This is a deliberate limit. The practical outlet is C via FFI, which makes FFI richness strategic.
- **The refcount-vs-mutation stale-copy bug** Brandon describes (a closure sees an old value) is a design hazard to check before brine adds closures.

### Gaps
- I found no independent (non-author) benchmarks of Vale, and no sources on Lobster's compile-time refcount elision, Koka/Roc Perceus reuse or their criticisms within budget. These are known techniques but unsourced here.
- I found no Hylo-specific critique of cyclic or graph structures. The Hylo papers and forum weren't fetched.
- I found no sourced data on Swift ARC overhead complaints, the closest production analogue to brine's atomic refcounting.

## 6. Ranked pain list and brine fit (synthesis)

### Takeaway
By frequency and loudness, the top systems-language pains are (1) build and iteration latency, (2) language complexity (async, lifetimes, traits) and borrow-checker friction during refactors, (3) memory-safety and UB exposure (C/C++, now with regulatory weight), (4) build-system and dependency management (C/C++), (5) error-handling ergonomics (Go), (6) concurrency-checking strictness (Swift 6), (7) churn from breaking releases (Zig), (8) debugging, and (9) missing reflection and hot reload (game dev). Brine's design structurally answers 2, 3 and 5. It needs features for 1, 4, 8 and 9. Its value semantics create new risks in performance and graph-shaped data.

### Cited Findings
- Compile and iteration time is the #1 Rust productivity limit in both 2024 and 2025, and ~45% of lapsed users cite it. — [Rust Blog 2025 survey](https://blog.rust-lang.org/2026/03/02/2025-State-Of-Rust-Survey-results); [Rust compiler performance survey](https://blog.rust-lang.org/2025/09/10/rust-compiler-performance-survey-2025-results/)
- Complexity is a top Rust worry, and async is the "all-time favourite" struggle. — [Rust Blog 2024 survey](https://blog.rust-lang.org/2025/02/13/2024-State-Of-Rust-Survey-results/)
- Memory bugs are ~70% of high-severity Chromium bugs and over 60% of Android's, and the CISA roadmap deadline was 1 Jan 2026. — [WroCpp](https://wrocpp.github.io/posts/cpp-safety-state-of-the-union-may-2026/); [IC3/CISA](https://www.ic3.gov/CSA/2024/241016-2.pdf)
- CMake is used by 59% of C++ developers, and only 17% combined use vcpkg or Conan. — [JetBrains State of C++ 2025](https://lp.jetbrains.com/the-state-of-cpp-2025/)
- Error handling is Go's top complaint for years, and syntax changes were closed in June 2025. — [Go Blog](https://go.dev/blog/error-syntax)
- Swift 6 concurrency went "too far, too fast", and was walked back in 6.2. — [InfoQ](https://www.infoq.com/news/2025/08/swift62-approachable-concurrency)
- Zig 0.15 breakage led people to pin 0.14. — [Ziggit](https://ziggit.dev/t/writergate-migration-experience/12095); [FreeBSD Bugzilla](https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=289011)

### Inferences
Brine fit per pain, in ranked order:

| # | Pain | Brine status | Notes |
|---|------|--------------|-------|
| 1 | Slow builds, incremental rebuilds, linking, IDE latency | **Partly solved; could solve fully** | Its own native backend and no LLVM give fast clean dev builds. It still needs incremental/cached compilation, an LSP, and possibly its own linker or object reuse. |
| 2 | Borrow-checker friction, lifetimes in structs, refactor churn | **Solved by design** | Second-class `ref` means no lifetime annotations. The cost moves to pain #10. |
| 2b | Async/Pin/function coloring | **Avoided so far** | Keep "native parallelism" free of an async/sync split. |
| 2c | Trait-system complexity, orphan rule | **N/A (no traits yet)** | The missing traits are a gap. Design coherence rules deliberately when they are added. |
| 3 | Memory safety, UB, overflow | **Solved by design** | Strongest pitch to C/C++ shops under CISA/CRA pressure. Contracts plus a prover go beyond C++26 contracts. |
| 4 | Build systems and dependencies | **Could solve (feature)** | The package manager is missing. Single-tool build plus fetch is the expectation set by Cargo and Zig. |
| 5 | Error-handling verbosity, nil | **Solved by design** | Option/Result with `?`, and no null. |
| 6 | Over-strict concurrency checking (Swift 6) | **Risk** | Ensure single-threaded code pays nothing. Swift's fix was single-threaded by default. |
| 7 | Pre-1.0 breaking churn (Zig) | **Risk** | Brine is at 0.6. Ship a migration rewriter (`brine fix`) with breaking releases. |
| 8 | Debugging | **Could solve (feature)** | Needs DWARF/PDB from the native backend and source-level stepping. |
| 9 | Hot reload, reflection, compile-time execution | **Could solve (feature)** | Not present. Comptime/reflection would replace derive macros. |
| 10 | Graphs, back-references, shared mutable state | **Deliberately can't directly; could ease** | No stored refs means indices or handles. Add a std generational arena or slotmap. Evidence (Racordon, Vale, LogLog) says this is workable and sometimes faster. |
| 11 | Value-semantics performance (hidden copies, atomic RC) | **Risk caused by brine** | Add copy diagnostics, in-place reuse when unique, and non-atomic RC for provably thread-local values. No register allocation hurts dev-build runtime. |
| 12 | Low-level work (MMIO, allocators, intrusive lists, lock-free) | **Deliberately can't** | No `unsafe`. The outlet is C through a much richer FFI (structs, pointers, callbacks), which is currently scalars and strings only. |
| 13 | C interop for incremental migration | **Could solve (feature)** | Possibly the single most important adoption feature for C/C++ users, given the regulatory push for incremental migration. |

### Gaps
- Relative frequency across languages is inferred from separate sources (each language's own survey), not from one cross-language dataset. The Stack Overflow 2025 admired/desired data was only partially retrieved (the admired percentages, not the per-language frustrations).
- Hacker News, lobste.rs and Reddit threads from 2025–2026 were not systematically sampled within the tool budget.
