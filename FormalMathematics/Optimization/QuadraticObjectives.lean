module

public import Mathlib
public import FormalMathematics.Statistics.EmpiricalMoments

/-!
# Mathematical Optimization

Quadratic objectives, convexity, regularization,
analytical minimization, gradient descent,
and empirical least-squares optimization.
-/

set_option warningAsError true

public section

open FormalMathematics.Statistics

namespace FormalMathematics.Optimization

/-- Squared distance from a target. -/
noncomputable def quadraticLoss
    (x target : ℝ) : ℝ :=
  (x - target)^2

/-- A general univariate quadratic objective. -/
noncomputable def quadraticObjective
    (a b c x : ℝ) : ℝ :=
  a * x^2 + b * x + c

/-- One gradient descent step for squared loss. -/
noncomputable def gradientStep
    (η x target : ℝ) : ℝ :=
  x - η * (2 * (x - target))

/-- Theorem 091: Quadratic loss is nonnegative. -/
theorem quadratic_loss_nonnegative
    (x target : ℝ) :
    0 ≤ quadraticLoss x target := by
  unfold quadraticLoss
  exact sq_nonneg (x - target)

/-- Theorem 092: Squared loss vanishes exactly
at its unique minimizer. -/
theorem quadratic_loss_zero_iff
    (x target : ℝ) :
    quadraticLoss x target = 0 ↔ x = target := by
  unfold quadraticLoss
  constructor
  · intro h
    nlinarith
  · intro h
    rw [h]
    ring

/-- Theorem 093: Exact quadratic convexity gap. -/
theorem quadratic_convexity_identity
    (x y target t : ℝ) :
    t * quadraticLoss x target +
        (1 - t) * quadraticLoss y target -
        quadraticLoss (t * x + (1 - t) * y) target =
      t * (1 - t) * (x - y)^2 := by
  unfold quadraticLoss
  ring

/-- Theorem 094: Squared loss satisfies the
two-point convexity inequality. -/
theorem quadratic_loss_convexity
    (x y target t : ℝ)
    (ht0 : 0 ≤ t)
    (ht1 : t ≤ 1) :
    quadraticLoss (t * x + (1 - t) * y) target ≤
      t * quadraticLoss x target +
        (1 - t) * quadraticLoss y target := by
  have hgap :
      0 ≤ t * (1 - t) * (x - y)^2 :=
    mul_nonneg
      (mul_nonneg ht0 (sub_nonneg.mpr ht1))
      (sq_nonneg (x - y))
  have hidentity :=
    quadratic_convexity_identity x y target t
  linarith

/-- Theorem 095: Nonnegative quadratic
regularization cannot decrease the base loss. -/
theorem regularized_loss_lower_bound
    (x target lam : ℝ)
    (hlam : 0 ≤ lam) :
    quadraticLoss x target ≤
      quadraticLoss x target + lam * x^2 := by
  have hreg : 0 ≤ lam * x^2 :=
    mul_nonneg hlam (sq_nonneg x)
  linarith

/-- Theorem 096: Completing the square for
a quadratic objective with nonzero leading term. -/
theorem quadratic_complete_square
    (a b c x : ℝ)
    (ha : a ≠ 0) :
    quadraticObjective a b c x =
      a * (x + b / (2 * a))^2 +
        c - b^2 / (4 * a) := by
  unfold quadraticObjective
  field_simp [ha]; ring

/-- Theorem 097: A positive quadratic attains
its global minimum at its stationary point. -/
theorem quadratic_global_minimum
    (a b c x : ℝ)
    (ha : 0 < a) :
    quadraticObjective a b c (-b / (2 * a)) ≤
      quadraticObjective a b c x := by
  have h :
      quadraticObjective a b c x -
        quadraticObjective a b c (-b / (2 * a)) =
      a * (x + b / (2 * a))^2 := by
    unfold quadraticObjective
    field_simp [ne_of_gt ha]; ring
  have hn :
      0 ≤ a * (x + b / (2 * a))^2 :=
    mul_nonneg (le_of_lt ha) (sq_nonneg _)
  linarith

/-- Theorem 098: Gradient descent contracts
squared loss when the learning rate is in (0,1). -/
theorem gradient_step_contraction
    (η x target : ℝ)
    (hη0 : 0 < η)
    (hη1 : η < 1)
    (hx : x ≠ target) :
    quadraticLoss (gradientStep η x target) target <
      quadraticLoss x target := by
  have hfactor :
      0 < 4 * η * (1 - η) :=
    mul_pos
      (mul_pos (by norm_num) hη0)
      (sub_pos.mpr hη1)
  have hdiff : x - target ≠ 0 :=
    sub_ne_zero.mpr hx
  have hsq : 0 < (x - target)^2 :=
    sq_pos_of_ne_zero hdiff
  have hpositive :
      0 < (4 * η * (1 - η)) * (x - target)^2 :=
    mul_pos hfactor hsq
  have hidentity :
      quadraticLoss x target -
        quadraticLoss (gradientStep η x target) target =
      (4 * η * (1 - η)) * (x - target)^2 := by
    unfold quadraticLoss gradientStep
    ring
  linarith

/-- Theorem 099: The sample mean globally
minimizes empirical squared error. -/
theorem sample_mean_minimizes_mse
    {ι : Type*} [Fintype ι] [Nonempty ι]
    (x : ι → ℝ) (c : ℝ) :
    meanSquaredError x
        (fun _ : ι => sampleMean x) ≤
      meanSquaredError x (fun _ : ι => c) := by
  have hmean :
      meanSquaredError x
          (fun _ : ι => sampleMean x) =
        sampleVariance x := by
    calc
      meanSquaredError x
          (fun _ : ι => sampleMean x) =
        sampleVariance x +
          (sampleMean x - sampleMean x)^2 :=
        empirical_squared_error_decomposition x
          (sampleMean x)
      _ = sampleVariance x := by ring
  rw [hmean, empirical_squared_error_decomposition x c]
  have hnonneg := sq_nonneg (sampleMean x - c)
  linarith

/-- Theorem 100: The sample mean is the
unique global minimizer of constant-prediction MSE. -/
theorem sample_mean_unique_mse_minimizer
    {ι : Type*} [Fintype ι] [Nonempty ι]
    (x : ι → ℝ) (c : ℝ) :
    (∀ d : ℝ,
      meanSquaredError x (fun _ : ι => c) ≤
        meanSquaredError x (fun _ : ι => d)) ↔
      c = sampleMean x := by
  constructor
  · intro h
    have hopt := h (sampleMean x)
    rw [empirical_squared_error_decomposition x c,
        empirical_squared_error_decomposition x
          (sampleMean x)] at hopt
    nlinarith [sq_nonneg (sampleMean x - c)]
  · intro hc
    subst c
    intro d
    exact sample_mean_minimizes_mse x d

/-- A half-step learning rate reaches the
quadratic-loss minimizer in one iteration. -/
lemma gradient_step_half_eq_target
    (x target : ℝ) :
    gradientStep (1 / 2) x target = target := by
  unfold gradientStep
  ring

#print axioms quadratic_loss_nonnegative
#print axioms quadratic_loss_zero_iff
#print axioms quadratic_convexity_identity
#print axioms quadratic_loss_convexity
#print axioms regularized_loss_lower_bound
#print axioms quadratic_complete_square
#print axioms quadratic_global_minimum
#print axioms gradient_step_contraction
#print axioms sample_mean_minimizes_mse
#print axioms sample_mean_unique_mse_minimizer

end FormalMathematics.Optimization
