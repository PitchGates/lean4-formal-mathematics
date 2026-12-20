module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E007.Reference

theorem corrected (x : ℝ)
    (hx : x ≠ 0) :
    0 < x^2 := by
  exact sq_pos_of_ne_zero hx

#print axioms corrected

end Evaluation.E007.Reference
