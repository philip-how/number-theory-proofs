import SquarefreeThreshold
import AnalyticWork
import Mathlib.Data.Nat.GCD.BigOperators

open scoped BigOperators
open Finset

namespace SquarefreeThreshold.PrimeSetup

noncomputable def yCut (s : ℕ) : ℝ := Real.exp (76 * Real.sqrt s)

noncomputable def small (s : ℕ) : Finset ℕ :=
  (range (⌊Real.sqrt (2*(s:ℝ))⌋₊ + 1)).filter Nat.Prime

noncomputable def core (s : ℕ) : Finset ℕ := by
  classical
  exact (range (s+1)).filter (fun p => p.Prime ∧ Real.sqrt (2*(s:ℝ)) < (p:ℝ))

noncomputable def medium (s : ℕ) : Finset ℕ :=
  (range (⌊yCut s⌋₊ + 1)).filter (fun p => p.Prime ∧ s < p)

noncomputable def far (s H : ℕ) : Finset ℕ := by
  classical
  exact (range (⌊Real.sqrt (2*(H:ℝ))⌋₊ + 1)).filter
    (fun p => p.Prime ∧ yCut s < (p:ℝ))

noncomputable def smallModulus (s : ℕ) : ℕ := ∏ p ∈ small s, p^2

theorem mem_small {s p : ℕ} :
    p ∈ small s ↔ p.Prime ∧ (p:ℝ) ≤ Real.sqrt (2*(s:ℝ)) := by
  rw [small, mem_filter, mem_range, Nat.lt_succ_iff,
    Nat.le_floor_iff (Real.sqrt_nonneg _), and_comm]

theorem mem_core {s p : ℕ} :
    p ∈ core s ↔ p.Prime ∧ Real.sqrt (2*(s:ℝ)) < (p:ℝ) ∧ p ≤ s := by
  classical
  rw [core, mem_filter, mem_range, Nat.lt_succ_iff]
  tauto

theorem mem_medium {s p : ℕ} :
    p ∈ medium s ↔ p.Prime ∧ s < p ∧ (p:ℝ) ≤ yCut s := by
  rw [medium, mem_filter, mem_range, Nat.lt_succ_iff,
    Nat.le_floor_iff (show 0 ≤ yCut s from (Real.exp_pos _).le)]
  tauto

theorem mem_far {s H p : ℕ} :
    p ∈ far s H ↔ p.Prime ∧ yCut s < (p:ℝ) ∧ (p:ℝ) ≤ Real.sqrt (2*(H:ℝ)) := by
  classical
  rw [far, mem_filter, mem_range, Nat.lt_succ_iff,
    Nat.le_floor_iff (Real.sqrt_nonneg _)]
  tauto

theorem sqrtCut_le_s {s : ℕ} (hs : 2 ≤ s) :
    Real.sqrt (2*(s:ℝ)) ≤ (s:ℝ) := by
  have hs' : (2:ℝ) ≤ s := by exact_mod_cast hs
  exact Real.sqrt_le_iff.mpr ⟨by positivity, by nlinarith⟩

theorem s_le_yCut (s : ℕ) : (s:ℝ) ≤ yCut s := by
  have hh := Analytic.logPowerBudget (s:ℝ) (by positivity)
  have hh' : Real.exp (2 * Real.sqrt (s:ℝ)) ≤ yCut s := by
    unfold yCut
    apply Real.exp_le_exp.mpr
    linarith [Real.sqrt_nonneg (s:ℝ)]
  linarith [hh.trans hh']

theorem primeCovered {s H p : ℕ} (hp : p.Prime)
    (hpH : (p:ℝ) ≤ Real.sqrt (2*(H:ℝ))) :
    p ∈ small s ∨ p ∈ core s ∨ p ∈ medium s ∨ p ∈ far s H := by
  by_cases hsmall : (p:ℝ) ≤ Real.sqrt (2*(s:ℝ))
  · exact Or.inl (mem_small.mpr ⟨hp,hsmall⟩)
  by_cases hcore : p ≤ s
  · exact Or.inr (Or.inl (mem_core.mpr ⟨hp,lt_of_not_ge hsmall,hcore⟩))
  by_cases hmedium : (p:ℝ) ≤ yCut s
  · exact Or.inr (Or.inr (Or.inl (mem_medium.mpr ⟨hp,lt_of_not_ge hcore,hmedium⟩)))
  exact Or.inr (Or.inr (Or.inr (mem_far.mpr ⟨hp,lt_of_not_ge hmedium,hpH⟩)))

theorem smallModulus_eq (s : ℕ) :
    smallModulus s = (primorial ⌊Real.sqrt (2*(s:ℝ))⌋₊)^2 := by
  rw [smallModulus, pow_two, primorial, ← prod_mul_distrib]
  simp only [small, pow_two]

theorem smallModulus_ne_zero (s : ℕ) : smallModulus s ≠ 0 := by
  rw [smallModulus_eq]
  exact pow_ne_zero 2 (primorial_pos _).ne'

theorem squareCoprime {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hn : p ≠ q) :
    Nat.Coprime (p^2) (q^2) := Nat.coprime_pow_primes 2 2 hp hq hn

theorem smallModulus_coprime {s p : ℕ} (hp : p.Prime)
    (hl : Real.sqrt (2*(s:ℝ)) < (p:ℝ)) : Nat.Coprime (smallModulus s) (p^2) := by
  unfold smallModulus
  apply Nat.Coprime.prod_left
  intro q hq
  have h := mem_small.mp hq
  exact squareCoprime h.1 hp (by intro he; subst q; exact (not_le.mpr hl) h.2)

theorem corePairwise (s : ℕ) :
    Pairwise (fun i j : core s => Nat.Coprime (i.val^2) (j.val^2)) := by
  intro i j hij
  exact squareCoprime (mem_core.mp i.property).1 (mem_core.mp j.property).1
    (fun h => hij (Subtype.ext h))

theorem coreModulusCompatibility (s : ℕ) (i : core s) :
    Nat.Coprime (smallModulus s) (i.val^2) :=
  smallModulus_coprime (mem_core.mp i.property).1 (mem_core.mp i.property).2.1

theorem mediumModulusCompatibility {s p : ℕ} (hs : 2 ≤ s) (hp : p ∈ medium s) :
    Nat.Coprime (smallModulus s) (p^2) :=
  smallModulus_coprime (mem_medium.mp hp).1 ((sqrtCut_le_s hs).trans_lt (by exact_mod_cast
    (mem_medium.mp hp).2.1))

theorem farModulusCompatibility {s H p : ℕ} (hs : 2 ≤ s) (hp : p ∈ far s H) :
    Nat.Coprime (smallModulus s) (p^2) :=
  smallModulus_coprime (mem_far.mp hp).1
    (((sqrtCut_le_s hs).trans (s_le_yCut s)).trans_lt (mem_far.mp hp).2.1)

theorem mediumCoreCompatibility {s p : ℕ} (hp : p ∈ medium s) (i : core s) :
    Nat.Coprime (p^2) (i.val^2) := by
  have h := mem_medium.mp hp
  have h' := mem_core.mp i.property
  exact squareCoprime h.1 h'.1 (ne_of_gt (h'.2.2.trans_lt h.2.1))

theorem card_le_nat_bound (P : Finset ℕ) (u : ℕ)
    (hp : ∀ p ∈ P, p.Prime) (hu : ∀ p ∈ P, p ≤ u) : P.card ≤ u := by
  simpa using Finset.card_le_card
    (show P ⊆ Icc 1 u from fun p h => mem_Icc.mpr ⟨(hp p h).one_le,hu p h⟩)

theorem coreCard (s : ℕ) : (core s).card ≤ s :=
  card_le_nat_bound _ _ (fun _ h => (mem_core.mp h).1) (fun _ h => (mem_core.mp h).2.2)

theorem mediumCard (s : ℕ) : ((medium s).card : ℝ) ≤ yCut s := by
  apply (Nat.le_floor_iff (Real.exp_pos _).le).mp
  exact card_le_nat_bound _ _ (fun _ h => (mem_medium.mp h).1)
    (fun _ h => (Nat.le_floor_iff (Real.exp_pos _).le).mpr (mem_medium.mp h).2.2)

theorem farCard (s H : ℕ) : ((far s H).card : ℝ) ≤ Real.sqrt (2*(H:ℝ)) := by
  apply (Nat.le_floor_iff (Real.sqrt_nonneg _)).mp
  exact card_le_nat_bound _ _ (fun _ h => (mem_far.mp h).1)
    (fun _ h => (Nat.le_floor_iff (Real.sqrt_nonneg _)).mpr (mem_far.mp h).2.2)

def forbidden (B : Finset ℕ) (p : ℕ) : Finset (ZMod (p^2)) :=
  B.image (fun b : ℕ => -(b : ZMod (p^2)))

theorem forbiddenCard (B : Finset ℕ) (p : ℕ) : (forbidden B p).card ≤ B.card :=
  Finset.card_image_le

theorem mem_forbidden (B : Finset ℕ) (p t : ℕ) :
    (t : ZMod (p^2)) ∈ forbidden B p ↔ ∃ b ∈ B, p^2 ∣ t+b := by
  simp only [forbidden, Finset.mem_image]
  refine exists_congr fun b => and_congr_right fun _ => ?_
  rw [← ZMod.natCast_eq_zero_iff, Nat.cast_add, add_eq_zero_iff_eq_neg]
  exact eq_comm

noncomputable def weight (B : Finset ℕ) (p : ℕ) : ℝ :=
  ((forbidden B p).card : ℝ) / (p:ℝ)^2

theorem weightBudgets (B : Finset ℕ) {s p : ℕ} (hB : B.card ≤ s) (hp : p ∈ core s) :
    0 ≤ weight B p ∧ weight B p ≤ 1/2 ∧ weight B p ≤ (s:ℝ)/(p:ℝ)^2 := by
  have h := mem_core.mp hp
  have hp' : 0 < (p:ℝ) := by exact_mod_cast h.1.pos
  have hp2 : (2*(s:ℝ)) < (p:ℝ)^2 := by
    rw [← Real.sq_sqrt (show 0 ≤ (2*(s:ℝ)) by positivity)]
    exact (sq_lt_sq₀ (Real.sqrt_nonneg _) hp'.le).mpr h.2.1
  have hcard : ((forbidden B p).card:ℝ) ≤ s := by exact_mod_cast (forbiddenCard B p).trans hB
  refine ⟨by unfold weight; positivity, ?_, ?_⟩
  · unfold weight
    apply (div_le_iff₀ (pow_pos hp' 2)).mpr
    linarith
  · exact div_le_div_of_nonneg_right hcard (by positivity)

theorem initialSafeClass (B : Finset ℕ) (s : ℕ) (hB : Admissible (B : Set ℕ)) :
    ∃ d : ZMod (smallModulus s), ∀ t : ℕ, (t : ZMod (smallModulus s)) = d →
      ∀ p ∈ small s, (t : ZMod (p^2)) ∉ forbidden B p := by
  classical
  let q : small s → ℕ := fun p => p.val^2
  have hpq : Pairwise (fun i j => Nat.Coprime (q i) (q j)) := by
    intro i j hij
    exact squareCoprime (mem_small.mp i.property).1 (mem_small.mp j.property).1
      (fun h => hij (Subtype.ext h))
  let e := ZMod.prodEquivPi q hpq
  have hprod : (∏ i, q i) = smallModulus s := Finset.prod_coe_sort
    (s := small s) (f := fun p : ℕ => p^2)
  have ha (p : small s) : ∃ a : ℕ, a < q p ∧ ∀ b ∈ B, b % (q p) ≠ a := by
    simpa only [Finset.mem_coe] using hB p.val (mem_small.mp p.property).1
  choose a hal hab using ha
  have hex : ∃ d : ZMod (∏ i, q i), ∀ t : ℕ, (t : ZMod (∏ i, q i)) = d →
      ∀ p ∈ small s, (t : ZMod (p^2)) ∉ forbidden B p := by
    refine ⟨e.symm (fun p => -(a p : ZMod (q p))), ?_⟩
    intro t ht p hpm hbad
    have hcoord := congrFun (congrArg e ht) (⟨p,hpm⟩ : small s)
    rw [map_natCast, e.apply_symm_apply] at hcoord
    obtain ⟨b,hb,hbad'⟩ := Finset.mem_image.mp hbad
    have heq : (b : ZMod (q ⟨p,hpm⟩)) = (a ⟨p,hpm⟩ : ZMod (q ⟨p,hpm⟩)) :=
      neg_injective (hbad'.trans hcoord)
    have hcong := (ZMod.natCast_eq_natCast_iff' b (a ⟨p,hpm⟩) (q ⟨p,hpm⟩)).mp heq
    rw [Nat.mod_eq_of_lt (hal ⟨p,hpm⟩)] at hcong
    exact hab ⟨p,hpm⟩ b hb hcong
  rw [← hprod]
  exact hex

#print axioms primeCovered
#print axioms coreCard
#print axioms mediumCard
#print axioms farCard
#print axioms weightBudgets
#print axioms initialSafeClass


theorem safeOfSurvivor (B : Finset ℕ) (s H t : ℕ) (ht0 : 0 < t) (htH : t < H)
    (hB : ∀ b ∈ B, b < H)
    (hS : ∀ p ∈ small s, (t : ZMod (p^2)) ∉ forbidden B p)
    (hQ : ∀ p ∈ core s, (t : ZMod (p^2)) ∉ forbidden B p)
    (hM : ∀ p ∈ medium s, (t : ZMod (p^2)) ∉ forbidden B p)
    (hF : ∀ p ∈ far s H, (t : ZMod (p^2)) ∉ forbidden B p) :
    ∀ b ∈ B, Squarefree (t+b) := by
  intro b hb
  refine Nat.squarefree_iff_prime_squarefree.mpr fun p hp hd => ?_
  have hd' : p^2 ∣ t+b := by simpa [pow_two] using hd
  have hl : p^2 ≤ 2*H := (Nat.le_of_dvd (by omega) hd').trans (by have := hB b hb; omega)
  have hreal : (p:ℝ)^2 ≤ 2*(H:ℝ) := by exact_mod_cast hl
  have hps : (p:ℝ) ≤ Real.sqrt (2*(H:ℝ)) := Real.le_sqrt_of_sq_le hreal
  have hbad := (mem_forbidden B p t).mpr ⟨b,hb,hd'⟩
  rcases primeCovered hp hps with h|h|h|h
  · exact hS p h hbad
  · exact hQ p h hbad
  · exact hM p h hbad
  · exact hF p h hbad

theorem weightRatCast (B : Finset ℕ) (p : ℕ) :
    ((((forbidden B p).card : ℚ) / (p^2 : ℕ) : ℚ) : ℝ) = weight B p := by
  simp [weight]

theorem coreSquarePos (s : ℕ) (p : core s) : p.val^2 ≠ 0 :=
  pow_ne_zero _ (mem_core.mp p.property).1.ne_zero

#print axioms safeOfSurvivor
#print axioms weightRatCast


/-- The integer half-interval used by the shift target has adequate width,
including odd endpoints and the smallest relevant values. -/
theorem halfIntervalScale (s H : ℕ) (hs : 2 ≤ s) (hH : 2 ≤ H) :
    let a : ℕ := (H+1)/2
    let P : ℝ := (smallModulus s : ℝ)
    let X : ℝ := ((H:ℝ)-a)/P
    0 < a ∧ a < H ∧ 0 < X ∧ (H:ℝ) ≤ X*P*((s:ℝ)+1)^2 := by
  dsimp only
  have ha : (H+1)/2 < H := by omega
  have hP : 0 < (smallModulus s : ℝ) := by
    exact_mod_cast Nat.pos_of_ne_zero (smallModulus_ne_zero s)
  have hX : 0 < ((H:ℝ)-((H+1)/2:ℕ))/(smallModulus s:ℝ) :=
    div_pos (sub_pos.mpr (by exact_mod_cast ha)) hP
  refine ⟨by omega, ha, hX, ?_⟩
  rw [div_mul_cancel₀ _ hP.ne']
  have hh : H ≤ 3*(H-(H+1)/2) := by omega
  have hh' : (H:ℝ) ≤ 3*((H:ℝ)-((H+1)/2:ℕ)) := by
    have hx : (H:ℝ) ≤ (3*(H-(H+1)/2):ℕ) := by exact_mod_cast hh
    simpa only [Nat.cast_mul, Nat.cast_ofNat, Nat.cast_sub ha.le] using hx
  have hs' : (2:ℝ) ≤ s := by exact_mod_cast hs
  have hs3 : (3:ℝ) ≤ ((s:ℝ)+1)^2 := by nlinarith
  have hwidth : 0 ≤ (H:ℝ)-((H+1)/2:ℕ) := sub_nonneg.mpr (by exact_mod_cast ha.le)
  exact hh'.trans (by simpa [mul_comm] using mul_le_mul_of_nonneg_left hs3 hwidth)

theorem heightAtLeastTwo {s H : ℕ} (hs : 2 ≤ s)
    (h : Real.exp (10000*Real.sqrt (s:ℝ)) ≤ (H:ℝ)) : 2 ≤ H := by
  have hsq : 1 ≤ Real.sqrt (s:ℝ) := by
    simpa using Real.sqrt_le_sqrt (show (1:ℝ) ≤ s by exact_mod_cast (show 1 ≤ s by omega))
  have hh : Real.exp 4 ≤ Real.exp (10000*Real.sqrt (s:ℝ)) :=
    Real.exp_le_exp.mpr (by linarith)
  have hh' : (2:ℝ) ≤ H := (by norm_num : (2:ℝ) ≤ 16).trans
    (Analytic.expFourAtLeastSixteen.trans (hh.trans h))
  exact_mod_cast hh'

#print axioms halfIntervalScale
#print axioms heightAtLeastTwo

end SquarefreeThreshold.PrimeSetup
