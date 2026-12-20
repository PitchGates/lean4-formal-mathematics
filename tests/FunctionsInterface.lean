module

import FormalMathematics

open FormalMathematics.Functions

set_option warningAsError true

#check injective_composition
#check surjective_composition
#check bijective_composition
#check left_inverse_implies_injective
#check right_inverse_implies_surjective
#check preimage_intersection

example {α β γ : Type*}
    (f : α → β)
    (g : β → γ)
    (hf : Function.Injective f)
    (hg : Function.Injective g) :
    Function.Injective (g ∘ f) := by
  exact injective_composition f g hf hg

example {α β γ : Type*}
    (f : α → β)
    (g : β → γ)
    (hf : Function.Surjective f)
    (hg : Function.Surjective g) :
    Function.Surjective (g ∘ f) := by
  exact surjective_composition f g hf hg

example {α β γ : Type*}
    (f : α → β)
    (g : β → γ)
    (hf : Function.Bijective f)
    (hg : Function.Bijective g) :
    Function.Bijective (g ∘ f) := by
  exact bijective_composition f g hf hg

example {α β : Type*}
    (f : α → β)
    (g : β → α)
    (h : Function.LeftInverse g f) :
    Function.Injective f := by
  exact left_inverse_implies_injective f g h

example {α β : Type*}
    (f : α → β)
    (g : β → α)
    (h : Function.RightInverse g f) :
    Function.Surjective f := by
  exact right_inverse_implies_surjective f g h

example {α β : Type*}
    (f : α → β)
    (A B : Set β) :
    f ⁻¹' (A ∩ B) =
      (f ⁻¹' A) ∩ (f ⁻¹' B) := by
  exact preimage_intersection f A B

-- A two-sided inverse establishes bijectivity.
example {α β : Type*}
    (f : α → β)
    (g : β → α)
    (hl : Function.LeftInverse g f)
    (hr : Function.RightInverse g f) :
    Function.Bijective f := by
  exact ⟨left_inverse_implies_injective f g hl,
    right_inverse_implies_surjective f g hr⟩

-- Concrete injective mapping on integers.
example :
    Function.Injective (fun x : ℤ => x + 3) := by
  apply left_inverse_implies_injective
    (fun x : ℤ => x + 3)
    (fun y : ℤ => y - 3)
  intro x
  change x + 3 - 3 = x
  omega

-- Concrete surjective mapping on integers.
example :
    Function.Surjective (fun x : ℤ => x + 3) := by
  apply right_inverse_implies_surjective
    (fun x : ℤ => x + 3)
    (fun y : ℤ => y - 3)
  intro y
  change y - 3 + 3 = y
  omega

-- Cross-module reuse of verified set theory.
example {α β : Type*}
    (f : α → β)
    (A B C D : Set β)
    (hAB : A ⊆ B)
    (hCD : C ⊆ D) :
    f ⁻¹' (A ∩ C) ⊆ f ⁻¹' (B ∩ D) := by
  rw [preimage_intersection f A C,
      preimage_intersection f B D]
  apply FormalMathematics.Sets.intersection_monotonicity
  · intro x hx
    exact hAB hx
  · intro x hx
    exact hCD hx
