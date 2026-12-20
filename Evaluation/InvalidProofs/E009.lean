module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E009.Candidate

theorem candidate (a b c : ℝ)
    (h : a ≤ b) :
    a*c ≤ b*c := by
  nlinarith

end Evaluation.E009.Candidate
