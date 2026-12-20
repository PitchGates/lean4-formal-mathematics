module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E009.Reference

theorem corrected (a b c : ℝ)
    (h : a ≤ b) (hc : 0 ≤ c) :
    a*c ≤ b*c := by
  exact mul_le_mul_of_nonneg_right h hc

#print axioms corrected

end Evaluation.E009.Reference
