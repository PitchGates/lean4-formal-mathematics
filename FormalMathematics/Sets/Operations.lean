module

public import Mathlib
public import FormalMathematics.Logic.Connectives
public import FormalMathematics.Logic.Negation

/-!
# Sets and Set Operations

Formalization of subset relations, union,
intersection, complements, set differences,
and monotonicity over arbitrary types.
-/

set_option warningAsError true

public section

namespace FormalMathematics.Sets

/-- Theorem 049: Transitivity of subset inclusion. -/
theorem subset_transitivity
    {α : Type*}
    (A B C : Set α)
    (hAB : A ⊆ B)
    (hBC : B ⊆ C) :
    A ⊆ C := by
  intro x hx
  exact hBC (hAB hx)

/-- Theorem 050: Associativity of set union. -/
theorem union_associativity
    {α : Type*}
    (A B C : Set α) :
    (A ∪ B) ∪ C = A ∪ (B ∪ C) := by
  ext x
  change ((x ∈ A ∨ x ∈ B) ∨ x ∈ C) ↔
    (x ∈ A ∨ (x ∈ B ∨ x ∈ C))
  constructor
  · intro h
    rcases h with (hA | hB) | hC
    · exact Or.inl hA
    · exact Or.inr (Or.inl hB)
    · exact Or.inr (Or.inr hC)
  · intro h
    rcases h with hA | (hB | hC)
    · exact Or.inl (Or.inl hA)
    · exact Or.inl (Or.inr hB)
    · exact Or.inr hC

/-- Theorem 051: Intersection distributes over union. -/
theorem intersection_union_distributivity
    {α : Type*}
    (A B C : Set α) :
    A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C) := by
  ext x
  change (x ∈ A ∧ (x ∈ B ∨ x ∈ C)) ↔
    ((x ∈ A ∧ x ∈ B) ∨ (x ∈ A ∧ x ∈ C))
  exact FormalMathematics.Logic.conjunction_distributivity
    (x ∈ A) (x ∈ B) (x ∈ C)

/-- Theorem 052: De Morgan's law for set unions. -/
theorem complement_union
    {α : Type*}
    (A B : Set α) :
    (A ∪ B)ᶜ = Aᶜ ∩ Bᶜ := by
  ext x
  change (¬ (x ∈ A ∨ x ∈ B)) ↔
    (¬ (x ∈ A) ∧ ¬ (x ∈ B))
  exact FormalMathematics.Logic.de_morgan_disjunction
    (x ∈ A) (x ∈ B)

/-- Theorem 053: Decomposition by set difference. -/
theorem difference_intersection_decomposition
    {α : Type*}
    (A B : Set α) :
    A = (A \ B) ∪ (A ∩ B) := by
  classical
  ext x
  change x ∈ A ↔
    ((x ∈ A ∧ x ∉ B) ∨ (x ∈ A ∧ x ∈ B))
  constructor
  · intro hA
    by_cases hB : x ∈ B
    · exact Or.inr ⟨hA, hB⟩
    · exact Or.inl ⟨hA, hB⟩
  · intro h
    rcases h with h | h
    · exact h.1
    · exact h.1

/-- Theorem 054: Monotonicity of intersection. -/
theorem intersection_monotonicity
    {α : Type*}
    (A B C D : Set α)
    (hAB : A ⊆ B)
    (hCD : C ⊆ D) :
    A ∩ C ⊆ B ∩ D := by
  intro x hx
  exact ⟨hAB hx.1, hCD hx.2⟩

#print axioms subset_transitivity
#print axioms union_associativity
#print axioms intersection_union_distributivity
#print axioms complement_union
#print axioms difference_intersection_decomposition
#print axioms intersection_monotonicity

end FormalMathematics.Sets
