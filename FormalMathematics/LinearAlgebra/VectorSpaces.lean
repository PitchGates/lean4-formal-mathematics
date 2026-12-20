module

public import Mathlib

/-!
# Linear Algebra

Formalization of vector space identities,
linear transformations, kernel and range
properties, and matrix transpose operations.
-/

set_option warningAsError true

public section

namespace FormalMathematics.LinearAlgebra

section VectorSpaces

variable {V W : Type*}
variable [AddCommGroup V] [Module ℝ V]
variable [AddCommGroup W] [Module ℝ W]

/-- Theorem 061: Scalar multiplication distributes
over vector addition. -/
theorem scalar_distributes_over_addition
    (a : ℝ) (u v : V) :
    a • (u + v) = a • u + a • v := by
  exact smul_add a u v

omit [Module ℝ V] in
/-- Theorem 062: Vector addition admits cancellation. -/
theorem vector_addition_cancellation
    (u v w : V)
    (h : u + w = v + w) :
    u = v := by
  exact add_right_cancel h

/-- Theorem 063: Linear maps preserve linear
combinations of vectors. -/
theorem linear_combination_preservation
    (T : V →ₗ[ℝ] W)
    (a b : ℝ)
    (u v : V) :
    T (a • u + b • v) =
      a • T u + b • T v := by
  simp only [map_add, map_smul]

/-- Theorem 064: Linear maps preserve subtraction. -/
theorem linear_subtraction_preservation
    (T : V →ₗ[ℝ] W)
    (u v : V) :
    T (u - v) = T u - T v := by
  exact map_sub T u v

/-- Theorem 065: The kernel of a linear map
is closed under vector addition. -/
theorem kernel_addition_closed
    (T : V →ₗ[ℝ] W)
    (u v : V)
    (hu : u ∈ LinearMap.ker T)
    (hv : v ∈ LinearMap.ker T) :
    u + v ∈ LinearMap.ker T := by
  change T u = 0 at hu
  change T v = 0 at hv
  change T (u + v) = 0
  rw [map_add, hu, hv, add_zero]

/-- Theorem 066: The kernel of a linear map
is closed under scalar multiplication. -/
theorem kernel_scalar_closed
    (T : V →ₗ[ℝ] W)
    (a : ℝ)
    (u : V)
    (hu : u ∈ LinearMap.ker T) :
    a • u ∈ LinearMap.ker T := by
  change T u = 0 at hu
  change T (a • u) = 0
  rw [map_smul, hu, smul_zero]

/-- Theorem 067: The range of a linear map
is closed under vector addition. -/
theorem range_addition_closed
    (T : V →ₗ[ℝ] W)
    (y z : W)
    (hy : y ∈ LinearMap.range T)
    (hz : z ∈ LinearMap.range T) :
    y + z ∈ LinearMap.range T := by
  obtain ⟨u, hu⟩ := LinearMap.mem_range.mp hy
  obtain ⟨v, hv⟩ := LinearMap.mem_range.mp hz
  apply LinearMap.mem_range.mpr
  refine ⟨u + v, ?_⟩
  rw [map_add, hu, hv]

/-- Theorem 068: A linear map is injective
if and only if its kernel contains only zero. -/
theorem injective_iff_trivial_kernel
    (T : V →ₗ[ℝ] W) :
    Function.Injective T ↔
      ∀ u : V, T u = 0 → u = 0 := by
  constructor
  · intro h u hu
    apply h
    rw [hu, map_zero]
  · intro h u v huv
    have hz : T (u - v) = 0 := by
      rw [map_sub, huv, sub_self]
    exact sub_eq_zero.mp (h (u - v) hz)

end VectorSpaces

section Matrices

variable {m n : Type*}

/-- Theorem 069: Matrix transposition is involutive. -/
theorem matrix_double_transpose
    (A : Matrix m n ℝ) :
    A.transpose.transpose = A := by
  ext i j
  rfl

/-- Theorem 070: Matrix transpose distributes
over matrix addition. -/
theorem matrix_transpose_addition
    (A B : Matrix m n ℝ) :
    (A + B).transpose =
      A.transpose + B.transpose := by
  ext i j
  rfl

end Matrices

#print axioms scalar_distributes_over_addition
#print axioms vector_addition_cancellation
#print axioms linear_combination_preservation
#print axioms linear_subtraction_preservation
#print axioms kernel_addition_closed
#print axioms kernel_scalar_closed
#print axioms range_addition_closed
#print axioms injective_iff_trivial_kernel
#print axioms matrix_double_transpose
#print axioms matrix_transpose_addition

end FormalMathematics.LinearAlgebra
