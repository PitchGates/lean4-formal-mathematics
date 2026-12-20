module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E030.Candidate

theorem candidate
    {ι : Type*} [Fintype ι]
    (x : ι → ℝ) :
    0 ≤ meanSquaredError x
      (fun _ : ι => sampleMean x) := by
  exact mean_squared_error_nonnegative x _

#print axioms candidate

end Evaluation.E030.Candidate
