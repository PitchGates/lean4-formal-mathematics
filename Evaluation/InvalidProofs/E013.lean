module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E013.Candidate

theorem candidate (f : ℝ → ℝ) :
    f true = f 1 := by
  rfl

end Evaluation.E013.Candidate
