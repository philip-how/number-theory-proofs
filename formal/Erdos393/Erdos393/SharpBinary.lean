import Erdos393.Omissions

open Finset Nat
open scoped BigOperators

namespace Erdos393

theorem log_two_mul_pow_le {a b C : ℕ} (ha : 0 < a) (h : b ≤ 2^C*a) :
    Nat.log 2 b ≤ Nat.log 2 a + C := by
  have hp : a < 2^(Nat.log 2 a + 1) := Nat.lt_pow_succ_log_self (by decide) a
  have hm : b < 2^(Nat.log 2 a + C + 1) := by
    calc
      b ≤ 2^C * a := h
      _ < 2^C * 2^(Nat.log 2 a + 1) := Nat.mul_lt_mul_of_pos_left hp (by positivity)
      _ = 2^(Nat.log 2 a + C + 1) := by rw [← pow_add]; congr 1; omega
  have := Nat.log_lt_of_lt_pow' (by omega : Nat.log 2 a + C + 1 ≠ 0) hm
  omega

theorem one_add_le_two_pow (C : ℕ) : C+1 ≤ 2^C := by
  induction C with
  | zero => decide
  | succ C ih =>
    rw [pow_succ]
    omega

theorem sharp_binary_span_of_controlled_max {n a b : ℕ} (C : ℕ) (s : Finset ℕ)
    (hn : 2 ≤ n) (ha : 0 < a) (hab : a ≤ b) (hs : s ⊆ Icc a b)
    (hprod : (∏ x ∈ s, x) = n.factorial) (hb : b ≤ 2^C*n) :
    n ≤ b-a + Nat.log 2 n + Nat.log 2 (Nat.log 2 n) + (2*C+4) := by
  have hA : Nat.log 2 b ≤ Nat.log 2 n+C := log_two_mul_pow_le (by omega) hb
  have hN : 0 < Nat.log 2 n := Nat.le_log_of_pow_le (by decide) (by simpa using hn)
  have hB : Nat.log 2 n + C ≤ 2^C * Nat.log 2 n := by
    calc
      _ ≤ (C+1) * Nat.log 2 n := by
        rw [Nat.add_mul, one_mul]
        have ht := Nat.mul_le_mul_left C (show 1 ≤ Nat.log 2 n by omega)
        rw [mul_one] at ht
        omega
      _ ≤ 2^C * Nat.log 2 n := Nat.mul_le_mul_right _ (one_add_le_two_pow C)
  have hL := log_two_mul_pow_le hN (hA.trans hB)
  have hD := sharp_deficit_from_interval s ha hab hs hprod
  omega

#print axioms sharp_binary_span_of_controlled_max
end Erdos393
