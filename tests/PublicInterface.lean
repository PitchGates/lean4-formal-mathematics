module

import FormalMathematics

open FormalMathematics.Verification

#check FormalMathematics.hello

#check polynomial_expansion
#check difference_of_squares
#check linear_inequality
#check square_nonnegative
#check quadratic_inequality
#check rational_arithmetic
#check natural_arithmetic
#check intersection_commutes
#check logical_implication
#check absolute_nonnegative

example (x : ℝ) : 0 ≤ x^2 := by
  exact square_nonnegative x

example (a b : ℝ) :
    2*a*b ≤ a^2 + b^2 := by
  exact quadratic_inequality a b

#print axioms polynomial_expansion
#print axioms quadratic_inequality
