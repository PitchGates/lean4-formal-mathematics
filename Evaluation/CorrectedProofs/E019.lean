module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E019.Reference

theorem corrected (P Q : Prop)
    (h : P ∧ Q) : P := by
  exact h.1

#print axioms corrected

end Evaluation.E019.Reference
