module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace ProofChallenges.LinearAlgebra

/-- C013: Linear transformation of weighted differences. -/
theorem c013
    {V W : Type*}
    [AddCommGroup V] [Module ℝ V]
    [AddCommGroup W] [Module ℝ W]
    (T : V →ₗ[ℝ] W)
    (a b : ℝ)
    (u v : V) :
    T (a • u - b • v) =
      a • T u - b • T v := by
  simp only [map_sub, map_smul]

/-- C014: Transpose of a matrix difference. -/
theorem c014
    {m n : Type*}
    (A B : Matrix m n ℝ) :
    (A-B).transpose =
      A.transpose-B.transpose := by
  ext i j
  rfl

#print axioms c013
#print axioms c014

end ProofChallenges.LinearAlgebra
