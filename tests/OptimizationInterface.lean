module

import FormalMathematics

open FormalMathematics.Statistics
open FormalMathematics.Optimization

set_option warningAsError true

#check quadraticLoss
#check quadraticObjective
#check gradientStep

#check quadratic_loss_nonnegative
#check quadratic_loss_zero_iff
#check quadratic_convexity_identity
#check quadratic_loss_convexity
#check regularized_loss_lower_bound
#check quadratic_complete_square
#check quadratic_global_minimum
#check gradient_step_contraction
#check sample_mean_minimizes_mse
#check sample_mean_unique_mse_minimizer

example (x target : ℝ) :
    0 ≤ quadraticLoss x target := by
  exact quadratic_loss_nonnegative x target

example (x target : ℝ) :
    quadraticLoss x target = 0 ↔ x = target := by
  exact quadratic_loss_zero_iff x target

example (x y target t : ℝ) :
    t * quadraticLoss x target +
        (1 - t) * quadraticLoss y target -
        quadraticLoss (t * x + (1 - t) * y) target =
      t * (1 - t) * (x - y)^2 := by
  exact quadratic_convexity_identity x y target t

example (x y target t : ℝ)
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    quadraticLoss (t * x + (1 - t) * y) target ≤
      t * quadraticLoss x target +
        (1 - t) * quadraticLoss y target := by
  exact quadratic_loss_convexity x y target t ht0 ht1

example (x target lam : ℝ)
    (hlam : 0 ≤ lam) :
    quadraticLoss x target ≤
      quadraticLoss x target + lam * x^2 := by
  exact regularized_loss_lower_bound x target lam hlam

example (a b c x : ℝ)
    (ha : a ≠ 0) :
    quadraticObjective a b c x =
      a * (x + b / (2 * a))^2 +
        c - b^2 / (4 * a) := by
  exact quadratic_complete_square a b c x ha

example (a b c x : ℝ)
    (ha : 0 < a) :
    quadraticObjective a b c (-b / (2 * a)) ≤
      quadraticObjective a b c x := by
  exact quadratic_global_minimum a b c x ha

example (η x target : ℝ)
    (hη0 : 0 < η)
    (hη1 : η < 1)
    (hx : x ≠ target) :
    quadraticLoss (gradientStep η x target) target <
      quadraticLoss x target := by
  exact gradient_step_contraction η x target hη0 hη1 hx

example {ι : Type*} [Fintype ι] [Nonempty ι]
    (x : ι → ℝ) (c : ℝ) :
    meanSquaredError x
        (fun _ : ι => sampleMean x) ≤
      meanSquaredError x (fun _ : ι => c) := by
  exact sample_mean_minimizes_mse x c

example {ι : Type*} [Fintype ι] [Nonempty ι]
    (x : ι → ℝ) (c : ℝ) :
    (∀ d : ℝ,
      meanSquaredError x (fun _ : ι => c) ≤
        meanSquaredError x (fun _ : ι => d)) ↔
      c = sampleMean x := by
  exact sample_mean_unique_mse_minimizer x c

-- Concrete quadratic minimization.
example (x : ℝ) :
    quadraticObjective 1 (-6) 10 3 ≤
      quadraticObjective 1 (-6) 10 x := by
  have h :=
    quadratic_global_minimum 1 (-6) 10 x
      (by norm_num)
  norm_num at h
  exact h

-- A learning rate of one half reaches
-- the minimizer in one step.
example (x target : ℝ) :
    gradientStep (1 / 2) x target = target := by
  exact gradient_step_half_eq_target x target

-- Strict loss reduction for a concrete learning rate.
example (x target : ℝ)
    (hx : x ≠ target) :
    quadraticLoss
        (gradientStep (1 / 4) x target) target <
      quadraticLoss x target := by
  exact gradient_step_contraction
    (1 / 4) x target
    (by norm_num) (by norm_num) hx
