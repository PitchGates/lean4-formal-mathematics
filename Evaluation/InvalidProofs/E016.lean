module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E016.Candidate

theorem candidate (a b : ℝ) :
    a+b = b+a := by
  exact mul_comm a b

end Evaluation.E016.Candidate
