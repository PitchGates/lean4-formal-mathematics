module

public import Mathlib

/-!
# Universal and Existential Quantification

Constructive formalization of predicate logic,
universal specialization, existential witnesses,
quantifier distribution, and quantified negation.
-/

set_option warningAsError true

public section

namespace FormalMathematics.Logic

/-- Specialization of a universal proposition. -/
theorem universal_specialization {α : Type*}
    (P : α → Prop) (a : α) :
    (∀ x, P x) → P a := by
  intro h
  exact h a

/-- Distribution of universal quantification over conjunction. -/
theorem universal_conjunction_distribution {α : Type*}
    (P Q : α → Prop) :
    (∀ x, P x ∧ Q x) ↔
    ((∀ x, P x) ∧ (∀ x, Q x)) := by
  constructor
  · intro h
    constructor
    · intro x
      exact (h x).1
    · intro x
      exact (h x).2
  · intro h x
    exact ⟨h.1 x, h.2 x⟩

/-- Transformation of an existential witness through implication. -/
theorem existential_witness_transformation {α : Type*}
    (P Q : α → Prop) :
    (∀ x, P x → Q x) →
    (∃ x, P x) → (∃ x, Q x) := by
  intro hPQ hP
  rcases hP with ⟨a, ha⟩
  exact ⟨a, hPQ a ha⟩

/-- Distribution of existential quantification over disjunction. -/
theorem existential_disjunction_distribution {α : Type*}
    (P Q : α → Prop) :
    (∃ x, P x ∨ Q x) ↔
    ((∃ x, P x) ∨ (∃ x, Q x)) := by
  constructor
  · intro h
    rcases h with ⟨a, ha⟩
    cases ha with
    | inl hP => exact Or.inl ⟨a, hP⟩
    | inr hQ => exact Or.inr ⟨a, hQ⟩
  · intro h
    rcases h with ⟨a, hP⟩ | ⟨a, hQ⟩
    · exact ⟨a, Or.inl hP⟩
    · exact ⟨a, Or.inr hQ⟩

/-- Constructive equivalence for negated existential quantification. -/
theorem negated_existential_equivalence {α : Type*}
    (P : α → Prop) :
    ¬ (∃ x, P x) ↔ (∀ x, ¬ P x) := by
  constructor
  · intro h x hx
    exact h ⟨x, hx⟩
  · intro h hex
    rcases hex with ⟨x, hx⟩
    exact h x hx

#print axioms universal_specialization
#print axioms universal_conjunction_distribution
#print axioms existential_witness_transformation
#print axioms existential_disjunction_distribution
#print axioms negated_existential_equivalence

end FormalMathematics.Logic
