import Erdos393.WeightInversion
import Erdos393.WeightEnergy

open Nat Finset
open scoped ArithmeticFunction.Moebius

namespace Erdos393

noncomputable def selbergG (z : ℕ) : ℝ :=
  ∑ d ∈ Icc 1 z, (μ d:ℝ)^2 / (d.totient:ℝ)

noncomputable def selbergY (z d : ℕ) : ℝ :=
  (μ d:ℝ) / ((d.totient:ℝ) * selbergG z)

noncomputable def selbergW (z d : ℕ) : ℝ :=
  d * selbergV z (selbergY z) d

theorem selbergG_one_le {z : ℕ} (hz : 1 ≤ z) : 1 ≤ selbergG z := by
  have h := Finset.single_le_sum (s := Icc 1 z)
    (f := fun d => (μ d:ℝ)^2/(d.totient:ℝ))
    (fun d _ => div_nonneg (sq_nonneg _) (by positivity))
    (Finset.mem_Icc.mpr ⟨le_rfl,hz⟩)
  simpa [selbergG,ArithmeticFunction.moebius_apply_one] using h

theorem selbergW_one {z : ℕ} (hz : 1 ≤ z) : selbergW z 1 = 1 := by
  have hg : selbergG z ≠ 0 := (lt_of_lt_of_le zero_lt_one (selbergG_one_le hz)).ne'
  unfold selbergW selbergV
  simp only [Nat.cast_one,one_mul,one_dvd,Finset.filter_true, Nat.div_one, selbergY]
  calc
    _ = (∑ d ∈ Icc 1 z, (μ d:ℝ)^2/(d.totient:ℝ))/selbergG z := by
      rw [Finset.sum_div]
      apply Finset.sum_congr rfl
      intro d _
      ring
    _ = _ := div_self hg

private theorem abs_moebius_real (d : ℕ) : |(μ d:ℝ)| ≤ 1 := by
  exact_mod_cast (ArithmeticFunction.abs_moebius_le_one (n:=d))

theorem selbergW_abs_le {z d : ℕ} (hz : 1 ≤ z) (hd : d ∈ Icc 1 z) :
    |selbergW z d| ≤ (z:ℝ)^2 := by
  have hG := selbergG_one_le hz
  have hY (t : ℕ) (ht : t ∈ Icc 1 z) : |selbergY z t| ≤ 1 := by
    have hh : (1:ℝ) ≤ t.totient := by
      exact_mod_cast (Nat.totient_pos.mpr (Finset.mem_Icc.mp ht).1)
    have hh' : 1 ≤ (t.totient:ℝ)*selbergG z := by nlinarith
    rw [selbergY,abs_div, abs_of_nonneg (hh'.trans' zero_le_one)]
    exact (div_le_one (by linarith)).2 ((abs_moebius_real t).trans hh')
  have hV : |selbergV z (selbergY z) d| ≤ z := by
    unfold selbergV
    let S := (Icc 1 z).filter (fun t => d∣t)
    calc
      _ ≤ ∑ t ∈ S, |(μ (t/d):ℝ)*selbergY z t| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ _t ∈ S, (1:ℝ) := by
        apply Finset.sum_le_sum
        intro t ht
        rw [abs_mul]
        simpa only [one_mul] using
          mul_le_mul (abs_moebius_real (t/d)) (hY _ (Finset.mem_filter.mp ht).1)
            (abs_nonneg _) (zero_le_one (α := ℝ))
      _ ≤ z := by
        simp only [Finset.sum_const,nsmul_eq_mul,mul_one]
        exact_mod_cast ((Finset.card_filter_le _ _).trans_eq (by rw [Nat.card_Icc]; omega) : S.card ≤ z)
  unfold selbergW
  rw [abs_mul,abs_of_nonneg (by positivity : 0 ≤ (d:ℝ)),pow_two]
  gcongr
  exact_mod_cast (Finset.mem_Icc.mp hd).2

theorem selbergW_energy {z : ℕ} (hz : 1 ≤ z) :
    (∑ a ∈ Icc 1 z, ∑ b ∈ Icc 1 z, selbergW z a*selbergW z b/(a.lcm b:ℝ)) =
      1 / selbergG z := by
  let V := selbergV z (selbergY z)
  have hG : selbergG z ≠ 0 := (lt_of_lt_of_le zero_lt_one (selbergG_one_le hz)).ne'
  calc
    _ = ∑ a ∈ Icc 1 z, ∑ b ∈ Icc 1 z, (a.gcd b:ℝ)*V a*V b := by
      apply Finset.sum_congr rfl
      intro a ha
      apply Finset.sum_congr rfl
      intro b hb
      have hl : (a.lcm b:ℝ) ≠ 0 := by
        exact_mod_cast (Nat.lcm_pos (Finset.mem_Icc.mp ha).1 (Finset.mem_Icc.mp hb).1).ne'
      have hg : (a.lcm b:ℝ)*(a.gcd b:ℝ)=(a:ℝ)*(b:ℝ) := by exact_mod_cast Nat.lcm_mul_gcd a b
      change (a:ℝ)*V a*((b:ℝ)*V b)/(a.lcm b:ℝ) = (a.gcd b:ℝ)*V a*V b
      field_simp
      calc
        _ = ((a:ℝ)*(b:ℝ))*V a*V b := by ring
        _ = _ := by rw [← hg]; ring
    _ = ∑ t ∈ Icc 1 z, (t.totient:ℝ)*(selbergY z t)^2 := by
      rw [selberg_energy_diag]
      apply Finset.sum_congr rfl
      intro t ht
      rw [selbergV_inverse ht]
    _ = (∑ t ∈ Icc 1 z, (μ t:ℝ)^2/(t.totient:ℝ)) / selbergG z^2 := by
      rw [Finset.sum_div]
      apply Finset.sum_congr rfl
      intro t ht
      have hp : (t.totient:ℝ) ≠ 0 := by
        exact_mod_cast (Nat.totient_pos.mpr (Finset.mem_Icc.mp ht).1).ne'
      unfold selbergY
      field_simp
    _ = _ := by
      change selbergG z / selbergG z^2 = 1 / selbergG z
      field_simp

#print axioms selbergW_energy
#print axioms selbergW_abs_le
end Erdos393
