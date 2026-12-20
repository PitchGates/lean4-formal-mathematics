module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E003.Reference

theorem corrected (a b c : ℝ)
    (h : a ≤ b) :
    a+c ≤ b+c := by
  linarith

#print axioms corrected

end Evaluation.E003.Reference
