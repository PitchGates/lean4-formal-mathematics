module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E021.Reference

theorem corrected (P Q R : Prop)
    (hpq : P → Q) (hqr : Q → R) :
    P → R := by
  intro hp
  exact hqr (hpq hp)

#print axioms corrected

end Evaluation.E021.Reference
