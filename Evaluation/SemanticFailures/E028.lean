module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E028.Candidate

theorem candidate
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) :
    μ (∅ : Set Ω) = 0 := by
  exact measure_empty

#print axioms candidate

end Evaluation.E028.Candidate
