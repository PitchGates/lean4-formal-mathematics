module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E014.Candidate

theorem candidate (n : ℕ) :
    true ∈ ({n} : Set ℕ) := by
  simp

end Evaluation.E014.Candidate
