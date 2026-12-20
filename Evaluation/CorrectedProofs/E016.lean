module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace Evaluation.E016.Reference

theorem corrected (a b : ℝ) :
    a+b = b+a := by
  exact add_comm a b

#print axioms corrected

end Evaluation.E016.Reference
