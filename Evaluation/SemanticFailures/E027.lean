module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E027.Candidate

theorem candidate (b : ℝ) :
    Function.Injective (fun x : ℝ => x+b) := by
  intro x y h
  change x+b = y+b at h
  linarith

#print axioms candidate

end Evaluation.E027.Candidate
