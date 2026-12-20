module

import FormalMathematics

open scoped BigOperators
open FormalMathematics.Statistics

set_option warningAsError true

#check sampleMean
#check sampleVariance
#check sampleCovariance
#check meanSquaredError

#check sample_mean_additivity
#check sample_mean_scaling
#check sample_mean_constant
#check sample_mean_translation
#check centered_sum_zero
#check sample_variance_nonnegative
#check sample_covariance_symmetry
#check covariance_self_eq_variance
#check mean_squared_error_nonnegative
#check empirical_squared_error_decomposition

example {ι : Type*} [Fintype ι]
    (x y : ι → ℝ) :
    sampleMean (fun i => x i + y i) =
      sampleMean x + sampleMean y := by
  exact sample_mean_additivity x y

example {ι : Type*} [Fintype ι]
    (a : ℝ) (x : ι → ℝ) :
    sampleMean (fun i => a * x i) =
      a * sampleMean x := by
  exact sample_mean_scaling a x

example {ι : Type*} [Fintype ι] [Nonempty ι]
    (c : ℝ) :
    sampleMean (fun _ : ι => c) = c := by
  exact sample_mean_constant c

example {ι : Type*} [Fintype ι] [Nonempty ι]
    (x : ι → ℝ) (c : ℝ) :
    sampleMean (fun i => x i + c) =
      sampleMean x + c := by
  exact sample_mean_translation x c

example {ι : Type*} [Fintype ι] [Nonempty ι]
    (x : ι → ℝ) :
    (∑ i, (x i - sampleMean x)) = 0 := by
  exact centered_sum_zero x

example {ι : Type*} [Fintype ι]
    (x : ι → ℝ) :
    0 ≤ sampleVariance x := by
  exact sample_variance_nonnegative x

example {ι : Type*} [Fintype ι]
    (x y : ι → ℝ) :
    sampleCovariance x y =
      sampleCovariance y x := by
  exact sample_covariance_symmetry x y

example {ι : Type*} [Fintype ι]
    (x : ι → ℝ) :
    sampleCovariance x x =
      sampleVariance x := by
  exact covariance_self_eq_variance x

example {ι : Type*} [Fintype ι]
    (x y : ι → ℝ) :
    0 ≤ meanSquaredError x y := by
  exact mean_squared_error_nonnegative x y

example {ι : Type*} [Fintype ι] [Nonempty ι]
    (x : ι → ℝ) (c : ℝ) :
    meanSquaredError x (fun _ : ι => c) =
      sampleVariance x + (sampleMean x - c)^2 := by
  exact empirical_squared_error_decomposition x c

-- Concrete finite sample.
example :
    sampleMean (fun _ : Fin 5 => (7 : ℝ)) = 7 := by
  exact sample_mean_constant 7

-- Self-covariance is nonnegative.
example {ι : Type*} [Fintype ι]
    (x : ι → ℝ) :
    0 ≤ sampleCovariance x x := by
  rw [covariance_self_eq_variance]
  exact sample_variance_nonnegative x

-- Predicting the sample mean yields
-- empirical variance as squared error.
example {ι : Type*} [Fintype ι] [Nonempty ι]
    (x : ι → ℝ) :
    meanSquaredError x (fun _ : ι => sampleMean x) =
      sampleVariance x := by
  calc
    meanSquaredError x (fun _ : ι => sampleMean x) =
        sampleVariance x + (sampleMean x - sampleMean x)^2 :=
      empirical_squared_error_decomposition x (sampleMean x)
    _ = sampleVariance x := by ring
