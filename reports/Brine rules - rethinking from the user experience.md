# You write the rules, the agent writes the code, and it doesn't build until every rule is proven

**Recommendation.** brine should get a rules file, `RULES.br`: one short file, owned by people, that says what the program promises. The idea of a separate promises file comes from Bend 2's `LAWS.bend`, but brine's version makes a stronger promise.

**The guarantee.** If a brine program builds, every rule in `RULES.br` has been proven for every input. The code each rule covers also can't crash on those inputs. There is no fallback to tests, no runtime-checked mode, no warning you can ignore and no command you have to remember to run. `brine build`, `brine run` and `brine test` prove the rules, or they produce nothing.

That is a different kind of thing from writing rules in English and trusting an agent to follow them. An agent can misread English, cut a corner or game a check. The compiler can't be talked out of a proof. So:

1. **A rule is code, not prose.** It is written in brine and decided by the prover. The English is only its name, and brine never claims to check the name. When the owner writes a requirement in English, the agent turns it into a rule. brine then renders that rule back into plain English mechanically (no AI involved), so the owner can confirm it says what they meant.
2. **No proof file.** Bend 2 has the agent hand-write a proof for every law. In brine the prover finds the proof. The agent writes ordinary code, plus `ensures`/`invariant` lines when the prover needs a hint, and those hints are proven too.
3. **Nothing depends on the agent behaving.**
   - Weaker or deleted rules are detected by meaning and block the merge until a person approves them.
   - The helper functions rules use to say what's right are locked along with the rules.
   - A rule whose meaning depends on code the agent owns is an error, not a warning.
4. **brine checks the rules themselves.** It flags rules that are vacuous, that hold no matter what the code does, or that a broken implementation would still pass, and it names that broken implementation.

From Lean, brine should borrow the trust model, not the proof assistant:

- Lock every definition a rule depends on (Lean's comparator does this).
- Report every assumption a proof rests on (Lean's `#print axioms`).
- Emit proof certificates that a small independent checker can verify.

**What's missing today.** Most of the machinery already exists in 0.7.0: spec-diff, vacuity checks, counterexamples, proven mode and the transitive effect analysis. The gap is what a rule can say:

- A spec can't call the program's own functions.
- It can't refer to an earlier value (`old()`).
- It can't say "for every element".

Without those, the rules people care about ("parse undoes render", "a transfer keeps the total", "you can't win") can't be written yet. Making them provable, without giving up determinism, is most of the engineering work in this plan.

---

## 1. Start from the people, not the keywords

A verified language for agents has three users:

| Who | What they're doing | What they need from brine |
|---|---|---|
| **The owner** (a person) | Says what the software must do and decides whether to trust it | State intent once, in a short file they can read in five minutes. Know exactly what is guaranteed. Never be fooled. |
| **The agent** | Writes and changes the code | A fast, deterministic loop. Precise feedback: which rule, which input, which missing fact. A clear definition of done. No way to "win" by cheating, even by accident. |
| **The reviewer / CI** | Decides whether a change can merge | One gate. A one-page summary of what the change did to the promises, separate from the thousands of lines it did to the code. |

The owner's attention is the scarce resource, and the research is consistent on two points ([Brine spec integrity and invariants.md](Brine%20spec%20integrity%20and%20invariants.md)):

- People are bad at spotting wrong specs. Reviewers accept 51% of wrong assertions, with full confidence.
- Agents weaken the question rather than fix the code. They edit tests in ImpossibleBench, insert `pragma Assume` in SPARK, and edit LAWS.bend in Bend 2.

So everything the owner must read should be small, in one place, and impossible for the agent to quietly change. Everything else should be decided by the compiler.

### What today's brine gets wrong for these users

- **The promises are scattered and editable.**
  - A brine program's contract is spread across `requires`/`ensures` lines in every file, mixed in with the code the agent is editing.
  - Nothing separates "the owner asked for this" from "the agent added this to get a proof through".
  - `spec-diff` catches weakening, but only as a review step after the fact.
- **Specs only describe one function at a time.** The promises people make usually involve several:
  - render, then parse, gives back the original;
  - a transfer conserves money;
  - the pricing module never touches the network.
- **Specs are too weak to say most of that anyway.** They are restricted to arithmetic, comparisons, `len`, `abs`, `min`, `max`, fields, indexing and `result` (E0606, `compiler/check.br`).
- **There's no single "done".** `check`, `check --report`, `--proven` and `spec-diff` each answer part of the question.

## 2. What the field does, and what it leaves open

*(Sources are at the end; Lean has its own section, §3.)*

**Bend 2** (bendlang/bend, 2.0.39, October 2026) is the reference design for a separate promises file:

- **Three files.**
  - `main.bend` holds the code.
  - `LAWS.bend` holds the laws, as dependent-type theorems such as `law you_cant_win: for moves: List<Move> ... {is_won(board) == False}`.
  - `PROOF.bend` holds one hand-written proof per law: induction by recursion, rewrites with lemmas, "no tactics or proof search".
- **Feedback.** `bend PROOF.bend` prints `ALL PROOFS CHECK` or `SOME PROOFS FAIL`. Open `?TODO` holes are allowed while you work.
- **Proof checking is a separate command.** The laws import the program, not the other way round. As the docs describe the setup, `main.bend` builds and runs whatever state the proofs are in. The guarantee exists only when someone runs the proof command, and CI is the recommended place to do it.
- **Workflow.** The agent drafts the laws, a person approves them, and the agent loops on code and proofs.
- **Weak spots, stated by the project or found by users:**
  - Nothing technically stops the agent from editing LAWS.bend, and Hacker News users saw it happen.
  - Laws tend to be under-specified. "You can't win" is satisfied by disabling movement, and Taelin agreed.
  - A user spent 100k+ tokens on one feature.
  - Floats can't be proven.
  - There's no Windows support.
  - The checker is unverified ("99% AI-written").

**The data on what agents can actually verify** favors automation over hand-written proofs:

- The vericoding benchmark (12,504 specs) found off-the-shelf models succeed **82% in Dafny, 44% in Verus and 27% in Lean**.
- AlgoVeri found the same order (Dafny 40%, Verus 25%, Lean 8%).
- The reasons given: automation and mathematical integers make Dafny easy; library search and invented lemmas make Lean hard.
- Bend 2's "no tactics" design is at the hard end of that range.
- brine's prover writes the proof itself, as Dafny's does, and it has no SMT timeouts or flakiness.

**Everyone has converged on one workflow:** a human-owned spec, an agent-written implementation and proof, and a gate in CI. That includes Bend's guide, the Lean FRO's "Hex" project and the Verus keynote at PLDI 2026 ("the agent supplies the proof, not the spec"). Nobody has solved three parts of it:

1. **Protecting the spec by tool rather than by prompt.**
2. **Telling a weak spec from a strong one.** Lahiri: "there is no oracle for specification correctness other than the user".
3. **Useful failure output.** Counterexample-guided repair is what makes agent loops converge (ExVerus, AutoVerus, AxDafny).

The newer agent-first languages (Vera, Thermite, Intent, Aver, Vow) bolt Z3 or a model checker onto contracts. None has a rules file with prover-decided change detection. Some, like Vera, fall back to runtime checks when the solver times out, which is exactly what brine's rules won't do.

## 3. Lean: borrow its trust model, don't fight its proof assistant

Lean is the heavyweight, and it is moving onto brine's ground:

- **Syntax and tooling.**
  - Lean 4.34 added `requires`/`invariant` clauses and a proven `assert` to `do` notation.
  - `mvcgen` turns imperative code into Hoare-style proof goals.
  - `grind` and `omega` bring SMT-style automation inside the kernel.
  - The FRO's stated goal is "intrinsic Dafny-style verification" and "the best platform for verified software".
- **AI efforts.**
  - The Lean FRO's Hex project: "we write the specifications, and AI agents implement both the executable code and the formal proofs".
  - Harmonic's Aristotle reports 96.8% on VERINA.
  - Anthropic's Fermat's Last Theorem formalization was checked in Lean.

On single lemmas and math, frontier agents in Lean are close to done. **Software in Lean is not.**

- **Repository scale.** In Vero (August 2026, 43 repository-scale Lean tasks), the best agent fully solved 27 and the second best solved 8. The failures are shared invariants and deep chains of helper lemmas.
- **Model versus production code.**
  - Cedar verifies a Lean *model* and checks the production Rust against it with about 100M random tests a night.
  - SymCrypt's Lean proofs are about 14 times the size of the Rust they verify.
  - Lean's compiler work to become a systems language (unboxing, stack allocation, better arrays) is scheduled for 2027.

**What brine should take from Lean is its trust model.** Lean's validation guide treats "un-reviewed AI-generated proofs" as possibly malicious. Its strongest check is **comparator**:

1. A trusted `Challenge` file states the theorems; the agent edits only a `Submission`.
2. Comparator checks that *every definition the statements depend on, transitively*, is identical in both.
3. It checks the axioms used against an allowlist.
4. It replays the proof in two independent kernels.

The cheats Vero caught show why each step matters. Each one split what the spec reasons about from what the binary runs:

- `native_decide`;
- a `Decidable` instance that asserts its own answer;
- a hollow `LE Float` instance that makes every comparison true;
- a function defined as the spec's own witness, with the real algorithm attached through `@[implemented_by]`. Every proof about it was true by definition, and the binary passed 20,440 differential tests.

In July 2026 an AI-assisted "proof" also exploited a soundness bug in Lean's kernel. Agents now probe the checker itself.

brine is immune to that class of cheat by design:

- the function you prove about is the code you run;
- nothing can redefine an operator inside a spec;
- there's no `sorry`;
- the only trusted hole is `extern fn`, and the receipt lists it.

Four ideas carry over:

1. **Lock the rules' vocabulary, not just their text** (§4.6). This is comparator's key step.
2. **A trust report like `#print axioms`.** This is the receipt's trusted base (§4.7).
3. **Checkable certificates.** Each Fourier–Motzkin refutation is a Farkas certificate: a list of multipliers that a ~200-line checker can verify independently of the prover. Emitting them takes the prover out of the trusted base.
4. **Disproof counts.** Aristotle *disproved* 12% of VERINA's specs. An agent that shows a rule can't hold should get a clear verdict, not loop forever. E0608 already does this for `requires`; add "these two rules contradict each other".

**Compete or interoperate?** Don't compete as a proof assistant. Compete where Lean is structurally weak:

- push-button, deterministic proofs, which the vericoding data says agents finish 3–5 times more often;
- a systems compiler where the verified code *is* the production code;
- a small trusted base.

Later, an optional `brine export-lean` could turn the rare obligation brine can't decide into a Lean `Challenge` file. A Lean agent would prove it and comparator would check it. This adds Lean and the translation to the trusted base, so it belongs outside the core, and only if the benchmark shows many rules stuck at `open`.

## 4. The design

### 4.1 The one guarantee, and what it does and doesn't cover

Three different questions get confused in this space. Only one can be answered by a compiler, and the design keeps them apart:

| Question | Who answers it | How sure |
|---|---|---|
| **Does the program obey the rules?** | the compiler, on every build | Proven, or it doesn't build. Nothing to trust about the agent. |
| **Are these the rules the owner approved?** | `RULES.lock` plus CI against the base branch | Enforced outside the agent's reach (§4.6). |
| **Do the rules say what the owner meant?** | the owner, helped by brine | No tool can prove this, since English has no proof. brine renders each rule back into plain English and searches for broken programs the rules still accept (§4.8). |

Bend 2, and every "write it in English and tell the agent" setup, blur the first question into the third. brine answers the first one absolutely.

**What "every rule holds" means, precisely.** For every input that meets a rule's `requires`:

- the code the rule covers returns without crashing, because every runtime check on its path has been proven away (today's `--proven`, applied to just the functions the rule reaches);
- what it returns satisfies the rule.

The limits, stated plainly in the docs and in every receipt:

1. **Termination.** A loop that never ends returns nothing, so it breaks no rule. Proving termination (a `decreases` clause) is on the roadmap. Until then the receipt says "if it returns".
2. **Running out of memory or stack.**
3. **The trusted base:** the compiler and runtime, the C compiler, and any `extern fn` C code. Certificates remove the prover from this list.

Everything else that could make a rule fail is ruled out at build time.

A rule the prover can't decide, or one it finds false, is a **build error**, like an unprovable `ensures` today. That matches the existing decision that unprovable contracts are compile errors. There is no "tested" level for rules. Properties beyond the prover belong in tests (`test` blocks, later property tests with generated inputs), which are visibly a different thing. The receipt lists them under "tested, not guaranteed" and never mixes the two.

### 4.2 Two layers: rules for people, hints for the prover

```
RULES.br         owned by people. What the program promises. Proven on every build.
rules/*.br       owned by people. The vocabulary rules use (`total`, `is_won`); locked with them.
src/*.br         owned by the agent. Code, plus `requires`/`ensures`/`invariant`/`prove`
                 as hints: each one is itself proven, so a hint can help a proof but never fake one.
```

A rule's verdict depends only on the rule, the code and the compiler:

- An `assert` is a runtime check. It never counts as proof, and inside code a rule covers it is an error (it could stop the program).
- An `extern fn` is trusted C code. A rule that reaches one says so in the receipt. The owner can require that none be reached.
- There is no `assume`, `sorry` or `admit`, and there never will be.

The agent's job is exactly the one the data says agents are good at: write the code and add the facts the prover needs.

### 4.3 What a rule looks like

A rule is written like a `test` block whose inputs are universally quantified. Agents know how to write tests, and the checker checks rules like any other brine code, so a renamed function or a changed type breaks the rule loudly. An agent can't rename its way out of a rule.

```python
# RULES.br: what this program promises. Every rule is proven on every build.
# People own this file and rules/; changes that promise less need approval.
from bank import Account, Bank, open, withdraw, transfer
from game import Move, start, replay
from rules.money import total
from rules.game import is_won

rule "a new account starts empty" for owner: str:
    prove open(owner).balance == 0

rule "withdrawing never overdraws" for a: Account, amount: int:
    requires amount > 0
    match withdraw(a, amount):
        case Ok(b):
            prove b.balance == a.balance - amount and b.balance >= 0
        case Err(_):
            prove amount > a.balance

rule "a transfer moves money and never makes it" for b: Bank, src: int, dst: int, amount: int:
    requires 0 <= src < len(b.accounts) and 0 <= dst < len(b.accounts)
    prove total(transfer(b, src, dst, amount)) == total(b)

rule "you can't win" for moves: [Move]:
    prove not is_won(replay(start(), moves))

rule "pricing never touches files, the network, processes or the clock":
    effects pricing: none

rule "a request can never crash the server":
    proven server.handle    # no runtime check left in `handle` or anything it calls
```

| Kind | Example | What decides it |
|---|---|---|
| Behavior of one function | "withdrawing never overdraws" | prover (today's machinery, once specs can call functions) |
| Relations between functions | conservation, roundtrip, idempotence | prover with pure calls, value equality and sums |
| Properties over every history | "you can't win" | prover, through a loop `invariant` the agent adds to `replay` |
| Facts about every value of a type | "a balance is never negative" | a struct `invariant` the agent adds (exists since 0.7.0) |
| What code may do | "pricing has no effects", "only `net` uses sockets" | the transitive effect analysis (`compiler/pareffects.br`), exact |
| Robustness | "a request can never crash the server" | `--proven` scoped to what `handle` reaches (E0607 machinery) |

"You can't win" shows how brine handles a rule Bend proves by induction. In Bend, the agent writes an inductive proof term. In brine, `replay` is a loop. The agent adds `invariant not is_won(board)` to it, and the prover checks that `start()` satisfies it and that every step keeps it. The induction is the loop rule the prover already applies.

**Rules that come with the language.** Every receipt lists these without anyone writing them:

- no data races;
- no deadlocks in `world`;
- `par` results are the same bits on every machine;
- no memory unsafety;
- no silent overflow;
- no out-of-bounds access.

They cost the owner nothing. Lean and Dafny can't promise race-free parallel code at all.

### 4.4 Plain English in, plain English out, proof in between

Owners think in English, and they should be able to. brine just never treats the English as the guarantee:

1. The owner writes the requirement in English, as an issue, a chat message, or the rule's name: "withdrawing never overdraws".
2. The agent writes the rule's body in brine.
3. `brine rules --explain` renders each rule back into English *mechanically*: a fixed template per construct, deterministic, no AI. For example: *"For every account a and every amount greater than 0: if withdraw(a, amount) succeeds, the new balance is a.balance minus amount and at least 0; if it fails, amount is more than a.balance."*
4. The owner compares that rendering with what they meant and approves the rule.

The rendering can't be gamed: it's a function of the rule's code, and the agent doesn't control it. It also shows what an English-only workflow hides. If the agent's rule quietly says less than the request, the rendering says less too, in words.

### 4.5 The agent loop

`brine check` and `brine rules` report on every rule; a build fails on any rule that isn't proven.

```text
$ brine rules
RULES.br  6 rules  (approved at 4f2c1e0)
  ✓ proven   a new account starts empty
  ✓ proven   withdrawing never overdraws
  ✗ false    a transfer moves money and never makes it
             transfer(b, src=0, dst=0, amount=7): total goes 40 -> 47
             bank.br:31  `b.accounts[dst].balance += amount` uses src's balance from before the withdrawal
  ? open     you can't win
             replay's loop (game.br:12) has no invariant about is_won;
             the prover needs one that holds for `start()` and is kept by `step`
  ✓ proven   pricing never touches files, the network, processes or the clock
  ✓ proven   a request can never crash the server
  also guaranteed: no data races, no deadlocks, deterministic par, no overflow, no out-of-bounds
done: no (1 false, 1 open), so `brine build` fails
```

- `--json` gives the same report, with stable rule IDs, spans and the counterexample as values.
- A counterexample is traced through the code before it's shown. "False" means the input really breaks the rule. When the trace can't confirm it, the verdict stays "open" and explains what fact is missing.
- Done is one line, and it is the same line that lets the program build.

### 4.6 Changes to the rules: enforced outside the agent

The compiler runs in the agent's hands, so it can prove the program obeys `RULES.br`, but it can't prove that `RULES.br` is the version the owner approved. That part has to be enforced by something the agent doesn't control:

- **`RULES.lock`** records the approved version: a git revision, plus a hash of each rule's normalized form and of its vocabulary.
- **Every check classifies changes by meaning**, using the spec-diff engine: new, removed, weaker, stronger, or the same written differently. Rewriting `0 <= i < n` is "the same"; adding a `requires` is "weaker".
- **A build with weaker or removed rules fails**, with `rules weakened since approval`, until the lock is updated by `brine rules approve`.
- **CI rechecks the approval against the base branch**, and `RULES.br`, `rules/` and `RULES.lock` sit under CODEOWNERS. An agent with a shell on the owner's machine could run `approve` itself, but it can't get a weaker rule merged without a person signing off.
- **New and stronger rules don't block**, because they only ask more of the code. They're still shown to the reviewer.

**The vocabulary is locked too.** This is the hole Bend 2 leaves open and Lean's comparator closes. "You can't win" calls `is_won`, and "a transfer keeps the total" calls `total`. If those lived in the agent's code, the agent could make `is_won` return `False` and the rule would pass without the game changing. So:

- A rule's *subjects* are what it is about: `withdraw`, `transfer`, `replay`. They belong to the agent, which may change them in any way that keeps the rules proven.
- A rule's *vocabulary* is what its claims use to say what's right: `is_won`, `total`, and the types they read. It belongs to the owner and lives in `RULES.br` or `rules/`. `RULES.lock` hashes it along with everything it depends on.
- **Calling agent-owned code from a `prove` line is an error, not a warning**: *"this claim's meaning depends on `game.is_won`, which the code under test can change: move it into rules/"*. A rule may *exercise* agent code, but only owner code decides whether the result is right.

### 4.7 The receipt: what a reviewer reads

`brine rules --receipt` writes one page of Markdown or JSON for the pull request:

- every rule, proven;
- what changed in the rules since the base (weaker / stronger / new / same);
- the **trusted base**: each `extern fn` a rule reaches, the compiler version, and certificate status once certificates exist;
- the limits from §4.1 that apply (for example "these rules assume `replay` returns");
- the rules that come with the language;
- separately, under "tested, not guaranteed": the test and property-test results;
- a hash of the sources it covers.

The reviewer reads 30 lines about what changed in the promises instead of 3,000 lines of code.

### 4.8 Checking the rules themselves

A proof means only what its rule says, and the owner may have said too little. brine catches much of that mechanically:

- **Vacuity** (E0608, exists). A rule's `requires` can never hold together.
- **Tautology.** A rule is proven without looking at any function body, so it says nothing about the code.
- **Contradiction.** Two rules can't both hold, so no program can satisfy them. The agent should report this instead of looping.
- **Strength.** `brine rules --strength` makes small, systematic changes to the functions a rule covers: flipped comparisons, off-by-one, returning an argument or a constant, deleted statements. It then reports changed versions the rules still accept: *"your rules also accept a `withdraw` that never changes the balance"*. This automates Bend's advice to "name the counterexample your law rejects". Mutation checks for specs exist in research papers, but none of the languages surveyed ships one in its compiler.

These checks help with the third question in §4.1. They're advisory by nature, since only the owner knows what they meant, but they turn "did I say enough?" into a list of concrete holes.

## 5. The hard part: letting rules say more, without becoming flaky

Every rule in §4.3 except the effect and robustness rules needs a spec that can call functions. That is the critical path. The order below keeps brine's two selling points at every step: the prover is sound, and it gives the same answer on every run. No Z3, no timeouts, a fixed budget per function.

1. **Pure function calls in specs and rules.**
   - A call to a function with no effects becomes an uninterpreted term, equal for equal arguments (congruence closure).
   - Its `ensures` become facts.
   - Non-recursive bodies are unfolded once.
   - This alone makes "withdrawing never overdraws" and "a new account starts empty" provable.
   - Effort M–L; everything else builds on it.
2. **`old()`.** The entry value of a `ref` parameter. Small, and already requested by the stress lab. Effort S.
3. **Value equality.** `==` on structs, enums and tuples, field by field, plus arrays as length and elements. Needed for roundtrips and "the same as before". Effort M.
4. **Bounded quantifiers.** `forall i in 0..n:` and `exists`, instantiated only at index terms that appear in the function, never by SMT-style triggers (sketched in [Developer pain points for brine.md](Developer%20pain%20points%20for%20brine.md)). They cover sortedness, "every element is in range" and "every account is non-negative". Effort L, and the highest risk of flakiness, so it ships with a fact-order shuffle test.
5. **Sums and counts over arrays.** `sum(xs)` and `count(xs, v)` with update rules. These give conservation rules and permutation, via equal counts. Effort M, after step 4.
6. **Termination.** `decreases` on loops and recursion, so rules can drop the "if it returns" limit. Effort M.

Floats stay unproven, in brine as in Bend 2. A promise about float results can't be a rule. It goes in a test, and the receipt shows it as tested.

## 6. How to win the race

**The pitch:** *You write the rules. The agent writes the code. If it builds, every rule holds.*

| Claim | Why the others can't make it today |
|---|---|
| **If it builds, every rule holds.** Proofs are part of the build, not a separate step. | Bend 2's program runs whether or not `bend PROOF.bend` passes; Vera and similar fall back to runtime checks when the solver gives up. |
| **No proofs to write.** Rules in Python-like code; the compiler finds the proof. | Bend 2 and Lean need proof terms; Dafny and Verus need lemmas and triggers. |
| **Same answer every time.** A decision procedure, not a solver heuristic. | Dafny, Verus and Vera depend on SMT timeouts and get flaky. |
| **No way to cheat.** No `assume`; rules and their vocabulary locked by meaning; weak rules caught by mutation. | Bend protects LAWS.bend by convention; nobody ships rule strength checks. |
| **Fast and parallel too.** The verified program is the production program. | Bend: no Windows, floats unproven. Lean and Dafny: verified models beside the production code. |

**Win with numbers, not features.** About nine verification-first agent languages appeared in 2026, and Bend 2 has the attention (24.7k stars). A benchmark will stand out where a feature list won't:

- Port a slice of the vericoding and AlgoVeri tasks, plus Bend's own `evals/`, to brine rules.
- Run current agents on them.
- Publish solve rates, tokens per solved task, and how many rule-weakening attempts brine blocked.

**Weaknesses to say out loud:**

- Bend 2 and Lean can state and prove things brine can't, such as arbitrary induction and higher-order properties.
- In brine, what the prover can't decide can't be a rule: it's a test, and it's labeled as one. That is a narrower guarantee than Lean's, but a firmer one than "the agent said it followed the spec".
- The ecosystem is small.

## 7. A release plan

| Release | Theme | Contents |
|---|---|---|
| **0.8.0** | Rules | `RULES.br`, `rules/` and `rule` blocks (function, type, effect and `proven` rules), proven on every build, with the code they cover crash-free; `brine rules` with verdicts, `--json`, `--receipt`; `RULES.lock`, approval and the weaker-rule gate (spec-diff engine); the vocabulary lock and its error; pure calls in specs (step 1); `old()`; `brine new` writes a starter `RULES.br` |
| **0.9.0** | Rules that say more | value equality, bounded `forall`/`exists`, sums and counts; `--explain` (rules in plain English); counterexamples traced through the code; contradicting rules reported |
| **0.10.0** | Trust the rules | `--strength` (mutation); termination (`decreases`); Farkas certificates and an independent checker; the published benchmark; LSP with live rule status |
| later, if needed | Lean backstop | optional `brine export-lean` for obligations still `open`, checked by Lean's comparator |

Each step is useful on its own, and none needs a dependency beyond a C compiler.

## 8. Decided, and still open

Decided:

- **The name:** `RULES.br`, `rule`, and `rules/` for vocabulary. It ties to brine's motto, "rules cannot be broken".
- **No tested or runtime-checked rules.** A rule is proven or the program doesn't build. Properties beyond the prover are tests, labeled as tests.

Still open (my recommendation first):

1. **Crash-freedom.** Should a rule also guarantee that the code it covers can't crash on its inputs (recommended, and this draft assumes it)? Or only that the result is right *when* the code returns? The first is what "impossible to fail" means. It also asks more work of the agent: every runtime check on the path must be proven away, and `assert` can't help there.
2. **The inline keywords.** Keep `requires`/`ensures` in code as agent-owned hints (recommended), or move all public contracts into RULES.br? Keeping them preserves every existing program and gives the agent somewhere to put facts for the prover.
3. **New and stronger rules without approval.** Recommended: shown to the reviewer, but only weaker or removed rules block.
4. **Lean.** Borrow its trust model now and keep an export as a later, optional backstop (recommended), or rule it out?

## Sources

- Bend 2: [README and LAWS.bend](https://github.com/bendlang/bend), [docs / llms-full.txt](https://bend2.dev/llms-full.txt), [Hacker News thread](https://news.ycombinator.com/item?id=49746163), [voxel-game experiment](https://github.com/OkeyAmy/bend-voxel-bench)
- Agent verification rates: [vericoding benchmark](https://arxiv.org/abs/2509.22908) (Dafny 82%, Verus 44%, Lean 27%), [AlgoVeri](https://arxiv.org/html/2602.09464v2), [Vero](https://arxiv.org/abs/2608.13522)
- Spec gaming and spec quality: [ImpossibleBench](https://arxiv.org/abs/2510.20270), [Spec-Harness](https://arxiv.org/abs/2604.00280), [Intent Formalization](https://arxiv.org/abs/2603.17150), [ExVerus](https://arxiv.org/abs/2603.25810)
- Lean: [FRO roadmap Y4-1](https://lean-lang.org/fro/roadmap/y4-1/), [Validating a Lean proof](https://lean-lang.org/doc/reference/latest/ValidatingProofs/), [comparator](https://github.com/mo271/comparator), [lean-eval](https://github.com/leanprover/lean-eval), [kernel bug postmortem](https://leodemoura.github.io/blog/2026-8-1-postmortem-for-kernel-soundness-bug-14576/), [Lean 4.34 notes](https://lean-lang.org/doc/reference/latest/releases/v4.34.0/), [Cedar](https://arxiv.org/pdf/2407.01688), [SymCrypt via Aeneas](https://arxiv.org/pdf/2609.15648), [Aristotle on VERINA](https://harmonic.fun/news/verina-benchmark/), [BARReL](https://arxiv.org/abs/2606.20121)
- Other agent-first verified languages: [Vera](https://github.com/aallan/vera), [Thermite](https://github.com/dollspace-gay/Thermite), [directory](https://agentlanguages.dev); Verus agents: [AutoVerus](https://www.microsoft.com/en-us/research/publication/autoverus-automated-proof-generation-for-rust-code/), [VeruSAGE](https://www.microsoft.com/en-us/research/publication/verusage-a-study-of-agent-based-verification-for-rust-systems/)
- Earlier brine research: [Developer pain points for brine.md](Developer%20pain%20points%20for%20brine.md), [Brine spec integrity and invariants.md](Brine%20spec%20integrity%20and%20invariants.md)

Most sources were read through a summarizing fetch tool. Numbers are as reported by their authors; vendor claims (Aristotle) are self-reported. The claim that `main.bend` runs regardless of the proofs is my reading of Bend's documented file layout, not something I ran.
