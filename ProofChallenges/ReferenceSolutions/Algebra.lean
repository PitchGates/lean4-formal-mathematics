module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace ProofChallenges.Algebra

/-- C004: Fourth-power polynomial expansion. -/
theorem c004
    {R : Type*} [CommRing R]
    (a b : R) :
    (a + b)^4 =
      a^4 + 4*a^3*b + 6*a^2*b^2 +
      4*a*b^3 + b^4 := by
  ring

/-- C005: Three-variable algebraic identity. -/
theorem c005
    {R : Type*} [CommRing R]
    (a b c : R) :
    a^3 + b^3 + c^3 - 3*a*b*c =
      (a+b+c) *
      (a^2+b^2+c^2-a*b-b*c-c*a) := by
  ring

/-- C006: Three-variable quadratic inequality. -/
theorem c006
    (a b c : ℝ) :
    (a+b+c)^2 ≤ 3*(a^2+b^2+c^2) := by
  have h₁ := sq_nonneg (a-b)
  have h₂ := sq_nonneg (b-c)
  have h₃ := sq_nonneg (c-a)
  nlinarith

/-- C007: Strict positivity of a quadratic. -/
theorem c007
    (x : ℝ) :
    0 < x^2 + 2*x + 2 := by
  have h := sq_nonneg (x+1)
  nlinarith

#print axioms c004
#print axioms c005
#print axioms c006
#print axioms c007

end ProofChallenges.Algebra
