import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Data.Nat.Squarefree
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Int.CardIntervalMod
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Data.ZMod.QuotientRing
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Tactic
import Mathlib.Data.Nat.Choose.Bounds

set_option linter.unusedSectionVars false

open scoped BigOperators
open Finset

namespace SquarefreeThreshold

/-- Definition 1 of van Doorn--Tao, including the strict boundary `a < t`. -/
def PropertyQ (A : Set ℕ) : Prop :=
  ∀ T : ℕ, ∃ t : ℕ, T < t ∧ ∀ a ∈ A, a < t → Squarefree (t + a)

def Admissible (A : Set ℕ) : Prop :=
  ∀ p : ℕ, p.Prime → ∃ b : ℕ, b < p ^ 2 ∧
    ∀ a ∈ A, a % (p ^ 2) ≠ b

/-- The two research targets, stated as propositions, not declared as theorems.
    Indices start at zero; replacing j by j+1 changes only constants. -/
def SufficiencyTarget : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ a : ℕ → ℕ,
    StrictMono a → 0 < a 0 → Admissible (Set.range a) →
    (∀ J : ℕ, ∃ j > J, Real.exp (C * Real.sqrt j) ≤ (a j : ℝ)) →
    PropertyQ (Set.range a)

def ObstructionTarget : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ a : ℕ → ℕ,
    StrictMono a ∧ (∀ j, Squarefree (a j)) ∧
    (∃ J : ℕ, ∀ j ≥ J, Real.exp (c * Real.sqrt j) ≤ (a j : ℝ)) ∧
    ¬ PropertyQ (Set.range a)

def signWeight (r : ℕ) : ℤ := (-1 : ℤ) ^ r

/-- Pointwise Bonferroni identity: m is the number of forbidden events hit. -/
theorem truncatedAlternatingChoose (m r : ℕ) :
    (∑ j ∈ range (r + 1), signWeight j * (m.choose j : ℤ)) =
      if m = 0 then 1 else signWeight r * ((m-1).choose r : ℤ) := by
  cases m with
  | zero =>
    rw [if_pos rfl]
    rw [Finset.sum_eq_single 0]
    · simp [signWeight]
    · intro j hj hne
      rw [Nat.choose_eq_zero_of_lt (Nat.pos_of_ne_zero hne)]
      simp
    · simp
  | succ m =>
    simpa [signWeight] using
      (Int.alternating_sum_range_choose_eq_choose (n := m) (m := r))

theorem signWeight_even {r : ℕ} (h : Even r) : signWeight r = 1 := by
  rcases h with ⟨k, rfl⟩
  simp [signWeight, ← two_mul, pow_mul]

theorem signWeight_odd {r : ℕ} (h : Odd r) : signWeight r = -1 := by
  rcases h with ⟨k, rfl⟩
  simp [signWeight, pow_add, pow_mul]

theorem truncatedChoose_even (m r : ℕ) (h : Even r) :
    (if m = 0 then 1 else 0 : ℤ) ≤
      ∑ j ∈ range (r + 1), signWeight j * (m.choose j : ℤ) := by
  rw [truncatedAlternatingChoose]
  split
  · rfl
  · rw [signWeight_even h, one_mul]
    exact_mod_cast (Nat.zero_le ((m - 1).choose r))

theorem truncatedChoose_odd (m r : ℕ) (h : Odd r) :
    (∑ j ∈ range (r + 1), signWeight j * (m.choose j : ℤ)) ≤
      (if m = 0 then 1 else 0 : ℤ) := by
  rw [truncatedAlternatingChoose]
  split
  · rfl
  · rw [signWeight_odd h, neg_one_mul, neg_nonpos]
    exact_mod_cast (Nat.zero_le ((m - 1).choose r))

section Sieve

variable {ι Ω : Type*} [DecidableEq ι] [DecidableEq Ω]

/-- Counts in a finite sample space, including an arbitrary progression restriction. -/
def survivorCount (S : Finset Ω) (P : Finset ι) (F : ι → Ω → Prop)
    [DecidableRel F] : ℤ :=
  (S.filter fun x => ∀ i ∈ P, ¬ F i x).card

def hitCount (P : Finset ι) (F : ι → Ω → Prop)
    [DecidableRel F] (x : Ω) : ℕ :=
  (P.filter fun i => F i x).card

def intersectionCount (S : Finset Ω) (F : ι → Ω → Prop)
    [DecidableRel F] (J : Finset ι) : ℤ :=
  (S.filter fun x => ∀ i ∈ J, F i x).card

def sieveTruncation (S : Finset Ω) (P : Finset ι) (F : ι → Ω → Prop)
    [DecidableRel F] (r : ℕ) : ℤ :=
  ∑ j ∈ range (r + 1),
    ∑ J ∈ P.powersetCard j, signWeight j * intersectionCount S F J

theorem sum_bad_intersections_eq_sum_choose
    (S : Finset Ω) (P : Finset ι) (F : ι → Ω → Prop) [DecidableRel F] (j : ℕ) :
    (∑ J ∈ P.powersetCard j, intersectionCount S F J) =
      ∑ x ∈ S, ((hitCount P F x).choose j : ℤ) := by
  classical
  simp only [intersectionCount, ← Finset.sum_boole]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun x _ => ?_
  unfold hitCount
  have heq : ((P.powersetCard j).filter fun J => ∀ i ∈ J, F i x) =
      (P.filter fun i => F i x).powersetCard j := by
    ext J
    simp only [Finset.mem_filter, Finset.mem_powersetCard, Finset.subset_iff]
    constructor
    · rintro ⟨⟨hsub, hcard⟩, hF⟩
      exact ⟨fun i hi => ⟨hsub hi, hF i hi⟩, hcard⟩
    · rintro ⟨hsub, hcard⟩
      exact ⟨⟨fun i hi => (hsub hi).1, hcard⟩, fun i hi => (hsub hi).2⟩
  rw [Finset.sum_boole, heq, Finset.card_powersetCard]

theorem sieveTruncation_eq_pointwise
    (S : Finset Ω) (P : Finset ι) (F : ι → Ω → Prop) [DecidableRel F] (r : ℕ) :
    sieveTruncation S P F r =
      ∑ x ∈ S, ∑ j ∈ range (r + 1), signWeight j * ((hitCount P F x).choose j : ℤ) := by
  unfold sieveTruncation
  conv_lhs =>
    simp only [← Finset.mul_sum, sum_bad_intersections_eq_sum_choose]
    simp only [Finset.mul_sum]
  rw [Finset.sum_comm]

theorem survivorCount_eq_pointwise (S : Finset Ω) (P : Finset ι)
    (F : ι → Ω → Prop) [DecidableRel F] :
    survivorCount S P F = ∑ x ∈ S, (if hitCount P F x = 0 then 1 else 0 : ℤ) := by
  classical
  have heq (x : Ω) : hitCount P F x = 0 ↔ ∀ i ∈ P, ¬ F i x := by
    simp only [hitCount, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  simp only [survivorCount, heq, ← Finset.sum_filter, Finset.sum_const,
    nsmul_eq_mul, mul_one]

theorem bonferroni_even (S : Finset Ω) (P : Finset ι)
    (F : ι → Ω → Prop) [DecidableRel F] {r : ℕ} (hr : Even r) :
    survivorCount S P F ≤ sieveTruncation S P F r := by
  rw [survivorCount_eq_pointwise, sieveTruncation_eq_pointwise]
  exact Finset.sum_le_sum fun x _ => truncatedChoose_even _ _ hr

theorem bonferroni_odd (S : Finset Ω) (P : Finset ι)
    (F : ι → Ω → Prop) [DecidableRel F] {r : ℕ} (hr : Odd r) :
    sieveTruncation S P F r ≤ survivorCount S P F := by
  rw [survivorCount_eq_pointwise, sieveTruncation_eq_pointwise]
  exact Finset.sum_le_sum fun x _ => truncatedChoose_odd _ _ hr

end Sieve

#print axioms bonferroni_even
#print axioms bonferroni_odd


section Arithmetic

/-- An arbitrary interval of integers has less than one unit of discrepancy
    per residue class, uniformly in the modulus and the location. -/
theorem intervalResidueDiscrepancy (a b q v : ℤ) (hab : a ≤ b) (hq : 0 < q) :
    |(((Ico a b).filter (fun x => x ≡ v [ZMOD q])).card : ℚ) -
        ((b : ℚ) - a) / q| < 1 := by
  let lo : ℚ := ((a : ℚ) - v) / q
  let hi : ℚ := ((b : ℚ) - v) / q
  have hq' : (0 : ℚ) < q := by exact_mod_cast hq
  have hle : lo ≤ hi := by
    dsimp [lo, hi]
    exact div_le_div_of_nonneg_right (sub_le_sub_right (by exact_mod_cast hab) _) hq'.le
  have hceil : 0 ≤ ⌈hi⌉ - ⌈lo⌉ := sub_nonneg.mpr (Int.ceil_mono hle)
  have hcount : (((Ico a b).filter (fun x => x ≡ v [ZMOD q])).card : ℤ) =
      ⌈hi⌉ - ⌈lo⌉ := by
    rw [Int.Ico_filter_modEq_card a b hq v]
    exact max_eq_left hceil
  have hcount' : (((Ico a b).filter (fun x => x ≡ v [ZMOD q])).card : ℚ) =
      (⌈hi⌉ : ℚ) - (⌈lo⌉ : ℚ) := by exact_mod_cast hcount
  have hdiff : hi - lo = ((b : ℚ) - a) / q := by
    dsimp [lo, hi]
    rw [← sub_div]
    congr 1
    ring
  rw [hcount', ← hdiff, abs_lt]
  constructor <;> linarith [Int.le_ceil hi, Int.le_ceil lo,
    Int.ceil_lt_add_one hi, Int.ceil_lt_add_one lo]


/-- Combining a block of canonical residue classes adds at most one unit of
    discrepancy for each class. -/
theorem intervalManyResiduesDiscrepancy (a b q : ℤ) (hab : a ≤ b) (hq : 0 < q)
    (B : Finset ℤ) (hB : ∀ v ∈ B, 0 ≤ v ∧ v < q) :
    |(((Ico a b).filter (fun x => x % q ∈ B)).card : ℚ) -
        (B.card : ℚ) * (((b : ℚ) - a) / q)| ≤ B.card := by
  have hv (v : ℤ) (hvB : v ∈ B) :
    |(((Ico a b).filter (fun x => x % q = v)).card : ℚ) -
          ((b : ℚ) - a) / q| ≤ 1 := by
    have hmod : v % q = v := Int.emod_eq_of_lt (hB v hvB).1 (hB v hvB).2
    simpa [Int.ModEq, hmod] using (intervalResidueDiscrepancy a b q v hab hq).le
  rw [← Finset.sum_card_fiberwise_eq_card_filter (Ico a b) B (fun x => x % q)]
  have hconst : (B.card : ℚ) * (((b : ℚ) - a) / q) =
      ∑ _ ∈ B, (((b : ℚ) - a) / q) := by simp
  rw [Nat.cast_sum, hconst, ← Finset.sum_sub_distrib]
  calc
    _ ≤ ∑ v ∈ B, |(((Ico a b).filter (fun x => x % q = v)).card : ℚ) -
          ((b : ℚ) - a) / q| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _ ∈ B, (1 : ℚ) := Finset.sum_le_sum hv
    _ = B.card := by simp

/-- If the earlier set covers every nonzero class mod p², a good shift
    is a multiple of p². This is the forcing step of the obstruction. -/
theorem primeSquareForcing (A : Set ℕ) (p t : ℕ) (hp : p.Prime)
    (cover : ∀ r, 0 < r → r < p ^ 2 → ∃ a ∈ A, a < t ∧ a % (p ^ 2) = r)
    (good : ∀ a ∈ A, a < t → Squarefree (t + a)) : p ^ 2 ∣ t := by
  by_contra hnd
  let q := p ^ 2
  have hq : 0 < q := pow_pos hp.pos _
  have hrem : 0 < t % q := Nat.pos_of_ne_zero fun he =>
    hnd (Nat.dvd_of_mod_eq_zero he)
  have hlt : t % q < q := Nat.mod_lt _ hq
  obtain ⟨a,ha,hat,har⟩ := cover (q - t % q) (by omega) (by omega)
  have hdiv : q ∣ t + a := by
    apply Nat.dvd_of_mod_eq_zero
    rw [Nat.add_mod]
    rw [har]
    have hs : t % q + (q - t % q) = q := by omega
    rw [hs, Nat.mod_self]
  exact (Nat.squarefree_iff_prime_squarefree.mp (good a ha hat) p hp)
    (by simpa [q, pow_two] using hdiv)

theorem noGoodShiftInCoveredBlock (A : Set ℕ) (P : Finset ℕ) (t : ℕ)
    (ht : 0 < t)
    (hprime : ∀ p ∈ P, Nat.Prime p)
    (hsize : t < ∏ p ∈ P, p ^ 2)
    (hcover : ∀ p ∈ P, ∀ r, 0 < r → r < p ^ 2 →
      ∃ a ∈ A, a < t ∧ a % (p ^ 2) = r) :
    ¬ ∀ a ∈ A, a < t → Squarefree (t + a) := by
  intro hgood
  have hcop : (P : Set ℕ).Pairwise (fun p q => IsRelPrime (p ^ 2) (q ^ 2)) := by
    intro p hp q hq hpq
    exact Nat.coprime_iff_isRelPrime.mp
      (((Nat.coprime_primes (hprime p hp) (hprime q hq)).2 hpq).pow 2 2)
  have hdvd : (∏ p ∈ P, p ^ 2) ∣ t := by
    apply Finset.prod_dvd_of_isRelPrime hcop
    exact fun p hp => primeSquareForcing A p t (hprime p hp) (hcover p hp) hgood
  exact (not_le_of_gt hsize) (Nat.le_of_dvd ht hdvd)

end Arithmetic

#print axioms intervalResidueDiscrepancy
#print axioms intervalManyResiduesDiscrepancy
#print axioms primeSquareForcing
#print axioms noGoodShiftInCoveredBlock


section ErrorTransfer

variable {ι Ω : Type*} [DecidableEq ι] [DecidableEq Ω]

/-- A model intersection count can differ from a measured one at every
    subset; the signed sums differ by at most the sum of the errors. -/
theorem truncationError (S : Finset Ω) (P : Finset ι) (F : ι → Ω → Prop)
    [DecidableRel F] (r : ℕ) (M E : Finset ι → ℚ)
    (h : ∀ j ∈ range (r+1), ∀ J ∈ P.powersetCard j,
      |(intersectionCount S F J : ℚ) - M J| ≤ E J) :
    |(sieveTruncation S P F r : ℚ) -
        (∑ j ∈ range (r+1), ∑ J ∈ P.powersetCard j, (signWeight j : ℚ) * M J)| ≤
      ∑ j ∈ range (r+1), ∑ J ∈ P.powersetCard j, E J := by
  push_cast [sieveTruncation]
  simp only [← Finset.sum_sub_distrib, ← mul_sub]
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  refine Finset.sum_le_sum fun j hj => ?_
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  refine Finset.sum_le_sum fun J hJ => ?_
  rw [abs_mul]
  have hw : |(signWeight j : ℚ)| = 1 := by simp [signWeight, abs_pow]
  rw [hw, one_mul]
  exact h j hj J hJ

/-- The error transfer in equation (1) of the note. The applications
    still have to construct the model bracket and the CRT error budget. -/
theorem transferBonferroniWindow (S : Finset Ω) (P : Finset ι)
    (F : ι → Ω → Prop) [DecidableRel F] (r : ℕ)
    (hr : Even r) (hp : 0 < r) (M E : Finset ι → ℚ)
    (model δ budget : ℚ)
    (h : ∀ j ∈ range (r+1), ∀ J ∈ P.powersetCard j,
      |(intersectionCount S F J : ℚ) - M J| ≤ E J)
    (hbudget : ∑ j ∈ range (r+1), ∑ J ∈ P.powersetCard j, E J ≤ budget)
    (hlo : model - δ ≤
      ∑ j ∈ range ((r-1)+1), ∑ J ∈ P.powersetCard j, (signWeight j : ℚ) * M J)
    (hhi : (∑ j ∈ range (r+1), ∑ J ∈ P.powersetCard j, (signWeight j : ℚ) * M J)
      ≤ model + δ) :
    |(survivorCount S P F : ℚ) - model| ≤ δ + budget := by
  have hsub : range ((r-1)+1) ⊆ range (r+1) := by
    intro j hj
    simp only [mem_range] at hj ⊢
    omega
  have hE (j : ℕ) (J : Finset ι) (hj : j ∈ range (r+1)) (hJ : J ∈ P.powersetCard j) :
      0 ≤ E J := (abs_nonneg _).trans (h j hj J hJ)
  have hbudgetLo : (∑ j ∈ range ((r-1)+1), ∑ J ∈ P.powersetCard j, E J) ≤ budget := by
    apply le_trans _ hbudget
    exact Finset.sum_le_sum_of_subset_of_nonneg hsub
      (fun j hj _ => Finset.sum_nonneg fun J hJ => hE j J hj hJ)
  have hu := (truncationError S P F r M E h).trans hbudget
  have hl := (truncationError S P F (r-1) M E
    (fun j hj J hJ => h j (hsub hj) J hJ)).trans hbudgetLo
  have hodd : Odd (r - 1) := by
    rcases hr with ⟨k,hk⟩
    refine ⟨k-1, ?_⟩
    omega
  have u : (survivorCount S P F : ℚ) ≤ (sieveTruncation S P F r : ℚ) := by
    exact_mod_cast bonferroni_even S P F hr
  have l : (sieveTruncation S P F (r-1) : ℚ) ≤ (survivorCount S P F : ℚ) := by
    exact_mod_cast bonferroni_odd S P F hodd
  rw [abs_le] at hu hl ⊢
  constructor <;> linarith [hu.2, hl.1]

end ErrorTransfer

#print axioms transferBonferroniWindow


section FiniteModel

variable {ι Ω Ω' : Type*} [DecidableEq ι] [DecidableEq Ω] [DecidableEq Ω']

theorem sieveTruncation_step (S : Finset Ω) (P : Finset ι) (F : ι → Ω → Prop)
    [DecidableRel F] (r : ℕ) (hr : Even r) (hp : 0 < r) :
    sieveTruncation S P F r = sieveTruncation S P F (r - 1) +
      ∑ J ∈ P.powersetCard r, intersectionCount S F J := by
  have he : r - 1 + 1 = r := by omega
  unfold sieveTruncation
  rw [he, Finset.sum_range_succ]
  simp [signWeight_even hr]

/-- A full-period finite model can be used instead of a probability space.
    Its last (even) intersection sum controls both sides of the model window. -/
theorem transferFromFiniteModel (S : Finset Ω) (U : Finset Ω')
    (P : Finset ι) (F : ι → Ω → Prop) (G : ι → Ω' → Prop)
    [DecidableRel F] [DecidableRel G] (r : ℕ) (hr : Even r) (hp : 0 < r)
    (c : ℚ) (hc : 0 ≤ c) (E : Finset ι → ℚ) (δ budget : ℚ)
    (h : ∀ j ∈ range (r+1), ∀ J ∈ P.powersetCard j,
      |(intersectionCount S F J : ℚ) - c * (intersectionCount U G J : ℚ)| ≤ E J)
    (hbudget : ∑ j ∈ range (r+1), ∑ J ∈ P.powersetCard j, E J ≤ budget)
    (hgap : c * (∑ J ∈ P.powersetCard r, (intersectionCount U G J : ℚ)) ≤ δ) :
    |(survivorCount S P F : ℚ) - c * (survivorCount U P G : ℚ)| ≤ δ + budget := by
  have hodd : Odd (r-1) := by
    rcases hr with ⟨k,hk⟩
    refine ⟨k-1, ?_⟩
    omega
  have upperModel : (survivorCount U P G : ℚ) ≤ (sieveTruncation U P G r : ℚ) := by
    exact_mod_cast bonferroni_even U P G hr
  have lowerModel : (sieveTruncation U P G (r-1) : ℚ) ≤ (survivorCount U P G : ℚ) := by
    exact_mod_cast bonferroni_odd U P G hodd
  have hstep : (sieveTruncation U P G r : ℚ) = (sieveTruncation U P G (r-1) : ℚ) +
      ∑ J ∈ P.powersetCard r, (intersectionCount U G J : ℚ) := by
    exact_mod_cast sieveTruncation_step U P G r hr hp
  have hsum (r' : ℕ) :
      (∑ j ∈ range (r'+1), ∑ J ∈ P.powersetCard j,
        (signWeight j : ℚ) * (c * (intersectionCount U G J : ℚ))) =
        c * (sieveTruncation U P G r' : ℚ) := by
    push_cast [sieveTruncation]
    simp only [Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun J _ => ?_
    ring
  apply transferBonferroniWindow S P F r hr hp
    (fun J => c * (intersectionCount U G J : ℚ)) E
    (c * (survivorCount U P G : ℚ)) δ budget h hbudget
  · rw [hsum]
    have h₁ := mul_le_mul_of_nonneg_left upperModel hc
    linarith [congrArg (fun x : ℚ => c * x) hstep]
  · rw [hsum]
    have h₂ := mul_le_mul_of_nonneg_left lowerModel hc
    linarith [congrArg (fun x : ℚ => c * x) hstep]

end FiniteModel

#print axioms transferFromFiniteModel


section CRT

/-- Counting with integer representatives of a set of residues, using the
    preceding interval discrepancy theorem. -/
theorem intervalZModDiscrepancy (a b : ℤ) (q : ℕ) [NeZero q] (hab : a ≤ b)
    (B : Finset (ZMod q)) :
    |(((Ico a b).filter (fun x : ℤ => (x : ZMod q) ∈ B)).card : ℚ) -
      (B.card : ℚ) * (((b : ℚ) - a) / q)| ≤ B.card := by
  let e : ZMod q ↪ ℤ := ⟨fun z => (z.val : ℤ), fun x y h =>
    ZMod.val_injective q (Int.natCast_inj.mp h)⟩
  have hq : (0 : ℤ) < q := by exact_mod_cast (NeZero.pos q)
  have hB : ∀ v ∈ B.map e, 0 ≤ v ∧ v < q := by
    intro v hv
    obtain ⟨z,_,rfl⟩ := Finset.mem_map.mp hv
    exact ⟨Int.natCast_nonneg _, Int.ofNat_lt.mpr z.val_lt⟩
  have hmem (x : ℤ) : x % (q : ℤ) ∈ B.map e ↔ (x : ZMod q) ∈ B := by
    rw [← ZMod.val_intCast (n := q) x]
    change e (x : ZMod q) ∈ B.map e ↔ (x : ZMod q) ∈ B
    rw [Finset.mem_map]
    constructor
    · rintro ⟨z,hz,he⟩
      simpa [e.injective he] using hz
    · intro h
      exact ⟨_,h,rfl⟩
  have h := intervalManyResiduesDiscrepancy a b (q : ℤ) hab hq (B.map e) hB
  simp only [hmem, Finset.card_map, Int.cast_natCast] at h
  exact h

variable {ι : Type*} [Fintype ι]

/-- CRT supplies exactly the product of class counts, and the interval
    error is at most that product. The extra progression q from (1) may be
    added as an extra index whose allowed set is a singleton. -/
theorem crtIntersectionDiscrepancy (a b : ℤ) (hab : a ≤ b) (q : ι → ℕ)
    (hq : ∀ i, q i ≠ 0) (hcop : Pairwise (fun i j => Nat.Coprime (q i) (q j)))
    (B : ∀ i, Finset (ZMod (q i))) :
    |(((Ico a b).filter (fun x : ℤ => ∀ i, (x : ZMod (q i)) ∈ B i)).card : ℚ) -
      (∏ i, ((B i).card : ℚ)) * (((b : ℚ) - a) / (∏ i, (q i : ℚ)))| ≤
        ∏ i, ((B i).card : ℚ) := by
  classical
  let Q := ∏ i, q i
  letI : NeZero Q := ⟨Finset.prod_ne_zero_iff.mpr fun i _ => hq i⟩
  let e : ZMod Q ≃+* (∀ i, ZMod (q i)) := ZMod.prodEquivPi q hcop
  let L : Finset (ZMod Q) := (Fintype.piFinset B).map e.symm.toEquiv.toEmbedding
  have hmem (x : ℤ) : (x : ZMod Q) ∈ L ↔ ∀ i, (x : ZMod (q i)) ∈ B i := by
    change (x : ZMod Q) ∈ (Fintype.piFinset B).map _ ↔ _
    rw [Finset.mem_map]
    constructor
    · rintro ⟨z,hz,he⟩
      have he' : z = e (x : ZMod Q) := by simpa using congrArg e he
      subst z
      rw [map_intCast] at hz
      exact Fintype.mem_piFinset.mp hz
    · intro hx
      refine ⟨e (x : ZMod Q), ?_, e.symm_apply_apply _⟩
      rw [map_intCast]
      exact Fintype.mem_piFinset.mpr hx
  have hcard : L.card = ∏ i, (B i).card := by
    simp [L]
  have h := intervalZModDiscrepancy a b Q hab L
  simp only [hmem, hcard, Q, Nat.cast_prod] at h
  exact h

end CRT

#print axioms intervalZModDiscrepancy
#print axioms crtIntersectionDiscrepancy


/-- Integer-only interface for the analytic upper bound, with admissibility
    supplied directly for the finite set and no asymptotic shortcut. -/
def FiniteShiftSieveTarget : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ s H : ℕ, 0 < s →
    Real.exp (C * Real.sqrt s) ≤ (H : ℝ) →
    ∀ B : Finset ℕ, B.card ≤ s → (∀ b ∈ B, b < H) → Admissible (B : Set ℕ) →
      ∃ t : ℕ, H ≤ 2*t ∧ t < H ∧ ∀ b ∈ B, Squarefree (t+b)

/-- The proposed finite shift estimate suffices for the exact upper
    target. This is an implication, not a proof of the finite estimate. -/
theorem sufficiencyOfFiniteShiftSieve (hS : FiniteShiftSieveTarget) :
    SufficiencyTarget := by
  obtain ⟨C,hC,hS⟩ := hS
  refine ⟨C,hC,?_⟩
  intro a ha _ had hlarge T
  obtain ⟨j,hj,hH⟩ := hlarge (2*T+1)
  let B := (range j).image a
  have hcard : B.card ≤ j := by
    exact Finset.card_image_le.trans (by simp)
  have hbelow : ∀ b ∈ B, b < a j := by
    intro b hb
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hb
    exact ha (Finset.mem_range.mp hi)
  have hHad : Admissible (B : Set ℕ) := by
    intro p hp
    obtain ⟨r,hr,h⟩ := had p hp
    refine ⟨r,hr,?_⟩
    intro b hb
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hb
    exact h (a i) ⟨i,rfl⟩
  obtain ⟨t,ht,htH,hg⟩ := hS j (a j) (by omega) hH B hcard hbelow hHad
  have haj : j ≤ a j := ha.id_le j
  refine ⟨t,by omega,?_⟩
  intro b hb hbt
  obtain ⟨i,rfl⟩ := hb
  have hi : i < j := ha.lt_iff_lt.mp (hbt.trans htH)
  exact hg _ (Finset.mem_image.mpr ⟨i,Finset.mem_range.mpr hi,rfl⟩)

/-- Once each geometric block has the proved residue-cover data, no
    infinitely recurring shift is possible. No existence is assumed here
    beyond the block data appearing explicitly in the type. -/
theorem noPropertyQOfCoveredBlocks (A : Set ℕ) (x : ℕ → ℕ)
    (hx : StrictMono x) (hx0 : 0 < x 0) (P : ℕ → Finset ℕ)
    (hprime : ∀ i p, p ∈ P i → Nat.Prime p)
    (hprod : ∀ i, x (i+1) ≤ ∏ p ∈ P i, p ^ 2)
    (hcover : ∀ i p, p ∈ P i → ∀ r, 0 < r → r < p^2 →
        ∃ a ∈ A, a < x i ∧ a % (p^2) = r) :
    ¬ PropertyQ A := by
  intro h
  obtain ⟨t, ht, hgood⟩ := h (x 0)
  have he : ∃ j, t < x j := ⟨t+1, lt_of_lt_of_le (Nat.lt_succ_self t) (hx.id_le (t+1))⟩
  let j := Nat.find he
  have hlt : t < x j := Nat.find_spec he
  have hj : j ≠ 0 := by intro hzero; rw [hzero] at hlt; omega
  have hjp : j-1 < j := by omega
  have hle : x (j-1) ≤ t := not_lt.mp (Nat.find_min he hjp)
  have htt : t < ∏ p ∈ P (j-1), p^2 := by
    have heq : j - 1 + 1 = j := by omega
    exact hlt.trans_le (heq ▸ hprod (j-1))
  apply noGoodShiftInCoveredBlock A (P (j-1)) t (by omega)
    (hprime (j-1)) htt _ hgood
  intro p hp r hr hr'
  obtain ⟨a,ha,ha',hrem⟩ := hcover (j-1) p hp r hr hr'
  exact ⟨a,ha,ha'.trans_le hle,hrem⟩

#print axioms sufficiencyOfFiniteShiftSieve
#print axioms noPropertyQOfCoveredBlocks


/-- The elementary-symmetric remainder in the independent sieve model is
    bounded by the power of its first moment divided by a factorial. -/
theorem elementarySumBound {ι : Type*} [DecidableEq ι] (P : Finset ι)
    (w : ι → ℚ) (hw : ∀ i ∈ P, 0 ≤ w i) (r : ℕ) :
    (r.factorial : ℚ) * (∑ J ∈ P.powersetCard r, ∏ i ∈ J, w i)
      ≤ (∑ i ∈ P, w i)^r := by
  classical
  let f (J : Finset ι) (i : ι) : ℕ := if i ∈ J then 1 else 0
  let term (v : ι → ℕ) : ℚ := (Nat.multinomial P v : ℚ) * ∏ i ∈ P, w i ^ v i
  have hinj : Function.Injective f := by
    intro J K h
    ext i
    have he := congrFun h i
    dsimp [f] at he
    by_cases hj : i ∈ J <;> by_cases hk : i ∈ K <;> simp_all
  have hJ (J : Finset ι) (h : J ∈ P.powersetCard r) : J ⊆ P ∧ J.card = r :=
    Finset.mem_powersetCard.mp h
  have hfilt (J : Finset ι) (h : J ∈ P.powersetCard r) :
      P.filter (fun i => i ∈ J) = J := by
    ext i
    simp only [Finset.mem_filter]
    exact ⟨fun hz => hz.2, fun hz => ⟨(hJ J h).1 hz,hz⟩⟩
  have he (J : Finset ι) (h : J ∈ P.powersetCard r) : ∑ i ∈ P, f J i = r := by
    simp only [f, Finset.sum_boole, hfilt J h, (hJ J h).2]
    rfl
  have hsub : (P.powersetCard r).image f ⊆ P.piAntidiag r := by
    intro v hv
    obtain ⟨J,hJm,rfl⟩ := Finset.mem_image.mp hv
    refine Finset.mem_piAntidiag.mpr ⟨he J hJm,?_⟩
    intro i hi
    by_cases h : i ∈ J
    · exact (hJ J hJm).1 h
    · exact False.elim (hi (by simp [f,h]))
  have hterm (J : Finset ι) (hj : J ∈ P.powersetCard r) :
      term (f J) = (r.factorial : ℚ) * ∏ i ∈ J, w i := by
    have h1 : (∏ i ∈ P, (f J i).factorial) = 1 := by
      apply Finset.prod_eq_one
      intro i hi
      by_cases h : i ∈ J <;> simp [f,h]
    have h2 : Nat.multinomial P (f J) = r.factorial := by
      simp [Nat.multinomial, he J hj, h1]
    have h3 : (∏ i ∈ P, w i ^ (f J i)) = ∏ i ∈ J, w i := by
      calc
        _ = ∏ i ∈ P, if i ∈ J then w i else 1 := by
          refine Finset.prod_congr rfl fun i _ => ?_
          by_cases h : i ∈ J <;> simp [f,h]
        _ = ∏ i ∈ P.filter (fun i => i ∈ J), w i := (Finset.prod_filter _ _).symm
        _ = _ := by rw [hfilt J hj]
    simp [term,h2,h3]
  calc
    _ = ∑ J ∈ P.powersetCard r, term (f J) := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun J h => (hterm J h).symm
    _ = ∑ v ∈ (P.powersetCard r).image f, term v := by
      rw [Finset.sum_image (fun _ _ _ _ h => hinj h)]
    _ ≤ ∑ v ∈ P.piAntidiag r, term v :=
      Finset.sum_le_sum_of_subset_of_nonneg hsub (fun v _ _ =>
        mul_nonneg (by positivity) (Finset.prod_nonneg fun i hi => pow_nonneg (hw i hi) _))
    _ = _ := (Finset.sum_pow_eq_sum_piAntidiag P w r).symm

#print axioms elementarySumBound


section ProductModel

variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {V : ι → Type*} [∀ i, Fintype (V i)] [∀ i, DecidableEq (V i)]

/-- In the full Cartesian product, conditioning on any chosen coordinates
    preserves the exact product count. -/
theorem productModelIntersection (B : ∀ i, Finset (V i)) (J : Finset ι) :
    intersectionCount (univ : Finset (∀ i, V i))
      (fun i (x : ∀ i, V i) => x i ∈ B i) J =
        (∏ i ∈ J, (B i).card) * ∏ i ∈ univ \ J, Fintype.card (V i) := by
  unfold intersectionCount
  let C : ∀ i, Finset (V i) := fun i => if i ∈ J then B i else univ
  have h : (univ.filter (fun x : ∀ i, V i => ∀ i ∈ J, (fun i (x : ∀ i, V i) => x i ∈ B i) i x)) =
      Fintype.piFinset C := by
    ext x
    simp only [mem_filter, mem_univ, true_and, Fintype.mem_piFinset]
    constructor
    · intro hx i
      by_cases hi : i ∈ J <;> simp [C, hi, hx]
    · intro hx i hi
      simpa [C, hi] using hx i
  refine Eq.trans (b := ((Fintype.piFinset C).card : ℤ)) ?_ ?_
  · rw [← h]; congr 2; ext x; simp only [mem_filter]
  rw [Fintype.card_piFinset, ← Int.natCast_mul]
  congr 1
  rw [← Finset.prod_sdiff (s₁ := J) (s₂ := univ) (f := fun i => (C i).card) (subset_univ J)]
  rw [mul_comm (∏ i ∈ J, (B i).card)]
  congr 1
  · apply Finset.prod_congr rfl
    intro i hi
    simp [C, (Finset.mem_sdiff.mp hi).2]
  · apply Finset.prod_congr rfl
    intro i hi
    simp [C, hi]

theorem productModelSurvivors (B : ∀ i, Finset (V i)) :
    survivorCount (univ : Finset (∀ i, V i)) univ
      (fun i (x : ∀ i, V i) => x i ∈ B i) =
        ∏ i, (Fintype.card (V i) - (B i).card) := by
  unfold survivorCount
  let C : ∀ i, Finset (V i) := fun i => univ \ B i
  have h : (univ.filter (fun x : ∀ i, V i => ∀ i ∈ univ, ¬ (fun i (x : ∀ i, V i) => x i ∈ B i) i x)) =
      Fintype.piFinset C := by
    ext x
    simp [C, Fintype.mem_piFinset]
  refine Eq.trans (b := ((Fintype.piFinset C).card : ℤ)) ?_ ?_
  · rw [← h]; congr 2; ext x; simp only [mem_filter]
  rw [Fintype.card_piFinset]
  simp [C, Finset.card_sdiff_of_subset (subset_univ _)]

end ProductModel

#print axioms productModelIntersection
#print axioms productModelSurvivors


section RestrictedCRT

variable {ι : Type*} [DecidableEq ι]

/-- The base progression is represented by the extra coordinate of modulus
    m. Unselected moduli do not enter the discrepancy term. -/
theorem conditionedCRT (a b : ℤ) (hab : a ≤ b)
    (P : Finset ι) (m : ℕ) (hm : m ≠ 0) (d : ZMod m)
    (q : ι → ℕ) (hq : ∀ i ∈ P, q i ≠ 0)
    (hc : ∀ i ∈ P, Nat.Coprime m (q i))
    (hpair : ∀ i ∈ P, ∀ j ∈ P, i ≠ j → Nat.Coprime (q i) (q j))
    (B : ∀ i, Finset (ZMod (q i))) :
    |(((Ico a b).filter (fun x : ℤ => (x : ZMod m) = d ∧
      ∀ i ∈ P, (x : ZMod (q i)) ∈ B i)).card : ℚ) -
      (∏ i ∈ P, ((B i).card : ℚ)) *
        (((b : ℚ) - a) / ((m : ℚ) * ∏ i ∈ P, (q i : ℚ)))| ≤
      ∏ i ∈ P, ((B i).card : ℚ) := by
  classical
  let q' : Option P → ℕ := fun i => i.elim m (fun j => q j)
  let B' : ∀ i, Finset (ZMod (q' i)) := fun i =>
    match i with
    | none => {d}
    | some j => B j
  have hq' (i : Option P) : q' i ≠ 0 := by
    cases i with
    | none => exact hm
    | some j => exact hq j j.property
  have hc' : Pairwise (fun i j => Nat.Coprime (q' i) (q' j)) := by
    intro i j hij
    cases i with
    | none =>
      cases j with
      | none => exact (hij rfl).elim
      | some j => exact hc j j.property
    | some i =>
      cases j with
      | none => exact (hc i i.property).symm
      | some j =>
        exact hpair i i.property j j.property
          (fun h => hij (congrArg some (Subtype.ext h)))
  have hfilter (x : ℤ) :
      (∀ i, (x : ZMod (q' i)) ∈ B' i) ↔
        (x : ZMod m) = d ∧ ∀ i ∈ P, (x : ZMod (q i)) ∈ B i := by
    constructor
    · intro h
      exact ⟨Finset.mem_singleton.mp (h none), fun i hi => h (some ⟨i,hi⟩)⟩
    · rintro ⟨h₀, h₁⟩ (i | ⟨i,hi⟩)
      · exact Finset.mem_singleton.mpr h₀
      · exact h₁ i hi
  have hqprod : (∏ i, (q' i : ℚ)) = (m : ℚ) * ∏ i ∈ P, (q i : ℚ) := by
    rw [Fintype.prod_option]
    change (m : ℚ) * (∏ i : P, (q i : ℚ)) = _
    exact congrArg (fun z : ℚ => (m : ℚ) * z) (Finset.prod_coe_sort (s := P) (f := fun i => (q i : ℚ)))
  have hBprod : (∏ i, ((B' i).card : ℚ)) = ∏ i ∈ P, ((B i).card : ℚ) := by
    rw [Fintype.prod_option]
    change (({d} : Finset (ZMod m)).card : ℚ) * (∏ i : P, ((B i).card : ℚ)) = _
    rw [Finset.card_singleton, Nat.cast_one, one_mul]
    exact Finset.prod_coe_sort (s := P) (f := fun i => ((B i).card : ℚ))
  simpa only [hfilter, hqprod, hBprod] using
    crtIntersectionDiscrepancy a b hab q' hq' hc' B'

end RestrictedCRT

#print axioms conditionedCRT


section ConditionedSieve

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

private theorem densityCancel (x b k j : ℚ) (hk : k ≠ 0) (hj : j ≠ 0) :
    x / (k * j) * (b * k) = x * (b / j) := by
  field_simp

private theorem densitySubtract (q b : ℚ) (hq : q ≠ 0) :
    1 - b / q = (q - b) / q := by
  field_simp

set_option maxHeartbeats 400000 in
/-- Uniform finite sieve: the error through even degree r is the sum of
    the CRT discrepancies and the first omitted Bonferroni bracket. -/
theorem conditionedSieve (a b : ℤ) (hab : a ≤ b)
    (m : ℕ) (hm : m ≠ 0) (d : ZMod m)
    (q : ι → ℕ) (hq : ∀ i, q i ≠ 0)
    (hc : ∀ i, Nat.Coprime m (q i))
    (hpair : Pairwise (fun i j => Nat.Coprime (q i) (q j)))
    (B : ∀ i, Finset (ZMod (q i))) (r : ℕ) (hr : Even r) (hpos : 0 < r) :
    let X : ℚ := ((b : ℚ) - a) / m
    let w : ι → ℚ := fun i => ((B i).card : ℚ) / q i
    let P : Finset ι := univ
    let S := (Ico a b).filter (fun x : ℤ => (x : ZMod m) = d)
    |(survivorCount S P (fun i (x : ℤ) => (x : ZMod (q i)) ∈ B i) : ℚ)
        - X * (∏ i, (1 - w i))| ≤
      X * ((∑ i, w i) ^ r / (r.factorial : ℚ)) +
        ∑ j ∈ range (r+1), ∑ J ∈ P.powersetCard j, ∏ i ∈ J, ((B i).card : ℚ) := by
  dsimp only
  let X : ℚ := ((b : ℚ) - a) / m
  let w : ι → ℚ := fun i => ((B i).card : ℚ) / q i
  let P : Finset ι := univ
  let S := (Ico a b).filter (fun x : ℤ => (x : ZMod m) = d)
  letI fV (i : ι) : Fintype (ZMod (q i)) := @ZMod.fintype (q i) ⟨hq i⟩
  let U : Finset (∀ i, ZMod (q i)) := univ
  let F := fun i (x : ℤ) => (x : ZMod (q i)) ∈ B i
  let G := fun i (x : ∀ i, ZMod (q i)) => x i ∈ B i
  let Q : ℚ := ∏ i, (q i : ℚ)
  have hQ : 0 < Q := Finset.prod_pos (fun i _ => by exact_mod_cast Nat.pos_of_ne_zero (hq i))
  have hm' : (m : ℚ) ≠ 0 := by exact_mod_cast hm
  have hX : 0 ≤ X := by
    have hx : (a : ℚ) ≤ (b : ℚ) := by exact_mod_cast hab
    exact div_nonneg (sub_nonneg.mpr hx) (by positivity)
  have modelJ (J : Finset ι) :
      X / Q * (intersectionCount U G J : ℚ) = X * ∏ i ∈ J, w i := by
    have hprod := productModelIntersection B J
    have hcast : (intersectionCount U G J : ℚ) =
      (∏ i ∈ J, ((B i).card : ℚ)) * ∏ i ∈ univ \ J, (q i : ℚ) := by
      simpa only [Int.cast_mul, Int.cast_prod, Int.cast_natCast, Nat.cast_prod, ZMod.card] using
        congrArg (fun z : ℤ => (z : ℚ)) hprod
    have hsplit : Q = (∏ i ∈ univ \ J, (q i : ℚ)) * ∏ i ∈ J, (q i : ℚ) :=
      (Finset.prod_sdiff (f := fun i => (q i : ℚ)) (subset_univ J)).symm
    have hJ : (∏ i ∈ J, (q i : ℚ)) ≠ 0 := Finset.prod_ne_zero_iff.mpr
      (fun i _ => by exact_mod_cast hq i)
    have hK : (∏ i ∈ univ \ J, (q i : ℚ)) ≠ 0 := Finset.prod_ne_zero_iff.mpr
      (fun i _ => by exact_mod_cast hq i)
    rw [hcast, hsplit, show (∏ i ∈ J, w i) =
      (∏ i ∈ J, ((B i).card : ℚ)) / ∏ i ∈ J, (q i : ℚ) from Finset.prod_div_distrib _ _]
    exact densityCancel _ _ _ _ hK hJ
  have modelS : X / Q * (survivorCount U P G : ℚ) = X * ∏ i, (1 - w i) := by
    have hprod := productModelSurvivors B
    have hcast : (survivorCount U P G : ℚ) =
        ∏ i, ((q i : ℚ) - ((B i).card : ℚ)) := by
      have hle (i : ι) : (B i).card ≤ q i := by simpa [ZMod.card] using
        (Finset.card_le_univ (B i))
      have hcst := congrArg (fun z : ℤ => (z : ℚ)) hprod
      simp only [Int.cast_prod, Int.cast_natCast, Nat.cast_prod, ZMod.card] at hcst
      refine hcst.trans (Finset.prod_congr rfl (fun i _ => ?_))
      exact Nat.cast_sub (hle i)
    have hprod' : (∏ i, (1 - w i)) = (∏ i, ((q i : ℚ) - (B i).card)) / Q := by
      change _ = (∏ i, ((q i : ℚ) - (B i).card)) / ∏ i, (q i : ℚ)
      rw [← Finset.prod_div_distrib]
      refine Finset.prod_congr rfl (fun i _ => ?_)
      have hi : (q i : ℚ) ≠ 0 := by exact_mod_cast hq i
      exact densitySubtract _ _ hi
    rw [hcast, hprod', div_mul_eq_mul_div, ← mul_div_assoc]
  have hinterval (J : Finset ι) :
      |(intersectionCount S F J : ℚ) - (X / Q) * (intersectionCount U G J : ℚ)| ≤
        ∏ i ∈ J, ((B i).card : ℚ) := by
    rw [modelJ]
    have hCRT := conditionedCRT a b hab J m hm d q (fun i _ => hq i) (fun i _ => hc i)
      (fun i _ j _ hij => hpair hij) B
    have heq : (∏ i ∈ J, ((B i).card : ℚ)) *
        (((b : ℚ) - a) / ((m : ℚ) * ∏ i ∈ J, (q i : ℚ))) = X * ∏ i ∈ J, w i := by
      dsimp [X, w]
      rw [Finset.prod_div_distrib, ← div_div]
      ring
    simpa only [heq, intersectionCount, S, F, Int.cast_natCast, Finset.filter_filter,
      and_comm] using hCRT
  have hfac : 0 < (r.factorial : ℚ) := by exact_mod_cast Nat.factorial_pos r
  have hsum : ∑ J ∈ P.powersetCard r, ∏ i ∈ J, w i ≤
      (∑ i, w i)^r / (r.factorial : ℚ) := by
    apply (le_div_iff₀ hfac).mpr
    rw [mul_comm]
    exact elementarySumBound P w (fun i _ => by dsimp [w]; positivity) r
  have hgap : X / Q * (∑ J ∈ P.powersetCard r, (intersectionCount U G J : ℚ)) ≤
      X * ((∑ i, w i)^r / (r.factorial : ℚ)) := by
    simp_rw [Finset.mul_sum, modelJ]
    rw [← Finset.mul_sum]
    exact mul_le_mul_of_nonneg_left hsum hX
  have h := transferFromFiniteModel S U P F G r hr hpos
    (X / Q) (div_nonneg hX hQ.le) (fun J => ∏ i ∈ J, ((B i).card : ℚ))
    (X * ((∑ i, w i)^r / (r.factorial : ℚ))) _
    (fun _ _ J _ => hinterval J) le_rfl hgap
  rwa [modelS] at h

end ConditionedSieve

#print axioms conditionedSieve


/-- A closed-form bound for the integer CRT error budget. -/
theorem crtBudgetBound {ι : Type*} [DecidableEq ι] (P : Finset ι)
    (v : ι → ℕ) (s : ℕ) (hs : 1 ≤ s) (hP : P.card ≤ s)
    (hv : ∀ i ∈ P, v i ≤ s) (r : ℕ) :
    (∑ j ∈ range (r+1), ∑ J ∈ P.powersetCard j, ∏ i ∈ J, (v i : ℚ)) ≤
      ((r+1 : ℕ) : ℚ) * (s : ℚ) ^ (2*r) := by
  have hs' : (1 : ℚ) ≤ s := by exact_mod_cast hs
  have hs0 : (0 : ℚ) ≤ s := by positivity
  calc
    _ ≤ ∑ j ∈ range (r+1), (s : ℚ) ^ (2*r) := by
      apply Finset.sum_le_sum
      intro j hj
      have hjr : j ≤ r := by simpa using Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
      calc
        _ ≤ ∑ J ∈ P.powersetCard j, (s : ℚ)^j := by
          apply Finset.sum_le_sum
          intro J hJ
          obtain ⟨hsub, hcard⟩ := Finset.mem_powersetCard.mp hJ
          rw [← hcard, ← Finset.prod_const]
          exact Finset.prod_le_prod (fun i _ => by positivity)
            (fun i hi => by exact_mod_cast hv i (hsub hi))
        _ ≤ (s : ℚ)^(2*r) := by
          rw [Finset.sum_const, nsmul_eq_mul, Finset.card_powersetCard]
          have hchoose : ((P.card.choose j : ℕ) : ℚ) ≤ (s : ℚ)^j := by
            exact_mod_cast (Nat.choose_le_pow P.card j).trans (Nat.pow_le_pow_left hP j)
          calc
            _ ≤ (s : ℚ)^j * (s : ℚ)^j := mul_le_mul_of_nonneg_right hchoose (pow_nonneg hs0 _)
            _ = (s : ℚ)^(2*j) := by rw [← pow_add]; congr 1; omega
            _ ≤ _ := pow_le_pow_right₀ hs' (by omega)
    _ = _ := by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]

#print axioms crtBudgetBound

/-- Once the later losses are smaller than the surviving mass, there is a
    common survivor. The event families may have completely different bounds. -/
theorem survivorAfterTwoLosses {Ω ι κ : Type*} [DecidableEq Ω]
    (S : Finset Ω) (P : Finset ι) (R : Finset κ)
    (F : ι → Finset Ω) (G : κ → Finset Ω)
    (f : ι → ℚ) (g : κ → ℚ)
    (hf : ∀ i ∈ P, ((F i).card : ℚ) ≤ f i)
    (hg : ∀ i ∈ R, ((G i).card : ℚ) ≤ g i)
    (hS : ∑ i ∈ P, f i + ∑ i ∈ R, g i < (S.card : ℚ)) :
    ∃ x ∈ S, (∀ i ∈ P, x ∉ F i) ∧ ∀ i ∈ R, x ∉ G i := by
  classical
  let bad := P.biUnion F ∪ R.biUnion G
  have hP : ((P.biUnion F).card : ℚ) ≤ ∑ i ∈ P, f i := by
    calc
      _ ≤ ∑ i ∈ P, ((F i).card : ℚ) := by exact_mod_cast Finset.card_biUnion_le
      _ ≤ _ := Finset.sum_le_sum hf
  have hR : ((R.biUnion G).card : ℚ) ≤ ∑ i ∈ R, g i := by
    calc
      _ ≤ ∑ i ∈ R, ((G i).card : ℚ) := by exact_mod_cast Finset.card_biUnion_le
      _ ≤ _ := Finset.sum_le_sum hg
  have hbad : (bad.card : ℚ) ≤ ((P.biUnion F).card : ℚ) + ((R.biUnion G).card : ℚ) := by
    exact_mod_cast (Finset.card_union_le (s := P.biUnion F) (t := R.biUnion G))
  have hlt : bad.card < S.card := by exact_mod_cast (show (bad.card : ℚ) < S.card by linarith)
  have hnot : ¬ S ⊆ bad := fun h => (not_le_of_gt hlt) (Finset.card_le_card h)
  obtain ⟨x,hx,hn⟩ := Finset.not_subset.mp hnot
  refine ⟨x,hx,?_,?_⟩
  · intro i hi hxi
    exact hn (Finset.mem_union_left _ (Finset.mem_biUnion.mpr ⟨i,hi,hxi⟩))
  · intro i hi hxi
    exact hn (Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨i,hi,hxi⟩))

#print axioms survivorAfterTwoLosses
end SquarefreeThreshold
