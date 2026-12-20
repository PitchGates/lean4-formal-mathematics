module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E008.Candidate

theorem candidate (a b : ℝ) :
    Function.Injective (fun x : ℝ => a*x+b) := by
  intro x y h
  change a*x+b = a*y+b at h
  nlinarith

end Evaluation.E008.Candidate
