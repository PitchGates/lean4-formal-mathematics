module

public import Mathlib

/-!
# Functions and Mappings

Formalization of injectivity, surjectivity,
bijectivity, composition, inverse functions,
and preimage operations over arbitrary types.
-/

set_option warningAsError true

public section

namespace FormalMathematics.Functions

/-- Theorem 055: Composition preserves injectivity. -/
theorem injective_composition
    {α β γ : Type*}
    (f : α → β)
    (g : β → γ)
    (hf : Function.Injective f)
    (hg : Function.Injective g) :
    Function.Injective (g ∘ f) := by
  intro x y h
  exact hf (hg h)

/-- Theorem 056: Composition preserves surjectivity. -/
theorem surjective_composition
    {α β γ : Type*}
    (f : α → β)
    (g : β → γ)
    (hf : Function.Surjective f)
    (hg : Function.Surjective g) :
    Function.Surjective (g ∘ f) := by
  intro z
  obtain ⟨y, hy⟩ := hg z
  obtain ⟨x, hx⟩ := hf y
  refine ⟨x, ?_⟩
  change g (f x) = z
  rw [hx]
  exact hy

/-- Theorem 057: Composition preserves bijectivity. -/
theorem bijective_composition
    {α β γ : Type*}
    (f : α → β)
    (g : β → γ)
    (hf : Function.Bijective f)
    (hg : Function.Bijective g) :
    Function.Bijective (g ∘ f) := by
  constructor
  · exact injective_composition f g hf.1 hg.1
  · exact surjective_composition f g hf.2 hg.2

/-- Theorem 058: A left inverse implies injectivity. -/
theorem left_inverse_implies_injective
    {α β : Type*}
    (f : α → β)
    (g : β → α)
    (h : Function.LeftInverse g f) :
    Function.Injective f := by
  intro x y hxy
  calc
    x = g (f x) := (h x).symm
    _ = g (f y) := congrArg g hxy
    _ = y := h y

/-- Theorem 059: A right inverse implies surjectivity. -/
theorem right_inverse_implies_surjective
    {α β : Type*}
    (f : α → β)
    (g : β → α)
    (h : Function.RightInverse g f) :
    Function.Surjective f := by
  intro y
  exact ⟨g y, h y⟩

/-- Theorem 060: Preimages preserve intersections. -/
theorem preimage_intersection
    {α β : Type*}
    (f : α → β)
    (A B : Set β) :
    f ⁻¹' (A ∩ B) =
      (f ⁻¹' A) ∩ (f ⁻¹' B) := by
  ext x
  change (f x ∈ A ∧ f x ∈ B) ↔
    (f x ∈ A ∧ f x ∈ B)
  exact Iff.rfl

#print axioms injective_composition
#print axioms surjective_composition
#print axioms bijective_composition
#print axioms left_inverse_implies_injective
#print axioms right_inverse_implies_surjective
#print axioms preimage_intersection

end FormalMathematics.Functions
