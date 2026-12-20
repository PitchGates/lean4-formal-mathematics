module

import FormalMathematics

open FormalMathematics.Algebra

set_option warningAsError true

#check square_of_sum
#check square_of_difference
#check cube_of_sum
#check difference_of_cubes
#check sum_of_cubes
#check binomial_product
#check lagrange_two_square_identity
#check algebraic_telescoping_identity

-- Generic commutative ring tests.

example {R : Type*} [CommRing R] (a b : R) :
    (a + b)^2 = a^2 + 2*a*b + b^2 := by
  exact square_of_sum a b

example {R : Type*} [CommRing R] (a b : R) :
    (a - b)^2 = a^2 - 2*a*b + b^2 := by
  exact square_of_difference a b

-- Integer specialization.

example (a b : ℤ) :
    (a + b)^3 =
      a^3 + 3*a^2*b + 3*a*b^2 + b^3 := by
  exact cube_of_sum a b

example (a b : ℤ) :
    a^3 - b^3 =
      (a - b)*(a^2 + a*b + b^2) := by
  exact difference_of_cubes a b

-- Rational specialization.

example (a b : ℚ) :
    a^3 + b^3 =
      (a + b)*(a^2 - a*b + b^2) := by
  exact sum_of_cubes a b

example (x a b : ℚ) :
    (x + a)*(x + b) =
      x^2 + (a + b)*x + a*b := by
  exact binomial_product x a b

-- Real number specialization.

example (a b c d : ℝ) :
    (a^2 + b^2)*(c^2 + d^2) =
      (a*c + b*d)^2 + (a*d - b*c)^2 := by
  exact lagrange_two_square_identity a b c d

example (a b c : ℝ) :
    (a - b)*(a + b) + (b - c)*(b + c) =
      (a - c)*(a + c) := by
  exact algebraic_telescoping_identity a b c

-- Concrete numerical validation.

example : (3 + 4 : ℤ)^2 =
    3^2 + 2*3*4 + 4^2 := by
  exact square_of_sum 3 4

-- Combined algebraic reasoning.

example (a b : ℝ) :
    (a + b)^2 - (a - b)^2 = 4*a*b := by
  rw [square_of_sum, square_of_difference]
  ring
