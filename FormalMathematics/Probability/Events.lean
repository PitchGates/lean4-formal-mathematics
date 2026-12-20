module

public import Mathlib

/-!
# Probability Theory

Formalization of fundamental probability measure
properties, event inclusion, measurable unions,
complements, and probability bounds.
-/

set_option warningAsError true

public section

open MeasureTheory
open Set
open scoped ENNReal

namespace FormalMathematics.Probability

/-- Theorem 071: The empty event has probability zero. -/
theorem probability_empty
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) :
    μ (∅ : Set Ω) = 0 := by
  exact measure_empty

/-- Theorem 072: The sample space has probability one. -/
theorem probability_universe
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] :
    μ (Set.univ : Set Ω) = 1 := by
  exact measure_univ

/-- Theorem 073: Probability is monotone under inclusion. -/
theorem probability_monotonicity
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω)
    (A B : Set Ω)
    (h : A ⊆ B) :
    μ A ≤ μ B := by
  exact measure_mono h

/-- Theorem 074: Every event has probability at most one. -/
theorem probability_upper_bound
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (A : Set Ω) :
    μ A ≤ 1 := by
  calc
    μ A ≤ μ Set.univ := measure_mono (Set.subset_univ A)
    _ = 1 := probability_universe μ

/-- Theorem 075: Disjoint measurable events are additive. -/
theorem probability_disjoint_union
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω)
    (A B : Set Ω)
    (hd : Disjoint A B)
    (hB : MeasurableSet B) :
    μ (A ∪ B) = μ A + μ B := by
  exact measure_union hd hB

/-- Theorem 076: An event and its complement
have total probability one. -/
theorem probability_complement_sum
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (A : Set Ω)
    (hA : MeasurableSet A) :
    μ A + μ Aᶜ = 1 := by
  have hd : Disjoint A Aᶜ := by
    exact disjoint_compl_right
  calc
    μ A + μ Aᶜ = μ (A ∪ Aᶜ) :=
      (probability_disjoint_union μ A Aᶜ hd hA.compl).symm
    _ = μ Set.univ := by rw [Set.union_compl_self]
    _ = 1 := probability_universe μ

/-- Theorem 077: Probability satisfies the union bound. -/
theorem probability_union_bound
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω)
    (A B : Set Ω) :
    μ (A ∪ B) ≤ μ A + μ B := by
  exact measure_union_le A B

/-- Theorem 078: Intersection probability is bounded
by the probability of either constituent event. -/
theorem probability_intersection_bound
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω)
    (A B : Set Ω) :
    μ (A ∩ B) ≤ μ A ∧
      μ (A ∩ B) ≤ μ B := by
  constructor
  · apply probability_monotonicity μ (A ∩ B) A
    intro x hx
    exact hx.1
  · apply probability_monotonicity μ (A ∩ B) B
    intro x hx
    exact hx.2

/-- Theorem 079: Intersection probability is symmetric. -/
theorem probability_intersection_symmetry
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω)
    (A B : Set Ω) :
    μ (A ∩ B) = μ (B ∩ A) := by
  rw [Set.inter_comm A B]

/-- Theorem 080: Union bound for three events. -/
theorem probability_three_event_union_bound
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω)
    (A B C : Set Ω) :
    μ ((A ∪ B) ∪ C) ≤ μ A + μ B + μ C := by
  calc
    μ ((A ∪ B) ∪ C) ≤ μ (A ∪ B) + μ C :=
      probability_union_bound μ (A ∪ B) C
    _ ≤ μ A + μ B + μ C :=
      by
        simpa only [add_comm] using
          (add_le_add_right
            (probability_union_bound μ A B) (μ C))

#print axioms probability_empty
#print axioms probability_universe
#print axioms probability_monotonicity
#print axioms probability_upper_bound
#print axioms probability_disjoint_union
#print axioms probability_complement_sum
#print axioms probability_union_bound
#print axioms probability_intersection_bound
#print axioms probability_intersection_symmetry
#print axioms probability_three_event_union_bound

end FormalMathematics.Probability
