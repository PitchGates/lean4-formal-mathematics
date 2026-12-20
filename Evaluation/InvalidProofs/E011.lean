module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E011.Candidate

theorem candidate (n : ℕ) :
    ((n : ℝ) + 1) = ((n + 1 : ℕ) : ℝ) := by
  exact Nat.succ n

end Evaluation.E011.Candidate
