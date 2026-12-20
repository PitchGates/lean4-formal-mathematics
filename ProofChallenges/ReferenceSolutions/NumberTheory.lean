module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace ProofChallenges.NumberTheory

/-- C008: Divisibility of linear combinations. -/
theorem c008
    (d a b m n : ℕ)
    (ha : d ∣ a)
    (hb : d ∣ b) :
    d ∣ m*a+n*b := by
  rcases ha with ⟨u, hu⟩
  rcases hb with ⟨v, hv⟩
  refine ⟨m*u+n*v, ?_⟩
  rw [hu, hv]
  ring

/-- C009: Sum of consecutive odd integers. -/
theorem c009
    (n : ℕ) :
    (∑ k ∈ Finset.range n, (2*k+1)) = n^2 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih]
    ring

/-- C010: Sum of squares. -/
theorem c010
    (n : ℕ) :
    6 * (∑ k ∈ Finset.range n, (k+1)^2) =
      n*(n+1)*(2*n+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ]
    calc
      6 * ((∑ k ∈ Finset.range n, (k+1)^2) +
          (n+1)^2) =
        6 * (∑ k ∈ Finset.range n, (k+1)^2) +
          6*(n+1)^2 := by ring
      _ = n*(n+1)*(2*n+1) +
          6*(n+1)^2 := by rw [ih]
      _ = (n+1)*(n+1+1)*(2*(n+1)+1) := by ring

#print axioms c008
#print axioms c009
#print axioms c010

end ProofChallenges.NumberTheory
