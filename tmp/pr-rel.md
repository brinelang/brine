Patch release for the fix in #7: WebAssembly modules no longer carry the debug info of wasi-sdk's C library, which was most of their size (a release hello world goes from 398 KB to 36 KB).

- `VERSION` 0.5.1, the `CHANGELOG.md` section and compare links
- refreshed bootstrap seed (`emit-c --release`); a compiler built from it with gcc reports 0.5.1 and passes all 37 integration tests, WebAssembly ones included
- `sh scripts/release-notes.sh 0.5.1` prints the notes

After merge: tag the merge commit `v0.5.1` and push it.

Created with Claude Opus 5.5 in Claude Code.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
