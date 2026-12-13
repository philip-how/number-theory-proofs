import Mathlib.Data.Nat.Totient
import Mathlib.Tactic

open Nat Finset

namespace Erdos393

theorem totient_gcd_sum {z a b : ℕ} (ha : a ∈ Icc 1 z) (hb : b ∈ Icc 1 z) :
    (∑ t ∈ (Icc 1 z).filter (fun t => t ∣ a ∧ t ∣ b), (t.totient : ℝ)) = a.gcd b := by
  have ha' := Finset.mem_Icc.mp ha
  have hb' := Finset.mem_Icc.mp hb
  have hg : 0 < a.gcd b := Nat.gcd_pos_of_pos_left b (by omega)
  have he : (Icc 1 z).filter (fun t => t ∣ a ∧ t ∣ b) = (a.gcd b).divisors := by
    ext t
    rw [Finset.mem_filter, Nat.mem_divisors, Nat.dvd_gcd_iff]
    constructor
    · exact fun h => ⟨h.2,hg.ne'⟩
    · intro h
      have ht : 0 < t := Nat.pos_of_dvd_of_pos h.1.1 (by omega)
      exact ⟨Finset.mem_Icc.mpr ⟨ht,(Nat.le_of_dvd (by omega) h.1.1).trans ha'.2⟩,h.1⟩
  rw [he, ← Nat.cast_sum, Nat.sum_totient]

theorem selberg_energy_diag (z : ℕ) (v : ℕ → ℝ) :
    (∑ a ∈ Icc 1 z, ∑ b ∈ Icc 1 z, (a.gcd b : ℝ)*v a*v b) =
    ∑ t ∈ Icc 1 z, (t.totient : ℝ)*(∑ d ∈ (Icc 1 z).filter (fun d => t ∣ d), v d)^2 := by
  classical
  let s := Icc 1 z
  calc
    _ = ∑ a ∈ s, ∑ b ∈ s, ∑ t ∈ s,
          if t∣a ∧ t∣b then (t.totient : ℝ)*v a*v b else 0 := by
      apply Finset.sum_congr rfl
      intro a ha
      apply Finset.sum_congr rfl
      intro b hb
      rw [← totient_gcd_sum ha hb, Finset.sum_mul, Finset.sum_mul, Finset.sum_filter]
    _ = ∑ a ∈ s, ∑ t ∈ s, ∑ b ∈ s,
          if t∣a ∧ t∣b then (t.totient : ℝ)*v a*v b else 0 := by
      apply Finset.sum_congr rfl
      intro a _
      exact Finset.sum_comm
    _ = ∑ t ∈ s, ∑ a ∈ s, ∑ b ∈ s,
          if t∣a ∧ t∣b then (t.totient : ℝ)*v a*v b else 0 := Finset.sum_comm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro t _
      rw [pow_two, ← mul_assoc]
      simp_rw [Finset.mul_sum, Finset.sum_mul]
      simp_rw [Finset.sum_filter]
      apply Finset.sum_congr rfl
      intro a _
      by_cases ha : t ∣ a
      · simp only [ha, if_true, true_and]
        apply Finset.sum_congr rfl
        intro b _
        by_cases hb : t ∣ b <;> simp [hb,mul_assoc,mul_comm (v a) (v b)]
      · simp [ha]

#print axioms selberg_energy_diag
end Erdos393
