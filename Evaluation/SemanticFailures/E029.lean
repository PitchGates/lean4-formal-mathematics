module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E029.Candidate

theorem candidate
    {ι : Type*} [Fintype ι]
    (x y : ι → ℝ) :
    0 ≤ meanSquaredError x y := by
  exact mean_squared_error_nonnegative x y

#print axioms candidate

end Evaluation.E029.Candidate
