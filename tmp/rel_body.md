Minor release for the stress-lab fixes in #9: new language features and builtins, a sounder prover and `world` deadlock checker, and faster code. It includes breaking changes, so this is 0.6.0, not 0.5.2. The changelog says how to migrate.

- `VERSION` 0.6.0, the `CHANGELOG.md` section and compare links
- refreshed bootstrap seed (`emit-c --release`): a compiler built from it with gcc reports 0.6.0, rebuilds itself and passes all 59 integration tests, WebAssembly ones included
- `sh scripts/release-notes.sh 0.6.0` prints the notes

After merge: tag the merge commit `v0.6.0` and push it.

Created with Claude Opus 5.5 in Claude Code.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
