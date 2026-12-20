module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E027.Reference

theorem corrected (a b : ℝ)
    (ha : a ≠ 0) :
    Function.Injective (fun x : ℝ => a*x+b) := by
  intro x y h
  change a*x+b = a*y+b at h
  have hxy : a*x = a*y := by linarith
  exact mul_left_cancel₀ ha hxy

#print axioms corrected

end Evaluation.E027.Reference
