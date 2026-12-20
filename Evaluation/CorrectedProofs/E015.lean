module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E015.Reference

theorem corrected
    (A : Matrix (Fin 2) (Fin 3) ℝ) :
    A.transpose.transpose = A := by
  ext i j
  rfl

#print axioms corrected

end Evaluation.E015.Reference
