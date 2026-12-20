module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E013.Reference

theorem corrected (f : ℝ → ℝ) :
    f (1 : ℝ) = f 1 := by
  rfl

#print axioms corrected

end Evaluation.E013.Reference
