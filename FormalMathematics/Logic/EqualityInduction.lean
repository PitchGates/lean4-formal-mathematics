module

public import Mathlib

/-!
# Equality, Rewriting and Mathematical Induction

Constructive formalization of equality relations,
function congruence, natural number identities,
and inductive arithmetic reasoning.
-/

set_option warningAsError true

public section

namespace FormalMathematics.Logic

/-- Symmetry of equality. -/
theorem equality_symmetry {α : Type*}
    (a b : α) :
    a = b → b = a := by
  intro h
  exact Eq.symm h

/-- Transitivity of equality through calculational reasoning. -/
theorem equality_transitivity {α : Type*}
    (a b c : α) :
    a = b → b = c → a = c := by
  intro hab hbc
  calc
    a = b := hab
    _ = c := hbc

/-- Preservation of equality under function application. -/
theorem function_congruence {α β : Type*}
    (f : α → β) (a b : α) :
    a = b → f a = f b := by
  intro h
  exact congrArg f h

/-- Left and right additive identities for natural numbers. -/
theorem natural_addition_identity (n : ℕ) :
    n + 0 = n ∧ 0 + n = n := by
  constructor
  · rfl
  · induction n with
    | zero =>
        rfl
    | succ k ih =>
        rw [Nat.add_succ, ih]

/-- Associativity of natural number addition by induction. -/
theorem natural_addition_associativity
    (a b c : ℕ) :
    (a + b) + c = a + (b + c) := by
  induction c with
  | zero =>
      rfl
  | succ k ih =>
      calc
        (a + b) + Nat.succ k =
            Nat.succ ((a + b) + k) :=
          Nat.add_succ (a + b) k
        _ = Nat.succ (a + (b + k)) :=
          congrArg Nat.succ ih
        _ = a + Nat.succ (b + k) :=
          (Nat.add_succ a (b + k)).symm
        _ = a + (b + Nat.succ k) :=
          congrArg (fun x => a + x)
            (Nat.add_succ b k).symm

#print axioms equality_symmetry
#print axioms equality_transitivity
#print axioms function_congruence
#print axioms natural_addition_identity
#print axioms natural_addition_associativity

end FormalMathematics.Logic
