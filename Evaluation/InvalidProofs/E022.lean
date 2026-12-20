module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E022.Candidate

theorem candidate (x y : ℝ) :
    0 ≤ (x-y)^2 := by
  sorry

end Evaluation.E022.Candidate
