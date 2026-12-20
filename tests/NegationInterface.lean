module

import FormalMathematics

open FormalMathematics.Logic

set_option warningAsError true

#check contradiction_elimination
#check constructive_contraposition
#check double_negation_introduction
#check de_morgan_disjunction
#check de_morgan_conjunction

-- Test contradiction elimination.
example (P Q : Prop)
    (h : P ∧ ¬ P) : Q := by
  exact contradiction_elimination P Q h

-- Test constructive contraposition.
example (P Q : Prop)
    (hPQ : P → Q)
    (hnQ : ¬ Q) : ¬ P := by
  exact constructive_contraposition P Q hPQ hnQ

-- Test double negation introduction.
example (P : Prop)
    (hP : P) : ¬ ¬ P := by
  exact double_negation_introduction P hP

-- Test forward De Morgan implication.
example (P Q : Prop)
    (h : ¬ (P ∨ Q)) : ¬ P ∧ ¬ Q := by
  exact (de_morgan_disjunction P Q).mp h

-- Test reverse De Morgan implication.
example (P Q : Prop)
    (h : ¬ P ∧ ¬ Q) : ¬ (P ∨ Q) := by
  exact (de_morgan_disjunction P Q).mpr h

-- Test De Morgan conjunction.
example (P Q : Prop)
    (h : ¬ P ∨ ¬ Q) : ¬ (P ∧ Q) := by
  exact de_morgan_conjunction P Q h

-- Test interoperability with implication theorems.
example (P Q R S : Prop)
    (hPQ : P → Q)
    (hQR : Q → R)
    (hRS : R → S)
    (hnS : ¬ S) : ¬ P := by
  have hPS : P → S :=
    implication_chain P Q R S hPQ hQR hRS
  exact constructive_contraposition P S hPS hnS

-- Test interoperability with connective theorems.
example (P Q R : Prop)
    (hPR : P → R)
    (hQR : Q → R)
    (hnR : ¬ R) : ¬ P ∧ ¬ Q := by
  have hPQR : (P ∨ Q) → R :=
    disjunction_elimination P Q R hPR hQR
  have hnPQ : ¬ (P ∨ Q) :=
    constructive_contraposition (P ∨ Q) R hPQR hnR
  exact (de_morgan_disjunction P Q).mp hnPQ
