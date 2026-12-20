module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace ProofChallenges.ProbabilityStatistics

/-- C015: Three-event intersection bound. -/
theorem c015
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω)
    (A B C : Set Ω) :
    μ ((A ∩ B) ∩ C) ≤ μ A ∧
    μ ((A ∩ B) ∩ C) ≤ μ B ∧
    μ ((A ∩ B) ∩ C) ≤ μ C := by
  constructor
  · apply measure_mono
    intro x hx
    exact hx.1.1
  · constructor
    · apply measure_mono
      intro x hx
      exact hx.1.2
    · apply measure_mono
      intro x hx
      exact hx.2

/-- C016: Empirical mean of affine transformations. -/
theorem c016
    {ι : Type*} [Fintype ι] [Nonempty ι]
    (x : ι → ℝ)
    (a b : ℝ) :
    sampleMean (fun i => a*x i+b) =
      a*sampleMean x+b := by
  rw [sample_mean_translation,
      sample_mean_scaling]

/-- C017: Mean squared error symmetry. -/
theorem c017
    {ι : Type*} [Fintype ι]
    (x y : ι → ℝ) :
    meanSquaredError x y =
      meanSquaredError y x := by
  have h :
      (fun i => (x i-y i)^2) =
      (fun i => (y i-x i)^2) := by
    funext i
    ring
  simp only [mse_eq_sample_mean]
  rw [h]

#print axioms c015
#print axioms c016
#print axioms c017

end ProofChallenges.ProbabilityStatistics
