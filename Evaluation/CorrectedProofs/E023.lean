module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E023.Reference

theorem corrected {α : Type*}
    (A B : Set α) :
    A ∩ B ⊆ A := by
  intro x hx
  exact hx.1

#print axioms corrected

end Evaluation.E023.Reference
