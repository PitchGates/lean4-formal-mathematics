module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace ProofChallenges.Optimization

/-- C018: Midpoint convexity of quadratic loss. -/
theorem c018
    (x y target : ℝ) :
    quadraticLoss ((x+y)/2) target ≤
      (quadraticLoss x target +
        quadraticLoss y target)/2 := by
  have h := quadratic_loss_convexity
    x y target (1/2)
    (by norm_num) (by norm_num)
  convert h using 1
  · congr 1
    ring
  · ring

/-- C019: One-step quadratic optimization. -/
theorem c019
    (x target : ℝ) :
    quadraticLoss
      (gradientStep (1/2) x target) target = 0 := by
  rw [gradient_step_half_eq_target]
  exact (quadratic_loss_zero_iff target target).2 rfl

/-- C020: Empirical MSE excess-risk identity. -/
theorem c020
    {ι : Type*} [Fintype ι] [Nonempty ι]
    (x : ι → ℝ)
    (c : ℝ) :
    meanSquaredError x (fun _ : ι => c) -
      meanSquaredError x
        (fun _ : ι => sampleMean x) =
      (c-sampleMean x)^2 := by
  rw [empirical_squared_error_decomposition x c,
      empirical_squared_error_decomposition
        x (sampleMean x)]
  ring

#print axioms c018
#print axioms c019
#print axioms c020

end ProofChallenges.Optimization
