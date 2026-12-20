module

import FormalMathematics

open FormalMathematics.Sets

set_option warningAsError true

#check subset_transitivity
#check union_associativity
#check intersection_union_distributivity
#check complement_union
#check difference_intersection_decomposition
#check intersection_monotonicity

example {α : Type*}
    (A B C : Set α)
    (hAB : A ⊆ B)
    (hBC : B ⊆ C) :
    A ⊆ C := by
  exact subset_transitivity A B C hAB hBC

example {α : Type*}
    (A B C : Set α) :
    (A ∪ B) ∪ C = A ∪ (B ∪ C) := by
  exact union_associativity A B C

example {α : Type*}
    (A B C : Set α) :
    A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C) := by
  exact intersection_union_distributivity A B C

example {α : Type*}
    (A B : Set α) :
    (A ∪ B)ᶜ = Aᶜ ∩ Bᶜ := by
  exact complement_union A B

example {α : Type*}
    (A B : Set α) :
    A = (A \ B) ∪ (A ∩ B) := by
  exact difference_intersection_decomposition A B

example {α : Type*}
    (A B C D : Set α)
    (hAB : A ⊆ B)
    (hCD : C ⊆ D) :
    A ∩ C ⊆ B ∩ D := by
  exact intersection_monotonicity A B C D hAB hCD

-- Combine subset transitivity and intersection monotonicity.
example {α : Type*}
    (A B C D E : Set α)
    (hAB : A ⊆ B)
    (hBC : B ⊆ C)
    (hDE : D ⊆ E) :
    A ∩ D ⊆ C ∩ E := by
  exact intersection_monotonicity A C D E
    (subset_transitivity A B C hAB hBC) hDE

-- Specialization to sets of natural numbers.
example (A B C : Set ℕ) :
    A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C) := by
  exact intersection_union_distributivity A B C

-- Specialization to sets of real numbers.
example (A B : Set ℝ) :
    A = (A \ B) ∪ (A ∩ B) := by
  exact difference_intersection_decomposition A B

-- Recover membership information from De Morgan's law.
example {α : Type*}
    (A B : Set α)
    (x : α)
    (h : x ∈ (A ∪ B)ᶜ) :
    x ∉ A ∧ x ∉ B := by
  rw [complement_union A B] at h
  exact h
