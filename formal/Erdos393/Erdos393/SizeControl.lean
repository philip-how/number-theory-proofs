import Erdos393.SharpBinary

open Finset Nat
open scoped BigOperators

namespace Erdos393

theorem max_le_linear_of_card_deficit {n a b : ℕ} (C : ℕ) (s : Finset ℕ)
    (hn : 2 ≤ n) (hs : s ⊆ Icc a b) (hw : b-a ≤ n)
    (hprod : (∏ x ∈ s, x) = n.factorial) (hc : s.card ≤ n)
    (hr : n ≤ 2*s.card) (ht : (n-s.card) * Nat.log 2 n ≤ C*n) :
    b ≤ 2^(4*C+1)*n := by
  let r := s.card
  let t := n-r
  have hrt : r+t=n := by dsimp [r,t]; omega
  have hrpos : r ≠ 0 := by dsimp [r]; omega
  have hlog : 1 ≤ Nat.log 2 n :=
    Nat.le_log_of_pow_le (by decide) (by simpa using hn)
  have hnp : n ≤ 2^(2*Nat.log 2 n) :=
    (Nat.lt_pow_succ_log_self (by decide) n).le.trans
      (Nat.pow_le_pow_right (by decide) (by omega))
  have hpow : n^t ≤ 2^((4*C)*r) := by
    calc
      n^t ≤ (2^(2*Nat.log 2 n))^t := Nat.pow_le_pow_left hnp t
      _ = 2^((2*Nat.log 2 n)*t) := (Nat.pow_mul ..).symm
      _ ≤ 2^((4*C)*r) := by
        apply Nat.pow_le_pow_right (by decide)
        have hh : t*Nat.log 2 n ≤ C*n := ht
        have hw' : n ≤ 2*r := hr
        have hcn := Nat.mul_le_mul_left C hw'
        nlinarith
  have hsmall : a ≤ 2^(4*C)*n := by
    apply (Nat.pow_le_pow_iff_left hrpos).1
    calc
      a^r = ∏ x ∈ s, a := (Finset.prod_const (s:=s) a).symm
      _ ≤ ∏ x ∈ s, x := Finset.prod_le_prod' (fun x hx => (Finset.mem_Icc.mp (hs hx)).1)
      _ = n.factorial := hprod
      _ ≤ n^n := Nat.factorial_le_pow n
      _ = n^r*n^t := by rw [← pow_add, hrt]
      _ ≤ n^r * 2^((4*C)*r) := Nat.mul_le_mul_left _ hpow
      _ = (2^(4*C)*n)^r := by rw [mul_pow, ← pow_mul, mul_comm]
  have hc' : 1 ≤ 2^(4*C) := by exact Nat.one_le_pow _ _ (by decide)
  have hba : b ≤ a+n := by omega
  have hcn := Nat.mul_le_mul_right n hc'
  rw [one_mul] at hcn
  rw [pow_succ]
  nlinarith

theorem sharp_binary_span_of_card_deficit {n a b : ℕ} (C : ℕ) (s : Finset ℕ)
    (hn : 2 ≤ n) (ha : 0 < a) (hab : a ≤ b) (hs : s ⊆ Icc a b) (hw : b-a ≤ n)
    (hprod : (∏ x ∈ s, x) = n.factorial) (hc : s.card ≤ n)
    (hr : n ≤ 2*s.card) (ht : (n-s.card) * Nat.log 2 n ≤ C*n) :
    n ≤ b-a + Nat.log 2 n + Nat.log 2 (Nat.log 2 n) + (8*C+6) := by
  have h := sharp_binary_span_of_controlled_max ((4*C)+1) s hn ha hab hs hprod
    (max_le_linear_of_card_deficit C s hn hs hw hprod hc hr ht)
  omega

#print axioms max_le_linear_of_card_deficit
#print axioms sharp_binary_span_of_card_deficit
end Erdos393
