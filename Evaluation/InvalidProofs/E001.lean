module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E001.Candidate

theorem candidate (a b : ℝ) :
    (a+b)^2 = a^2+b^2 := by
  ring

end Evaluation.E001.Candidate
