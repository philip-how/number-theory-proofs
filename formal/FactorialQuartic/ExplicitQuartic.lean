import Mathlib.Data.Int.ModEq
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Algebra.Prime.Defs
import Mathlib.Algebra.Ring.Divisibility.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! The arithmetic certificate for the explicit quartic progression in
`proofs/factorial-explicit-quadratic-shared-square-exclusions.md`.
The ABC/Vojta argument and the elliptic-curve descent are not formalized here. -/

namespace FactorialQuartic

def qNum (t : ℤ) : ℤ := t^4 - 110*t^2 + 200*t + 225
def lagFour (n : ℤ) : ℤ := n^2 + 5*n + 5
def f₁ (t : ℤ) : ℤ := (t^2+5*t-65)^2 - 5*(t+10)^2
def f₂ (t : ℤ) : ℤ := (t^2-5*t-15)^2 - 5*t^2
def f₃ (t : ℤ) : ℤ := (t^2-5*t-45)^2 - 5*(3*t-30)^2
def f₄ (t : ℤ) : ℤ := (t^2+5*t+5)^2 - 45*t^2
def tBase : ℤ := 3173656640963655
def tStep : ℤ := 3873143523549300
def term (k : ℤ) : ℤ := tBase + tStep*k

theorem forward_identity (t : ℤ) :
    qNum t ^ 2 + 1500*qNum t + 450000 = f₁ t * f₂ t := by
  unfold qNum f₁ f₂
  ring

theorem backward_identity (t : ℤ) :
    (qNum t-1200)^2 + 1500*(qNum t-1200) + 450000 = f₃ t * f₄ t := by
  unfold qNum f₃ f₄
  ring

private theorem term_mod {m : ℤ} (hm : m ∣ tStep) (k : ℤ) :
    term k ≡ tBase [ZMOD m] := by
  have hh : tStep*k ≡ 0 [ZMOD m] := Int.modEq_zero_iff_dvd.mpr
    (dvd_mul_of_dvd_left hm k)
  simpa [term] using (Int.ModEq.refl (n := m) tBase).add hh

private theorem mod_qNum {m a b : ℤ} (h : a ≡ b [ZMOD m]) :
    qNum a ≡ qNum b [ZMOD m] := by
  unfold qNum
  exact (((h.pow 4).sub ((Int.ModEq.refl 110).mul (h.pow 2))).add
      ((Int.ModEq.refl 200).mul h)).add (Int.ModEq.refl 225)

private theorem mod_f₁ {m a b : ℤ} (h : a ≡ b [ZMOD m]) :
    f₁ a ≡ f₁ b [ZMOD m] := by
  unfold f₁
  exact ((((h.pow 2).add ((Int.ModEq.refl 5).mul h)).sub (Int.ModEq.refl 65)).pow 2).sub
    ((Int.ModEq.refl 5).mul ((h.add (Int.ModEq.refl 10)).pow 2))

private theorem mod_f₂ {m a b : ℤ} (h : a ≡ b [ZMOD m]) :
    f₂ a ≡ f₂ b [ZMOD m] := by
  unfold f₂
  exact ((((h.pow 2).sub ((Int.ModEq.refl 5).mul h)).sub (Int.ModEq.refl 15)).pow 2).sub
    ((Int.ModEq.refl 5).mul (h.pow 2))

private theorem mod_f₃ {m a b : ℤ} (h : a ≡ b [ZMOD m]) :
    f₃ a ≡ f₃ b [ZMOD m] := by
  unfold f₃
  exact ((((h.pow 2).sub ((Int.ModEq.refl 5).mul h)).sub (Int.ModEq.refl 45)).pow 2).sub
    ((Int.ModEq.refl 5).mul ((((Int.ModEq.refl 3).mul h).sub (Int.ModEq.refl 30)).pow 2))

private theorem mod_f₄ {m a b : ℤ} (h : a ≡ b [ZMOD m]) :
    f₄ a ≡ f₄ b [ZMOD m] := by
  unfold f₄
  exact ((((h.pow 2).add ((Int.ModEq.refl 5).mul h)).add (Int.ModEq.refl 5)).pow 2).sub
    ((Int.ModEq.refl 45).mul (h.pow 2))

theorem integral_progression (k : ℤ) : 300 ∣ qNum (term k) :=
  Int.modEq_zero_iff_dvd.mp <| (mod_qNum (term_mod (by norm_num [tStep]) k)).trans
    (by norm_num [Int.ModEq, qNum, tBase])

theorem progression_factors (k : ℤ) :
    311 ∣ f₁ (term k) ∧ 331 ∣ f₂ (term k) ∧
    349 ∣ f₃ (term k) ∧ 359 ∣ f₄ (term k) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact Int.modEq_zero_iff_dvd.mp <| (mod_f₁ (term_mod (by norm_num [tStep]) k)).trans
      (by norm_num [Int.ModEq, f₁, tBase])
  · exact Int.modEq_zero_iff_dvd.mp <| (mod_f₂ (term_mod (by norm_num [tStep]) k)).trans
      (by norm_num [Int.ModEq, f₂, tBase])
  · exact Int.modEq_zero_iff_dvd.mp <| (mod_f₃ (term_mod (by norm_num [tStep]) k)).trans
      (by norm_num [Int.ModEq, f₃, tBase])
  · exact Int.modEq_zero_iff_dvd.mp <| (mod_f₄ (term_mod (by norm_num [tStep]) k)).trans
      (by norm_num [Int.ModEq, f₄, tBase])

theorem progression_lines (k : ℤ) :
    7 ∣ qNum (term k) + 300 ∧ 11 ∣ qNum (term k) + 600 ∧
    13 ∣ 2*qNum (term k) + 300 := by
  refine ⟨?_, ?_, ?_⟩
  · have hh := (mod_qNum (term_mod (m := 7) (by norm_num [tStep]) k)).add
        (Int.ModEq.refl 300)
    exact Int.modEq_zero_iff_dvd.mp <| hh.trans (by norm_num [Int.ModEq, qNum, tBase])
  · have hh := (mod_qNum (term_mod (m := 11) (by norm_num [tStep]) k)).add
        (Int.ModEq.refl 600)
    exact Int.modEq_zero_iff_dvd.mp <| hh.trans (by norm_num [Int.ModEq, qNum, tBase])
  · have hh := ((Int.ModEq.refl 2).mul
        (mod_qNum (term_mod (m := 13) (by norm_num [tStep]) k))).add (Int.ModEq.refl 300)
    exact Int.modEq_zero_iff_dvd.mp <| hh.trans (by norm_num [Int.ModEq, qNum, tBase])

private theorem positive_f₁ (t : ℤ) (ht : 1000 ≤ t) : 0 < f₁ t := by
  let u : ℤ := t-1000
  have hu : 0 ≤ u := sub_nonneg.mpr ht
  have he : t = u+1000 := by dsimp [u]; ring
  rw [he]
  have hc : f₁ (u+1000) = 1009889253725 + 4029779250 * u ^ 1 + 6029890 * u ^ 2 + 4010 * u ^ 3 + 1 * u ^ 4 + 0 * u ^ 5 := by
    unfold f₁
    ring
  rw [hc]
  positivity

private theorem bound_f₁ (t : ℤ) (ht : 1000 ≤ t) : 0 < 311*(qNum t-1200)-300*f₁ t := by
  let u : ℤ := t-1000
  have hu : 0 ≤ u := sub_nonneg.mpr ht
  have he : t = u+1000 := by dsimp [u]; ring
  rw [he]
  have hc : 311*(qNum (u+1000)-1200)-300*f₁ (u+1000) = 7999075779275 + 34997867200 * u ^ 1 + 56998790 * u ^ 2 + 41000 * u ^ 3 + 11 * u ^ 4 + 0 * u ^ 5 := by
    unfold qNum f₁
    ring
  rw [hc]
  positivity

private theorem positive_f₂ (t : ℤ) (ht : 1000 ≤ t) : 0 < f₂ t := by
  let u : ℤ := t-1000
  have hu : 0 ≤ u := sub_nonneg.mpr ht
  have he : t = u+1000 := by dsimp [u]; ring
  rw [he]
  have hc : f₂ (u+1000) = 989990150225 + 3969980150 * u ^ 1 + 5969990 * u ^ 2 + 3990 * u ^ 3 + 1 * u ^ 4 + 0 * u ^ 5 := by
    unfold f₂
    ring
  rw [hc]
  positivity

private theorem bound_f₂ (t : ℤ) (ht : 1000 ≤ t) : 0 < 331*(qNum t-1200)-300*f₂ t := by
  let u : ℤ := t-1000
  have hu : 0 ≤ u := sub_nonneg.mpr ht
  have he : t = u+1000 := by dsimp [u]; ring
  rw [he]
  have hc : 331*(qNum (u+1000)-1200)-300*f₂ (u+1000) = 33966610809775 + 132933201200 * u ^ 1 + 194966590 * u ^ 2 + 127000 * u ^ 3 + 31 * u ^ 4 + 0 * u ^ 5 := by
    unfold qNum f₂
    ring
  rw [hc]
  positivity

private theorem positive_f₃ (t : ℤ) (ht : 1000 ≤ t) : 0 < f₃ t := by
  let u : ℤ := t-1000
  have hu : 0 ≤ u := sub_nonneg.mpr ht
  have he : t = u+1000 := by dsimp [u]; ring
  rw [he]
  have hc : f₃ (u+1000) = 989891347525 + 3969781350 * u ^ 1 + 5969890 * u ^ 2 + 3990 * u ^ 3 + 1 * u ^ 4 + 0 * u ^ 5 := by
    unfold f₃
    ring
  rw [hc]
  positivity

private theorem bound_f₃ (t : ℤ) (ht : 1000 ≤ t) : 0 < 349*(qNum t-1200)-300*f₃ t := by
  let u : ℤ := t-1000
  have hu : 0 ≤ u := sub_nonneg.mpr ht
  have he : t = u+1000 := by dsimp [u]; ring
  rw [he]
  have hc : 349*(qNum (u+1000)-1200)-300*f₃ (u+1000) = 51994275202225 + 204988884800 * u ^ 1 + 302994610 * u ^ 2 + 199000 * u ^ 3 + 49 * u ^ 4 + 0 * u ^ 5 := by
    unfold qNum f₃
    ring
  rw [hc]
  positivity

private theorem positive_f₄ (t : ℤ) (ht : 1000 ≤ t) : 0 < f₄ t := by
  let u : ℤ := t-1000
  have hu : 0 ≤ u := sub_nonneg.mpr ht
  have he : t = u+1000 := by dsimp [u]; ring
  rw [he]
  have hc : f₄ (u+1000) = 1009990050025 + 4029980050 * u ^ 1 + 6029990 * u ^ 2 + 4010 * u ^ 3 + 1 * u ^ 4 + 0 * u ^ 5 := by
    unfold f₄
    ring
  rw [hc]
  positivity

private theorem bound_f₄ (t : ℤ) (ht : 1000 ≤ t) : 0 < 359*(qNum t-1200)-300*f₄ t := by
  let u : ℤ := t-1000
  have hu : 0 ≤ u := sub_nonneg.mpr ht
  have he : t = u+1000 := by dsimp [u]; ring
  rw [he]
  have hc : 359*(qNum (u+1000)-1200)-300*f₄ (u+1000) = 55963566442475 + 226927076800 * u ^ 1 + 344963510 * u ^ 2 + 233000 * u ^ 3 + 59 * u ^ 4 + 0 * u ^ 5 := by
    unfold qNum f₄
    ring
  rw [hc]
  positivity

private theorem numerator_large (t : ℤ) (ht : 1000 ≤ t) : 0 < qNum t-1200-300*359 := by
  let u : ℤ := t-1000
  have hu : 0 ≤ u := sub_nonneg.mpr ht
  have he : t = u+1000 := by dsimp [u]; ring
  rw [he]
  have hc : qNum (u+1000)-1200-300*359 = 999890091325 + 3999780200 * u ^ 1 + 5999890 * u ^ 2 + 4000 * u ^ 3 + 1 * u ^ 4 + 0 * u ^ 5 := by
    unfold qNum
    ring
  rw [hc]
  positivity

private theorem bounded_factor {p n q f : ℤ}
    (hp : Prime p) (hq : 0 < q) (hqn : q < n)
    (hf : 0 < f) (hfn : f < q*n) (hdiv : q ∣ f) (hpf : p ∣ f) : p < n := by
  obtain ⟨k, hk⟩ := hdiv
  have hkpos : 0 < k := by
    by_contra! hh
    have hu : q*k ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq.le hh
    linarith only [hf, hk, hu]
  have hkn : k < n := by
    by_contra! hh
    have hu : q*n ≤ q*k := mul_le_mul_of_nonneg_left hh hq.le
    linarith only [hfn, hk, hu]
  have hpd : p ∣ q*k := by rw [← hk]; exact hpf
  rcases hp.dvd_or_dvd hpd with hpd | hpd
  · exact lt_of_le_of_lt (Int.le_of_dvd hq hpd) hqn
  · exact lt_of_le_of_lt (Int.le_of_dvd hkpos hpd) hkn

/-- Every prime divisor of either lag-four marker on the large CRT progression
is below the smaller physical row. -/
theorem no_large_lag_four_factor (k n p : ℤ) (ht : 1000 ≤ term k)
    (hn : qNum (term k) = 300*n) (hp : Prime p)
    (hw : p ∣ lagFour n ∨ p ∣ lagFour (n-4)) : p < n-4 := by
  have hbig := numerator_large (term k) ht
  rw [hn] at hbig
  rcases progression_factors k with ⟨h₁,h₂,h₃,h₄⟩
  have hfwd := forward_identity (term k)
  have hbwd := backward_identity (term k)
  rw [hn] at hfwd hbwd
  have hfwd' : f₁ (term k)*f₂ (term k) = 90000*lagFour n := by
    rw [← hfwd]; unfold lagFour; ring
  have hbwd' : f₃ (term k)*f₄ (term k) = 90000*lagFour (n-4) := by
    rw [← hbwd]; unfold lagFour; ring
  rcases hw with hw | hw
  · have hw' : p ∣ f₁ (term k)*f₂ (term k) := by rw [hfwd']; exact dvd_mul_of_dvd_right hw _
    rcases hp.dvd_or_dvd hw' with hw' | hw'
    · have hh := bound_f₁ (term k) ht
      rw [hn] at hh
      exact bounded_factor hp (q := 311) (by norm_num) (by linarith) (positive_f₁ _ ht)
        (by linarith) h₁ hw'
    · have hh := bound_f₂ (term k) ht
      rw [hn] at hh
      exact bounded_factor hp (q := 331) (by norm_num) (by linarith) (positive_f₂ _ ht)
        (by linarith) h₂ hw'
  · have hw' : p ∣ f₃ (term k)*f₄ (term k) := by rw [hbwd']; exact dvd_mul_of_dvd_right hw _
    rcases hp.dvd_or_dvd hw' with hw' | hw'
    · have hh := bound_f₃ (term k) ht
      rw [hn] at hh
      exact bounded_factor hp (q := 349) (by norm_num) (by linarith) (positive_f₃ _ ht)
        (by linarith) h₃ hw'
    · have hh := bound_f₄ (term k) ht
      rw [hn] at hh
      exact bounded_factor hp (q := 359) (by norm_num) (by linarith) (positive_f₄ _ ht)
        (by linarith) h₄ hw'



/-- Opposite signs at lag four, stated with divisibility in the integers. -/
def OppositeFour (m : ℕ) (p : ℤ) : Prop :=
  (p^2 ∣ (m.factorial : ℤ)+1) ∧ (p^2 ∣ ((m+4).factorial : ℤ)-1) ∨
  (p^2 ∣ (m.factorial : ℤ)-1) ∧ (p^2 ∣ ((m+4).factorial : ℤ)+1)

def risingFour (z : ℤ) : ℤ := (z+1)*(z+2)*(z+3)*(z+4)

theorem risingFour_identity (z : ℤ) : risingFour z+1 = lagFour z ^ 2 := by
  unfold risingFour lagFour
  ring

theorem factorial_risingFour (m : ℕ) :
    ((m+4).factorial : ℤ) = (m.factorial : ℤ)*risingFour m := by
  unfold risingFour
  simp only [show m + 4 = (m + 3) + 1 by omega, Nat.factorial_succ, Nat.cast_mul,
    Nat.cast_add, Nat.cast_ofNat]
  simp only [Nat.cast_one]
  ring

theorem oppositeFour_marker (m : ℕ) (p : ℤ) (h : OppositeFour m p) :
    p^2 ∣ lagFour m ^ 2 := by
  rw [← risingFour_identity]
  rcases h with ⟨h₁,h₂⟩ | ⟨h₁,h₂⟩
  · have hh := dvd_sub (dvd_mul_of_dvd_left h₁ (risingFour m)) h₂
    rw [factorial_risingFour] at hh
    convert hh using 1
    ring
  · have hh := dvd_sub h₂ (dvd_mul_of_dvd_left h₁ (risingFour m))
    rw [factorial_risingFour] at hh
    convert hh using 1
    ring

/-- For the verified CRT progression, no sufficiently large prime can be a
common opposite-sign square divisor at either lag-four start. -/
theorem no_opposite_four_at_either_start
    (k n p : ℤ) (m : ℕ) (ht : 1000 ≤ term k)
    (hn : qNum (term k) = 300*n) (hp : Prime p)
    (hpbig : n-4 ≤ p) (hm : (m : ℤ) = n ∨ (m : ℤ) = n-4) :
    ¬ OppositeFour m p := by
  intro hh
  have hsq : p ∣ lagFour m ^ 2 :=
    (dvd_pow_self p (by decide : 2 ≠ 0)).trans (oppositeFour_marker m p hh)
  rw [pow_two] at hsq
  have hd : p ∣ lagFour m := (hp.dvd_or_dvd hsq).elim id id
  have hw : p ∣ lagFour n ∨ p ∣ lagFour (n-4) := by
    rcases hm with h | h
    · left; simpa [h] using hd
    · right; simpa [h] using hd
  exact (not_lt_of_ge hpbig) (no_large_lag_four_factor k n p ht hn hp hw)


/-- The sharper CRT subprogression used for the split interior prime bands. -/
theorem refined_row_congruence (k n : ℤ) (hn : qNum (term (5+9*k)) = 300*n) :
    n ≡ 397 [ZMOD 450] := by
  let W : ℤ := 1911761235503538530786281071828536825648332019554312357104522 + 11826544972519010406962544461469758617514429009550642039767792 * k^1 + 27435532362029329241182261897886137882682457465674471679467760 * k^2 + 28286966602559646929407360854590878002967089638638189941636000 * k^3 + 10936809094167598426815744837347998131874867101228126508860000 * k^4
  have he : qNum (term (5+9*k)) = 300*(397+450*W) := by
    dsimp [qNum, term, tBase, tStep, W]
    ring
  have hn' : n = 397+450*W := by linarith only [hn, he]
  have hw : 450*W ≡ 0 [ZMOD 450] :=
    Int.modEq_zero_iff_dvd.mpr (dvd_mul_right 450 W)
  rw [hn']
  simpa using (Int.ModEq.refl (n := 450) (397:ℤ)).add hw

#print axioms refined_row_congruence
#print axioms integral_progression
#print axioms progression_lines
#print axioms no_large_lag_four_factor
#print axioms no_opposite_four_at_either_start

end FactorialQuartic
