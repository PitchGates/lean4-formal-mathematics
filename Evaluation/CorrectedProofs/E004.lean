module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E004.Reference

theorem corrected (n : ℕ) :
    (∑ k ∈ Finset.range n, (2*k+1)) =
      n^2 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih]
    ring

#print axioms corrected

end Evaluation.E004.Reference
