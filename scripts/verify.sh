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

BUILD_LOG="$(mktemp)"

trap 'rm -f "$BUILD_LOG"' EXIT

python3 scripts/audit_proofs.py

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

shopt -s nullglob globstar

TEST_FILES=(tests/**/*.lean)

if [ "${#TEST_FILES[@]}" -eq 0 ]; then
    echo "FAIL: No public interface tests found."
    exit 1
fi

for TEST_FILE in "${TEST_FILES[@]}"; do
    echo "Testing: $TEST_FILE"

    lake env lean -DwarningAsError=true "$TEST_FILE"
done

echo "PASS: All ${#TEST_FILES[@]} interface files verified."

echo

echo
echo "========== 7. FORMAL PROOF CHALLENGE VERIFICATION =========="

python3 scripts/verify_challenges.py


echo
echo "========== 8. SYNTHETIC AI PROOF EVALUATION =========="

(
    EVALUATION_REPORT_DIR="$(mktemp -d)"

    trap 'rm -rf "$EVALUATION_REPORT_DIR"' EXIT

    python3 scripts/evaluate_proofs.py \
        --report-dir "$EVALUATION_REPORT_DIR"
)

echo "=========================================="
echo " PASS: ALL VERIFICATION CHECKS COMPLETED"
echo "=========================================="
