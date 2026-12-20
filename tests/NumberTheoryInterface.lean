module

import FormalMathematics

open FormalMathematics.NumberTheory
open scoped BigOperators

set_option warningAsError true

#check divisibility_sum
#check divisibility_transitivity
#check consecutive_product_even
#check odd_square
#check odd_sum_even
#check modular_remainder_invariance
#check prime_exceeds_one
#check natural_arithmetic_series

example (a b c : ℕ)
    (hab : a ∣ b)
    (hac : a ∣ c) :
    a ∣ b+c := by
  exact divisibility_sum a b c hab hac

example (a b c : ℕ)
    (hab : a ∣ b)
    (hbc : b ∣ c) :
    a ∣ c := by
  exact divisibility_transitivity a b c hab hbc

example (n : ℕ) :
    2 ∣ n*(n+1) := by
  exact consecutive_product_even n

example (n : ℕ) (h : Odd n) :
    Odd (n^2) := by
  exact odd_square n h

example (a b : ℕ)
    (ha : Odd a)
    (hb : Odd b) :
    Even (a+b) := by
  exact odd_sum_even a b ha hb

example (a m : ℕ) :
    (a+m) % m = a % m := by
  exact modular_remainder_invariance a m

example (p : ℕ) (hp : Nat.Prime p) :
    1 < p := by
  exact prime_exceeds_one p hp

example (n : ℕ) :
    2*(∑ k ∈ Finset.range (n+1), k) =
      n*(n+1) := by
  exact natural_arithmetic_series n

example : 2 ∣ 101*102 := by
  exact consecutive_product_even 101

example (a b c d : ℕ)
    (hab : a ∣ b)
    (hbc : b ∣ c)
    (hbd : b ∣ d) :
    a ∣ c+d := by
  exact divisibility_transitivity a b (c+d) hab
    (divisibility_sum b c d hbc hbd)

-- Modular arithmetic boundary case.
example (a : ℕ) :
    (a+0) % 0 = a % 0 := by
  exact modular_remainder_invariance a 0
