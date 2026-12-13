import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.NumberTheory.Chebyshev
import Mathlib.Tactic

open scoped BigOperators
open Finset

namespace SquarefreeThreshold.Analytic

theorem densityLower {ι : Type*} (P : Finset ι) (w : ι → ℝ)
    (hw : ∀ i ∈ P, 0 ≤ w i) (hw' : ∀ i ∈ P, w i ≤ 1/2) :
    Real.exp (-2 * ∑ i ∈ P, w i) ≤ ∏ i ∈ P, (1 - w i) := by
  rw [Finset.mul_sum, Real.exp_sum]
  apply Finset.prod_le_prod
  · intro i hi
    exact (Real.exp_pos _).le
  · intro i hi
    rw [show -2 * w i = -(2 * w i) by ring, Real.exp_neg]
    apply (inv_le_iff_one_le_mul₀ (Real.exp_pos _)).mpr
    have h2 : 1 + 2 * w i ≤ Real.exp (2 * w i) := by
      linarith [Real.add_one_le_exp (2 * w i)]
    calc
      1 ≤ (1 - w i) * (1 + 2 * w i) := by
        nlinarith [mul_nonneg (hw i hi) (sub_nonneg.mpr (hw' i hi))]
      _ ≤ (1 - w i) * Real.exp (2 * w i) :=
        mul_le_mul_of_nonneg_left h2 (by linarith [hw' i hi])

theorem truncationExponent {s L : ℝ} (hs : 0 ≤ s) (hL : s ≤ L)
    (r : ℕ) (hr : 100 * L ≤ (r : ℝ)) :
    s ^ r / (r.factorial : ℝ) ≤ Real.exp (-100 * L) := by
  have h9 : Real.exp 2 ≤ 9 := by
    rw [show (2:ℝ) = 1 + 1 by norm_num, Real.exp_add]
    nlinarith [Real.exp_one_lt_three, Real.exp_pos 1,
      mul_nonneg (sub_nonneg.mpr Real.exp_one_lt_three.le) (Real.exp_pos 1).le]
  have hbase := Real.pow_div_factorial_le_exp (Real.exp 2 * s)
    (mul_nonneg (Real.exp_pos 2).le hs) r
  rw [mul_pow, ← Real.exp_nat_mul] at hbase
  have hscaled := mul_le_mul_of_nonneg_left hbase (Real.exp_pos (-(r : ℝ) * 2)).le
  rw [mul_div_assoc, ← mul_assoc, ← Real.exp_add, ← Real.exp_add] at hscaled
  simp only [neg_mul, neg_add_cancel, Real.exp_zero, one_mul] at hscaled
  refine hscaled.trans (Real.exp_le_exp.mpr ?_)
  have hbound : Real.exp 2 * s ≤ 9 * L :=
    (mul_le_mul_of_nonneg_right h9 hs).trans (mul_le_mul_of_nonneg_left hL (by norm_num))
  linarith [hs.trans hL]

theorem truncationRelative {ι : Type*} (P : Finset ι) (w : ι → ℝ)
    (hw : ∀ i ∈ P, 0 ≤ w i) (hw' : ∀ i ∈ P, w i ≤ 1/2)
    (L : ℝ) (hL : (∑ i ∈ P, w i) ≤ L) (r : ℕ) (hr : 100 * L ≤ (r : ℝ)) :
    (∑ i ∈ P, w i) ^ r / (r.factorial : ℝ) ≤
      Real.exp (-98 * L) * ∏ i ∈ P, (1 - w i) := by
  have hd := (Real.exp_le_exp.mpr
    (show -2 * L ≤ -2 * ∑ i ∈ P, w i by linarith)).trans (densityLower P w hw hw')
  refine (truncationExponent (Finset.sum_nonneg hw) hL r hr).trans ?_
  calc
    Real.exp (-100 * L) = Real.exp (-98 * L) * Real.exp (-2 * L) := by
      rw [← Real.exp_add]; congr 1; ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hd (Real.exp_pos _).le

#print axioms densityLower
#print axioms truncationExponent
#print axioms truncationRelative

theorem primeSquareSingleBlock (P : Finset ℕ) (x : ℝ) (hx : 1 < x)
    (hp : ∀ p ∈ P, Nat.Prime p)
    (hl : ∀ p ∈ P, x < (p : ℝ)) (hu : ∀ p ∈ P, (p : ℝ) ≤ 2 * x) :
    (∑ p ∈ P, 1 / (p : ℝ)^2) ≤ 2 * Real.log 4 / (x * Real.log x) := by
  have hx' : 0 < x := by linarith
  have hlog : 0 < Real.log x := Real.log_pos hx
  have hsub : P ⊆ (Ioc 0 ⌊2*x⌋₊).filter Nat.Prime := by
    intro p hp'
    exact mem_filter.mpr ⟨mem_Ioc.mpr ⟨(hp p hp').pos,
      (Nat.le_floor_iff (by positivity)).mpr (hu p hp')⟩, hp p hp'⟩
  have hsum : (∑ p ∈ P, Real.log (p : ℝ)) ≤ Real.log 4 * (2*x) :=
    (Finset.sum_le_sum_of_subset_of_nonneg hsub (fun p h _ =>
      Real.log_nonneg (by exact_mod_cast (mem_filter.mp h).2.one_le))).trans
      (Chebyshev.theta_le_log4_mul_x (by positivity))
  calc
    (∑ p ∈ P, 1 / (p : ℝ)^2) ≤ ∑ p ∈ P, Real.log (p : ℝ) / (x^2 * Real.log x) := by
      apply sum_le_sum
      intro p h
      calc
        1 / (p : ℝ)^2 ≤ 1 / x^2 := by
          apply one_div_le_one_div_of_le (by positivity)
          gcongr
          exact (hl p h).le
        _ = Real.log x / (x^2 * Real.log x) := by
          field_simp
        _ ≤ _ := div_le_div_of_nonneg_right (Real.log_le_log hx' (hl p h).le)
          (by positivity)
    _ = (∑ p ∈ P, Real.log (p : ℝ)) / (x^2 * Real.log x) := by
      rw [Finset.sum_div]
    _ ≤ (Real.log 4 * (2*x)) / (x^2 * Real.log x) :=
      div_le_div_of_nonneg_right hsum (by positivity)
    _ = _ := by field_simp

theorem primeSquareTailDyadic (n : ℕ) (P : Finset ℕ) (x : ℝ) (hx : 1 < x)
    (hp : ∀ p ∈ P, Nat.Prime p)
    (hl : ∀ p ∈ P, x < (p : ℝ)) (hu : ∀ p ∈ P, (p : ℝ) ≤ 2^n * x) :
    (∑ p ∈ P, 1 / (p : ℝ)^2) ≤ 4 * Real.log 4 / (x * Real.log x) := by
  have hx' : 0 < x := by linarith
  have hlog : 0 < Real.log x := Real.log_pos hx
  have hlog4 : 0 < Real.log 4 := Real.log_pos (by norm_num)
  induction n generalizing P x with
  | zero =>
    have hP : P = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun p h =>
      (not_lt_of_ge (by simpa using hu p h)) (hl p h)
    simp [hP]
    positivity
  | succ n ih =>
    classical
    have hh : 1 < 2 * x := by linarith
    let P₁ := P.filter (fun p : ℕ => (p : ℝ) ≤ 2*x)
    let P₂ := P.filter (fun p : ℕ => ¬ (p : ℝ) ≤ 2*x)
    have h₁ := primeSquareSingleBlock P₁ x hx
      (fun p h => hp p (mem_filter.mp h).1)
      (fun p h => hl p (mem_filter.mp h).1)
      (fun p h => (mem_filter.mp h).2)
    have h₂ := ih P₂ (2*x) hh (fun p h => hp p (mem_filter.mp h).1)
      (fun p h => lt_of_not_ge (mem_filter.mp h).2) (fun p h => by
        rw [← mul_assoc]
        simpa [pow_succ] using hu p (mem_filter.mp h).1) (by positivity) (Real.log_pos hh)
    have h₂' : 4 * Real.log 4 / ((2*x) * Real.log (2*x)) ≤
        2 * Real.log 4 / (x * Real.log x) := by
      calc
        _ ≤ 4 * Real.log 4 / ((2*x) * Real.log x) := by
          apply div_le_div_of_nonneg_left (by positivity) (by positivity)
          exact mul_le_mul_of_nonneg_left (Real.log_le_log hx' (show x ≤ 2*x by linarith)) (by positivity)
        _ = _ := by ring
    calc
      _ = (∑ p ∈ P₁, 1 / (p : ℝ)^2) + ∑ p ∈ P₂, 1 / (p : ℝ)^2 := by
        exact (Finset.sum_filter_add_sum_filter_not P (fun p : ℕ => (p : ℝ) ≤ 2*x)
          (fun p => 1 / (p : ℝ)^2)).symm
      _ ≤ 2 * Real.log 4 / (x * Real.log x) + 2 * Real.log 4 / (x * Real.log x) :=
        add_le_add h₁ (h₂.trans h₂')
      _ = _ := by ring

theorem primeSquareTail (P : Finset ℕ) (x : ℝ) (hx : 1 < x)
    (hp : ∀ p ∈ P, Nat.Prime p)
    (hl : ∀ p ∈ P, x < (p : ℝ)) :
    (∑ p ∈ P, 1 / (p : ℝ)^2) ≤ 4 * Real.log 4 / (x * Real.log x) := by
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (y := (2 : ℝ))
    (∑ p ∈ P, (p : ℝ)) (by norm_num)
  apply primeSquareTailDyadic n P x hx hp hl
  intro p h
  have hpbound := Finset.single_le_sum (f := fun p : ℕ => (p : ℝ))
    (fun i (_ : i ∈ P) => by positivity) h
  exact (hpbound.trans hn.le).trans (le_mul_of_one_le_right (by positivity) hx.le)

#print axioms primeSquareSingleBlock
#print axioms primeSquareTailDyadic
#print axioms primeSquareTail


theorem mediumWeightBudget (P : Finset ℕ) (s : ℝ) (hs : 1 < s)
    (hp : ∀ p ∈ P, Nat.Prime p) (hl : ∀ p ∈ P, Real.sqrt (2*s) < (p : ℝ))
    (w : ℕ → ℝ) (hw : ∀ p ∈ P, w p ≤ s / (p : ℝ)^2) :
    (∑ p ∈ P, w p) ≤ 8 * Real.log 4 * Real.sqrt s / Real.log s := by
  have hs' : 0 < s := by linarith
  have hsqrt : 1 < Real.sqrt s := by
    rw [← Real.sqrt_one]
    exact Real.sqrt_lt_sqrt zero_le_one hs
  have hsqrt' : 0 < Real.sqrt s := by positivity
  have hx : ∀ p ∈ P, Real.sqrt s < (p : ℝ) := by
    intro p hp'
    exact (Real.sqrt_le_sqrt (by linarith)).trans_lt (hl p hp')
  have htail := primeSquareTail P (Real.sqrt s) hsqrt hp hx
  calc
    (∑ p ∈ P, w p) ≤ ∑ p ∈ P, s * (1 / (p : ℝ)^2) := by
      apply sum_le_sum
      intro p h
      simpa [div_eq_mul_inv] using hw p h
    _ = s * ∑ p ∈ P, 1 / (p : ℝ)^2 := by rw [Finset.mul_sum]
    _ ≤ s * (4 * Real.log 4 / (Real.sqrt s * Real.log (Real.sqrt s))) :=
      mul_le_mul_of_nonneg_left htail hs'.le
    _ = (Real.sqrt s)^2 * (4 * Real.log 4 / (Real.sqrt s * Real.log (Real.sqrt s))) := by
      rw [Real.sq_sqrt hs'.le]
    _ = _ := by
      rw [Real.log_sqrt hs'.le]
      field_simp; ring

set_option maxHeartbeats 800000 in
theorem smallPrimeProductBudget (s : ℝ) :
    ((primorial ⌊Real.sqrt (2*s)⌋₊ : ℕ) : ℝ)^2 ≤
      Real.exp (2 * Real.log 4 * Real.sqrt (2*s)) := by
  have hp : 0 < ((primorial ⌊Real.sqrt (2*s)⌋₊ : ℕ) : ℝ) := by
    exact Nat.cast_pos.mpr (primorial_pos _)
  rw [← Real.exp_log (pow_pos hp 2), Real.log_pow]
  apply Real.exp_le_exp.mpr
  rw [← Chebyshev.theta_eq_log_primorial]
  simp only [Nat.cast_ofNat]
  simpa [mul_assoc] using mul_le_mul_of_nonneg_left (Chebyshev.theta_le_log4_mul_x (Real.sqrt_nonneg (2*s))) (show (0:ℝ) ≤ 2 by norm_num)

#print axioms mediumWeightBudget
#print axioms smallPrimeProductBudget


theorem crtExpBudget (s A : ℝ) (hs : 2 ≤ s) (r : ℕ)
    (hr : (r : ℝ) ≤ 100 * (1 + A * Real.sqrt s / Real.log s) + 2) :
    (r + 1 : ℝ) * s ^ (2*r) ≤ Real.exp ((824 + 400*A) * Real.sqrt s) := by
  have hs' : 0 < s := by linarith
  have hl : 0 < Real.log s := Real.log_pos (by linarith)
  have hsq : 1 ≤ Real.sqrt s := by
    rw [← Real.sqrt_one]
    exact Real.sqrt_le_sqrt (by linarith)
  have hlogS : Real.log s ≤ 2 * Real.sqrt s := by
    have hsqrt : 0 < Real.sqrt s := by positivity
    have hh := Real.log_le_sub_one_of_pos hsqrt
    rw [Real.log_sqrt hs'.le] at hh
    linarith
  have hlogHalf : 1/2 ≤ Real.log s := by
    have hh := Real.log_le_sub_one_of_pos (show 0 < (2:ℝ)⁻¹ by norm_num)
    rw [Real.log_inv] at hh
    exact (show 1/2 ≤ Real.log 2 by linarith).trans (Real.log_le_log (by norm_num) hs)
  have h1 : (r : ℝ) * Real.log s ≤ (204 + 100*A) * Real.sqrt s := by
    have ht := mul_le_mul_of_nonneg_right hr hl.le
    rw [show (100 * (1 + A * Real.sqrt s / Real.log s) + 2) * Real.log s
       = 102 * Real.log s + 100*A*Real.sqrt s by field_simp; ring] at ht
    linarith
  have h2 : (r : ℝ) ≤ (408 + 200*A) * Real.sqrt s := by
    linarith [mul_le_mul_of_nonneg_left hlogHalf (show 0 ≤ (r:ℝ) by positivity)]
  have hpos : 0 < (r + 1 : ℝ) * s ^ (2*r) := by positivity
  rw [← Real.exp_log hpos, Real.log_mul (by positivity) (by positivity), Real.log_pow]
  apply Real.exp_le_exp.mpr
  push_cast
  linarith [Real.log_le_sub_one_of_pos (show 0 < (r + 1:ℝ) by positivity)]

#print axioms crtExpBudget


theorem logPowerBudget (s : ℝ) (hs : 0 ≤ s) :
    s + 1 ≤ Real.exp (2 * Real.sqrt s) := by
  have h0 := Real.sqrt_nonneg s
  have hh : 1 + Real.sqrt s ≤ Real.exp (Real.sqrt s) := by
    linarith [Real.add_one_le_exp (Real.sqrt s)]
  rw [two_mul, Real.exp_add, ← sq]
  have h2 : (1 + Real.sqrt s)^2 ≤ Real.exp (Real.sqrt s)^2 := by
    gcongr
  nlinarith [Real.sq_sqrt hs]

theorem expFourAtLeastSixteen : 16 ≤ Real.exp 4 := by
  have h' : 2 ≤ Real.exp 1 := by linarith [Real.add_one_le_exp (1:ℝ)]
  rw [show (4:ℝ) = (4:ℕ) * 1 by norm_num, Real.exp_nat_mul]
  nlinarith [pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 2) h' 4]

theorem absorbRootFloor {H s C K : ℝ} (hs : 1 ≤ Real.sqrt s)
    (hK : 2*C + 8 ≤ K) (hH : Real.exp (K * Real.sqrt s) ≤ H) :
    Real.exp (C * Real.sqrt s) * Real.sqrt (2*H) ≤ H / 8 := by
  have hroot := Real.sqrt_nonneg s
  have Hpos := (Real.exp_pos _).trans_le hH
  have hce : Real.exp (C * Real.sqrt s + 4) ≤ Real.sqrt H := by
    apply Real.le_sqrt_of_sq_le
    rw [pow_two, ← Real.exp_add]
    refine (Real.exp_le_exp.mpr ?_).trans hH
    have he := mul_le_mul_of_nonneg_right hK hroot
    linarith
  rw [Real.exp_add] at hce
  have h16 := (mul_le_mul_of_nonneg_left expFourAtLeastSixteen
    (Real.exp_pos (C * Real.sqrt s)).le).trans hce
  have hsq : Real.sqrt (2*H) ≤ 2 * Real.sqrt H := by
    rw [Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 2)]
    exact mul_le_mul_of_nonneg_right (Real.sqrt_le_iff.mpr (by norm_num)) (Real.sqrt_nonneg H)
  have h1 := mul_le_mul_of_nonneg_left hsq (Real.exp_pos (C * Real.sqrt s)).le
  have h2 := mul_le_mul_of_nonneg_right h16 (Real.sqrt_nonneg H)
  nlinarith [Real.sq_sqrt Hpos.le]

theorem absorbExpBudget {H s C K : ℝ} (hs : 1 ≤ Real.sqrt s)
    (hK : C + 4 ≤ K) (hH : Real.exp (K * Real.sqrt s) ≤ H) :
    Real.exp (C * Real.sqrt s) ≤ H / 8 := by
  have hE : 8 ≤ Real.exp 4 := (by norm_num : (8:ℝ) ≤ 16).trans expFourAtLeastSixteen
  have hs' := Real.sqrt_nonneg s
  have hce := (Real.exp_le_exp.mpr
    (show C * Real.sqrt s + 4 ≤ K * Real.sqrt s by
      linarith [mul_le_mul_of_nonneg_right hK hs'])).trans hH
  rw [Real.exp_add] at hce
  have h8 := (mul_le_mul_of_nonneg_left hE (Real.exp_pos (C * Real.sqrt s)).le).trans hce
  linarith

#print axioms logPowerBudget
#print axioms absorbRootFloor
#print axioms absorbExpBudget


theorem existsEvenTruncation (L : ℝ) (hL : 0 < L) :
    ∃ r : ℕ, Even r ∧ 0 < r ∧ 100*L ≤ (r:ℝ) ∧ (r:ℝ) ≤ 100*L + 2 := by
  refine ⟨2*⌈50*L⌉₊, even_two_mul _, ?_, ?_, ?_⟩
  · have h' : 50*L ≤ (⌈50*L⌉₊ : ℝ) := Nat.le_ceil _
    apply Nat.mul_pos (by decide)
    by_contra! hz
    simp [Nat.eq_zero_of_le_zero hz] at h'
    linarith
  · push_cast
    linarith [Nat.le_ceil (50*L)]
  · push_cast
    linarith [Nat.ceil_lt_add_one (show 0 ≤ 50*L by positivity)]

theorem mediumSquareLoss (P : Finset ℕ) (s : ℝ) (hs : 1 < s)
    (hlog : 64 * Real.log 4 ≤ Real.log s)
    (hp : ∀ p ∈ P, Nat.Prime p) (hl : ∀ p ∈ P, s < (p : ℝ)) :
    s * (∑ p ∈ P, 1 / (p : ℝ)^2) ≤ 1/16 := by
  have hs' : 0 < s := by linarith
  have hl' : 0 < Real.log s := Real.log_pos hs
  calc
    _ ≤ s * (4 * Real.log 4 / (s * Real.log s)) :=
      mul_le_mul_of_nonneg_left (primeSquareTail P s hs hp hl) hs'.le
    _ = 4 * Real.log 4 / Real.log s := by field_simp
    _ ≤ _ := (div_le_iff₀ hl').mpr (by linarith)

#print axioms existsEvenTruncation
#print axioms mediumSquareLoss


theorem largeSquareMass (P : Finset ℕ) (s A : ℝ) (hs : 1 ≤ s) (hA : 0 ≤ A)
    (hp : ∀ p ∈ P, Nat.Prime p)
    (hl : ∀ p ∈ P, Real.exp ((2*A+10)*Real.sqrt s) < (p : ℝ)) :
    s * (∑ p ∈ P, 1 / (p : ℝ)^2) ≤ Real.exp (-2*A*Real.sqrt s) / 16 := by
  let u := Real.sqrt s
  let Y := Real.exp ((2*A+10)*u)
  have hu : 1 ≤ u := by
    dsimp [u]
    simpa using Real.sqrt_le_sqrt hs
  have hlogY : 10 ≤ Real.log Y := by
    simp only [Y, Real.log_exp]
    nlinarith [mul_nonneg hA (show 0 ≤ u by linarith)]
  have hY : 1 < Y := (Real.log_pos_iff (Real.exp_pos _).le).mp (by linarith)
  have hclog : 4 * Real.log 4 ≤ Real.log Y := by
    have hh : Real.log 4 ≤ 2 := by
      have h' : 2 ≤ Real.exp 1 := by linarith [Real.add_one_le_exp (1:ℝ)]
      apply Real.log_le_iff_le_exp (by norm_num : (0:ℝ) < 4) |>.mpr
      rw [show (2:ℝ) = 1+1 by norm_num, Real.exp_add]
      nlinarith
    linarith
  have hYlog : 0 < Real.log Y := by linarith
  calc
    _ ≤ s * (4 * Real.log 4 / (Y * Real.log Y)) :=
      mul_le_mul_of_nonneg_left (primeSquareTail P Y hY hp hl) (by linarith)
    _ ≤ s * (1/Y) := by
      apply mul_le_mul_of_nonneg_left _ (by linarith)
      apply (div_le_iff₀ (mul_pos (by linarith) hYlog)).mpr
      rw [show 1/Y * (Y * Real.log Y) = Real.log Y by field_simp]
      exact hclog
    _ ≤ Real.exp (2*u) * (1/Y) :=
      mul_le_mul_of_nonneg_right (by linarith [logPowerBudget s (by linarith)]) (by positivity)
    _ = Real.exp (-2*A*u) * Real.exp (-8*u) := by
      simp only [Y, one_div, ← Real.exp_neg, ← Real.exp_add]
      congr 1
      ring
    _ ≤ Real.exp (-2*A*u) / 16 := by
      rw [div_eq_mul_inv]
      apply mul_le_mul_of_nonneg_left _ (Real.exp_pos _).le
      rw [show -8*u = -(8*u) by ring, Real.exp_neg]
      exact inv_anti₀ (by norm_num) (expFourAtLeastSixteen.trans
        (Real.exp_le_exp.mpr (by linarith)))

theorem closeFloorBudgets {s H X D A B E K : ℝ} (hs : 1 ≤ s) (hA : 0 ≤ A)
    (hX : 0 < X) (hD : Real.exp (-2*A*Real.sqrt s) ≤ D)
    (hXscale : H ≤ X * Real.exp (B*Real.sqrt s))
    (hKmiddle : (4*A+B+E+12) + 4 ≤ K)
    (hKlarge : 2*(2*A+B+2) + 8 ≤ K)
    (hH : Real.exp (K*Real.sqrt s) ≤ H) :
    let Y := Real.exp ((2*A+10)*Real.sqrt s)
    s * Y * Real.exp (E*Real.sqrt s) ≤ X*D/8 ∧
      s * Real.sqrt (2*H) ≤ X*D/8 ∧
      Real.exp (E*Real.sqrt s) ≤ X*D/8 := by
  dsimp only
  let u := Real.sqrt s
  let Y := Real.exp ((2*A+10)*u)
  let M := Real.exp ((B+2*A)*u)
  have hu : 1 ≤ u := by
    dsimp [u]
    simpa using Real.sqrt_le_sqrt hs
  have hM : 0 < M := Real.exp_pos _
  have hDpos := (Real.exp_pos _).trans_le hD
  have hscale : H ≤ (X*D)*M := by
    calc
      H ≤ X * Real.exp (B*u) := hXscale
      _ = X * (Real.exp (-2*A*u) * M) := by
        simp only [M, ← Real.exp_add]
        congr 2 <;> ring
      _ ≤ (X * D) * M := by
        simpa only [mul_assoc] using
          mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hD hM.le) hX.le
  have absorb (Z : ℝ) (hZ : Z*M ≤ H/8) : Z ≤ X*D/8 := by
    apply le_of_mul_le_mul_right _ hM
    calc
      Z*M ≤ H/8 := hZ
      _ ≤ (X*D)*M/8 := div_le_div_of_nonneg_right hscale (by norm_num)
      _ = _ := by ring
  have hsExp : s ≤ Real.exp (2*u) := by linarith [logPowerBudget s (by linarith)]
  have he : 0 < Real.exp (E*u) := Real.exp_pos _
  have hy : 0 < Y := Real.exp_pos _
  have hm : s*Y*Real.exp (E*u) ≤ X*D/8 := by
    apply absorb
    calc
      _ ≤ Real.exp (2*u)*Y*Real.exp (E*u)*M := by gcongr
      _ = Real.exp ((4*A+B+E+12)*u) := by
        simp only [Y, M, ← Real.exp_add]
        congr 1
        ring
      _ ≤ _ := absorbExpBudget hu hKmiddle hH
  refine ⟨hm, ?_, ?_⟩
  · apply absorb
    calc
      _ ≤ Real.exp (2*u) * Real.sqrt (2*H) * M := by gcongr
      _ = Real.exp ((2*A+B+2)*u) * Real.sqrt (2*H) := by
        rw [mul_right_comm, show Real.exp (2*u) * M = Real.exp ((2*A+B+2)*u) by
          simp only [M, ← Real.exp_add]; congr 1; ring]
      _ ≤ _ := absorbRootFloor hu hKlarge hH
  · refine le_trans ?_ hm
    have hy1 : 1 ≤ Y := Real.one_le_exp_iff.mpr (mul_nonneg (by linarith) (by linarith))
    have hsY : 1 ≤ s*Y := one_le_mul_of_one_le_of_one_le hs hy1
    exact le_mul_of_one_le_left he.le hsY

#print axioms largeSquareMass
#print axioms closeFloorBudgets


theorem relativeSixteenth {ι : Type*} (P : Finset ι) (w : ι → ℝ)
    (hw : ∀ i ∈ P, 0 ≤ w i) (hw' : ∀ i ∈ P, w i ≤ 1/2)
    (L : ℝ) (hL : (∑ i ∈ P, w i) ≤ L) (hL1 : 1 ≤ L)
    (r : ℕ) (hr : 100*L ≤ (r:ℝ)) :
    (∑ i ∈ P, w i)^r / (r.factorial:ℝ) ≤ (∏ i ∈ P, (1 - w i)) / 16 := by
  refine (truncationRelative P w hw hw' L hL r hr).trans ?_
  have hh : Real.exp (-98*L) ≤ (16:ℝ)⁻¹ := by
    rw [show -98*L = -(98*L) by ring, Real.exp_neg]
    exact inv_anti₀ (by norm_num) (expFourAtLeastSixteen.trans (Real.exp_le_exp.mpr (by linarith)))
  rw [div_eq_mul_inv, mul_comm (∏ i ∈ P, (1 - w i))]
  exact mul_le_mul_of_nonneg_right hh
    ((Real.exp_pos _).le.trans (densityLower P w hw hw'))

/-- Explicitly combine normalized numerical bounds for the initial sieve and
the two later prime ranges. Sieve counts may be cast from natural numbers. -/
theorem finalLossBudget {s X D δ E Y M L F : ℝ}
    (hX : 0 < X) (hD : 0 < D) (hδ₀ : 0 ≤ δ)
    (hδ : δ ≤ D/16) (hE : E ≤ X*D/8)
    (hM : s*M ≤ 1/16) (hEM : s*Y*E ≤ X*D/8)
    (hL : s*L ≤ D/16) (hF : s*F ≤ X*D/8) :
    s*X*(D+δ)*M + s*Y*E + (s*X*L + s*F) < X*D - (X*δ + E) := by
  have hA : s*X*(D+δ)*M ≤ X*(D+δ)/16 := by
    have h := mul_le_mul_of_nonneg_right hM (show 0 ≤ X*(D+δ) by positivity)
    calc
      s*X*(D+δ)*M = (s*M)*(X*(D+δ)) := by ring
      _ ≤ _ := by convert h using 1 <;> ring
  have hL' : s*X*L ≤ X*D/16 := by
    have h := mul_le_mul_of_nonneg_right hL hX.le
    convert h using 1 <;> ring
  have hδ' : X*δ ≤ X*D/16 := by
    have h := mul_le_mul_of_nonneg_left hδ hX.le
    convert h using 1 <;> ring
  have hpos : 0 < X*D := mul_pos hX hD
  linarith

#print axioms relativeSixteenth
#print axioms finalLossBudget


theorem explicitUniformLosses (Q M F : Finset ℕ)
    (s H X P : ℝ) (hs : 2 ≤ s) (hlog : 64 * Real.log 4 ≤ Real.log s)
    (hX : 0 < X) (hP₀ : 0 ≤ P)
    (hP : P ≤ ((primorial ⌊Real.sqrt (2*s)⌋₊ : ℕ) : ℝ)^2)
    (hXscale : H ≤ X * P * (s+1)^2) (hH : Real.exp (10000*Real.sqrt s) ≤ H)
    (hq : ∀ p ∈ Q, Nat.Prime p) (hql : ∀ p ∈ Q, Real.sqrt (2*s) < (p:ℝ))
    (hm : ∀ p ∈ M, Nat.Prime p) (hml : ∀ p ∈ M, s < (p:ℝ))
    (hf : ∀ p ∈ F, Nat.Prime p)
    (hfl : ∀ p ∈ F, Real.exp (76*Real.sqrt s) < (p:ℝ))
    (w : ℕ → ℝ) (hw : ∀ p ∈ Q, 0 ≤ w p) (hw' : ∀ p ∈ Q, w p ≤ 1/2)
    (hw'' : ∀ p ∈ Q, w p ≤ s/(p:ℝ)^2) :
    ∃ r : ℕ, Even r ∧ 0 < r ∧
      let D := ∏ p ∈ Q, (1 - w p)
      let δ := (∑ p ∈ Q, w p)^r / (r.factorial:ℝ)
      let E := (r+1:ℝ) * s^(2*r)
      let Y := Real.exp (76*Real.sqrt s)
      s*X*(D+δ)*(∑ p ∈ M, 1/(p:ℝ)^2) + s*Y*E +
        (s*X*(∑ p ∈ F, 1/(p:ℝ)^2) + s*Real.sqrt (2*H)) < X*D - (X*δ+E) := by
  let u := Real.sqrt s
  let L := 1 + 16*u/Real.log s
  let D := ∏ p ∈ Q, (1 - w p)
  have hs' : 1 < s := by linarith
  have hlogpos : 0 < Real.log s := Real.log_pos hs'
  have hu : 1 ≤ u := by
    dsimp [u]
    simpa using Real.sqrt_le_sqrt (show (1:ℝ) ≤ s by linarith)
  have hlog4 : Real.log 4 ≤ 2 := by
    have h' : 2 ≤ Real.exp 1 := by linarith [Real.add_one_le_exp (1:ℝ)]
    apply (Real.log_le_iff_le_exp (by norm_num : (0:ℝ) < 4)).mpr
    rw [show (2:ℝ) = 1+1 by norm_num, Real.exp_add]
    nlinarith
  have hL1 : 1 ≤ L := by
    dsimp [L]
    have : 0 ≤ 16*u / Real.log s := by positivity
    linarith
  have hL : (∑ p ∈ Q, w p) ≤ L := by
    refine (mediumWeightBudget Q s hs' hq hql w hw'').trans ?_
    calc
      _ ≤ 16*u / Real.log s := by
        exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right (by linarith) (by positivity)) hlogpos.le
      _ ≤ _ := by dsimp [L]; linarith
  have hLcrude : L ≤ 33*u := by
    have hh := Real.log_le_sub_one_of_pos (show 0 < (2:ℝ)⁻¹ by norm_num)
    rw [Real.log_inv] at hh
    have hlogHalf := (show 1/2 ≤ Real.log 2 by linarith).trans (Real.log_le_log (by norm_num) hs)
    have h : 16*u/Real.log s ≤ 32*u := (div_le_iff₀ hlogpos).mpr (by
      nlinarith [mul_le_mul_of_nonneg_right hlogHalf (show 0 ≤ 32*u by positivity)])
    dsimp [L]
    linarith
  obtain ⟨r, hr, hrp, hr₁, hr₂⟩ := existsEvenTruncation L (by linarith)
  refine ⟨r, hr, hrp, ?_⟩
  dsimp only
  have hDexp : Real.exp (-2*(33:ℝ)*u) ≤ D := by
    refine (Real.exp_le_exp.mpr ?_).trans (densityLower Q w hw hw')
    linarith
  have hD := (Real.exp_pos _).trans_le hDexp
  have hδ := relativeSixteenth Q w hw hw' L hL hL1 r hr₁
  have hδ₀ : 0 ≤ (∑ p ∈ Q, w p)^r / (r.factorial:ℝ) :=
    div_nonneg (pow_nonneg (Finset.sum_nonneg hw) _) (by positivity)
  have hscale : H ≤ X * Real.exp (12*u) := by
    refine hXscale.trans ?_
    have hPs : P ≤ Real.exp (8*u) := by
      refine (hP.trans (smallPrimeProductBudget s)).trans (Real.exp_le_exp.mpr ?_)
      have hsqrt2 : Real.sqrt (2*s) ≤ 2*u := by
        rw [Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 2)]
        exact mul_le_mul_of_nonneg_right (Real.sqrt_le_iff.mpr (by norm_num)) (Real.sqrt_nonneg s)
      have hlog4₀ := Real.log_nonneg (by norm_num : (1:ℝ) ≤ 4)
      nlinarith [mul_le_mul_of_nonneg_left hsqrt2 hlog4₀,
        mul_le_mul_of_nonneg_right hlog4 (show 0 ≤ u by positivity)]
    have hQ : (s+1)^2 ≤ Real.exp (4*u) := by
      rw [show 4*u = 2*u + 2*u by ring, Real.exp_add, ← sq]
      exact pow_le_pow_left₀ (by linarith) (logPowerBudget s (by linarith)) 2
    calc
      X*P*(s+1)^2 ≤ X*Real.exp (8*u)*Real.exp (4*u) := by gcongr <;> positivity
      _ = _ := by rw [mul_assoc, ← Real.exp_add]; congr 2 <;> ring
  have hE := crtExpBudget s 16 hs r hr₂
  have hE' : (r+1:ℝ) * s^(2*r) ≤ Real.exp (7224*u) := by norm_num [u] at hE ⊢; exact hE
  obtain ⟨hEM, hF, hEE⟩ := closeFloorBudgets (A := 33) (B := 12) (E := 7224)
    (show 1 ≤ s by linarith) (by norm_num) hX hDexp hscale (by norm_num) (by norm_num) hH
  have hEM' : s*Real.exp (76*u)*((r+1:ℝ)*s^(2*r)) ≤ X*D/8 := by
    have h := mul_le_mul_of_nonneg_left hE' (show 0 ≤ s*Real.exp (76*u) by positivity)
    exact h.trans (by norm_num [u] at hEM ⊢; exact hEM)
  have hM := mediumSquareLoss M s hs' hlog hm hml
  have hLF := largeSquareMass F s 33 (show 1 ≤ s by linarith) (by norm_num) hf (by norm_num at hfl ⊢; exact hfl)
  have hLF' : s * (∑ p ∈ F, 1/(p:ℝ)^2) ≤ D/16 :=
    hLF.trans (div_le_div_of_nonneg_right hDexp (by norm_num))
  exact finalLossBudget hX hD hδ₀ hδ (hE'.trans hEE) hM hEM' hLF' hF

#print axioms explicitUniformLosses


theorem clearFixedSmallRange (s s₀ : ℕ) (hs : 0 < s) (hs₀ : 0 < s₀) :
    Real.exp (10000*Real.sqrt (max s s₀ : ℕ)) ≤
      Real.exp ((10000*Real.sqrt (s₀:ℝ))*Real.sqrt (s:ℝ)) := by
  apply Real.exp_le_exp.mpr
  have hs' : 1 ≤ (s:ℝ) := by exact_mod_cast hs
  have hs₀' : 1 ≤ (s₀:ℝ) := by exact_mod_cast hs₀
  have hmul : ((max s s₀ : ℕ):ℝ) ≤ (s₀:ℝ)*(s:ℝ) := by
    push_cast
    exact max_le
      (le_mul_of_one_le_left (by positivity) hs₀')
      (le_mul_of_one_le_right (by positivity) hs')
  have h := Real.sqrt_le_sqrt hmul
  rw [Real.sqrt_mul (by positivity)] at h
  linarith

theorem logFromFixedThreshold (s : ℕ) (hs : 4^64 ≤ s) :
    64 * Real.log 4 ≤ Real.log (s:ℝ) := by
  have h : (4:ℝ)^64 ≤ (s:ℝ) := by exact_mod_cast hs
  have hh := Real.log_le_log (show 0 < (4:ℝ)^64 by positivity) h
  simpa [Real.log_pow] using hh

#print axioms clearFixedSmallRange
#print axioms logFromFixedThreshold

end SquarefreeThreshold.Analytic
