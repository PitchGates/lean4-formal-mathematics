module

import FormalMathematics

open MeasureTheory
open Set
open scoped ENNReal
open FormalMathematics.Probability

set_option warningAsError true

#check probability_empty
#check probability_universe
#check probability_monotonicity
#check probability_upper_bound
#check probability_disjoint_union
#check probability_complement_sum
#check probability_union_bound
#check probability_intersection_bound
#check probability_intersection_symmetry
#check probability_three_event_union_bound

example {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) :
    μ (∅ : Set Ω) = 0 := by
  exact probability_empty μ

example {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] :
    μ (Set.univ : Set Ω) = 1 := by
  exact probability_universe μ

example {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω)
    (A B : Set Ω) (h : A ⊆ B) :
    μ A ≤ μ B := by
  exact probability_monotonicity μ A B h

example {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (A : Set Ω) :
    μ A ≤ 1 := by
  exact probability_upper_bound μ A

example {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω)
    (A B : Set Ω)
    (hd : Disjoint A B)
    (hB : MeasurableSet B) :
    μ (A ∪ B) = μ A + μ B := by
  exact probability_disjoint_union μ A B hd hB

example {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (A : Set Ω) (hA : MeasurableSet A) :
    μ A + μ Aᶜ = 1 := by
  exact probability_complement_sum μ A hA

example {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω)
    (A B : Set Ω) :
    μ (A ∪ B) ≤ μ A + μ B := by
  exact probability_union_bound μ A B

example {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω)
    (A B : Set Ω) :
    μ (A ∩ B) ≤ μ A ∧
      μ (A ∩ B) ≤ μ B := by
  exact probability_intersection_bound μ A B

example {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω)
    (A B : Set Ω) :
    μ (A ∩ B) = μ (B ∩ A) := by
  exact probability_intersection_symmetry μ A B

example {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω)
    (A B C : Set Ω) :
    μ ((A ∪ B) ∪ C) ≤ μ A + μ B + μ C := by
  exact probability_three_event_union_bound μ A B C

-- Combined intersection and normalization bounds.
example {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (A B : Set Ω) :
    μ (A ∩ B) ≤ 1 := by
  exact le_trans
    (probability_intersection_bound μ A B).1
    (probability_upper_bound μ A)

-- Combined set distributivity and probability bounds.
example {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω)
    (A B C : Set Ω) :
    μ (A ∩ (B ∪ C)) ≤
      μ (A ∩ B) + μ (A ∩ C) := by
  have h :
      A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C) := by
    ext x
    constructor
    · intro hx
      rcases hx with ⟨ha, hb | hc⟩
      · exact Or.inl ⟨ha, hb⟩
      · exact Or.inr ⟨ha, hc⟩
    · intro hx
      rcases hx with ⟨ha, hb⟩ | ⟨ha, hc⟩
      · exact ⟨ha, Or.inl hb⟩
      · exact ⟨ha, Or.inr hc⟩
  rw [h]
  exact probability_union_bound μ (A ∩ B) (A ∩ C)
