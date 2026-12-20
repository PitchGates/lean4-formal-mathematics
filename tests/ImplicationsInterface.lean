module

import FormalMathematics

open FormalMathematics.Logic

set_option warningAsError true

#check implication_weakening
#check implication_permutation
#check implication_contraction
#check implication_distribution
#check implication_chain

-- Reuse implication weakening.
example (P Q : Prop) (hP : P) (hQ : Q) : P := by
  exact implication_weakening P Q hP hQ

-- Reuse implication permutation.
example (P Q R : Prop)
    (h : P → Q → R) (hP : P) (hQ : Q) : R := by
  exact implication_permutation P Q R h hQ hP

-- Reuse implication contraction.
example (P Q : Prop)
    (h : P → P → Q) (hP : P) : Q := by
  exact implication_contraction P Q h hP

-- Reuse implication distribution.
example (P Q R : Prop)
    (h₁ : P → Q → R) (h₂ : P → Q)
    (hP : P) : R := by
  exact implication_distribution P Q R h₁ h₂ hP

-- Reuse implication composition.
example (P Q R S : Prop)
    (hPQ : P → Q)
    (hQR : Q → R)
    (hRS : R → S)
    (hP : P) : S := by
  exact implication_chain P Q R S hPQ hQR hRS hP
