import Erdos393.Deficit
import Mathlib.Data.Nat.Factorization.Basic

open Finset Nat
open scoped BigOperators

namespace Erdos393

theorem max_ge_index {n a b : ℕ} (s : Finset ℕ) (hn : 2 ≤ n)
    (ha : 0 < a) (hs : s ⊆ Icc a b) (hp : (∏ x ∈ s, x) = n.factorial) :
    n ≤ b := by
  have hsub : s ⊆ Ico 1 (b+1) := by
    intro x hx
    have hh := Finset.mem_Icc.mp (hs hx)
    exact Finset.mem_Ico.mpr (by omega)
  have hpdiv := Finset.prod_dvd_prod_of_subset s (Ico 1 (b+1)) id hsub
  change (∏ x ∈ s, x) ∣ ∏ x ∈ Ico 1 (b + 1), x at hpdiv
  rw [hp, Finset.prod_Ico_id_eq_factorial] at hpdiv
  have hh := Nat.le_of_dvd (Nat.factorial_pos b) hpdiv
  by_cases hz : b = 0
  · subst b
    exact False.elim <| (Nat.one_lt_factorial.mpr (by omega : 1 < n)).not_ge (by simpa using hh)
  · by_contra! hlt
    exact (Nat.factorial_lt_of_lt (Nat.pos_of_ne_zero hz) hlt).not_ge hh

theorem omission_prod {n a b : ℕ} (s : Finset ℕ) (hn : 2 ≤ n)
    (ha : 0 < a) (hab : a ≤ b) (hw : b-a < n)
    (hs : s ⊆ Icc a b) (hp : (∏ x ∈ s, x) = n.factorial) :
    (∏ x ∈ Icc (b-n+1) b \ s, x) = b.choose n := by
  have hnb := max_ge_index s hn ha hs hp
  have hs' : s ⊆ Icc (b-n+1) b := by
    intro x hx
    have he := Finset.mem_Icc.mp (hs hx)
    exact Finset.mem_Icc.mpr (by omega)
  have hprod := Finset.prod_sdiff (s₁ := s) (s₂ := Icc (b-n+1) b) hs' (f := fun x : ℕ => x)
  rw [hp, interval_choose_factorial (by omega) (by omega : b - n + 1 ≤ b),
    show b+1-(b-n+1)=n by omega] at hprod
  exact Nat.eq_of_mul_eq_mul_right (Nat.factorial_pos n) hprod

theorem card_divisibles_le_v2general {p : ℕ} (hp : p.Prime)
    (s : Finset ℕ) (hpos : ∀ a ∈ s, 0 < a) :
    (s.filter (fun a => p ∣ a)).card ≤ padicValNat p (∏ a ∈ s, a) := by
  letI : Fact p.Prime := ⟨hp⟩
  have hne : ∀ a ∈ s, a ≠ 0 := fun a ha => (hpos a ha).ne'
  have hprod := Finset.prod_ne_zero_iff.mpr hne
  apply (padicValNat_dvd_iff_le hprod).1
  rw [← Finset.prod_const]
  apply (Finset.prod_dvd_prod_of_dvd _ _ _).trans
    (Finset.prod_dvd_prod_of_subset _ _ _ (Finset.filter_subset _ _))
  intro a ha
  exact (Finset.mem_filter.mp ha).2

theorem omissions_multiples_le_log {n a b p : ℕ} (s : Finset ℕ)
    (hn : 2 ≤ n) (ha : 0 < a) (hab : a ≤ b) (hw : b-a < n)
    (hs : s ⊆ Icc a b) (hprod : (∏ x ∈ s, x) = n.factorial) (hp : p.Prime) :
    ((Icc (b-n+1) b \ s).filter (fun a => p ∣ a)).card ≤ Nat.log p b := by
  have hnb := max_ge_index s hn ha hs hprod
  calc
    _ ≤ padicValNat p (∏ x ∈ Icc (b-n+1) b \ s, x) :=
      card_divisibles_le_v2general hp _ (by
        intro x hx
        have he := Finset.mem_Icc.mp (Finset.mem_sdiff.mp hx).1
        omega)
    _ = padicValNat p (b.choose n) := by rw [omission_prod s hn ha hab hw hs hprod]
    _ ≤ Nat.log p b := by
      letI : Fact p.Prime := ⟨hp⟩
      rw [padicValNat_choose hnb (Nat.lt_succ_of_le le_rfl)]
      exact (Finset.card_filter_le _ _).trans_eq (by simp)

#print axioms omissions_multiples_le_log
end Erdos393
