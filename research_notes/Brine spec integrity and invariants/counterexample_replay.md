# Counterexample replay: turning failed proofs into runnable evidence, and what feedback helps humans and agents (2023–2026 focus)

Context for the writer: brine's prover (linear integer arithmetic, Fourier–Motzkin) already prints "values the prover can't rule out: len(xs) = 0" on a failed proof. The planned next step is replay: build a harness that calls the function with inputs that satisfy its `requires` and those values, run it, and report whether the contract really breaks (a bug) or not (the prover is missing a fact, such as a loop invariant). Material before 2023 is marked **[older]**.

## 1. Kani concrete playback: how it works, how it's used, limits, complaints

### Takeaway
Kani's concrete playback turns a failed harness into a plain `#[test]` that replays the solver's values through `kani::any()`. The idea works, but users struggle with its output: anonymous byte vectors with no variable names or line numbers. It is also brittle when the code changes, needs nightly Rust or cfg flags, and the tracking and UX issues have stayed open since 2022.

### Cited Findings
- It is experimental. You enable it with `-Z concrete-playback --concrete-playback=[print|inplace]`. `print` writes the unit test to stdout, and it is also how you see which values `kani::any()` produced. `inplace` inserts the test into the source file and skips duplicates. The docs advise committing to git first so the change is easy to undo. — [Kani docs: Concrete playback](https://model-checking.github.io/kani/reference/experimental/concrete-playback.html)
- The generated test is named `kani_concrete_playback_<harness>_<hash>`. It builds a `Vec<Vec<u8>>` with one inner vector per `kani::any()` call, each with a comment giving its decimal value, then calls `kani::concrete_playback_run(concrete_vals, harness)`. Example: `// 133 vec![133], // 35207 vec![135, 137]`. — [Kani docs](https://model-checking.github.io/kani/reference/experimental/concrete-playback.html)
- You run it with `cargo kani playback -Z concrete-playback -- <test_name>`, and you can debug it with rust-gdb or lldb. There is an experimental VS Code extension. — [Kani docs](https://model-checking.github.io/kani/reference/experimental/concrete-playback.html)
- Documented limits:
  - No tests for failing non-panic checks such as UB checks, "because those don't trigger runtime errors during playback".
  - No support for several assertion failures in the same harness.
  - The same Kani version and the same compile options must be used for generation and replay.
  - Source: [Kani docs](https://model-checking.github.io/kani/reference/experimental/concrete-playback.html)
- Readability complaint, issue #3110 (2024, open): "A user trying the concrete playback feature for the first time has had problems interpreting its output. They suggested that we add more information like variable names or at least line numbers to each of the inner `Vec<u8>`." — [kani#3110](https://github.com/model-checking/kani/issues/3110)
- Brittleness, issue #2786 (2023, open): the replay panics with "At the end of concrete playback, there were still these concrete values left over [...]. This either happened because: 1) Your code/harness changed after you generated this concrete playback unit test. 2) There's a bug in Kani." — [kani#2786](https://github.com/model-checking/kani/issues/2786)
- Value-count mismatches. In #2567 (2023, open), the panic "Not enough det vals found" appears for cover checks in generic code. In #3787 (2024, closed as a duplicate of #2566, then fixed), generated tests "fail assertions in Kani, instead of the code being analyzed". — [kani#2567](https://github.com/model-checking/kani/issues/2567), [kani#3787](https://github.com/model-checking/kani/issues/3787), [kani#2566](https://github.com/model-checking/kani/issues/2566)
- Toolchain friction:
  - Needs nightly rustc (#1609, open since 2022).
  - In-place mode failed without nightly (#2762).
  - Tests under `#[cfg(kani)]` can't be run without `RUSTFLAGS="--cfg(kani)"` (#1681).
  - `--json-ui` gave non-JSON output (#2649).
  - Sources: [kani#1609](https://github.com/model-checking/kani/issues/1609), [kani#2762](https://github.com/model-checking/kani/issues/2762), [kani#1681](https://github.com/model-checking/kani/issues/1681), [kani#2649](https://github.com/model-checking/kani/issues/2649)
- Open tracking and UX issues: [#1481 Tracking: Concrete playback](https://github.com/model-checking/kani/issues/1481) and [#1536 UX improvements](https://github.com/model-checking/kani/issues/1536), both open since 2022. There is also a 2024 request for a `--stack-trace` option to print the stack trace of a failure. — [kani#3681](https://github.com/model-checking/kani/issues/3681)

### Inferences
- Kani replays the solver's **nondeterministic choices in order**, not named parameters. That is why it breaks when the code changes. brine knows the function's parameters and `requires` at the source level, so it can emit a call with **named arguments** (`f(xs=[], n=0)`) and avoid the issues behind #3110, #2786 and #2567.
- A Kani harness is a closed program, so a failing replay always means a real failure of that harness. brine replays a *function under its precondition*, so it must also check that the generated inputs satisfy `requires` before calling. Otherwise a "bug" could be a precondition violation.

### Gaps
- I found no usage numbers for concrete playback (how often it is used, or whether users keep the tests as regression tests).

## 2. Counterexample → test in other verifiers (CBMC/ESBMC, Dafny, Verus, Boogie, SPARK, Frama-C, Liquid Haskell, Why3, KLEE, Prusti)

### Takeaway
Most deductive verifiers (Dafny, Verus, Boogie-based tools) still show raw or semi-raw SMT models that users call hard to read, unstable and sometimes wrong. Verus mostly cannot produce models at all. The tools that turn counterexamples into executable evidence are SPARK (RAC-checked, plus fuzzing, then GNATtest tests), Why3 (normal vs giant-step RAC), Frama-C StaDy, KLEE/ESBMC (test generation is native) and Dafny's DTest (trap assertions turned into tests).

### Cited Findings
**Dafny**
- Counterexamples are not guaranteed. A Dafny maintainer on an "incorrect counterexample" report (2023): "counter-examples are just what we retrieve from a solver which was not able to verify the code. They might or might not be real counter-examples". In that report the model gave b=147, a=250, p=36750, yet `p % a == 0`. The reporter was "surprised that it's not even internally consistent with itself" and said "'Counter-example' does seem to be a much stronger claim[] than is" warranted. — [dafny#4246](https://github.com/dafny-lang/dafny/issues/4246)
- Feature request "proven counterexamples" (open since 2021): "The counterexample generation feature is currently only a suggestion for a possible counterexample." It proposes assuming the values, negating the assertion and re-verifying. "Just knowing the difference between 'verification failed because your code is wrong' and 'verification failed, and you may just have to modify your proofs' would help users." — [dafny#1628](https://github.com/dafny-lang/dafny/issues/1628)
- Request "Test generation from counterexamples" (2023, open): turn a VS Code counterexample into a test "as a more readable presentation of the counterexample". — [dafny#4006](https://github.com/dafny-lang/dafny/issues/4006)
- Readability complaints:
  - #2280 shows raw model output such as `"PermissionsEvaluationRequest([0] := principal, ..., [2] := @0, [3] := @1 ...)"` and proposes rewriting it to `PermissionsEvaluationRequest(principal, resource, {DROP}, ???, columns)`.
  - #6165 (2025) is a "particularly complex and quite difficult to interpret (possibly incomplete, too)" counterexample for a small map program.
  - Sources: [dafny#2280](https://github.com/dafny-lang/dafny/issues/2280), [dafny#6165](https://github.com/dafny-lang/dafny/issues/6165)
- Other open counterexample bugs:
  - "Missing data" (#2495) and "Duplicated data" (#2497).
  - "Unstable counterexample test" (#4482).
  - "Counterexample variable appears before its declaration" (#5921).
  - "Surprising invalid counterexample when using `if true`" (#5922).
  - "Incorrect multiplication in Dafny: Show Counterexample" (#5490).
  - A Boogie model parser that fails on non-period decimal locales, which "breaks dafny verify counterexamples and dafny generate-tests" (#6475, 2026).
  - Source: [dafny issue search](https://github.com/dafny-lang/dafny/issues?q=counterexample)
- VS Code extension issues: "Blinking counterexamples" (#226, #315) and regressions where counterexamples don't show (#492, #505, #521, 2024–25). — [ide-vscode issues](https://github.com/dafny-lang/ide-vscode/issues?q=counterexample)
- **[older]** TACAS 2022 "Better Counterexamples for Dafny": raw counterexamples "are hard to understand and their interpretation is often a bottleneck in the proof debugging process". The tool maps them to Dafny syntax. — [Springer](https://www.springerprofessional.de/better-counterexamples-for-dafny/20265016)
- How DTest (Dafny test generation) works: it inserts trivially failing trap assertions (`assert false`) into the Boogie code and uses the counterexample extractor to get inputs that reach them, producing DUnit tests. — [Amazon Science: A toolkit for automated testing of Dafny](https://assets.amazon.science/b9/d4/eeb4fe1a47609f75956dd6fbc0c6/a-toolkit-for-automated-testing-of-dafny.pdf); [POPL 2024 Dafny workshop talk](https://popl24.sigplan.org/details/dafny-2024-papers/7/Dafny-Test-Generation)
- Limits of `dafny generate-tests`, as reported by later papers: a 2026 paper says the beta command "does not support some of Dafny's key features, such as arrays, and it only generates one test case per program path" ([arXiv 2608.05399](https://arxiv.org/pdf/2608.05399)). Another paper uses it with block coverage after inlining, and its "generated tests will check the validity of an ensures clause at runtime" ([arXiv 2501.06283](https://arxiv.org/pdf/2501.06283)).

**Verus**
- Verus often returns `unknown` instead of a model. Issue #158 (2022) is about a trivial failing assertion. Developers said they "got used to never getting models" and tuned Z3 for UNSAT performance at SAT's expense. They proposed a second solver configuration just for producing counterexamples. — [verus#158](https://github.com/secure-foundations/verus/issues/158)
- Issue #1840 (2025): a user asks whether Verus can say "whether the invariant is a wrong fact or it is so weak that it's not inductive", and whether it can extract concrete counterexamples. A maintainer answered: a failure at loop start means the base case failed, and a failure at loop end means the inductive step failed. — [verus#1840](https://github.com/verus-lang/verus/issues/1840)
- The ExVerus paper (2026) explains why Verus models are unusable. "Lossy lowering strips semantic metadata (e.g., types, datastructure invariants) and introduces auxiliary artifacts (e.g., SSA snapshots)". In one example the SMT query is 7,083 lines, Z3 returns unknown with a 3,130-line log, and the debugger says "not implemented: assignments are unsupported in debugger mode". The values that are recovered are meaningless, such as a "random, large value to Poly!val!31". A footnote says "Verus frequently returns unknown due to its limited quantifier support." — [ExVerus arXiv 2603.25810](https://arxiv.org/abs/2603.25810)

**SPARK / GNATprove**
- Counterexamples are on with `--counterexamples=on` (or through `--level`). They consist of "a path (or set of paths) through the subprogram" plus "an assignment of values to variables". cvc5 generates them with a small timeout, and `--ce-steps` makes them deterministic. — [SPARK UG: How to view GNATprove output](https://docs.adacore.com/spark2014-docs/html/ug/en/source/how_to_view_gnatprove_output.html)
- Message format: a failed check gets `+ e.g. when R = 42`. Fix hints look like `possible fix: add or complete related loop invariants or postconditions`. Separate wording distinguishes "provers reached <limit> limit" from "provers gave up". — [SPARK UG](https://docs.adacore.com/spark2014-docs/html/ug/en/source/how_to_view_gnatprove_output.html)
- Spuriousness, in the docs' words: "The counterexample generated by GNATprove does not always correspond to a feasible execution of the program." Listed causes: missing contracts or loop invariants, prover shortcomings, short timeouts, and `--proof=per_check` mixing paths. — [SPARK UG](https://docs.adacore.com/spark2014-docs/html/ug/en/source/how_to_view_gnatprove_output.html)
- `--check-counterexamples` (on by default) runs the counterexample to check that it points to "a problem in the code or in the contracts". Some cvc5 models are dropped, and others move from `medium` to `high` severity. When a model is dropped, GNATprove fuzzes inputs with "extreme values of input types". — [SPARK UG](https://docs.adacore.com/spark2014-docs/html/ug/en/source/how_to_view_gnatprove_output.html)
- In GNAT Studio the path is highlighted and the values are shown as lines inserted in the editor (virtual, not written to the file). — [SPARK UG](https://docs.adacore.com/spark2014-docs/html/ug/en/source/how_to_view_gnatprove_output.html)
- AdaCore blog, 26 June 2025: candidates go to the Runtime Assertion Checker "to check whether candidates actually cause an error". A validated counterexample gives "high" severity and none gives "medium". GNATtest or GNATfuzz generates candidate banks, and with GNATfuzz one valid counterexample was found where 1,000 GNATtest cases found none. `testgen.py` turns counterexamples into GNATtest tests. — [AdaCore blog: Improving SPARK counter examples with fuzzing and code analysis](https://www.adacore.com/blog/improving-spark-counter-examples-with-fuzzing-and-code-analysis)
- Message wording from the same post:
  - `divide by zero might fail (e.g. when X = 1/128 and Y = -1/128) [possible fix: add precondition ((X + Y) /= 0) ...]`
  - `corresponding test FAILED: Test 1 for Div_Skewed, generated by TGen, crashed: raised CONSTRAINT_ERROR : demo.adb:8 divide by zero`
  - Source: [AdaCore blog](https://www.adacore.com/blog/improving-spark-counter-examples-with-fuzzing-and-code-analysis)

**Why3** (see section 3)
- The `Check_ce` module validates counterexamples and classifies proof failures with normal and giant-step RAC. — [Why3 API: Check_ce](https://why3.lri.fr/api/Check_ce.html)

**Frama-C (StaDy) [older, 2015–2018]**
- StaDy combines WP (proof) with PathCrawler (concolic test generation) on executable E-ACSL. It classifies proof failures as non-compliance or contract weakness (single or global), and in each case finds a test input that demonstrates it. — [Petiot et al., "Your Proof Fails? Testing Helps to Find the Reason", arXiv 1508.01691](https://arxiv.org/pdf/1508.01691); [HAL hal-01948799](https://hal.archives-ouvertes.fr/hal-01948799)

**Liquid Haskell**
- HayStack (OOPSLA 2024) finds refutations when refinement type checking fails, for 99.7% of benchmarks, and is about an order of magnitude faster than the symbolic-execution approach G2. — [SPLASH 2024: Refinement Type Refutations](https://2024.splashcon.org/details/splash-2024-oopsla/88/Refinement-Type-Refutations)
- **[older]** Counterfactual symbolic execution (PLDI 2019) was evaluated on 7,550 user errors. — [Yale ROSE news](https://rose.yale.edu/news/paper-accepted-pldi-2019)

**Test-generation-native tools**
- **KLEE [older design, still current]**: writes `.ktest` files that `ktest-tool` can read. Replay links `libkleeRuntest` with `KTEST_FILE=...`, which "replaces the call to klee_make_symbolic with a call to a function that assigns to our input the value stored in the .ktest file". — [KLEE tutorial (UPB)](https://svv.pages.upb.ro/klee/klee_function.html)
- A 2026 pipeline confirms KLEE witnesses by recompiling the unmodified source with AddressSanitizer and counting a crash only if the ASan trace is in project code. — [arXiv 2604.06506](https://arxiv.org/pdf/2604.06506)
- **ESBMC**: version 6.1 added "automated test case generation, converting bounded model checking counterexamples into executable tests". — [ESBMC survey, arXiv 2605.26169](https://arxiv.org/pdf/2605.26169)

**Prusti**
- I found no source on Prusti counterexample extraction. A third-party tool listing marks Prusti as not maintained. — [gitmoss fmtools listing](https://gitmoss.fyi/fmtools/content/raw/branch/main/tools/programs/prusti.md)

### Inferences
- The common pattern among tools that users trust (SPARK, Why3, StaDy, KLEE) is that a **model is only a candidate until it has been executed**. SPARK even drops unvalidated models and fills the gap by fuzzing with extreme values. brine already checks its values against the facts. Replaying them is the step that turns "can't rule out" into "here is a failing call".
- Dafny's #4246 shows what happens when unvalidated models are labelled "counterexample": users read them as proof of a bug. brine's current wording, "values the prover can't rule out", is the honest form. It should only be strengthened, to "breaks the contract", after a successful replay.
- SPARK's severity split (validated gives high, no counterexample gives medium) is a ready-made template for brine's three outcomes.

### Gaps
- I found no official documentation for CBMC's own trace-to-test tooling (goto-harness or a test generator) in the sources I read.
- I could not fetch the primary Boogie `/printModel` docs or the Dafny `generate-tests` reference section (the DafnyRef page was too large to read through, and the README path returned 404).

## 3. Telling real bugs from spurious counterexamples (incompleteness, loop abstraction)

### Takeaway
The best-developed design is Why3's **normal vs giant-step RAC** (Becker, Belo Lourenço and Marché, F-IDE 2021), which SPARK later built on. Run the counterexample once concretely and once "giant-step", skipping each loop and call by taking its result from the model and checking only its contract. A failure in the concrete run is a real bug (non-conformity). A failure only in the giant-step run means the annotations are too weak (subcontract weakness, for example a missing loop invariant). A run that gets stuck means a bad model or prover incompleteness. This maps directly onto brine's planned "bug vs missing fact" verdict.

### Cited Findings
- Abstract (paraphrased): a failed proof can come from a program bug, incomplete annotations or prover limits. The method runs RAC twice with the counterexample as oracle, once with normal semantics and once with "giant-step" semantics that "skips loops and function calls and takes return values and modified variables from the oracle". "A violation of the program annotations observed only under giant-step execution characterises an incompleteness of the program annotations." It is implemented in Why3. Published in EPTCS 338 (F-IDE 2021), pp. 82–88. — [arXiv 2108.02967](https://arxiv.org/abs/2108.02967)
- Verdicts:
  - Standard RAC fails at the same location as the VC: **non-conformity**.
  - Standard RAC fails at a different location: a **bad** counterexample for this goal (though it may show a non-conformance elsewhere).
  - Giant-step RAC fails: **subcontract weakness**.
  - Giant-step RAC gets stuck: the counterexample is **invalid** and discarded (possibly prover incompleteness).
  - Giant-step RAC ends normally: the counterexample is discarded.
  - If standard RAC is inconclusive, the answer is imprecise: "either non-conformity or subcontract-weaknesses".
  - Source: [ar5iv 2108.02967](https://ar5iv.labs.arxiv.org/html/2108.02967)
- Giant-step loop semantics: check the invariant on entry; assign the loop-written variables from the oracle; check the invariant again (if it fails, the run is stuck); if the loop condition is false, exit; otherwise run the body once and check the invariant (if it fails, that is an assertion failure, and if it holds, the run is stuck). The paper lists "missing values in the counterexample" as future work. — [ar5iv 2108.02967](https://ar5iv.labs.arxiv.org/html/2108.02967)
- Related report: "Giant-step Semantics for the Categorisation of Counterexamples" (Inria RR-9407, 2021). — [toccata publications (Becker)](https://toccata.lri.fr/publications/becker_bib.html)
- SPARK companion paper (2021): a GNATprove counterexample "is really a trace inside the subprogram consisting in multiple program points with values of variables at each program point". — [Moy et al., "How the Analyzer can Help the User Help the Analyzer", arXiv 2108.02969](https://ar5iv.labs.arxiv.org/html/2108.02969)
- SPARK in production: `--check-counterexamples` is on by default and drops models that don't reproduce, then fuzzes with extreme values. — [SPARK UG](https://docs.adacore.com/spark2014-docs/html/ug/en/source/how_to_view_gnatprove_output.html)
- **[older]** Frama-C StaDy split "contract weakness" into single and global weaknesses and found test data demonstrating "which subcontract is insufficient". — [arXiv 1508.01691](https://arxiv.org/pdf/1508.01691)
- Maintainer framing from Verus: a loop invariant failing at loop start is a failed base case, and failing at loop end is a failed inductive step. — [verus#1840](https://github.com/verus-lang/verus/issues/1840)
- ExVerus's verifier-based validation for invariant errors works much like a single giant step. It extracts the loop body, turns the invariants into start- and end-of-loop assertions, injects the counterexample values and runs Verus. A counterexample is valid only if it triggers the expected failure (InvFailFront or InvFailEnd). — [ExVerus arXiv HTML](https://arxiv.org/html/2603.25810)

### Inferences
- For brine, a three-way verdict follows from the literature:
  - (a) **Concrete replay reaches the failing check**: "bug: the contract breaks for f(xs=[])".
  - (b) **Concrete replay passes, but a giant-step replay fails** (start the loop in the model's state, run one iteration, then check): "the prover is missing a fact; the loop invariant is too weak here."
  - (c) **Neither reproduces**: "the prover can't rule these values out, but they don't reach a failure; probably an arithmetic or abstraction limit."
- Replay needs an execution bound (fuel or timeout), because concrete replay of a non-terminating or very long run is inconclusive, not "no bug". The Why3 paper's "imprecise answer" is the precedent.
- A precondition check must come first. If the generated inputs violate `requires`, the values come from an unsound or incomplete fact set, not from a bug.

### Gaps
- I found no measured false-positive or false-negative rates for giant-step classification on large codebases, and no SPARK statistics on how often counterexamples are dropped after the check.

## 4. LLM proof-repair loops using counterexamples or concrete executions: what format gave the gains

### Takeaway
The strongest 2026 evidence (ExVerus, ICML 2026) is this: on VerusBench with DeepSeek-V3.1, error-message-only iterative repair scores 60.3%, counterexamples without validation 64.4%, and validated, error-specific counterexamples 71.9%. The full system is also about 4× cheaper than AutoVerus. The counterexamples it gives the model are **structured JSON lists of named concrete variable assignments**. Other systems (AutoVerus, Laurel, AxDafny, Clover, dafny-annotator) mostly use verifier error text plus location placeholders. Counterexamples help, but one counterexample often doesn't generalise to the right invariant.

### Cited Findings
- **ExVerus** (Yang, Sun, Wu, Caridad, Yuan, Yao, Lu, Pei; arXiv 2603.25810, ICML 2026):
  - Motivation: "verifier error messages are often too coarse and ambiguous to reveal the root cause [...] e.g., postcondition not satisfied".
  - "solves 38% more tasks on average than the state-of-the-art", with about 2× gains on harder benchmarks.
  - VerusBench: 71.9% vs AutoVerus 24.7% with DeepSeek-V3.1, and 88.4% vs 75.3% with Sonnet-4.5.
  - Cost: $0.04 per task vs $0.17, and 720 s vs 2,989 s.
  - Sources: [arXiv abs](https://arxiv.org/abs/2603.25810), [ICML 2026 poster](https://icml.cc/virtual/2026/poster/65247)
- ExVerus ablation (Table 4, DeepSeek-V3.1): Iterative Refinement (error message only) / ExVerus without mutation and validation / full ExVerus.
  - VerusBench: 60.3 / 64.4 / 71.9.
  - ObfsBench: 61.3 / 65.4 / 81.6.
  - With GPT-4o, VerusBench: 43.2 / 46.6 / 51.4.
  - On ObfsBench, ExVerus stays above 73% while AutoVerus "remains below 40%".
  - Source: [ExVerus PDF](https://arxiv.org/pdf/2603.25810)
- ExVerus, number of counterexamples: on InvariantInjectBench (187 near-correct proofs, each fixable by changing one invariant) with one repair attempt, 10 counterexamples prove 106 tasks and 1 counterexample proves 100. — [ExVerus PDF](https://arxiv.org/pdf/2603.25810)
- ExVerus counterexample format:
  - The LLM writes a Z3Py query that simulates the failure. The script must assign "a JSON-serializable list of dicts" to `__z3_cex_results__`, each mapping variable names to concrete values, and set `__z3_cex_status__` to sat, unsat or unknown.
  - Vectors are encoded as `__vec__arr1__0`, `__vec__arr1__1`, … with an optional `__vec__arr1__len`, then rebuilt as `"arr1": "vec![...]"`.
  - Example: `[ {"x": 1, "y": 2} ]`. An error-triage step receives the proof, the counterexamples and the verifier output, and returns a verdict and a rationale.
  - Source: [ExVerus arXiv HTML](https://arxiv.org/html/2603.25810)
- ExVerus case study: "The common failure pattern across all attempts without counterexample guidance is that the agent cannot bridge the gap [...]. Without guidance, the agent either leaves this gap unfilled (empty bodies) or misuses the axiom API." — [ExVerus PDF](https://arxiv.org/pdf/2603.25810)
- ExVerus also notes that AutoVerus's prompts were "tailored for error messages specific to Verus version 2024/8/13" and degraded on the newer Verus, whose error patterns differ. Heuristics keyed to message text are fragile. — [ExVerus PDF](https://arxiv.org/pdf/2603.25810)
- **AutoVerus** (OOPSLA 2025): LLM agents in three phases (generation, refinement with generic tips, debugging guided by verification errors). "more than 90%" of 150 Verus-Bench tasks are solved, and more than half take under 30 s or 3 LLM calls. — [arXiv 2409.13082](https://arxiv.org/html/2409.13082v2); [SPLASH 2025](https://2025.splashcon.org/details/OOPSLA/200/AutoVerus-Automated-Proof-Generation-for-Rust-Code)
- **AxDafny** (arXiv 2606.32007, June 2026): a verifier-guided repair loop. It reaches 92.7% on DafnyBench, 6.5 points above the best proof-hint baseline, and introduces LCB-Pro-Dafny (250 problems). The authors find verification success and runtime tests "measure different aspects of generated code". The abstract does not say whether counterexamples are part of the feedback. A secondary summary claims counterexamples and up to 20 iterations, which is unverified. — [arXiv 2606.32007](https://arxiv.org/abs/2606.32007); [Emergent Mind summary](https://www.emergentmind.com/papers/2606.32007)
- **Laurel** (2024): inserts a placeholder where the verifier error points and adds similar assertions from the codebase as examples. It generates over 50% of the required helper assertions. A later paper reports 56.6% on DafnyGym (143 tasks) within 10 attempts with GPT-4o. — [arXiv 2405.16792](https://arxiv.org/html/2405.16792v1); [arXiv 2511.00125](https://arxiv.org/pdf/2511.00125)
- **DAISY** (2025): 63.4% of programs with one missing assertion and 31.7% with several. A survey gives 63.2% for the first figure, so the sources conflict slightly. — [arXiv 2511.00125](https://arxiv.org/pdf/2511.00125); [survey arXiv 2506.11874](https://arxiv.org/pdf/2506.11874)
- **dafny-annotator** (Poesia et al.): fine-tuning LLaMa 3.1 8B on DafnyBench plus synthetic DafnySynth raises annotation recovery from 15.7% to 50.6%. — [search summary citing the dafny-annotator paper; primary not fetched](https://arxiv.org/pdf/2506.11874)
- **Clover** (SAIV 2024) **[2023 preprint]**: consistency checks between code, docstring and spec. It "accepts 87% of the correct examples and rejects 100% of the adversarial incorrect examples" on CloverBench. — [arXiv 2310.17807](https://arxiv.org/pdf/2310.17807); [Stanford AI blog](https://ai.stanford.edu/blog/clover)
- **Lean Copilot** (PMLR v288): automates 74.2% of proof steps vs 40.1% for aesop, and humans needed 2.08 manual tactics vs 3.86. It uses goal-state feedback, not counterexamples. — [arXiv 2404.12534](https://arxiv.org/html/2404.12534v3); [PMLR](https://proceedings.mlr.press/v288/song25a.html)
- Loop-invariant synthesis: LEMUR and LaM4Inv feed SMT counterexamples into the next prompt. LEMUR solves 107 of 133 Code2Inv tasks, and a reasoning-model + Z3 hybrid reports 133/133. — [arXiv 2508.00419](https://arxiv.org/html/2508.00419v1)
- LORIS (2026) argues that "counterexamples often struggle to generalize from a single counterexample to a corrected logical property" and uses feedback on local reasoning errors instead (445 of 460 C programs). — [arXiv 2605.17914](https://arxiv.org/pdf/2605.17914)
- AlgoVeri (2026): in a 15-round compile-and-repair loop, Dafny failures shift from syntax and type errors to verification failures, and models do much worse in Verus and Lean than in Dafny. — [arXiv 2602.09464](https://arxiv.org/pdf/2602.09464)

### Inferences
- The ablation suggests that both **concreteness** (named values) and **validation** add accuracy. Validated counterexamples beat raw ones by 7.5 points on VerusBench and 16.2 points on ObfsBench. brine's replay is exactly the validation step, and its verdict ("bug" vs "missing fact") is the kind of triage signal ExVerus has to compute with an extra LLM call.
- Give several counterexamples, not one (106 vs 100 in ExVerus), and add a *contrast*: a passing input next to the failing one, which helps the model generalise to an invariant, as LORIS's critique suggests. This is my design suggestion, not a measured result.
- Keep verdict codes stable and machine-readable rather than relying on message text. AutoVerus degraded when Verus's messages changed.

### Gaps
- I found no published ablation isolating *executed* (runtime-replayed) counterexamples against model-only counterexamples in an LLM loop. ExVerus validates with the verifier, not by running code.
- I did not fetch the AxDafny full text, so its feedback format is unknown.

## 5. Presenting a failing input: runnable test vs JSON, shrinking, filling arrays and strings when only lengths are known

### Takeaway
The accepted best practice combines three things:
- (1) A **named, minimal, copy-pasteable call or test**: Hypothesis's `@example(...)` and Kani's `#[test]`.
- (2) A **structured record** for tools: ExVerus-style JSON of name → value.
- (3) A **plain verdict line** in the diagnostic: SPARK's `e.g. when X = ...` followed by `corresponding test FAILED: ...`.

Shrinking matters for humans. Hypothesis shrinks at the level of choices and has an "explain" phase. Values the solver left unconstrained (array contents when only `len` is fixed) come from Z3's "else" default, or need a policy of your own.

### Cited Findings
- Hypothesis:
  - By default it prints "the minimal failing test case, alongside any notes made with note()".
  - The docs recommend reproducing a reported failure such as `f(n=[0, math.nan])` with `@example(n=[0, math.nan])`. "Explicit examples do not count towards settings.max_examples."
  - `@reproduce_failure` replays an opaque binary blob, is meant to be temporary, and errors on a different Hypothesis version. The database is "a cache that you never need to invalidate"; "Do not rely on the database for correctness; to ensure Hypothesis always tries an input, use @example."
  - Source: [Hypothesis API reference](https://hypothesis.readthedocs.io/en/latest/reference/api.html)
- Hypothesis "explain" phase: it tracks "which lines of code are always run on failing but never on passing inputs" and which parts of the minimal case can vary without changing the failure, reported as comments. "If there are no clearly suspicious lines of code, we refuse the temptation to guess." — [Hypothesis API reference](https://hypothesis.readthedocs.io/en/latest/reference/api.html)
- Shrinking design:
  - Hypothesis shrinks the underlying choice sequence rather than the values, so generator invariants survive shrinking. — [Hypothesis: Integrated vs type based shrinking](https://hypothesis.works/articles/integrated-shrinking/)
  - QuickCheck's separate `a -> [a]` shrinkers duplicate the generator's invariants and risk drift. — [Well-Typed: integrated shrinking, 2019, older](https://well-typed.com/blog/2019/05/integrated-shrinking/)
  - falsify (2023) uses a sample tree. — [Well-Typed falsify, 2023](https://well-typed.com/blog/2023/04/falsify/)
  - An evaluation paper finds integrated shrinking is not automatically better. — [Keles, evaluating shrinking](https://alperenkeles.com/documents/evaluating-shrinking.pdf)
- SPARK puts values inline in the diagnostic (`e.g. when A(0) = 720896 and ...`) and reports the replay outcome as a separate line naming the generated test and the runtime exception with its location. — [AdaCore blog 2025](https://www.adacore.com/blog/improving-spark-counter-examples-with-fuzzing-and-code-analysis)
- Kani users asked for variable names and line numbers on each replayed value. — [kani#3110](https://github.com/model-checking/kani/issues/3110)
- Dafny users want counterexamples rendered as source-level constructors (`PermissionsEvaluationRequest(principal, resource, ...)`) with `???` for unknowns, instead of `@0`-style model atoms. — [dafny#2280](https://github.com/dafny-lang/dafny/issues/2280)
- Unconstrained array contents: a Z3 array model is "updates + Else" (a chain of stores over a constant default). — [Isabelle z3_model.ML](https://isabelle.in.tum.de/repos/isabelle/annotate/89ccf66aa73d/src/HOL/Tools/SMT/z3_model.ML); [Z3 models concept page](https://www.mintlify.com/Z3Prover/z3/concepts/models)
- Unconstrained values "may be None or default value" unless model completion is used. — [Z3 models concept page](https://www.mintlify.com/Z3Prover/z3/concepts/models)
- ExVerus encodes vectors as per-index scalars plus a `__len` entry and rebuilds `vec![...]`. — [ExVerus arXiv HTML](https://arxiv.org/html/2603.25810)
- SPARK, when the model is dropped, fuzzes "extreme values of input types" (type bounds and "remarkable values"). — [SPARK UG](https://docs.adacore.com/spark2014-docs/html/ug/en/source/how_to_view_gnatprove_output.html); [AdaCore blog](https://www.adacore.com/blog/improving-spark-counter-examples-with-fuzzing-and-code-analysis)

### Inferences (design guidance for brine; not sourced facts)
- When the model fixes only `len(xs) = 3`, fill the elements with the simplest values that still satisfy `requires` (0, then small integers), like Z3's "else" default. If the replay doesn't fail, try a few more fills (type bounds, distinct values, SPARK-style "extreme values") before concluding "doesn't reproduce". Report which elements were chosen freely, for example `xs = [0, 0, 0]  # contents unconstrained`, as #2280's `???` suggests.
- Shrink toward the smallest failing call: the smallest lengths, values near 0, and keep only elements that matter. brine's prover can then re-check the shrunk input, because the constraints are linear and decidable.
- Print one runnable form (`brine test`-style snippet, or a `--replay` file), one inline human line (`contract breaks: f(xs=[]) -> index out of range at line 12`), and one JSON record with `verdict`, `inputs` (name → value, plus a `free` flag), `failing_check` span, `executed_path` or line, and `trace`.

### Gaps
- I found no study comparing "runnable test" against "inline values" presentation for comprehension or repair success.

## 6. Machine-readable diagnostics for agents (rustc JSON, SARIF, LSP, MCP), 2025–2026

### Takeaway
rustc's JSON format is the de facto template: a stable code, a primary span with byte and line/column ranges, children, a suggested replacement with a *machine-applicability* level, and the rendered text. Agent tooling in 2025–2026 mostly gets diagnostics through **LSP wrapped in MCP** (lean-lsp-mcp and several generic lsp-mcp servers). SARIF is seen as a batch static-analysis report format, not a live feedback channel. I found no counterexample-specific schema in any of these.

### Cited Findings
- rustc `--error-format=json` writes one JSON object per line to stderr:
  - Top-level fields: `$message_type`, `message`, `code{code,explanation}`, `level`, `spans[]`, `children[]` (not nested further) and `rendered`.
  - Span fields: `file_name`, `byte_start` and `byte_end` (0-based, end exclusive), `line_*` and `column_*` (1-based), `is_primary`, `label`, `suggested_replacement`, `suggestion_applicability` (`MachineApplicable`, `MaybeIncorrect`, `HasPlaceholders`, `Unspecified`) and `expansion`.
  - Compatibility: parsers must be forwards-compatible, and "new fields may be added" and enums "may gain new values".
  - Source: [rustc book: JSON output](https://doc.rust-lang.org/rustc/json.html)
- lean-lsp-mcp exposes Lean's LSP to agents: diagnostics, goal state at a position, trying tactics without editing files, and a separate `lean_verify` tool for proof soundness. It is launched with `uvx lean-lsp-mcp` in clients like Claude Code. — [Glama: lean-lsp-mcp](https://glama.ai/mcp/servers/oOo0oOo/lean-lsp-mcp); [mcpservers.org](https://mcpservers.org/en/servers/oOo0oOo/lean-lsp-mcp)
- Generic LSP→MCP bridges (lsmcp for TypeScript, rust-analyzer and pyright; agent-lsp, which keeps session state) expose errors, warnings and hints as tool calls. A 2026 design note found agents skip LSP tools early on because the tools need file positions. — [lsmcp](https://docsearch.algolia.com/mcp/docs/repo/mizchi/lsmcp); [agent-lsp](https://skillselion.com/mcp/tool/io.github.blackwell-systems/agent-lsp); [lsp-mcp-server design doc](https://glama.ai/mcp/servers/@ProfessioneIT/lsp-mcp-server/blob/7d7d0f2746bf0028f99aa5c29fdde6061b010246/docs/plans/2026-01-27-llm-adoption-improvements-design.md)
- A 2026 blog post (secondary, not authoritative) frames LSP diagnostics as "the difference between an agent that guesses and one that verifies". — [noqta.tn](https://noqta.tn/en/blog/lsp-diagnostics-ai-coding-agents-feedback-loop-2026)
- D-language JSON diagnostics (Oct 2025): the author notes that sarif.d "is designed for static analysis report generation, not for real-time LSP diagnostics". — [D forum](https://forum.dlang.org/post/nkoacvpcdfumdmqjezuv@forum.dlang.org)
- Kani's machine-readable mode had a concrete-playback bug: `--json-ui` gave non-JSON output. — [kani#2649](https://github.com/model-checking/kani/issues/2649)
- Dafny ships counterexamples through a custom LSP extension, and its versioning has been discussed. — [dafny#1562](https://github.com/dafny-lang/dafny/issues/1562)

### Inferences
- For brine, extend the existing diagnostic (code, primary span, why, fix; DESIGN.md §4) with a structured `counterexample` child:
  - `verdict`: `bug` | `missing-fact` | `unconfirmed` | `precondition-violated`
  - `inputs`: name → value, plus which values were free
  - `replay`: a runnable command or file
  - `failing_check`: span
  - `giant_step`: which loop or call was abstracted
- Emit it in a rustc-style JSON mode (one object per line, forwards-compatible) and in LSP `Diagnostic.data`. Mark fix suggestions with an applicability level, as rustc does. An MCP wrapper can come later, since the ecosystem gets this through LSP bridges.

### Gaps
- I found no published survey of what agent builders ask from verifier diagnostics specifically, and no Dafny or Verus MCP server in the search results. Evidence here comes from the format docs and community MCP projects, not from studies.
