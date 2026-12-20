module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E003.Candidate

theorem candidate (a b c : ℝ)
    (h : a ≤ b) :
    b+c ≤ a+c := by
  linarith

end Evaluation.E003.Candidate
