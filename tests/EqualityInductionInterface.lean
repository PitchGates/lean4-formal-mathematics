module

import FormalMathematics

open FormalMathematics.Logic

set_option warningAsError true

#check equality_symmetry
#check equality_transitivity
#check function_congruence
#check natural_addition_identity
#check natural_addition_associativity

-- Test equality symmetry.
example {α : Type*}
    (a b : α)
    (h : a = b) : b = a := by
  exact equality_symmetry a b h

-- Test equality transitivity.
example {α : Type*}
    (a b c : α)
    (hab : a = b)
    (hbc : b = c) : a = c := by
  exact equality_transitivity a b c hab hbc

-- Test function congruence.
example {α β : Type*}
    (f : α → β)
    (a b : α)
    (h : a = b) : f a = f b := by
  exact function_congruence f a b h

-- Test right additive identity.
example (n : ℕ) : n + 0 = n := by
  exact (natural_addition_identity n).1

-- Test left additive identity.
example (n : ℕ) : 0 + n = n := by
  exact (natural_addition_identity n).2

-- Test natural number addition associativity.
example (a b c : ℕ) :
    (a + b) + c = a + (b + c) := by
  exact natural_addition_associativity a b c

-- Test reverse associativity through equality symmetry.
example (a b c : ℕ) :
    a + (b + c) = (a + b) + c := by
  exact equality_symmetry
    ((a + b) + c)
    (a + (b + c))
    (natural_addition_associativity a b c)

-- Test interoperability with implication theorems.
example {α : Type*}
    (a b c d : α)
    (hab : a = b)
    (hbc : b = c)
    (hcd : c = d) : a = d := by
  exact implication_chain
    (a = b) (a = c) (a = d) (d = a → a = d)
    (fun h => equality_transitivity a b c h hbc)
    (fun h => equality_transitivity a c d h hcd)
    (fun h _ => h)
    hab
    (equality_symmetry a d
      (equality_transitivity a c d
        (equality_transitivity a b c hab hbc) hcd))

-- Test interoperability with universal quantification.
example (n : ℕ) : n + 0 = n := by
  apply universal_specialization
    (fun x : ℕ => x + 0 = x) n
  intro x
  exact (natural_addition_identity x).1

-- Test combined arithmetic reasoning.
example (a b : ℕ) :
    (a + 0) + b = a + b := by
  calc
    (a + 0) + b = a + (0 + b) :=
      natural_addition_associativity a 0 b
    _ = a + b :=
      function_congruence
        (fun x : ℕ => a + x)
        (0 + b) b
        (natural_addition_identity b).2
