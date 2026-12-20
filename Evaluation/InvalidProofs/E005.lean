module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E005.Candidate

theorem candidate (P Q : Prop)
    (h : P → Q) (hq : Q) : P := by
  exact h hq

end Evaluation.E005.Candidate
