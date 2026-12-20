# AI Mathematical Proof Evaluation

A synthetic dataset of 30 defective mathematical
proof candidates and corrected Lean 4 reference proofs.

The evaluation dataset is separate from the 100
registered portfolio theorems and 20 proof challenges.

## Dataset distribution

| Category | Cases |
|---|---:|
| mathematical_reasoning | 5 |
| missing_hypotheses | 5 |
| type_elaboration | 5 |
| tactic_application | 5 |
| incomplete_proof | 5 |
| semantic_failure | 5 |

## Observed outcomes

- 25 candidates fail strict compilation.
- 5 candidates compile but fail statement fidelity.
- 30 corrected reference proofs pass verification.

All these outcomes were observed after the two documented candidate revisions.

## Case catalogue

| ID | Problem | Category |
|---|---|---|
| [E001](Cases/E001.md) | Incorrect polynomial expansion | mathematical_reasoning |
| [E002](Cases/E002.md) | Incorrect square of a negative number | mathematical_reasoning |
| [E003](Cases/E003.md) | Incorrect inequality direction | mathematical_reasoning |
| [E004](Cases/E004.md) | Incorrect natural-number summation | mathematical_reasoning |
| [E005](Cases/E005.md) | Invalid converse of implication | mathematical_reasoning |
| [E006](Cases/E006.md) | Division cancellation | missing_hypotheses |
| [E007](Cases/E007.md) | Strict positivity of a square | missing_hypotheses |
| [E008](Cases/E008.md) | Injectivity of an affine function | missing_hypotheses |
| [E009](Cases/E009.md) | Multiplication preserves order | missing_hypotheses |
| [E010](Cases/E010.md) | Monotonicity of squaring | missing_hypotheses |
| [E011](Cases/E011.md) | Natural-to-real proof type mismatch | type_elaboration |
| [E012](Cases/E012.md) | Logical proof type mismatch | type_elaboration |
| [E013](Cases/E013.md) | Incorrect function argument type | type_elaboration |
| [E014](Cases/E014.md) | Set element-type mismatch | type_elaboration |
| [E015](Cases/E015.md) | Matrix dimension mismatch | type_elaboration |
| [E016](Cases/E016.md) | Incorrect commutativity lemma | tactic_application |
| [E017](Cases/E017.md) | Inappropriate polynomial tactic | tactic_application |
| [E018](Cases/E018.md) | Incorrect existential witness | tactic_application |
| [E019](Cases/E019.md) | Incorrect conjunction projection | tactic_application |
| [E020](Cases/E020.md) | Incorrect divisibility witness | tactic_application |
| [E021](Cases/E021.md) | Incomplete implication composition | incomplete_proof |
| [E022](Cases/E022.md) | Incomplete quadratic nonnegativity | incomplete_proof |
| [E023](Cases/E023.md) | Incomplete set inclusion | incomplete_proof |
| [E024](Cases/E024.md) | Incomplete empirical mean translation | incomplete_proof |
| [E025](Cases/E025.md) | Incomplete gradient-step contraction | incomplete_proof |
| [E026](Cases/E026.md) | Weakened positivity conclusion | semantic_failure |
| [E027](Cases/E027.md) | Unjustified strengthening of assumptions | semantic_failure |
| [E028](Cases/E028.md) | Incorrect probability event | semantic_failure |
| [E029](Cases/E029.md) | Substituted statistical quantity | semantic_failure |
| [E030](Cases/E030.md) | Incorrect optimization objective | semantic_failure |

## Resources

- [Evaluation rubric](EvaluationRubric.md)
- [Evaluation registry](evaluation_registry.json)
- [Corrected reference proofs](CorrectedProofs/)

All cases are synthetic and AI-assisted.

## Reproducible Evaluation

    lake build
    python3 scripts/evaluate_proofs.py

The evaluator validates registry integrity,
executes strict Lean compilation, audits reference
axioms and generates structured reports.

| Result | Count |
|---|---:|
| Strict candidate failures | 25 |
| Compiling semantic failures | 5 |
| Verified reference proofs | 30 |
| Unexpected outcomes | 0 |

See the [evaluation summary](Reports/SUMMARY.md)
and [development revisions](Reports/development_revisions.json).

All five negative controls passed.

The semantic labels are supplied by the documented
specifications rather than inferred automatically.
