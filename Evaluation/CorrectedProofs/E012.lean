module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E012.Reference

theorem corrected (P : Prop)
    (hp : P) : P := by
  exact hp

#print axioms corrected

end Evaluation.E012.Reference
