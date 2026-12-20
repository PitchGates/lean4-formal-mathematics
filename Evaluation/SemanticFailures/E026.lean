module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E026.Candidate

theorem candidate (x : ℝ) :
    0 ≤ x^2 := by
  exact sq_nonneg x

#print axioms candidate

end Evaluation.E026.Candidate
