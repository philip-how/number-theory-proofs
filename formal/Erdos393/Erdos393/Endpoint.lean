import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

open Finset Nat
open scoped BigOperators

namespace Erdos393
local instance : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩

theorem v2_mono_dvd {a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) (hd : a ∣ b) :
    padicValNat 2 a ≤ padicValNat 2 b := by
  apply (padicValNat_dvd_iff_le hb).1
  exact ((padicValNat_dvd_iff_le ha).2 le_rfl).trans hd

theorem v2_choose_le_log {k b : ℕ} (h : k ≤ b) :
    padicValNat 2 (b.choose k) ≤ Nat.log 2 b := by
  rw [padicValNat_choose h (Nat.lt_succ_of_le le_rfl)]
  exact (Finset.card_filter_le _ _).trans_eq (by simp)

theorem interval_choose_factorial {a b : ℕ} (ha : 0 < a) (hab : a ≤ b) :
    (∏ i ∈ Icc a b, i) = b.choose (b + 1 - a) * (b + 1 - a).factorial := by
  have hle : b + 1 - a ≤ b := by omega
  have hsplit : b - (b + 1 - a) = a - 1 := by omega
  have hL : a = (a - 1) + 1 := by omega
  have hI : Icc a b = Ico a (b + 1) := by ext i; simp
  have hFull : (a - 1).factorial * (∏ i ∈ Icc a b, i) = b.factorial := by
    rw [hI, ← Finset.prod_Ico_id_eq_factorial, ← hL]
    calc
      _ = ∏ i ∈ Ico 1 (b + 1), i :=
        Finset.prod_Ico_consecutive (fun i : ℕ => i) ha (by omega)
      _ = b.factorial := Finset.prod_Ico_id_eq_factorial b
  have hChoose := Nat.choose_mul_factorial_mul_factorial hle
  rw [hsplit] at hChoose
  exact Nat.eq_of_mul_eq_mul_left (Nat.factorial_pos (a - 1)) <| by
    rw [hFull, mul_comm, hChoose]

theorem deficit_v2 {n a b : ℕ} (s : Finset ℕ) (ha : 0 < a) (hab : a ≤ b)
    (hs : s ⊆ Icc a b) (hp : (∏ x ∈ s, x) = n.factorial) :
    padicValNat 2 (n - (b + 1 - a)).factorial ≤ Nat.log 2 b := by
  let L := b + 1 - a
  have hdvd := Finset.prod_dvd_prod_of_subset s (Icc a b) id hs
  change (∏ i ∈ s, i) ∣ ∏ i ∈ Icc a b, i at hdvd
  rw [hp, interval_choose_factorial ha hab] at hdvd
  have hchoose : b.choose L ≠ 0 := Nat.choose_ne_zero (by dsimp [L]; omega)
  have hmono := v2_mono_dvd (Nat.factorial_ne_zero n)
    (mul_ne_zero hchoose (Nat.factorial_ne_zero L)) hdvd
  rw [padicValNat.mul hchoose (Nat.factorial_ne_zero L)] at hmono
  by_cases hL : L ≤ n
  · have hh : L.factorial * (n-L).factorial ∣ n.factorial := Nat.factorial_mul_factorial_dvd_factorial hL
    have hmono' := v2_mono_dvd (mul_ne_zero (Nat.factorial_ne_zero L)
      (Nat.factorial_ne_zero (n-L))) (Nat.factorial_ne_zero n) hh
    rw [padicValNat.mul (Nat.factorial_ne_zero L) (Nat.factorial_ne_zero (n-L))] at hmono'
    exact (show padicValNat 2 (n-L).factorial ≤ padicValNat 2 (b.choose L) by omega).trans
      (v2_choose_le_log (by dsimp [L]; omega))
  · have hzero : n-L = 0 := by omega
    change padicValNat 2 (n - L).factorial ≤ _
    simp [hzero]

theorem binary_digit_sum_le (n : ℕ) : (Nat.digits 2 n).sum ≤ Nat.log 2 n + 1 := by
  by_cases hn : n = 0
  · simp [hn]
  rw [← Nat.length_digits 2 n (by decide) hn]
  suffices ∀ l : List ℕ, (∀ a ∈ l, a ≤ 1) → l.sum ≤ l.length by
    apply this
    intro a ha
    have := Nat.digits_lt_base (by decide : 1 < (2 : ℕ)) ha
    omega
  intro l
  induction l with
  | nil => simp
  | cons a l ih =>
    intro hh
    have hA := hh a (by simp)
    have hL := ih fun z hz => hh z (by simp [hz])
    simp only [List.sum_cons, List.length_cons]
    omega

theorem deficit_le_nested_log {n a b : ℕ} (s : Finset ℕ) (ha : 0 < a) (hab : a ≤ b)
    (hs : s ⊆ Icc a b) (hp : (∏ x ∈ s, x) = n.factorial) :
    let L := b + 1 - a
    n - L ≤ Nat.log 2 b + Nat.log 2 (n - L) + 1 := by
  dsimp
  have hv := deficit_v2 s ha hab hs hp
  have hd := binary_digit_sum_le (n - (b + 1 - a))
  have hle := Nat.digit_sum_le 2 (n - (b + 1 - a))
  have hLeg := @sub_one_mul_padicValNat_factorial 2 inferInstance (n - (b + 1 - a))
  simp only [Nat.reduceSub, one_mul] at hLeg
  omega

#print axioms deficit_le_nested_log
end Erdos393
