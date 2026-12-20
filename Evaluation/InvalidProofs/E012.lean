module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E012.Candidate

theorem candidate (P Q : Prop)
    (hp : P) (hq : Q) : P := by
  exact hq

end Evaluation.E012.Candidate
