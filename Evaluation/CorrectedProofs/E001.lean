module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E001.Reference

theorem corrected (a b : ℝ) :
    (a+b)^2 = a^2+2*a*b+b^2 := by
  ring

#print axioms corrected

end Evaluation.E001.Reference
