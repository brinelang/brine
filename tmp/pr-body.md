WebAssembly programs built with brine were mostly debug info. wasi-sdk's C library carries DWARF, and the linker kept all of it in release and dev builds: a release hello world was 398 KB, of which about 360 KB was debug sections. Every page that loads a brine program downloaded it.

Now non-debug wasm/web links pass `--strip-debug` to wasm-ld. That release hello world is 36 KB. `--debug` builds keep their debug info.

The web-build integration test now checks, through Node, that `program.wasm` has no `.debug_info` section. It fails without the driver change.

Reviewed with sol-loop: 1 round with gpt-6.1-sol. Sol verdict: approved

Created with Claude Opus 5.5 in Claude Code.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
