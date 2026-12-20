module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E017.Reference

theorem corrected (a b : ℝ) :
    (a+b)*(a-b) = a^2-b^2 := by
  ring

#print axioms corrected

end Evaluation.E017.Reference
