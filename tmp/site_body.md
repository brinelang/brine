The docs still described brine 0.5: limits that 0.6.0 removes, rules it now enforces, and old error messages. This updates every docs section and the landing page for 0.6.0 (brinelang/brine#10). That covers the language, parallelism, proofs, tooling and agent pages, plus the quick reference, the error reference, the changelog and roadmap, and the live demos rebuilt with 0.6.0.

Proof: with the final 0.6.0 compiler, `npm run check:samples` compiles 392/392 samples, `gen:errors` regenerates all 76 codes, `npm run build` passes and `check:links` finds 0 problems in 5,529 links. `build:demos` rebuilds all five demos.

The landing page's benchmark chart keeps its 0.5 numbers until they're re-measured, as the README asks. The docs' benchmark table has 0.6.0 numbers.

Created with Claude Opus 5.5 in Claude Code (T3 Code), with parts written by a Claude Opus 5.5 subagent.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
