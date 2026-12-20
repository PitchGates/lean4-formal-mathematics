module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E006.Candidate

theorem candidate (x : ℝ) :
    x/x = 1 := by
  field_simp

end Evaluation.E006.Candidate
