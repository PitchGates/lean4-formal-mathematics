module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E025.Reference

theorem corrected (x target : ℝ) :
    gradientStep (1/2) x target = target := by
  exact gradient_step_half_eq_target x target

#print axioms corrected

end Evaluation.E025.Reference
