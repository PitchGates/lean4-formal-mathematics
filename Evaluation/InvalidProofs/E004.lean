module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E004.Candidate

theorem candidate (n : ℕ) :
    (∑ k ∈ Finset.range n, (2*k+1)) =
      n*(n+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih]
    ring

end Evaluation.E004.Candidate
