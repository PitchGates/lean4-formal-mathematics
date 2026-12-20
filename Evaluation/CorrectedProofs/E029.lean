module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E029.Reference

theorem corrected
    {ι : Type*} [Fintype ι]
    (x : ι → ℝ) :
    0 ≤ sampleVariance x := by
  exact sample_variance_nonnegative x

#print axioms corrected

end Evaluation.E029.Reference
