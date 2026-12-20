module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E028.Reference

theorem corrected
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] :
    μ (Set.univ : Set Ω) = 1 := by
  exact measure_univ

#print axioms corrected

end Evaluation.E028.Reference
