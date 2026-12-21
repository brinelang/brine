#!/usr/bin/env sh
# Pre-commit hook: prevents unapproved edits to RULES.br, rules/, RULES.lock,
# brine.lock, and `# @locked` contract blocks by verifying the STAGED git index
# (not the working tree, so partially staged contract edits cannot escape).
#
# Humans intentionally updating the spec can run:
#   BRINE_ALLOW_SPEC_EDIT=1 git commit ...
set -eu

BRINE_BIN="${BRINE_BIN:-brine}"
if ! command -v "$BRINE_BIN" >/dev/null 2>&1; then
    if [ -x "./brine" ]; then
        BRINE_BIN="./brine"
    elif [ -x "./brine.exe" ]; then
        BRINE_BIN="./brine.exe"
    fi
fi

# Resolve absolute path before changing/inspecting temp index checkout
case "$BRINE_BIN" in
    /*|[A-Za-z]:/*) ;;
    */*) BRINE_BIN="$(pwd)/$BRINE_BIN" ;;
esac

if [ "${BRINE_ALLOW_SPEC_EDIT:-0}" != "1" ]; then
    # Use NUL-delimited paths with rename detection disabled; propagate git errors.
    python3 -c '
import subprocess, sys
out = subprocess.check_output(
    ["git", "diff", "--cached", "--name-only", "-z", "--no-renames", "--diff-filter=ACMRD"]
)
bad = []
for raw in out.split(b"\0"):
    if not raw:
        continue
    p = raw.decode("utf-8", "surrogateescape")
    parts = p.split("/")
    base = parts[-1]
    if base in ("RULES.br", "RULES.lock", "brine.lock") or "rules" in parts[:-1]:
        bad.append(p)
if bad:
    sys.stderr.write("error: refusing commit because locked specification files are staged:\n")
    for b in bad:
        sys.stderr.write(f"  {b}\n")
    sys.stderr.write("hint: coding agents must fix the implementation instead of weakening RULES.br.\n")
    sys.stderr.write("hint: if a human spec owner approved this change, run `brine lock` and commit with BRINE_ALLOW_SPEC_EDIT=1.\n")
    sys.exit(1)
'
fi

# Verify the exact STAGED git index tree (not the working tree) when brine.lock is staged/tracked.
if git ls-files --error-unmatch brine.lock >/dev/null 2>&1; then
    STAGED_DIR=$(mktemp -d "${TMPDIR:-/tmp}/brine-staged-XXXXXX")
    trap 'rm -rf "$STAGED_DIR"' EXIT INT TERM
    git checkout-index --all --force --prefix="$STAGED_DIR/"
    "$BRINE_BIN" verify-lock "$STAGED_DIR"
fi
