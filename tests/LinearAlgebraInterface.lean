module

import FormalMathematics

open FormalMathematics.LinearAlgebra

set_option warningAsError true

#check scalar_distributes_over_addition
#check vector_addition_cancellation
#check linear_combination_preservation
#check linear_subtraction_preservation
#check kernel_addition_closed
#check kernel_scalar_closed
#check range_addition_closed
#check injective_iff_trivial_kernel
#check matrix_double_transpose
#check matrix_transpose_addition

section AbstractVectors

variable {V W : Type*}
variable [AddCommGroup V] [Module ℝ V]
variable [AddCommGroup W] [Module ℝ W]

example (a : ℝ) (u v : V) :
    a • (u + v) = a • u + a • v := by
  exact scalar_distributes_over_addition a u v

omit [Module ℝ V] in
example (u v w : V)
    (h : u + w = v + w) :
    u = v := by
  exact vector_addition_cancellation u v w h

example (T : V →ₗ[ℝ] W)
    (a b : ℝ) (u v : V) :
    T (a • u + b • v) =
      a • T u + b • T v := by
  exact linear_combination_preservation T a b u v

example (T : V →ₗ[ℝ] W)
    (u v : V) :
    T (u - v) = T u - T v := by
  exact linear_subtraction_preservation T u v

example (T : V →ₗ[ℝ] W)
    (u v : V)
    (hu : u ∈ LinearMap.ker T)
    (hv : v ∈ LinearMap.ker T) :
    u + v ∈ LinearMap.ker T := by
  exact kernel_addition_closed T u v hu hv

example (T : V →ₗ[ℝ] W)
    (a : ℝ) (u : V)
    (hu : u ∈ LinearMap.ker T) :
    a • u ∈ LinearMap.ker T := by
  exact kernel_scalar_closed T a u hu

example (T : V →ₗ[ℝ] W)
    (y z : W)
    (hy : y ∈ LinearMap.range T)
    (hz : z ∈ LinearMap.range T) :
    y + z ∈ LinearMap.range T := by
  exact range_addition_closed T y z hy hz

example (T : V →ₗ[ℝ] W)
    (h : Function.Injective T)
    (u : V)
    (hu : T u = 0) :
    u = 0 := by
  exact (injective_iff_trivial_kernel T).mp h u hu

-- Combined kernel closure under linear combinations.
example (T : V →ₗ[ℝ] W)
    (a b : ℝ)
    (u v : V)
    (hu : u ∈ LinearMap.ker T)
    (hv : v ∈ LinearMap.ker T) :
    a • u + b • v ∈ LinearMap.ker T := by
  exact kernel_addition_closed T
    (a • u) (b • v)
    (kernel_scalar_closed T a u hu)
    (kernel_scalar_closed T b v hv)

end AbstractVectors

section MatrixTests

example (A : Matrix (Fin 2) (Fin 3) ℝ) :
    A.transpose.transpose = A := by
  exact matrix_double_transpose A

example (A B : Matrix (Fin 3) (Fin 3) ℝ) :
    (A + B).transpose =
      A.transpose + B.transpose := by
  exact matrix_transpose_addition A B

-- Combined reuse of both matrix theorems.
example (A B : Matrix (Fin 2) (Fin 3) ℝ) :
    (A.transpose + B.transpose).transpose =
      A + B := by
  rw [matrix_transpose_addition,
      matrix_double_transpose,
      matrix_double_transpose]

end MatrixTests

-- Concrete finite-dimensional vector space.
example (u v : Fin 3 → ℝ) :
    (2 : ℝ) • (u + v) =
      (2 : ℝ) • u + (2 : ℝ) • v := by
  exact scalar_distributes_over_addition 2 u v
