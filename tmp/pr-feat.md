Research on what developers want from a language like brine (in the AI-written-code era) kept coming back to one thing: people trust generated code only when checking it is cheap. Tests don't settle it anymore, because agents hardcode outputs and rewrite failing tests. brine's prover is the right tool, but two gaps made it harder to use as a trust gate:

1. **A failed proof didn't say what goes wrong.** It listed the facts and the goal, and left you to work out whether the code is wrong or the prover needs a fact. Now it also shows concrete values:

   ```text
   error[E0602]: cannot prove the postcondition of `last_index`
     |
   2 |     ensures 0 <= result < len(xs)
   3 |     return len(xs) - 1
     = note: to prove: len(xs) > 0
     = note: values the prover can't rule out: len(xs) = 0
   ```

   The values come from the case the prover's search couldn't close: Fourier–Motzkin run forward, then values picked in reverse elimination order. Integer tightening isn't exact, so a candidate is only shown after every fact and the goal have been evaluated with it. If none passes, nothing is shown. In the Verus and Dafny papers, counterexample feedback is what makes AI proof repair work. It also gives a human reviewer an example to judge instead of a formula.

2. **There was no way to require that nothing is left to runtime checks.** With `proven = true` under `[check]` in brine.toml (or `--proven`), every runtime check the prover can't remove is an error, E0607, with the same notes: bounds, overflow, division, conversions, map keys and unproven `assert`s. So a CI gate can guarantee that the code can't stop on a failed check. `test` blocks are exempt. `brine check --report` now also lists unproven `assert`s outside tests, since they are runtime checks too. An agent that can't prove a claim can only move it to runtime, and the report shows where it did.

Two commits, one per feature. The docs (QUICKREF/`brine guide`, DESIGN, README), `brine explain E0607` and the AGENTS.md that `brine new` writes are updated.

Proof: the full integration suite passes on Windows (61 tests, with WebAssembly, including the self-build fixed point) and on Linux (WSL, 61 tests, compiler built from the bootstrap seed). Each commit passes on its own. New tests cover the values on five kinds of failure, the proven project, `--proven` on a plain file, the exempt test block and `assert`s in `--report`. Solver unit tests check that every counterexample breaks its goal and contradicts no fact, and that proven queries never get one.

Follow-ups, not in this PR: running the values through the code to tell a real bug from a missing fact, `brine spec-diff`, and deduplicating identical errors from generic instances (this already happens on `main` for E0602).

Reviewed with sol-loop: 1 round with GPT 6.1 Sol. Sol verdict: approved

Created with Claude Opus 5.5 in Claude Code.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
