module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E010.Candidate

theorem candidate (a b : ℝ)
    (h : a ≤ b) :
    a^2 ≤ b^2 := by
  nlinarith

end Evaluation.E010.Candidate
