module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E017.Candidate

theorem candidate (a b : ℝ) :
    (a+b)*(a-b) = a^2-b^2 := by
  rfl

end Evaluation.E017.Candidate
