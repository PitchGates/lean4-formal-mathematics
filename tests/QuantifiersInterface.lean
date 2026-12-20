module

import FormalMathematics

open FormalMathematics.Logic

set_option warningAsError true

#check universal_specialization
#check universal_conjunction_distribution
#check existential_witness_transformation
#check existential_disjunction_distribution
#check negated_existential_equivalence

-- Test universal specialization.
example {α : Type*}
    (P : α → Prop)
    (a : α)
    (h : ∀ x, P x) : P a := by
  exact universal_specialization P a h

-- Test forward universal conjunction distribution.
example {α : Type*}
    (P Q : α → Prop)
    (h : ∀ x, P x ∧ Q x) :
    (∀ x, P x) ∧ (∀ x, Q x) := by
  exact (universal_conjunction_distribution P Q).mp h

-- Test reverse universal conjunction distribution.
example {α : Type*}
    (P Q : α → Prop)
    (h : (∀ x, P x) ∧ (∀ x, Q x)) :
    ∀ x, P x ∧ Q x := by
  exact (universal_conjunction_distribution P Q).mpr h

-- Test existential witness transformation.
example {α : Type*}
    (P Q : α → Prop)
    (hPQ : ∀ x, P x → Q x)
    (hP : ∃ x, P x) : ∃ x, Q x := by
  exact existential_witness_transformation P Q hPQ hP

-- Test forward existential disjunction distribution.
example {α : Type*}
    (P Q : α → Prop)
    (h : ∃ x, P x ∨ Q x) :
    (∃ x, P x) ∨ (∃ x, Q x) := by
  exact (existential_disjunction_distribution P Q).mp h

-- Test reverse existential disjunction distribution.
example {α : Type*}
    (P Q : α → Prop)
    (h : (∃ x, P x) ∨ (∃ x, Q x)) :
    ∃ x, P x ∨ Q x := by
  exact (existential_disjunction_distribution P Q).mpr h

-- Test forward negated existential equivalence.
example {α : Type*}
    (P : α → Prop)
    (h : ¬ (∃ x, P x)) : ∀ x, ¬ P x := by
  exact (negated_existential_equivalence P).mp h

-- Test reverse negated existential equivalence.
example {α : Type*}
    (P : α → Prop)
    (h : ∀ x, ¬ P x) : ¬ (∃ x, P x) := by
  exact (negated_existential_equivalence P).mpr h

-- Test interoperability with implication theorems.
example {α : Type*}
    (P Q R S : α → Prop)
    (hPQ : ∀ x, P x → Q x)
    (hQR : ∀ x, Q x → R x)
    (hRS : ∀ x, R x → S x)
    (hP : ∃ x, P x) : ∃ x, S x := by
  apply existential_witness_transformation P S
  · intro x
    exact implication_chain
      (P x) (Q x) (R x) (S x)
      (hPQ x) (hQR x) (hRS x)
  · exact hP

-- Test interoperability with negation theorems.
example {α : Type*}
    (P Q : α → Prop)
    (hPQ : ∀ x, P x → Q x)
    (hnQ : ¬ (∃ x, Q x)) :
    ∀ x, ¬ P x := by
  have hEx : (∃ x, P x) → (∃ x, Q x) :=
    existential_witness_transformation P Q hPQ
  have hnP : ¬ (∃ x, P x) :=
    constructive_contraposition
      (∃ x, P x) (∃ x, Q x) hEx hnQ
  exact (negated_existential_equivalence P).mp hnP
