import Mathlib.NumberTheory.ArithmeticFunction.Moebius
import Mathlib.Tactic

open Nat Finset
open scoped ArithmeticFunction.Moebius

namespace Erdos393

theorem sum_moebius_real (q : ℕ) :
    (∑ d ∈ q.divisors, (μ d : ℝ)) = if q=1 then 1 else 0 := by
  have h := congrArg (fun f : ArithmeticFunction ℤ => f q)
    ArithmeticFunction.moebius_mul_coe_zeta
  change (μ * (ArithmeticFunction.zeta : ArithmeticFunction ℤ)) q = (1 : ArithmeticFunction ℤ) q at h
  rw [mul_comm, ArithmeticFunction.coe_zeta_mul_apply] at h
  exact_mod_cast (by simpa using h :
    (∑ d ∈ q.divisors, μ d) = if q=1 then (1:ℤ) else 0)

private theorem middle_moebius_sum {z t u : ℕ} (ht : 0 < t) (hu : u ∈ Icc 1 z) :
    (∑ d ∈ (Icc 1 z).filter (fun d => t∣d ∧ d∣u), (μ (u/d) : ℝ)) =
      if u=t then 1 else 0 := by
  have up := Finset.mem_Icc.mp hu
  by_cases htu : t ∣ u
  · have hq : 0 < u/t := Nat.div_pos (Nat.le_of_dvd (by omega) htu) ht
    calc
      _ = ∑ k ∈ (u/t).divisors, (μ ((u/t)/k) : ℝ) := by
        symm
        apply Finset.sum_bij (fun k _ => t*k)
        · intro k hk
          have hkd := (Nat.mem_divisors.mp hk).1
          have hdu := (Nat.dvd_div_iff_mul_dvd htu).mp hkd
          exact Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨by
            have hkpos := Nat.pos_of_mem_divisors hk
            exact Nat.mul_pos ht hkpos,
            (Nat.le_of_dvd (by omega) hdu).trans up.2⟩, dvd_mul_right .., hdu⟩
        · intro k₁ _ k₂ _ he
          exact Nat.eq_of_mul_eq_mul_left ht he
        · intro d hd
          have hh := (Finset.mem_filter.mp hd).2
          refine ⟨d/t, Nat.mem_divisors.mpr ⟨(Nat.dvd_div_iff_mul_dvd htu).mpr ?_, hq.ne'⟩, ?_⟩
          · simpa [Nat.mul_comm t, Nat.div_mul_cancel hh.1] using hh.2
          · simpa [Nat.mul_comm t, Nat.div_mul_cancel hh.1]
        · intro k _
          rw [Nat.div_div_eq_div_mul]
      _ = _ := by
        rw [Nat.sum_div_divisors (u/t) (fun d => (μ d : ℝ)), sum_moebius_real]
        have he : u/t=1 ↔ u=t := by
          constructor
          · intro h
            have hh := Nat.div_mul_cancel htu
            rw [h,one_mul] at hh
            exact hh.symm
          · intro h
            rw [h, Nat.div_self ht]
        simp only [he]
  · suffices h : (Icc 1 z).filter (fun d => t∣d ∧ d∣u) = ∅ by
      rw [h, Finset.sum_empty, if_neg]
      intro he
      exact htu (he ▸ dvd_refl t)
    ext d
    simp only [Finset.mem_filter, Finset.notMem_empty, iff_false]
    exact fun hd => htu (hd.2.1.trans hd.2.2)

noncomputable def selbergV (z : ℕ) (y : ℕ → ℝ) (d : ℕ) : ℝ :=
  ∑ u ∈ (Icc 1 z).filter (fun u => d ∣ u), (μ (u/d) : ℝ)*y u

theorem selbergV_inverse {z t : ℕ} (ht : t ∈ Icc 1 z) (y : ℕ → ℝ) :
    (∑ d ∈ (Icc 1 z).filter (fun d => t∣d), selbergV z y d) = y t := by
  classical
  unfold selbergV
  simp_rw [Finset.sum_filter]
  have hsplit (d : ℕ) :
      (if t∣d then ∑ u ∈ Icc 1 z, if d∣u then (μ (u/d) : ℝ)*y u else 0 else 0) =
        ∑ u ∈ Icc 1 z, if t∣d ∧ d∣u then (μ (u/d) : ℝ)*y u else 0 := by
    by_cases h : t ∣ d <;> simp [h]
  simp_rw [hsplit]
  rw [Finset.sum_comm]
  calc
    _ = ∑ u ∈ Icc 1 z, (∑ d ∈ (Icc 1 z).filter (fun d => t∣d ∧ d∣u),
      (μ (u/d) : ℝ))*y u := by
        apply Finset.sum_congr rfl
        intro u _
        rw [Finset.sum_mul, Finset.sum_filter]
    _ = ∑ u ∈ Icc 1 z, if u=t then y u else 0 := by
      apply Finset.sum_congr rfl
      intro u hu
      rw [middle_moebius_sum (by have hh := Finset.mem_Icc.mp ht; omega) hu]
      split <;> simp_all
    _ = y t := by rw [Finset.sum_ite_eq' _ _ _]; simp [ht]

#print axioms selbergV_inverse
end Erdos393
