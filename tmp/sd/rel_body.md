Releases brine 0.7.0, the features from #12 and #13. Their theme: a proof only counts if checking it is cheap and you can trust what it says.

- `brine spec-diff` shows the specs a change made weaker. The prover decides, not a text diff.
- Struct `invariant`s are proven where a value is built and known everywhere else.
- Failed proofs show values the prover can't rule out.
- `proven = true` makes every runtime check the prover can't remove an error.
- A function whose `requires` can never all hold is an error (E0608).
- A failed proof in generic code is reported once.

**Why 0.7.0:** we're in 0.x and there are `feat` commits since v0.6.0, so this is a minor bump (AGENTS.md, "Versions").

The commit sets `VERSION`, adds the `CHANGELOG.md` section and refreshes the bootstrap seed, following docs/RELEASING.md.

Proof: the new seed builds with gcc, and the compiler it builds passes all 63 integration tests on Windows (with WebAssembly) and on Linux (WSL). `sh scripts/release-notes.sh 0.7.0` prints the section. CI builds every platform from this seed.

Reviewed with sol-loop: 1 round with GPT 6.1 Sol. Sol verdict: approved

Created with Claude Opus 5.5 in Claude Code.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
