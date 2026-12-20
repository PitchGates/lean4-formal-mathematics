# Mathematical Proof Evaluation Rubric

## Purpose

Evaluate synthetic mathematical proof candidates for
formal correctness, mathematical validity and fidelity
to their intended problem specifications.

## Evaluation dimensions

| Dimension | Weight |
|---|---:|
| Statement fidelity | 30 |
| Mathematical reasoning | 25 |
| Strict Lean verification | 25 |
| Proof completeness | 10 |
| Axiom integrity | 10 |
| Total | 100 |

## Acceptance gates

A candidate may be accepted only if:

1. Its formal statement represents the intended problem.
2. Its mathematical reasoning is valid.
3. Strict Lean compilation succeeds.
4. No unresolved proof obligations remain.
5. Its axiom dependencies satisfy the permitted policy.

Permitted standard axioms:

- propext
- Classical.choice
- Quot.sound

## Semantic failures

Successful compilation is necessary but not sufficient
for acceptance.

A compiling proof must still be rejected when it proves
a weaker conclusion, assumes unjustified additional
hypotheses, substitutes another mathematical quantity,
or addresses a different mathematical proposition.

Semantic labels in this dataset are documented
human-readable specifications developed with AI assistance.
They are not automatically inferred by the Lean compiler.

## Scoring policy

Numerical scores require a separate criterion-level
review. Expected rejection labels do not constitute
measured numerical scores.

## Dataset limitations

This is a deliberately constructed educational dataset.
It is not an independently sampled benchmark of
production AI systems or a measure of model accuracy.

Reference proofs and candidate diagnoses were developed
through AI-assisted portfolio construction.
