module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E002.Candidate

theorem candidate :
    (-3 : ℝ)^2 = -9 := by
  norm_num

end Evaluation.E002.Candidate
