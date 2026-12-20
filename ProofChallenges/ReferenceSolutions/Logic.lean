module

public import Mathlib
public import FormalMathematics

set_option warningAsError true

public section

open scoped BigOperators ENNReal
open MeasureTheory
open FormalMathematics.Statistics
open FormalMathematics.Optimization

namespace ProofChallenges.Logic

/-- C001: Implication composition. -/
theorem c001
    (P Q R S : Prop)
    (hPQ : P → Q)
    (hQR : Q → R)
    (hRS : R → S) :
    P → S := by
  intro hp
  exact hRS (hQR (hPQ hp))

/-- C002: Constructive disjunction elimination. -/
theorem c002
    (P Q R S : Prop)
    (h : P ∨ Q)
    (hp : P → R ∧ S)
    (hq : Q → R ∧ S) :
    R ∧ S := by
  rcases h with hP | hQ
  · exact hp hP
  · exact hq hQ

/-- C003: Existential witness composition. -/
theorem c003
    {α : Type*}
    (P Q R : α → Prop)
    (h : ∃ x, P x)
    (hpq : ∀ x, P x → Q x)
    (hqr : ∀ x, Q x → R x) :
    ∃ x, R x := by
  rcases h with ⟨x, hx⟩
  exact ⟨x, hqr x (hpq x hx)⟩

#print axioms c001
#print axioms c002
#print axioms c003

end ProofChallenges.Logic
