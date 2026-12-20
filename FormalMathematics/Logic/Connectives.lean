module

public import Mathlib

/-!
# Conjunction and Disjunction

Constructive formalization of logical connectives,
equivalences, distributivity, and proof by cases.
-/

set_option warningAsError true

public section

namespace FormalMathematics.Logic

/-- Commutativity of conjunction. -/
theorem conjunction_commutativity (P Q : Prop) :
    (P ∧ Q) ↔ (Q ∧ P) := by
  constructor
  · intro h
    exact ⟨h.2, h.1⟩
  · intro h
    exact ⟨h.2, h.1⟩

/-- Associativity of conjunction. -/
theorem conjunction_associativity (P Q R : Prop) :
    ((P ∧ Q) ∧ R) ↔ (P ∧ (Q ∧ R)) := by
  constructor
  · intro h
    exact ⟨h.1.1, ⟨h.1.2, h.2⟩⟩
  · intro h
    exact ⟨⟨h.1, h.2.1⟩, h.2.2⟩

/-- Commutativity of disjunction. -/
theorem disjunction_commutativity (P Q : Prop) :
    (P ∨ Q) ↔ (Q ∨ P) := by
  constructor
  · intro h
    cases h with
    | inl hP => exact Or.inr hP
    | inr hQ => exact Or.inl hQ
  · intro h
    cases h with
    | inl hQ => exact Or.inr hQ
    | inr hP => exact Or.inl hP

/-- Distribution of conjunction over disjunction. -/
theorem conjunction_distributivity (P Q R : Prop) :
    (P ∧ (Q ∨ R)) ↔ ((P ∧ Q) ∨ (P ∧ R)) := by
  constructor
  · intro h
    rcases h with ⟨hP, hQ | hR⟩
    · left
      exact ⟨hP, hQ⟩
    · right
      exact ⟨hP, hR⟩
  · intro h
    rcases h with ⟨hP, hQ⟩ | ⟨hP, hR⟩
    · exact ⟨hP, Or.inl hQ⟩
    · exact ⟨hP, Or.inr hR⟩

/-- Disjunction elimination through implications. -/
theorem disjunction_elimination (P Q R : Prop) :
    (P → R) → (Q → R) → (P ∨ Q) → R := by
  intro hPR hQR h
  exact Or.elim h hPR hQR

#print axioms conjunction_commutativity
#print axioms conjunction_associativity
#print axioms disjunction_commutativity
#print axioms conjunction_distributivity
#print axioms disjunction_elimination

end FormalMathematics.Logic
