import Erdos393.SelbergBridge
import Erdos393.LargeArity

open Nat Finset Filter

namespace Erdos393

abbrev Pointwise393Bound : Prop :=
  ∃ K : ℕ, ∀ᶠ n : ℕ in atTop, ∀ (s : Finset ℕ) (a b : ℕ),
    2 ≤ s.card → 0 < a → a ≤ b → s ⊆ Icc a b →
    (∏ x ∈ s, x) = n.factorial →
    n ≤ (b-a)+Nat.log 2 n+Nat.log 2 (Nat.log 2 n)+K

theorem pointwise393_of_sieve_parameters (hABC : ABCAtTwo393) (C : ℕ)
    (hcp : ∀ᶠ n : ℕ in atTop, ∃ z : ℕ,
      1 ≤ z ∧ (Nat.log 2 n : ℝ) ≤ (C:ℝ)*selbergG z ∧ z^6*Nat.log 2 n ≤ n ∧
      z*(9*Nat.log 2 n+9)*Nat.log 2 n ≤ n ∧ 2*(C+2) ≤ Nat.log 2 n) :
    Pointwise393Bound := by
  refine ⟨8*(C+2)+6, ?_⟩
  filter_upwards [eventually_ge_atTop (64:ℕ), small_arity_excluded hABC,
    eventually_log2_le_eighth, hcp] with n hn hsmall hlog hpar
  intro s a b hsc ha hab hs hprod
  by_cases hw : b-a < n
  · have hh := hsmall s a b hsc (fun x hx => lt_of_lt_of_le ha (Finset.mem_Icc.mp (hs hx)).1)
      (fun x hx => Finset.mem_Icc.mp (hs hx)) hprod hw.le
    have hr := arity_eighth_from_logs s hn ha hab hs hw.le hprod hh hlog
    have hb := endpoint_polynomial s (by omega) hab hs hw.le hprod hr
    obtain ⟨z,hz,hg,he,hp,hlarge⟩ := hpar
    have hbp : b ≤ 2^(9*(Nat.log 2 n+1)) := by
      have hh' : n+n^8 ≤ n^9 := by
        have hh1 : n ≤ n^8 := by
          have := Nat.pow_le_pow_right (by omega : 0<n) (by decide : 1 ≤ 8)
          simpa using this
        rw [pow_succ]
        nlinarith
      calc
        _ ≤ n^9 := hb.trans hh'
        _ ≤ (2^(Nat.log 2 n+1))^9 :=
          Nat.pow_le_pow_left (Nat.lt_pow_succ_log_self (by decide) n).le 9
        _ = _ := by rw [← pow_mul, mul_comm]
    have hb' : Nat.log 2 b ≤ 9*Nat.log 2 n+9 := by
      have h := Nat.log_mono_right (b:=2) hbp
      rw [Nat.log_pow (by decide)] at h
      omega
    have hp' := (Nat.mul_le_mul_left z hb')
    exact sharp_span_from_sieve_parameters s (by omega) ha hab hw hs hprod hz hg he
      ((Nat.mul_le_mul_right _ hp').trans hp) hlarge
  · omega

/-- For each fixed width, all sufficiently large factorials have no such factorization.
The interval description is stronger than requiring the actual factor span to be small. -/
abbrev FixedWidth393 : Prop :=
  ∀ w : ℕ, ∀ᶠ n : ℕ in atTop, ∀ (s : Finset ℕ) (a b : ℕ),
    2 ≤ s.card → 0 < a → a ≤ b → s ⊆ Icc a b →
    (∏ x ∈ s, x) = n.factorial → w < b-a

theorem fixedWidth393_of_pointwise (h : Pointwise393Bound) : FixedWidth393 := by
  obtain ⟨K,hK⟩ := h
  intro w
  filter_upwards [hK, eventually_log2_le_eighth, eventually_ge_atTop (2*(w+K+1))]
    with n hpoint hlog hn
  intro s a b hs ha hab hsub hprod
  have hp := hpoint s a b hs ha hab hsub hprod
  have hL := Nat.log_le_self 2 (Nat.log 2 n)
  omega

#print axioms pointwise393_of_sieve_parameters
#print axioms fixedWidth393_of_pointwise
end Erdos393
