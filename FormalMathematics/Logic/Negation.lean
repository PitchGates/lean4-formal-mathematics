module

public import Mathlib

/-!
# Negation and Contradiction

Constructive formalization of negation, contradiction,
contraposition, double negation, and De Morgan laws.
-/

set_option warningAsError true

public section

namespace FormalMathematics.Logic

/-- Elimination of a contradiction. -/
theorem contradiction_elimination (P Q : Prop) :
    (P ∧ ¬ P) → Q := by
  intro h
  have hFalse : False := h.2 h.1
  exact False.elim hFalse

/-- Constructively valid contraposition. -/
theorem constructive_contraposition (P Q : Prop) :
    (P → Q) → ¬ Q → ¬ P := by
  intro hPQ hnQ hP
  exact hnQ (hPQ hP)

/-- Constructive introduction of double negation. -/
theorem double_negation_introduction (P : Prop) :
    P → ¬ ¬ P := by
  intro hP hnP
  exact hnP hP

/-- Constructive De Morgan equivalence for disjunction. -/
theorem de_morgan_disjunction (P Q : Prop) :
    ¬ (P ∨ Q) ↔ (¬ P ∧ ¬ Q) := by
  constructor
  · intro h
    constructor
    · intro hP
      exact h (Or.inl hP)
    · intro hQ
      exact h (Or.inr hQ)
  · intro h hPQ
    cases hPQ with
    | inl hP => exact h.1 hP
    | inr hQ => exact h.2 hQ

/-- Constructively valid De Morgan implication for conjunction. -/
theorem de_morgan_conjunction (P Q : Prop) :
    (¬ P ∨ ¬ Q) → ¬ (P ∧ Q) := by
  intro h hPQ
  cases h with
  | inl hnP => exact hnP hPQ.1
  | inr hnQ => exact hnQ hPQ.2

#print axioms contradiction_elimination
#print axioms constructive_contraposition
#print axioms double_negation_introduction
#print axioms de_morgan_disjunction
#print axioms de_morgan_conjunction

end FormalMathematics.Logic
