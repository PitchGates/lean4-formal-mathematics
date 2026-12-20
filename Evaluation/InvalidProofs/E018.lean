module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E018.Candidate

theorem candidate :
    ∃ n : ℕ, n+1 = 5 := by
  exact ⟨3, rfl⟩

end Evaluation.E018.Candidate
