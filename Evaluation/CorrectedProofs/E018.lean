module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E018.Reference

theorem corrected :
    ∃ n : ℕ, n+1 = 5 := by
  exact ⟨4, rfl⟩

#print axioms corrected

end Evaluation.E018.Reference
