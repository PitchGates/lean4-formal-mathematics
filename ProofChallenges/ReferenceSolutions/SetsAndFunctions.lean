module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace ProofChallenges.SetsAndFunctions

/-- C011: Set difference distributivity. -/
theorem c011
    {α : Type*}
    (A B C : Set α) :
    (A ∪ B) \ C = (A \ C) ∪ (B \ C) := by
  ext x
  simp only [Set.mem_sdiff, Set.mem_union]
  tauto

/-- C012: Injectivity of affine functions. -/
theorem c012
    (a b : ℝ)
    (ha : a ≠ 0) :
    Function.Injective (fun x : ℝ => a*x+b) := by
  intro x y h
  change a*x+b = a*y+b at h
  have hxy : a*x = a*y := by linarith
  exact mul_left_cancel₀ ha hxy

#print axioms c011
#print axioms c012

end ProofChallenges.SetsAndFunctions
