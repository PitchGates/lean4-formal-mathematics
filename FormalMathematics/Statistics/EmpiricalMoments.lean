module

public import Mathlib

/-!
# Mathematical Statistics

Finite-sample empirical means, variance,
covariance, mean squared error, and
squared-error decomposition.

Variance uses population normalization by n.
-/

set_option warningAsError true

public section

open scoped BigOperators

namespace FormalMathematics.Statistics

/-- Arithmetic mean of a finite sample. -/
noncomputable def sampleMean
    {ι : Type*} [Fintype ι]
    (x : ι → ℝ) : ℝ :=
  (∑ i, x i) / (Fintype.card ι : ℝ)

/-- Empirical population variance. -/
noncomputable def sampleVariance
    {ι : Type*} [Fintype ι]
    (x : ι → ℝ) : ℝ :=
  sampleMean (fun i => (x i - sampleMean x)^2)

/-- Empirical population covariance. -/
noncomputable def sampleCovariance
    {ι : Type*} [Fintype ι]
    (x y : ι → ℝ) : ℝ :=
  sampleMean
    (fun i =>
      (x i - sampleMean x) *
      (y i - sampleMean y))

/-- Empirical mean squared prediction error. -/
noncomputable def meanSquaredError
    {ι : Type*} [Fintype ι]
    (x y : ι → ℝ) : ℝ :=
  sampleMean (fun i => (x i - y i)^2)

/-- Theorem 081: Sample means are additive. -/
theorem sample_mean_additivity
    {ι : Type*} [Fintype ι]
    (x y : ι → ℝ) :
    sampleMean (fun i => x i + y i) =
      sampleMean x + sampleMean y := by
  unfold sampleMean
  rw [Finset.sum_add_distrib, add_div]

/-- Theorem 082: Sample means preserve scaling. -/
theorem sample_mean_scaling
    {ι : Type*} [Fintype ι]
    (a : ℝ) (x : ι → ℝ) :
    sampleMean (fun i => a * x i) =
      a * sampleMean x := by
  unfold sampleMean
  rw [← Finset.mul_sum, mul_div_assoc]

/-- Theorem 083: A nonempty constant sample
has mean equal to that constant. -/
theorem sample_mean_constant
    {ι : Type*} [Fintype ι] [Nonempty ι]
    (c : ℝ) :
    sampleMean (fun _ : ι => c) = c := by
  have hn : (Fintype.card ι : ℝ) ≠ 0 := by
    exact_mod_cast
      (Nat.ne_of_gt (Fintype.card_pos : 0 < Fintype.card ι))
  unfold sampleMean
  simp only [
    Finset.sum_const,
    Finset.card_univ,
    nsmul_eq_mul
  ]
  field_simp [hn]

/-- Theorem 084: Translation shifts the mean
by the same constant. -/
theorem sample_mean_translation
    {ι : Type*} [Fintype ι] [Nonempty ι]
    (x : ι → ℝ) (c : ℝ) :
    sampleMean (fun i => x i + c) =
      sampleMean x + c := by
  calc
    sampleMean (fun i => x i + c) =
        sampleMean x +
          sampleMean (fun _ : ι => c) :=
      sample_mean_additivity x (fun _ : ι => c)
    _ = sampleMean x + c := by
      rw [sample_mean_constant]

/-- Theorem 085: Centered observations
sum to zero. -/
theorem centered_sum_zero
    {ι : Type*} [Fintype ι] [Nonempty ι]
    (x : ι → ℝ) :
    (∑ i, (x i - sampleMean x)) = 0 := by
  have hn : (Fintype.card ι : ℝ) ≠ 0 := by
    exact_mod_cast
      (Nat.ne_of_gt (Fintype.card_pos : 0 < Fintype.card ι))
  rw [Finset.sum_sub_distrib]
  simp only [
    Finset.sum_const,
    Finset.card_univ,
    nsmul_eq_mul
  ]
  unfold sampleMean
  field_simp [hn]; ring

/-- Theorem 086: Empirical variance
is nonnegative. -/
theorem sample_variance_nonnegative
    {ι : Type*} [Fintype ι]
    (x : ι → ℝ) :
    0 ≤ sampleVariance x := by
  unfold sampleVariance sampleMean
  apply div_nonneg
  · exact Finset.sum_nonneg
      (fun i _ => sq_nonneg
        (x i - (∑ j, x j) / (Fintype.card ι : ℝ)))
  · positivity

/-- Theorem 087: Empirical covariance
is symmetric. -/
theorem sample_covariance_symmetry
    {ι : Type*} [Fintype ι]
    (x y : ι → ℝ) :
    sampleCovariance x y =
      sampleCovariance y x := by
  unfold sampleCovariance
  congr 1
  funext i
  exact mul_comm _ _

/-- Theorem 088: Self-covariance
equals empirical variance. -/
theorem covariance_self_eq_variance
    {ι : Type*} [Fintype ι]
    (x : ι → ℝ) :
    sampleCovariance x x =
      sampleVariance x := by
  unfold sampleCovariance sampleVariance
  congr 1
  funext i
  ring

/-- Theorem 089: Mean squared error
is nonnegative. -/
theorem mean_squared_error_nonnegative
    {ι : Type*} [Fintype ι]
    (x y : ι → ℝ) :
    0 ≤ meanSquaredError x y := by
  unfold meanSquaredError sampleMean
  apply div_nonneg
  · exact Finset.sum_nonneg
      (fun i _ => sq_nonneg (x i - y i))
  · positivity

/-- Theorem 090: Finite-sample squared-error
decomposition around a constant. -/
theorem empirical_squared_error_decomposition
    {ι : Type*} [Fintype ι] [Nonempty ι]
    (x : ι → ℝ) (c : ℝ) :
    meanSquaredError x (fun _ : ι => c) =
      sampleVariance x + (sampleMean x - c)^2 := by
  have hn : (Fintype.card ι : ℝ) ≠ 0 := by
    exact_mod_cast
      (Nat.ne_of_gt (Fintype.card_pos : 0 < Fintype.card ι))

  have hcenter :
      sampleMean (fun i => x i - sampleMean x) = 0 := by
    change
      (∑ i, (x i - sampleMean x)) /
        (Fintype.card ι : ℝ) = 0
    rw [centered_sum_zero x]
    simp

  have hpoint :
      (fun i => (x i - c)^2) =
        (fun i =>
          ((x i - sampleMean x)^2 +
            2 * (sampleMean x - c) *
              (x i - sampleMean x)) +
          (sampleMean x - c)^2) := by
    funext i
    ring

  unfold meanSquaredError sampleVariance
  rw [hpoint]

  calc
    sampleMean
        (fun i =>
          ((x i - sampleMean x)^2 +
            2 * (sampleMean x - c) *
              (x i - sampleMean x)) +
          (sampleMean x - c)^2) =
      sampleMean
        (fun i =>
          (x i - sampleMean x)^2 +
            2 * (sampleMean x - c) *
              (x i - sampleMean x)) +
        sampleMean
          (fun _ : ι => (sampleMean x - c)^2) :=
      sample_mean_additivity _ _
    _ =
      (sampleMean
        (fun i => (x i - sampleMean x)^2) +
        sampleMean
          (fun i =>
            2 * (sampleMean x - c) *
              (x i - sampleMean x))) +
        sampleMean
          (fun _ : ι => (sampleMean x - c)^2) := by
      rw [sample_mean_additivity
        (fun i => (x i - sampleMean x)^2)
        (fun i =>
          2 * (sampleMean x - c) *
            (x i - sampleMean x))]
    _ =
      sampleMean
        (fun i => (x i - sampleMean x)^2) +
          (sampleMean x - c)^2 := by
      rw [sample_mean_scaling,
          hcenter,
          mul_zero,
          add_zero,
          sample_mean_constant]

/-- Public characterization of empirical mean squared error
through the empirical mean of pointwise squared differences. -/
lemma mse_eq_sample_mean
    {ι : Type*} [Fintype ι]
    (x y : ι → ℝ) :
    meanSquaredError x y =
      sampleMean (fun i => (x i - y i)^2) := by
  rfl

#print axioms sample_mean_additivity
#print axioms sample_mean_scaling
#print axioms sample_mean_constant
#print axioms sample_mean_translation
#print axioms centered_sum_zero
#print axioms sample_variance_nonnegative
#print axioms sample_covariance_symmetry
#print axioms covariance_self_eq_variance
#print axioms mean_squared_error_nonnegative
#print axioms empirical_squared_error_decomposition

end FormalMathematics.Statistics
