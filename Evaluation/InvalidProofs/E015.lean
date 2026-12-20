module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E015.Candidate

theorem candidate
    (A : Matrix (Fin 2) (Fin 3) ℝ) :
    A.transpose = A := by
  rfl

end Evaluation.E015.Candidate
