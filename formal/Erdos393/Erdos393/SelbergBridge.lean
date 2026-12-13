import Erdos393.SelbergUpper

open Nat Finset

namespace Erdos393

theorem sharp_span_from_sieve_parameters {n a b z C : ℕ} (s : Finset ℕ)
    (hn : 2 ≤ n) (ha : 0 < a) (hab : a ≤ b) (hw : b-a < n)
    (hs : s ⊆ Icc a b) (hprod : (∏ x ∈ s, x) = n.factorial)
    (hz : 1 ≤ z) (hG : (Nat.log 2 n : ℝ) ≤ (C:ℝ)*selbergG z)
    (he : z^6*Nat.log 2 n ≤ n)
    (hp : z*Nat.log 2 b *Nat.log 2 n ≤ n)
    (hlarge : 2*(C+2) ≤ Nat.log 2 n) :
    n ≤ b-a + Nat.log 2 n + Nat.log 2 (Nat.log 2 n) + (8*(C+2)+6) := by
  let k := Nat.log 2 n
  have hbn : n ≤ b := max_ge_index s hn ha hs hprod
  have hc : s.card ≤ n := by
    refine (Finset.card_le_card hs).trans ?_
    rw [Nat.card_Icc]
    omega
  have hrreal : (roughCount n b z:ℝ)*(k:ℝ) ≤ ((C+1:ℕ):ℝ)*(n:ℝ) := by
    have hE : (z:ℝ)^6*(k:ℝ) ≤ (n:ℝ) := by exact_mod_cast he
    have hgpos : 0 < selbergG z := lt_of_lt_of_le zero_lt_one (selbergG_one_le hz)
    have hg' : (k:ℝ)/selbergG z ≤ (C:ℝ) := (div_le_iff₀ hgpos).2 hG
    have hp' := mul_le_mul_of_nonneg_left hg' (by positivity : (0:ℝ) ≤ n)
    calc
      _ ≤ ((n:ℝ)/selbergG z+(z:ℝ)^6)*(k:ℝ) :=
        mul_le_mul_of_nonneg_right (selberg_rough_bound hbn hz) (by positivity)
      _ = (n:ℝ)*((k:ℝ)/selbergG z)+(z:ℝ)^6*(k:ℝ) := by ring
      _ ≤ _ := by push_cast; linarith only [hp',hE]
  have hrN : roughCount n b z * k ≤ (C+1)*n := by exact_mod_cast hrreal
  have ht : (n-s.card)*k ≤ (C+2)*n := by
    have hh := Nat.mul_le_mul_right k (card_deficit_le_rough_add s z hn ha hab hw hs hprod)
    rw [Nat.add_mul] at hh
    dsimp [k] at *
    nlinarith
  have hr : n ≤ 2*s.card := by
    have h := Nat.mul_le_mul_left (n-s.card) hlarge
    have h' : (2*(n-s.card))*(C+2) ≤ n*(C+2) := by
      calc
        _ = (n-s.card)*(2*(C+2)) := by ring
        _ ≤ _ := h.trans ht
        _ = _ := Nat.mul_comm _ _
    have hh := Nat.le_of_mul_le_mul_right h' (by omega)
    omega
  exact sharp_binary_span_of_card_deficit (C+2) s hn ha hab hs hw.le hprod hc hr ht

#print axioms sharp_span_from_sieve_parameters
end Erdos393
