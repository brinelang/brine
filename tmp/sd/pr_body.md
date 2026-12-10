The last PR made failed proofs show concrete values and let projects require proofs. It left three follow-ups. This PR does them, along with a fourth gap the research turned up: **a proof only means what its spec says.** When an agent can't prove something, the easy way out is to prove less. It can drop an `ensures`, add a `requires`, or write preconditions that never hold. Then every check is green and the code still promises nothing. brine now catches each of these:

1. **`brine spec-diff [--base <rev>]` shows the specs a change made weaker.** It compares every `requires`, `ensures` and struct `invariant` with a git revision. The prover decides each case, not a text diff, so `0 <= i < n` and `i >= 0 and i < n` count as the same spec. It exits 1 when a function promises less or asks more of its callers. It also counts the runtime checks left before and after:

   ```text
   $ brine spec-diff --base main
   main.br:14:14: weaker: `clamp` now requires `x >= 0`
   main.br:12:4: weaker: `clamp` no longer promises `lo <= result <= hi`
   main.br:23:4: weaker: `bump` no longer promises `n >= 1`
   main.br:1:1: weaker: `Ring` no longer keeps `0 < self.cap`
   main.br:9:17: stronger: `Ring.room` now promises `result <= self.cap`
   runtime checks left: 1 → 2 (+1 index bounds check)
   ```

   It adds each old and new clause to the new program as a small function that assumes one side and proves the other, then reads the prover's answers. A clause that no longer type-checks (it names something that's gone) is listed as not compared. It's meant for CI against the base branch, so a reviewer sees each weaker spec. It isn't a gate for the agent itself.

2. **Struct invariants.** An `invariant` line in a struct states a fact about `self` that every value of the type keeps. The prover proves it where a value is built and where a `ref self` method returns, and assumes it everywhere else, so functions get these facts without a `requires`. This is "parse, don't validate" with a proof behind it. Only the struct's own methods can change its fields (E0406), so nothing else can break an invariant in between. E0609 is reported when one can't be proven. Generic structs can't have invariants yet (E0112).

3. **Preconditions that can never all hold are an error (E0608).** Before, every claim in such a function's body was proven without meaning anything.

4. **A failed proof in generic code is reported once**, not once per instance.

Four commits, one per change. The docs are updated: QUICKREF/`brine guide`, DESIGN, README, `brine explain` for the new codes, and the AGENTS.md that `brine new` writes.

Proof: the full integration suite passes: 63 tests on Windows (with WebAssembly) and on Linux (WSL, with the compiler built from the bootstrap seed), including the self-build fixed point. Each commit also passes on its own (61, 61, 62 and 63 tests). New tests cover spec-diff end to end in a scratch git repo: four kinds of weakening, an equivalent rewrite, a stronger `ensures`, the change in runtime checks and a bad revision. They also cover invariant errors at construction, at method exits and on field writes, and vacuous preconditions.

Not in this PR: invariants on generic structs, ranged integer types and distinct types (on the roadmap), and running counterexamples through the code to tell a real bug from a missing fact. spec-diff reads old clauses in the new program, so it can't see a change to a constant a spec mentions.

Reviewed with sol-loop: 2 rounds with GPT 6.1 Sol. Sol verdict: approved

Created with Claude Opus 5.5 in Claude Code.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
