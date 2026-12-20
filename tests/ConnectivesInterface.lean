module

import FormalMathematics

open FormalMathematics.Logic

set_option warningAsError true

#check conjunction_commutativity
#check conjunction_associativity
#check disjunction_commutativity
#check conjunction_distributivity
#check disjunction_elimination

-- Test conjunction commutativity.
example (P Q : Prop) (h : P ∧ Q) : Q ∧ P := by
  exact (conjunction_commutativity P Q).mp h

-- Test conjunction associativity.
example (P Q R : Prop)
    (h : (P ∧ Q) ∧ R) : P ∧ (Q ∧ R) := by
  exact (conjunction_associativity P Q R).mp h

-- Test disjunction commutativity.
example (P Q : Prop) (h : P ∨ Q) : Q ∨ P := by
  exact (disjunction_commutativity P Q).mp h

-- Test conjunction distributivity.
example (P Q R : Prop)
    (h : P ∧ (Q ∨ R)) :
    (P ∧ Q) ∨ (P ∧ R) := by
  exact (conjunction_distributivity P Q R).mp h

-- Test disjunction elimination.
example (P Q R : Prop)
    (hPR : P → R)
    (hQR : Q → R)
    (h : P ∨ Q) : R := by
  exact disjunction_elimination P Q R hPR hQR h

-- Test interoperability between mathematical modules.
example (P Q R S : Prop)
    (hPQ : P → Q)
    (hQR : Q → R)
    (hRS : R → S)
    (hPS : P ∨ S) : S := by
  apply disjunction_elimination P S S
  · exact implication_chain P Q R S hPQ hQR hRS
  · intro hS
    exact hS
  · exact hPS
