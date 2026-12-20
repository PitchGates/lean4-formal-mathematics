module

public import Mathlib

/-!
# Elementary Number Theory

Formalization of divisibility, parity, modular
arithmetic, prime numbers, and finite summation
over natural numbers.
-/

set_option warningAsError true

public section

namespace FormalMathematics.NumberTheory

open scoped BigOperators

/-- Theorem 041: Divisibility is preserved by addition. -/
theorem divisibility_sum
    (a b c : ℕ)
    (hab : a ∣ b)
    (hac : a ∣ c) :
    a ∣ b+c := by
  rcases hab with ⟨m, hm⟩
  rcases hac with ⟨n, hn⟩
  refine ⟨m+n, ?_⟩
  rw [hm, hn]
  ring

/-- Theorem 042: Transitivity of divisibility. -/
theorem divisibility_transitivity
    (a b c : ℕ)
    (hab : a ∣ b)
    (hbc : b ∣ c) :
    a ∣ c := by
  rcases hab with ⟨m, hm⟩
  rcases hbc with ⟨n, hn⟩
  refine ⟨m*n, ?_⟩
  rw [hn, hm]
  ring

/-- Theorem 043: Consecutive natural numbers have even product. -/
theorem consecutive_product_even
    (n : ℕ) :
    2 ∣ n*(n+1) := by
  by_cases h : n % 2 = 0
  · have hn : n = 2*(n/2) := by omega
    refine ⟨(n/2)*(n+1), ?_⟩
    calc
      n*(n+1) = (2*(n/2))*(n+1) :=
        congrArg (fun x : ℕ => x*(n+1)) hn
      _ = 2*((n/2)*(n+1)) := by ring
  · have hn : n+1 = 2*(n/2+1) := by omega
    refine ⟨n*(n/2+1), ?_⟩
    calc
      n*(n+1) = n*(2*(n/2+1)) :=
        congrArg (fun x : ℕ => n*x) hn
      _ = 2*(n*(n/2+1)) := by ring

/-- Theorem 044: The square of an odd number is odd. -/
theorem odd_square
    (n : ℕ)
    (h : Odd n) :
    Odd (n^2) := by
  rcases h with ⟨k, hk⟩
  refine ⟨2*k^2+2*k, ?_⟩
  rw [hk]
  ring

/-- Theorem 045: The sum of two odd numbers is even. -/
theorem odd_sum_even
    (a b : ℕ)
    (ha : Odd a)
    (hb : Odd b) :
    Even (a+b) := by
  rcases ha with ⟨m, hm⟩
  rcases hb with ⟨n, hn⟩
  refine ⟨m+n+1, ?_⟩
  rw [hm, hn]
  ring

/-- Theorem 046: Adding a modulus preserves the remainder. -/
theorem modular_remainder_invariance
    (a m : ℕ) :
    (a+m) % m = a % m := by
  exact Nat.add_mod_right a m

/-- Theorem 047: A prime natural number exceeds one. -/
theorem prime_exceeds_one
    (p : ℕ)
    (hp : Nat.Prime p) :
    1 < p := by
  exact hp.one_lt

/-- Theorem 048: Arithmetic series by induction. -/
theorem natural_arithmetic_series
    (n : ℕ) :
    2*(∑ k ∈ Finset.range (n+1), k) =
      n*(n+1) := by
  induction n with
  | zero =>
      norm_num
  | succ n ih =>
      rw [Finset.sum_range_succ]
      calc
        2*((∑ k ∈ Finset.range (n+1), k)+(n+1)) =
            2*(∑ k ∈ Finset.range (n+1), k)+2*(n+1) := by
              ring
        _ = n*(n+1)+2*(n+1) := by rw [ih]
        _ = (n+1)*(n+1+1) := by ring

#print axioms divisibility_sum
#print axioms divisibility_transitivity
#print axioms consecutive_product_even
#print axioms odd_square
#print axioms odd_sum_even
#print axioms modular_remainder_invariance
#print axioms prime_exceeds_one
#print axioms natural_arithmetic_series

end FormalMathematics.NumberTheory
