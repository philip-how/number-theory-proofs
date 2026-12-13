import Erdos393.IntervalError
import Erdos393.RoughReduction

open Nat Finset

namespace Erdos393

private theorem moment_exact (u v z : ℕ) (w : ℕ → ℝ) :
    (∑ x ∈ Ioc u v, (∑ d ∈ (Icc 1 z).filter (fun d => d∣x), w d)^2) =
    ∑ a ∈ Icc 1 z, ∑ b ∈ Icc 1 z,
      w a*w b*(((Ioc u v).filter (fun x => a.lcm b ∣ x)).card : ℝ) := by
  classical
  let S := Icc 1 z
  let I := Ioc u v
  calc
    _ = ∑ x ∈ I, ∑ a ∈ S, ∑ b ∈ S, if a.lcm b∣x then w a*w b else 0 := by
      apply Finset.sum_congr rfl
      intro x _
      rw [pow_two, Finset.sum_mul]
      simp_rw [Finset.mul_sum, Finset.sum_filter]
      apply Finset.sum_congr rfl
      intro a _
      by_cases ha : a∣x
      · simp only [ha, if_true, Nat.lcm_dvd_iff, true_and, S]
      · simp [Nat.lcm_dvd_iff,ha]
    _ = ∑ a ∈ S, ∑ x ∈ I, ∑ b ∈ S, if a.lcm b∣x then w a*w b else 0 := Finset.sum_comm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro a _
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro b _
      rw [← Finset.sum_filter]
      simp [I,mul_comm]

theorem selberg_moment_bound {u v z : ℕ} (huv : u ≤ v) (hz : 1 ≤ z)
    (w : ℕ → ℝ) (C : ℝ) (hC : 0 ≤ C) (hw : ∀ d ∈ Icc 1 z, |w d| ≤ C) :
    (∑ x ∈ Ioc u v, (∑ d ∈ (Icc 1 z).filter (fun d => d∣x), w d)^2) ≤
      ((v:ℝ)-u) * (∑ a ∈ Icc 1 z, ∑ b ∈ Icc 1 z, w a*w b / (a.lcm b:ℝ)) +
      (z:ℝ)^2*C^2 := by
  rw [moment_exact]
  have he (a b : ℕ) (ha : a ∈ Icc 1 z) (hb : b ∈ Icc 1 z) :
      w a*w b * (((Ioc u v).filter (fun x => a.lcm b ∣ x)).card : ℝ) ≤
      (((v:ℝ)-u)*(w a*w b/(a.lcm b:ℝ))+C*C) := by
    have ha' : 0 < a := (Finset.mem_Icc.mp ha).1
    have hb' : 0 < b := (Finset.mem_Icc.mp hb).1
    have err := interval_multiples_error huv (Nat.lcm_pos ha' hb')
    have h := calc
      w a*w b * ((((Ioc u v).filter (fun x => a.lcm b ∣ x)).card : ℝ) -
          ((v:ℝ)-u)/(a.lcm b:ℝ)) ≤ |w a*w b * ((((Ioc u v).filter
          (fun x => a.lcm b ∣ x)).card : ℝ) - ((v:ℝ)-u)/(a.lcm b:ℝ))| := le_abs_self _
      _ = (|w a| * |w b|) * |(((Ioc u v).filter (fun x => a.lcm b ∣ x)).card : ℝ) -
          ((v:ℝ)-u)/(a.lcm b:ℝ)| := by simp [abs_mul]
      _ ≤ (C*C)*1 := by gcongr <;> first | exact hw _ ‹_› | exact err
    calc
      _ = ((v:ℝ)-u)*(w a*w b/(a.lcm b:ℝ)) +
        w a*w b * ((((Ioc u v).filter (fun x => a.lcm b ∣ x)).card : ℝ) -
          ((v:ℝ)-u)/(a.lcm b:ℝ)) := by ring
      _ ≤ _ := by linarith only [h]
  calc
    _ ≤ ∑ a ∈ Icc 1 z, ∑ b ∈ Icc 1 z,
      (((v:ℝ)-u)*(w a*w b/(a.lcm b:ℝ))+C*C) := by
        exact Finset.sum_le_sum (fun a ha => Finset.sum_le_sum (fun b hb => he a b ha hb))
    _ = _ := by
      simp_rw [Finset.sum_add_distrib, Finset.sum_const, ← Finset.mul_sum, Nat.card_Icc]
      rw [show z+1-1=z by omega]
      simp [nsmul_eq_mul]
      ring

theorem rough_le_selberg_moment {n b z : ℕ} (hb : n ≤ b) (hz : 1 ≤ z)
    (w : ℕ → ℝ) (hw : w 1 = 1) :
    (roughCount n b z : ℝ) ≤
      ∑ x ∈ Ioc (b-n) b, (∑ d ∈ (Icc 1 z).filter (fun d => d∣x), w d)^2 := by
  classical
  let P := (Icc 1 z).filter Nat.Prime
  have hI : Icc (b-n+1) b = Ioc (b-n) b := by
    ext x
    simp only [Finset.mem_Icc, Finset.mem_Ioc]
    omega
  unfold roughCount
  rw [hI]
  have he (S : Finset ℕ) : (S.card:ℝ) = ∑ _x ∈ S, (1:ℝ) := by simp
  rw [he, Finset.sum_filter]
  apply Finset.sum_le_sum
  intro x _
  by_cases hx : ∃ p ∈ P, p∣x
  · have : ∃ p ∈ (Icc 1 z).filter Nat.Prime, p∣x := hx
    rw [if_neg (not_not.mpr this)]
    exact sq_nonneg _
  · have hx' : ¬ ∃ p ∈ (Icc 1 z).filter Nat.Prime, p∣x := hx
    rw [if_pos hx']
    have hs : (∑ d ∈ (Icc 1 z).filter (fun d => d∣x), w d) = 1 := by
      rw [← hw]
      apply Finset.sum_eq_single 1
      · intro d hd hd'
        have hm := Finset.mem_filter.mp hd
        obtain ⟨p,hp,hpd⟩ := Nat.exists_prime_and_dvd hd'
        have hpz : p ≤ z := (Nat.le_of_dvd (Finset.mem_Icc.mp hm.1).1 hpd).trans
          (Finset.mem_Icc.mp hm.1).2
        exact (hx ⟨p, Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨hp.pos,hpz⟩,hp⟩,
          hpd.trans hm.2⟩).elim
      · intro h
        exact (h (Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨le_rfl,hz⟩, one_dvd x⟩)).elim
    rw [hs, one_pow]

#print axioms selberg_moment_bound
#print axioms rough_le_selberg_moment
end Erdos393
