module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E020.Reference

theorem corrected (n : ℕ) :
    n ∣ n := by
  exact ⟨1, by simp⟩

#print axioms corrected

end Evaluation.E020.Reference
