module

import FormalMathematics

open FormalMathematics.Algebra

set_option warningAsError true

#check linear_bound_propagation
#check convex_combination_bounds
#check arithmetic_geometric_mean_bound
#check cauchy_schwarz_two_dimensional
#check weighted_young_inequality
#check positive_quadratic_expression
#check square_order_monotonicity

example (a b c : ℝ)
    (hab : a ≤ b)
    (hbc : b ≤ c) :
    2*a+b ≤ 3*c := by
  exact linear_bound_propagation a b c hab hbc

example (a b t : ℝ)
    (hab : a ≤ b)
    (ht0 : 0 ≤ t)
    (ht1 : t ≤ 1) :
    a ≤ (1-t)*a+t*b ∧
      (1-t)*a+t*b ≤ b := by
  exact convex_combination_bounds a b t hab ht0 ht1

example (a b : ℝ) :
    4*a*b ≤ (a+b)^2 := by
  exact arithmetic_geometric_mean_bound a b

example (a b c d : ℝ) :
    (a*c+b*d)^2 ≤
      (a^2+b^2)*(c^2+d^2) := by
  exact cauchy_schwarz_two_dimensional a b c d

example (a b e : ℝ) :
    2*e*a*b ≤ e^2*a^2+b^2 := by
  exact weighted_young_inequality a b e

example (a b : ℝ) :
    0 < a^2+b^2+1 := by
  exact positive_quadratic_expression a b

example (a b : ℝ)
    (ha : 0 ≤ a)
    (hab : a ≤ b) :
    a^2 ≤ b^2 := by
  exact square_order_monotonicity a b ha hab

-- Midpoint bounds as an application of convexity.
example (a b : ℝ) (hab : a ≤ b) :
    a ≤ (a+b)/2 ∧ (a+b)/2 ≤ b := by
  have h := convex_combination_bounds
    a b (1/2 : ℝ) hab (by norm_num) (by norm_num)
  constructor
  · linarith [h.1]
  · linarith [h.2]

-- Unweighted Young inequality.
example (a b : ℝ) :
    2*a*b ≤ a^2+b^2 := by
  have h := weighted_young_inequality a b 1
  simpa using h

-- Concrete numerical specialization.
example : (3 : ℝ)^2 ≤ 5^2 := by
  exact square_order_monotonicity 3 5
    (by norm_num) (by norm_num)
