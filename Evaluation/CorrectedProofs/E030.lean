module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E030.Reference

theorem corrected
    {ι : Type*} [Fintype ι] [Nonempty ι]
    (x : ι → ℝ) (c : ℝ) :
    meanSquaredError x
      (fun _ : ι => sampleMean x) ≤
    meanSquaredError x
      (fun _ : ι => c) := by
  exact sample_mean_minimizes_mse x c

#print axioms corrected

end Evaluation.E030.Reference
