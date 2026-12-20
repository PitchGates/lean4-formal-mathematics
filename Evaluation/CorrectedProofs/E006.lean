module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E006.Reference

theorem corrected (x : ℝ)
    (hx : x ≠ 0) :
    x/x = 1 := by
  exact div_self hx

#print axioms corrected

end Evaluation.E006.Reference
