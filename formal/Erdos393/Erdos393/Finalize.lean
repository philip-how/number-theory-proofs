import Erdos393.Pointwise393
import Erdos393.Cutoff

open Nat Finset Filter

namespace Erdos393

theorem sharp_cutoff_of_selbergG
    (hG : ∀ z : ℕ, (Nat.log 8 z : ℝ)/8 ≤ selbergG z) :
    ∀ᶠ n : ℕ in atTop, ∃ z : ℕ,
      1 ≤ z ∧ (Nat.log 2 n : ℝ) ≤ (576:ℝ)*selbergG z ∧ z^6*Nat.log 2 n ≤ n ∧
      z*(9*Nat.log 2 n+9)*Nat.log 2 n ≤ n ∧ 2*(576+2) ≤ Nat.log 2 n := by
  filter_upwards [eventually_ge_atTop (2^(2*(576+2)) : ℕ)] with n hn
  have hk : 2*(576+2) ≤ Nat.log 2 n := Nat.le_log_of_pow_le (by decide) hn
  let z := (2:ℕ)^(Nat.log 2 n/12)
  obtain ⟨h8,hkz,he,hp⟩ := cutoff_pow_inequalities (show 36 ≤ Nat.log 2 n by omega)
  refine ⟨z, by dsimp [z]; exact le_trans (by decide : 1≤8) h8, ?_, he, hp, hk⟩
  have hc : (Nat.log 2 n:ℝ) ≤ 72*(Nat.log 8 z:ℝ) := by exact_mod_cast hkz
  linarith [hG z]

theorem sharp_pointwise393_of_abcAtTwo_of_selbergG (hABC : ABCAtTwo393)
    (hG : ∀ z : ℕ, (Nat.log 8 z : ℝ)/8 ≤ selbergG z) : Pointwise393Bound :=
  pointwise393_of_sieve_parameters hABC 576 (sharp_cutoff_of_selbergG hG)

#print axioms sharp_pointwise393_of_abcAtTwo_of_selbergG
end Erdos393
