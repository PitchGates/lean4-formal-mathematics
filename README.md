# Formal Mathematics and Machine-Verified Proofs Using Lean 4

A structured mathematical formalization and proof verification
project developed using Lean 4 and Mathlib.

## Project Overview

This project explores mathematical formalization, interactive
theorem proving, machine-verified reasoning, and systematic
evaluation of mathematical proofs.

The objective is to develop a reproducible collection of
mathematical theorems, formal proof challenges, and proof
evaluation cases across multiple mathematical disciplines.

## Technology Stack

- Lean 4 v4.37.1
- Mathlib v4.37.1
- Lake build system
- Elan toolchain manager
- Python 3
- Bash
- Git
- Visual Studio Code with Lean 4

## Mathematical Domains

The planned mathematical library covers:

- Mathematical foundations
- Propositional and predicate logic
- Algebra and inequalities
- Number theory
- Linear algebra
- Probability theory
- Mathematical statistics
- Optimization

## Project Structure

    FormalMathematics/
        Foundations/
        Logic/
        Algebra/
        NumberTheory/
        LinearAlgebra/
        Probability/
        Statistics/
        Optimization/

    ProofChallenges/
        Problems/
        ReferenceSolutions/

    Evaluation/
        InvalidProofs/
        CorrectedProofs/

    scripts/
    tests/
    docs/
    .github/workflows/

The structure includes directories reserved for future development.

## Current Development Status

| Deliverable | Completed | Target |
|-------------|-----------|--------|
| Environment verification proofs | 16 | 16 |
| Substantive mathematical proofs | 100 | 100 |
| Formal proof challenges | 20 | 20 |
| Proof evaluation cases | 30 | 30 |

Six initial Lean smoke-test proofs were verified outside
the repository. Ten Mathlib verification theorems are
included in the project library.

Environment verification examples are excluded from the
substantive mathematical proof count.

## Installation

Install Elan using the official Lean installation instructions:

https://lean-lang.org/install/

After obtaining the repository, execute from the project root:

    lake exe cache get
    lake build

The Lean toolchain is pinned in `lean-toolchain`.
Mathlib and its dependencies are specified in
`lakefile.toml` and `lake-manifest.json`.

## Automated Verification

Execute:

    ./scripts/verify.sh

The verification pipeline checks:

1. Lean toolchain compatibility.
2. Dependency revision consistency.
3. Incomplete proof markers.
4. Registry-driven theorem verification and axiom auditing.
5. Warning-free project compilation.
6. Automated public interface testing.

## Quality Assurance

The initial verification framework has passed positive,
negative, and regression tests.

Invalid mathematical proofs, incomplete proofs, and
simulated dependency revision mismatches were correctly
rejected during controlled testing.

## Documentation

- [Reproducibility](docs/REPRODUCIBILITY.md)
- [Verification methodology](docs/VERIFICATION.md)
- [Development roadmap](docs/ROADMAP.md)
- [Environment specifications](docs/ENVIRONMENT.md)

## Project Status

Active development.

This repository is an independent mathematical programming
and formal reasoning portfolio project.

## License

This project's original contributions are distributed
under the MIT License.

See [LICENSE](LICENSE) for the complete license terms.

Third-party dependencies remain subject to their
respective licenses.

## Mathematical Logic: Propositions and Implications

The first mathematical logic module contains five
machine-verified constructive theorems:

- Implication weakening
- Implication permutation
- Implication contraction
- Implication distribution
- Composition of implications

All five theorems are axiom-free and accessible
through the public FormalMathematics library.

Source: [Implications.lean](FormalMathematics/Logic/Implications.lean)

## Mathematical Logic: Conjunction and Disjunction

Five constructive theorems formalize:

- Conjunction commutativity
- Conjunction associativity
- Disjunction commutativity
- Conjunction distribution over disjunction
- Disjunction elimination through implications

All five theorems have passed strict Lean verification
without additional axiom dependencies.

Source: [Connectives.lean](FormalMathematics/Logic/Connectives.lean)

## Mathematical Logic: Negation and Contradiction

Five constructive theorems formalize:

- Contradiction elimination
- Constructive contraposition
- Double negation introduction
- De Morgan equivalence for disjunction
- De Morgan implication for conjunction

All five theorems are axiom-free. The module
distinguishes constructively valid logical principles
from principles requiring additional assumptions.

Source: [Negation.lean](FormalMathematics/Logic/Negation.lean)

## Mathematical Logic: Universal and Existential Quantification

Five constructive predicate logic theorems formalize:

- Universal quantifier specialization
- Universal distribution over conjunction
- Existential witness transformation
- Existential distribution over disjunction
- Negation of existential quantification

All five theorems are universe-polymorphic and
axiom-free. They do not require the underlying
mathematical type to be inhabited.

Source: [Quantifiers.lean](FormalMathematics/Logic/Quantifiers.lean)

## Mathematical Logic: Equality, Rewriting and Induction

Five constructive mathematical theorems formalize:

- Equality symmetry
- Equality transitivity
- Function congruence
- Natural number additive identities
- Natural number addition associativity

The arithmetic results use definitional equality,
rewriting, function congruence, and explicit
mathematical induction.

All five theorems are axiom-free.

Source: [EqualityInduction.lean](FormalMathematics/Logic/EqualityInduction.lean)

## Phase 2 Mathematical Proof Milestone

The mathematical proof target for Phase 2 has
been achieved: 25 machine-verified constructive
foundational theorems across five portfolio modules.

All 25 portfolio theorems have been verified
without additional axiom dependencies.

Independent interactive proof development and
competency assessment remain separate learning
objectives.

## Algebraic Identities

Eight machine-verified polynomial identities over
arbitrary commutative rings cover:

- Square and cube expansions
- Sum and difference of cubes
- Binomial multiplication
- Lagrange's two-square identity
- Algebraic telescoping identities

The module demonstrates generic algebraic
formalization and polynomial normalization using
Mathlib's ring tactic.

Source: [Identities.lean](FormalMathematics/Algebra/Identities.lean)

## Mathematical Inequalities

Seven machine-verified real-valued inequalities
cover linear arithmetic, convex combinations,
arithmetic-geometric mean bounds, Cauchy-Schwarz,
weighted Young inequalities, positivity, and
monotonicity.

The module demonstrates linear and nonlinear
arithmetic automation and cross-module reuse
of previously verified algebraic identities.

Source: [Inequalities.lean](FormalMathematics/Algebra/Inequalities.lean)

## Elementary Number Theory

Eight machine-verified number theory theorems
cover divisibility, parity, modular arithmetic,
prime numbers, and finite arithmetic series.

Proof techniques include existential witness
construction, case analysis, integer arithmetic
automation, polynomial normalization, and
mathematical induction.

Source: [Arithmetic.lean](FormalMathematics/NumberTheory/Arithmetic.lean)

## Sets and Set Operations

Six machine-verified set theory theorems cover
subset transitivity, union associativity,
distributivity, complements, set differences,
and intersection monotonicity.

The proofs are generalized over arbitrary
types and demonstrate set extensionality,
membership reasoning, classical case analysis,
and reuse of verified mathematical logic.

Source: [Operations.lean](FormalMathematics/Sets/Operations.lean)

## Functions and Mappings

Six machine-verified theorems formalize
injectivity, surjectivity, bijectivity,
function composition, inverse functions,
and preimage intersections.

The module demonstrates constructive proofs,
existential witness construction, equality
reasoning, and cross-module theorem reuse.

Source: [Mappings.lean](FormalMathematics/Functions/Mappings.lean)

## Phase 3 Mathematical Formalization Milestone

Phase 3 contributes 35 machine-verified
mathematical theorems across five domains:

| Domain | Verified theorems |
|---|---:|
| Algebraic identities | 8 |
| Mathematical inequalities | 7 |
| Elementary number theory | 8 |
| Sets and set operations | 6 |
| Functions and mappings | 6 |
| Total | 35 |

Combined with the 25 foundational logic
theorems, the portfolio now contains
60 of its planned 100 mathematical proofs.

These are guided formalization exercises
verified by Lean. Independent proficiency
assessment remains a separate milestone.

## Linear Algebra

Ten machine-verified theorems formalize vector
space identities, linear transformations,
kernel and range closure, the equivalence
between injectivity and trivial kernels,
and matrix transpose operations.

The module uses abstract Mathlib vector spaces,
real-valued linear maps, submodules, and matrices.

Interface tests demonstrate theorem reuse over
abstract and finite-dimensional vector spaces.

Source: [VectorSpaces.lean](FormalMathematics/LinearAlgebra/VectorSpaces.lean)

## Probability Theory

Ten machine-verified theorems formalize
fundamental probability measure properties,
normalization, event monotonicity, disjoint
additivity, complements, intersection bounds,
and finite union bounds.

The module uses Mathlib measurable spaces,
measures, probability measure typeclasses,
and extended nonnegative real numbers.

Interface tests demonstrate theorem reuse
and integration with the set theory module.

Source: [Events.lean](FormalMathematics/Probability/Events.lean)

## Mathematical Statistics

Ten machine-verified statistical theorems
and four reusable definitions formalize
finite-sample means, empirical population
variance, covariance, and mean squared error.

The module establishes mean linearity,
translation equivariance, zero-centered sums,
variance nonnegativity, covariance symmetry,
and finite-sample squared-error decomposition.

Explicit nonempty sample assumptions are
included where nonzero sample size is required.

Variance uses population normalization by n,
rather than the unbiased sample normalization
by n minus one.

Source: [EmpiricalMoments.lean](FormalMathematics/Statistics/EmpiricalMoments.lean)

## Mathematical Optimization

Ten machine-verified optimization theorems
establish quadratic loss nonnegativity,
convexity, regularization bounds, analytical
quadratic minimization, gradient descent
contraction, and empirical least-squares
optimality.

Three reusable definitions represent squared
loss, general quadratic objectives, and a
gradient descent update.

The final two theorems reuse the statistical
squared-error decomposition to establish
global optimality and uniqueness of the
sample mean under constant-prediction MSE.

Source: [QuadraticObjectives.lean](FormalMathematics/Optimization/QuadraticObjectives.lean)

## 100-Theorem Mathematical Milestone

The mathematical formalization target has
been reached with 100 portfolio theorems
and 10 additional environment verification
theorems.

All registered proofs pass strict Lean
verification, dependency validation,
permitted-axiom auditing, project builds,
and public interface testing.

Formal proof challenges and proof evaluation
benchmarks remain separate deliverables.

This repository represents guided mathematical
formalization and does not constitute an
independent proficiency assessment.

## Formal Mathematical Proof Challenges

The repository includes 20 guided mathematical
challenges with machine-verified Lean 4 reference
solutions across seven mathematical domains.

| Domain | Verified challenges |
|---|---:|
| Logic | 3 |
| Algebra and inequalities | 4 |
| Number theory | 3 |
| Sets and functions | 2 |
| Linear algebra | 2 |
| Probability and statistics | 3 |
| Mathematical optimization | 3 |
| **Total** | **20** |

Challenge resources:

- [Problem specifications](ProofChallenges/Problems/)
- [Reference solutions](ProofChallenges/ReferenceSolutions/)
- [Challenge documentation](ProofChallenges/README.md)
- [Challenge registry](ProofChallenges/challenge_registry.json)

After building the core library, run:

```bash
python3 scripts/verify_challenges.py
```

Challenge verification is also included in the
standard project verification pipeline.

All 20 reference proofs passed strict compilation
and axiom dependency auditing.

These guided reference solutions are separate from
the 100 registered portfolio theorems and do not
constitute an independent competency assessment.

## Synthetic AI Mathematical Proof Evaluation

The evaluation component contains 30 synthetic
defective proof candidates and 30 machine-verified
corrected reference proofs.

| Evaluation metric | Observed result |
|---|---:|
| Evaluation cases | 30 |
| Strict candidate rejections | 25 |
| Documented semantic rejections | 5 |
| Verified corrected proofs | 30 |
| Axiom-free corrected proofs | 6 |
| Unexpected outcomes | 0 |
| Unauthorized reference axioms | 0 |
| Negative controls passed | 5 |

Evaluation resources:

- [Case catalogue](Evaluation/README.md)
- [Evaluation rubric](Evaluation/EvaluationRubric.md)
- [JSON results](Evaluation/Reports/evaluation_results.json)
- [CSV results](Evaluation/Reports/evaluation_results.csv)
- [Verification summary](Evaluation/Reports/SUMMARY.md)
- [Development revisions](Evaluation/Reports/development_revisions.json)

To regenerate the evaluation reports:

    lake build
    python3 scripts/evaluate_proofs.py

Evaluation is also integrated into the main
verification pipeline.

Semantic rejection labels are documented judgments
about statement fidelity. They are not automatically
inferred by Lean.

This deliberately constructed AI-assisted dataset
is not an independent benchmark of AI model accuracy
or independently assessed Lean proficiency.
