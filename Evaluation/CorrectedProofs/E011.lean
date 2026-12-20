module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E011.Reference

theorem corrected (n : ℕ) :
    ((n : ℝ)+1) = ((n+1 : ℕ) : ℝ) := by
  push_cast
  rfl

#print axioms corrected

end Evaluation.E011.Reference
