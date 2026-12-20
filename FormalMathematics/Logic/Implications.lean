module

public import Mathlib

/-!
# Propositions and Implications

Foundational constructive proofs of propositional
implication using explicit mathematical reasoning.
-/

set_option warningAsError true

public section

namespace FormalMathematics.Logic

/-- Implication weakening. -/
theorem implication_weakening (P Q : Prop) :
    P → Q → P := by
  intro hP _hQ
  exact hP

/-- Permutation of implication assumptions. -/
theorem implication_permutation (P Q R : Prop) :
    (P → Q → R) → Q → P → R := by
  intro h hQ hP
  exact h hP hQ

/-- Contraction of repeated assumptions. -/
theorem implication_contraction (P Q : Prop) :
    (P → P → Q) → P → Q := by
  intro h hP
  exact h hP hP

/-- Distribution of implications. -/
theorem implication_distribution (P Q R : Prop) :
    (P → Q → R) → (P → Q) → P → R := by
  intro hPQR hPQ hP
  exact hPQR hP (hPQ hP)

/-- Composition of three implications. -/
theorem implication_chain (P Q R S : Prop) :
    (P → Q) → (Q → R) → (R → S) → P → S := by
  intro hPQ hQR hRS hP
  apply hRS
  apply hQR
  apply hPQ
  exact hP

#print axioms implication_weakening
#print axioms implication_permutation
#print axioms implication_contraction
#print axioms implication_distribution
#print axioms implication_chain

end FormalMathematics.Logic
