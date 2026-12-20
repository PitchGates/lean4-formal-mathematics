module

public import Mathlib
public import FormalMathematics.Algebra.Identities

/-!
# Mathematical Inequalities

Formalization of linear and nonlinear inequalities,
convex combinations, Cauchy-Schwarz, Young's
inequality, positivity, and order preservation.
-/

set_option warningAsError true

public section

namespace FormalMathematics.Algebra

/-- Theorem 034: Linear inequality propagation. -/
theorem linear_bound_propagation
    (a b c : ℝ)
    (hab : a ≤ b)
    (hbc : b ≤ c) :
    2*a + b ≤ 3*c := by
  linarith

/-- Theorem 035: Bounds on a convex combination. -/
theorem convex_combination_bounds
    (a b t : ℝ)
    (hab : a ≤ b)
    (ht0 : 0 ≤ t)
    (ht1 : t ≤ 1) :
    a ≤ (1-t)*a + t*b ∧
      (1-t)*a + t*b ≤ b := by
  constructor
  · have h := mul_nonneg ht0 (sub_nonneg.mpr hab)
    nlinarith only [h]
  · have h := mul_nonneg
        (sub_nonneg.mpr ht1)
        (sub_nonneg.mpr hab)
    nlinarith only [h]

/-- Theorem 036: Squared arithmetic-geometric mean bound. -/
theorem arithmetic_geometric_mean_bound
    (a b : ℝ) :
    4*a*b ≤ (a+b)^2 := by
  nlinarith [sq_nonneg (a-b)]

/-- Theorem 037: Two-dimensional Cauchy-Schwarz. -/
theorem cauchy_schwarz_two_dimensional
    (a b c d : ℝ) :
    (a*c+b*d)^2 ≤
      (a^2+b^2)*(c^2+d^2) := by
  rw [lagrange_two_square_identity]
  linarith [sq_nonneg (a*d-b*c)]

/-- Theorem 038: Denominator-free weighted Young inequality. -/
theorem weighted_young_inequality
    (a b e : ℝ) :
    2*e*a*b ≤ e^2*a^2+b^2 := by
  nlinarith [sq_nonneg (e*a-b)]

/-- Theorem 039: Strict positivity of a quadratic expression. -/
theorem positive_quadratic_expression
    (a b : ℝ) :
    0 < a^2+b^2+1 := by
  positivity

/-- Theorem 040: Squaring preserves nonnegative order. -/
theorem square_order_monotonicity
    (a b : ℝ)
    (ha : 0 ≤ a)
    (hab : a ≤ b) :
    a^2 ≤ b^2 := by
  have hsum : 0 ≤ a+b := by
    linarith
  have h := mul_nonneg
    (sub_nonneg.mpr hab) hsum
  nlinarith only [h]

#print axioms linear_bound_propagation
#print axioms convex_combination_bounds
#print axioms arithmetic_geometric_mean_bound
#print axioms cauchy_schwarz_two_dimensional
#print axioms weighted_young_inequality
#print axioms positive_quadratic_expression
#print axioms square_order_monotonicity

end FormalMathematics.Algebra
