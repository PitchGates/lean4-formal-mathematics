module

public import Mathlib

/-!
# Algebraic Identities

Formalization of polynomial expansions,
factorization identities, products of binomials,
Lagrange's two-square identity, and telescoping
identities over arbitrary commutative rings.
-/

set_option warningAsError true

public section

namespace FormalMathematics.Algebra

variable {R : Type*} [CommRing R]

/-- Theorem 026: Square of a sum. -/
theorem square_of_sum (a b : R) :
    (a + b)^2 = a^2 + 2*a*b + b^2 := by
  ring

/-- Theorem 027: Square of a difference. -/
theorem square_of_difference (a b : R) :
    (a - b)^2 = a^2 - 2*a*b + b^2 := by
  ring

/-- Theorem 028: Cube of a sum. -/
theorem cube_of_sum (a b : R) :
    (a + b)^3 =
      a^3 + 3*a^2*b + 3*a*b^2 + b^3 := by
  ring

/-- Theorem 029: Factorization of a difference of cubes. -/
theorem difference_of_cubes (a b : R) :
    a^3 - b^3 =
      (a - b)*(a^2 + a*b + b^2) := by
  ring

/-- Theorem 030: Factorization of a sum of cubes. -/
theorem sum_of_cubes (a b : R) :
    a^3 + b^3 =
      (a + b)*(a^2 - a*b + b^2) := by
  ring

/-- Theorem 031: Product of two binomials. -/
theorem binomial_product (x a b : R) :
    (x + a)*(x + b) =
      x^2 + (a + b)*x + a*b := by
  ring

/-- Theorem 032: Lagrange's two-square identity. -/
theorem lagrange_two_square_identity
    (a b c d : R) :
    (a^2 + b^2)*(c^2 + d^2) =
      (a*c + b*d)^2 + (a*d - b*c)^2 := by
  ring

/-- Theorem 033: Telescoping difference-of-squares identity. -/
theorem algebraic_telescoping_identity
    (a b c : R) :
    (a - b)*(a + b) + (b - c)*(b + c) =
      (a - c)*(a + c) := by
  ring

#print axioms square_of_sum
#print axioms square_of_difference
#print axioms cube_of_sum
#print axioms difference_of_cubes
#print axioms sum_of_cubes
#print axioms binomial_product
#print axioms lagrange_two_square_identity
#print axioms algebraic_telescoping_identity

end FormalMathematics.Algebra
