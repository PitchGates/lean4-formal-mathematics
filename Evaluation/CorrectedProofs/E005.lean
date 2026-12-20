module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E005.Reference

theorem corrected (P Q : Prop)
    (h : P → Q) (hp : P) : Q := by
  exact h hp

#print axioms corrected

end Evaluation.E005.Reference
