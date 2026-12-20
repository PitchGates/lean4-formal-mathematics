module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E010.Reference

theorem corrected (a b : ℝ)
    (ha : 0 ≤ a) (h : a ≤ b) :
    a^2 ≤ b^2 := by
  have hb : 0 ≤ b := le_trans ha h
  have hp : a*a ≤ b*b :=
    mul_le_mul h h ha hb
  simpa only [pow_two] using hp

#print axioms corrected

end Evaluation.E010.Reference
