module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E024.Reference

theorem corrected
    {ι : Type*} [Fintype ι] [Nonempty ι]
    (x : ι → ℝ) (c : ℝ) :
    sampleMean (fun i => x i+c) =
      sampleMean x+c := by
  exact sample_mean_translation x c

#print axioms corrected

end Evaluation.E024.Reference
