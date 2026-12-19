#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

export LC_ALL=C

if [ -d "$HOME/.elan/bin" ]; then
    case ":$PATH:" in
        *":$HOME/.elan/bin:"*) ;;
        *) export PATH="$HOME/.elan/bin:$PATH" ;;
    esac
fi

echo "=========================================="
echo " FORMAL MATHEMATICS VERIFICATION"
echo "=========================================="

echo "Timestamp: $(date -Iseconds)"

echo
echo "========== 1. TOOLCHAIN VERIFICATION =========="

for executable in elan lean lake python3 git; do
    command -v "$executable"
done

elan --version
lean --version
lake --version

EXPECTED_VERSION="$(cat lean-toolchain)"
EXPECTED_VERSION="${EXPECTED_VERSION##*:v}"

if ! lean --version | grep -Fq "version $EXPECTED_VERSION,"; then
    echo "FAIL: Lean toolchain version mismatch."
    exit 1
fi

echo "PASS: Lean toolchain version verified."

echo
echo "========== 2. DEPENDENCY VERIFICATION =========="

python3 scripts/verify_dependencies.py

echo
echo "========== 3. INCOMPLETE PROOF SCREENING =========="

if grep -rnE \
    --include='*.lean' \
    '\b(sorry|admit|sorryAx)\b' \
    FormalMathematics FormalMathematics.lean tests; then

    echo "FAIL: Potential incomplete proof detected."
    exit 1
fi

echo "PASS: No incomplete proof markers detected."

echo
echo "========== 4. STRICT PROOF VERIFICATION =========="

PROOF_LOG="$(mktemp)"
BUILD_LOG="$(mktemp)"

trap 'rm -f "$PROOF_LOG" "$BUILD_LOG"' EXIT

lake env lean -DwarningAsError=true \
    FormalMathematics/Foundations/MathlibVerification.lean \
    2>&1 | tee "$PROOF_LOG"

python3 - "$PROOF_LOG" <<'PY'
import re
import sys
from pathlib import Path

allowed = {
    "propext",
    "Classical.choice",
    "Quot.sound",
}

output = Path(sys.argv[1]).read_text()
reports = re.findall(
    r"depends on axioms:\s*\[([^\]]*)\]",
    output
)

axiom_free = output.count(
    "does not depend on any axioms"
)

count = len(reports) + axiom_free

if count != 10:
    raise SystemExit(
        f"FAIL: Expected 10 axiom reports, found {count}."
    )

for report in reports:
    axioms = {
        item.strip()
        for item in report.split(",")
        if item.strip()
    }

    unexpected = axioms - allowed

    if unexpected:
        raise SystemExit(
            f"FAIL: Unexpected axioms: {unexpected}"
        )

print(f"PASS: All {count} axiom reports verified.")
PY

echo
echo "========== 5. FULL PROJECT BUILD =========="

lake build 2>&1 | tee "$BUILD_LOG"

if grep -niE 'warning:|error:' "$BUILD_LOG"; then
    echo "FAIL: Build warnings or errors detected."
    exit 1
fi

echo "PASS: Warning-free project build."

echo
echo "========== 6. PUBLIC INTERFACE TEST =========="

lake env lean -DwarningAsError=true \
    tests/PublicInterface.lean

echo
echo "=========================================="
echo " PASS: ALL VERIFICATION CHECKS COMPLETED"
echo "=========================================="
