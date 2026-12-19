# Mathematical Verification and Quality Assurance

## 1. Verification Framework

The project uses Lean's theorem verification mechanisms
together with automated Bash and Python checks.

## 2. Verification Stages

| Stage | Verification |
|-------|--------------|
| 1 | Pinned Lean toolchain |
| 2 | Dependency revision consistency |
| 3 | Incomplete proof marker screening |
| 4 | Strict proof and axiom verification |
| 5 | Warning-free Lake build |
| 6 | Public theorem interface testing |

## 3. Axiom Policy

The initial verification theorems permit the standard
Lean axioms:

- propext
- Classical.choice
- Quot.sound

Unexpected axiom dependencies are rejected by the
initial axiom inspection script.

## 4. Controlled Negative Tests

| Test | Expected outcome | Observed result |
|------|------------------|-----------------|
| False arithmetic theorem | Rejection | Passed |
| Incomplete proof | Rejection | Passed |
| Incorrect dependency revision | Rejection | Passed |

## 5. Verified Baseline

Verification date: 2026-12-20.

- Six core Lean environment proofs verified.
- Ten Mathlib verification theorems verified.
- Nine dependency revisions matched.
- Ten axiom reports inspected.
- Lake build completed without warnings or errors.
- Public theorem interface verified.
- Automated verification passed without Conda.
- Final regression verification passed.
- Twelve local evidence files passed SHA256 checks.

## 6. Current Limitations

Dependency verification checks Git commit identifiers,
not every dependency working-tree file.

Incomplete proof screening is text-based and may
produce false positives in comments or strings.

The initial axiom audit covers the ten Mathlib
environment verification theorems.

Additional theorem modules will require expanded
verification coverage.

Intentionally invalid proof evaluation cases will
be isolated from the production mathematical library.

## 7. Execution

    ./scripts/verify.sh
