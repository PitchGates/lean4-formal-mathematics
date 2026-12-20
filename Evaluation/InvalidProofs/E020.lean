module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E020.Candidate

theorem candidate (n : ℕ) :
    n ∣ n := by
  exact ⟨0, by simp⟩

end Evaluation.E020.Candidate
