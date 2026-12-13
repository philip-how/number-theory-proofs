import Mathlib.Data.Nat.Log
import Mathlib.Tactic

open Filter

namespace Erdos393

theorem cutoff_pow_inequalities {n : ℕ} (hk : 36 ≤ Nat.log 2 n) :
    let k := Nat.log 2 n
    let z := 2^(k/12)
    8 ≤ z ∧ k ≤ 72*Nat.log 8 z ∧ z^6*k ≤ n ∧ z*(9*k+9)*k ≤ n := by
  dsimp
  let k := Nat.log 2 n
  let j := k/12
  let h := j/3
  change 8 ≤ 2^j ∧ k ≤ 72*Nat.log 8 (2^j) ∧
    (2^j)^6*k ≤ n ∧ 2^j*(9*k+9)*k ≤ n
  have hj3 : 3 ≤ j := by dsimp [j]; exact Nat.le_div_iff_mul_le (by decide : 0 < 12) |>.2 hk
  have hjh : j ≤ 3*h+2 := by dsimp [h]; omega
  have hh1 : 1 ≤ h := by omega
  have h12j : 12*j ≤ k := by dsimp [j]; omega
  have hk12 : k < 12*(j+1) := by dsimp [j]; omega
  have hnz : n ≠ 0 := by rintro rfl; simp at hk
  have hpowk : 2^k ≤ n := Nat.pow_log_le_self 2 hnz
  have hpowj : 2^(12*j) ≤ n := (Nat.pow_le_pow_right (by decide) h12j).trans hpowk
  have hjp : j+1 ≤ 2^j := Nat.succ_le_of_lt (Nat.lt_two_pow_self)
  have hk_le : k ≤ 12*2^j := hk12.le.trans (Nat.mul_le_mul_left 12 hjp)
  have h9 : 9*k+9 ≤ 117 * 2^j := by
    have onej : 1 ≤ 2^j := Nat.pow_pos (by decide : 0 < 2)
    nlinarith
  refine ⟨Nat.pow_le_pow_right (by decide : 0 < 2) hj3, ?_, ?_, ?_⟩
  · have hlog : h ≤ Nat.log 8 (2^j) := by
      apply Nat.le_log_of_pow_le (by decide)
      rw [show (8 : ℕ) = 2^3 by decide, ← pow_mul]
      exact Nat.pow_le_pow_right (by decide) (by omega)
    omega
  · calc
      _ ≤ (2^j)^6 * (12*2^j) := Nat.mul_le_mul_left _ hk_le
      _ ≤ (2^j)^6 * (2^4*2^j) := Nat.mul_le_mul_left _
        (Nat.mul_le_mul_right _ (by decide : 12 ≤ 2^4))
      _ = 2^(7*j+4) := by rw [← pow_mul, ← pow_add, ← pow_add]; congr 1 <;> omega
      _ ≤ 2^(12*j) := Nat.pow_le_pow_right (by decide) (by omega)
      _ ≤ n := hpowj
  · calc
      _ ≤ 2^j * (117*2^j) * (12*2^j) := by gcongr
      _ = (117*12) * 2^(3*j) := by rw [Nat.mul_comm 3, pow_mul]; ring
      _ ≤ 2^(9*j) * 2^(3*j) := by
        refine Nat.mul_le_mul_right _ (show 117*12 ≤ 2^(9*j) from ?_)
        exact (show (117 : ℕ)*12 ≤ 2^27 by decide).trans
          (Nat.pow_le_pow_right (by decide) (by omega))
      _ = 2^(12*j) := by rw [← pow_add]; congr 1 <;> omega
      _ ≤ n := hpowj

theorem log2_le_of_endpoint_polynomial {n b : ℕ} (hn : 0 < n)
    (hb : b ≤ n+n^8) :
    Nat.log 2 b ≤ 9*Nat.log 2 n + 9 := by
  let k := Nat.log 2 n
  have hn8 : n ≤ n^8 := by
    simpa using Nat.pow_le_pow_right hn (show 1 ≤ 8 by decide)
  have hcp := Nat.lt_pow_succ_log_self (by decide : 1 < (2:ℕ)) n
  have H : b < 2^(8*k+10) := by
    have hpow := Nat.pow_lt_pow_left hcp (by decide : (8:ℕ) ≠ 0)
    rw [← pow_mul] at hpow
    have hp : (k+1)*8+1 ≤ 8*k+10 := by omega
    calc
      b ≤ 2*n^8 := by omega
      _ < 2 * 2^((k+1)*8) := Nat.mul_lt_mul_of_pos_left hpow (by decide)
      _ = 2^((k+1)*8+1) := by rw [pow_succ, Nat.mul_comm]
      _ ≤ _ := Nat.pow_le_pow_right (by decide) hp
  have hh := Nat.log_lt_of_lt_pow' (by omega : 8*k+10 ≠ 0) H
  omega

#print axioms cutoff_pow_inequalities
#print axioms log2_le_of_endpoint_polynomial
end Erdos393
