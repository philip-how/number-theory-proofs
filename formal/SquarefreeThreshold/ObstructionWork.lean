import SquarefreeThreshold
import Mathlib.NumberTheory.Bertrand
import Mathlib.Order.OrderIsoNat

open scoped BigOperators
open Finset

set_option maxHeartbeats 250000

namespace ObstructionWork

/-- A single CRT column cycles through the nonzero residues of each modulus. -/
def columnResidue (j q : ℕ) : ℕ := j % (q - 1) + 1

theorem columnResidue_bounds {j q : ℕ} (hq : 1 < q) :
    0 < columnResidue j q ∧ columnResidue j q < q := by
  have h : j % (q - 1) < q - 1 := Nat.mod_lt _ (by omega)
  unfold columnResidue
  omega

theorem columnResidue_hits {r q : ℕ} (hr : 0 < r) (hrq : r < q) :
    columnResidue (r - 1) q = r := by
  unfold columnResidue
  rw [Nat.mod_eq_of_lt (show r - 1 < q - 1 by omega)]
  omega

/-- The number of representatives for a whole prime block is at most the
largest squared modulus; it is not the product of the squared moduli. -/
theorem buildBlockCover (P : Finset ℕ) (U L H : ℕ)
    (modBound : ∀ p ∈ P, p ^ 2 ≤ U)
    (representative : ∀ j < U, ∃ a : ℕ, L < a ∧ a < H ∧ Squarefree a ∧
      ∀ p ∈ P, a % p ^ 2 = columnResidue j (p ^ 2)) :
    ∃ S : Finset ℕ, S.card ≤ U ∧
      (∀ a ∈ S, L < a ∧ a < H ∧ Squarefree a) ∧
      (∀ p ∈ P, ∀ r : ℕ, 0 < r → r < p ^ 2 →
        ∃ a ∈ S, a % p ^ 2 = r) := by
  classical
  have rep (j : Fin U) : ∃ a : ℕ, L < a ∧ a < H ∧ Squarefree a ∧
        ∀ p ∈ P, a % p ^ 2 = columnResidue j (p ^ 2) :=
    representative j j.isLt
  choose a ha using rep
  refine ⟨Finset.univ.image a, ?_, ?_, ?_⟩
  · exact Finset.card_image_le.trans (by simp)
  · intro v hv
    obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hv
    exact ⟨(ha j).1,(ha j).2.1,(ha j).2.2.1⟩
  · intro p hp r hr hlt
    let j : Fin U := ⟨r - 1, by have hb := modBound p hp; omega⟩
    exact ⟨a j, Finset.mem_image_of_mem _ (Finset.mem_univ _),
      ((ha j).2.2.2 p hp).trans (columnResidue_hits hr hlt)⟩

/-- Union of the block representatives at a fixed scale. -/
theorem combineBlockCovers {ι : Type*} [DecidableEq ι] (I : Finset ι)
    (P : ι → Finset ℕ) (U L H : ℕ)
    (h : ∀ i ∈ I, ∃ S : Finset ℕ, S.card ≤ U ∧
      (∀ a ∈ S, L < a ∧ a < H ∧ Squarefree a) ∧
      (∀ p ∈ P i, ∀ r : ℕ, 0 < r → r < p ^ 2 →
        ∃ a ∈ S, a % p ^ 2 = r)) :
    ∃ S : Finset ℕ, S.card ≤ I.card * U ∧
      (∀ a ∈ S, L < a ∧ a < H ∧ Squarefree a) ∧
      (∀ p ∈ I.biUnion P, ∀ r : ℕ, 0 < r → r < p ^ 2 →
        ∃ a ∈ S, a % p ^ 2 = r) := by
  classical
  let S (i : ι) : Finset ℕ := if hi : i ∈ I then Classical.choose (h i hi) else ∅
  have hS (i) (hi : i ∈ I) := Classical.choose_spec (h i hi)
  have hSi (i) (hi : i ∈ I) : S i = Classical.choose (h i hi) := dif_pos hi
  refine ⟨I.biUnion S, ?_, ?_, ?_⟩
  · calc
      (I.biUnion S).card ≤ ∑ i ∈ I, (S i).card := Finset.card_biUnion_le
      _ ≤ ∑ _i ∈ I, U := Finset.sum_le_sum (fun i hi => hSi i hi ▸ (hS i hi).1)
      _ = I.card * U := by simp [Nat.mul_comm]
  · intro a ha
    obtain ⟨i, hi, ha⟩ := Finset.mem_biUnion.mp ha
    exact (hS i hi).2.1 a (hSi i hi ▸ ha)
  · intro p hp r hr hlt
    obtain ⟨i, hi, hp⟩ := Finset.mem_biUnion.mp hp
    obtain ⟨a, ha, hrem⟩ := (hS i hi).2.2 p hp r hr hlt
    exact ⟨a, Finset.mem_biUnion.mpr ⟨i,hi,(hSi i hi).symm ▸ ha⟩, hrem⟩

#print axioms buildBlockCover
#print axioms combineBlockCovers

private theorem coprimeSquares {p q : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hne : p ≠ q) : (p ^ 2).Coprime (q ^ 2) :=
  (((Nat.coprime_primes hp hq).2 hne).pow 2 2)

noncomputable def columnCandidates (a b : ℤ) (P : Finset ℕ) (r : ℕ → ℕ) : Finset ℤ :=
  (Ico a b).filter (fun x : ℤ => ∀ p ∈ P, (x : ZMod (p ^ 2)) = (r p : ZMod (p ^ 2)))

private theorem columnDiscrepancy (a b : ℤ) (hab : a ≤ b)
    (P : Finset ℕ) (hp : ∀ p ∈ P, p.Prime) (r : ℕ → ℕ) :
    |((columnCandidates a b P r).card : ℚ) -
      ((b : ℚ) - a) / (∏ p ∈ P, ((p ^ 2 : ℕ) : ℚ))| ≤ 1 := by
  let F (p : ℕ) : Finset (ZMod (p ^ 2)) := {(r p : ZMod (p ^ 2))}
  have hq (p) (h : p ∈ P) : p ^ 2 ≠ 0 := pow_ne_zero _ (hp p h).ne_zero
  have hadd (i) (hi : i ∈ P) (j) (hj : j ∈ P) (hne : i ≠ j) :=
    coprimeSquares (hp i hi) (hp j hj) hne
  have hone (x : ℤ) : (x : ZMod 1) = 0 := Subsingleton.elim _ _
  simpa [F, columnCandidates, hone] using
    (SquarefreeThreshold.conditionedCRT a b hab P 1 (by decide) (0 : ZMod 1)
      (fun p => p ^ 2) hq (fun p _ => Nat.coprime_one_left _) hadd F)

private noncomputable def badColumn (a b : ℤ) (P : Finset ℕ) (r : ℕ → ℕ) (l : ℕ) : Finset ℤ :=
  (columnCandidates a b P r).filter (fun x : ℤ => (x : ZMod (l ^ 2)) = 0)

private theorem badColumnDiscrepancy (a b : ℤ) (hab : a ≤ b)
    (P : Finset ℕ) (hp : ∀ p ∈ P, p.Prime) (r : ℕ → ℕ)
    (l : ℕ) (hl : l.Prime) (hnp : l ∉ P) :
    |((badColumn a b P r l).card : ℚ) -
      ((b : ℚ) - a) / (((l ^ 2 : ℕ) : ℚ) * ∏ p ∈ P, ((p ^ 2 : ℕ) : ℚ))| ≤ 1 := by
  let F (p : ℕ) : Finset (ZMod (p ^ 2)) := {(r p : ZMod (p ^ 2))}
  have hq (p) (h : p ∈ P) : p ^ 2 ≠ 0 := pow_ne_zero _ (hp p h).ne_zero
  have hadd (i) (hi : i ∈ P) (j) (hj : j ∈ P) (hne : i ≠ j) :=
    coprimeSquares (hp i hi) (hp j hj) hne
  have hc (i) (hi : i ∈ P) : (l ^ 2).Coprime (i ^ 2) :=
    coprimeSquares hl (hp i hi) (fun h => hnp (h ▸ hi))
  simpa [badColumn, columnCandidates, Finset.filter_filter, F, and_assoc, and_left_comm, and_comm] using
    (SquarefreeThreshold.conditionedCRT a b hab P (l ^ 2) (pow_ne_zero _ hl.ne_zero)
      (0 : ZMod (l ^ 2)) (fun p => p ^ 2) hq hc hadd F)

set_option maxHeartbeats 900000 in
/-- Exact finite interval lemma; only the harmonic and size margins remain
as numerical hypotheses. R collects the possible external prime divisors. -/
theorem squarefreeCRTRepresentative (a b : ℤ) (ha : 1 ≤ a) (hab : a ≤ b)
    (P R : Finset ℕ) (hp : ∀ p ∈ P, p.Prime)
    (hR : ∀ l ∈ R, l.Prime ∧ l ∉ P)
    (hcut : ∀ l, l.Prime → l ∉ P → ((l ^ 2 : ℕ) : ℤ) < b → l ∈ R)
    (r : ℕ → ℕ) (hr : ∀ p ∈ P, 0 < r p ∧ r p < p ^ 2)
    (hsum : (∑ l ∈ R, (1 : ℚ) / ((l ^ 2 : ℕ) : ℚ)) ≤ 3 / 4)
    (hMargin : (R.card : ℚ) + 1 <
      (((b : ℚ) - a) / (∏ p ∈ P, ((p ^ 2 : ℕ) : ℚ))) / 4) :
    ∃ v : ℕ, a ≤ (v : ℤ) ∧ (v : ℤ) < b ∧ Squarefree v ∧
      ∀ p ∈ P, v % p ^ 2 = r p := by
  classical
  let M : ℚ := ((b : ℚ) - a) / (∏ p ∈ P, ((p ^ 2 : ℕ) : ℚ))
  have hM : 0 ≤ M := by
    apply div_nonneg (sub_nonneg.mpr (by exact_mod_cast hab))
    exact Finset.prod_nonneg fun _ _ => Nat.cast_nonneg' _
  have hbad (l) (hl : l ∈ R) :
      ((badColumn a b P r l).card : ℚ) ≤ M * (1 / ((l ^ 2 : ℕ) : ℚ)) + 1 := by
    have he := (abs_le.mp (badColumnDiscrepancy a b hab P hp r l
      (hR l hl).1 (hR l hl).2)).2
    have hEq : ((b : ℚ) - a) / (((l ^ 2 : ℕ) : ℚ) * ∏ p ∈ P, ((p ^ 2 : ℕ) : ℚ)) =
        M * (1 / ((l ^ 2 : ℕ) : ℚ)) := by
      dsimp [M]
      rw [mul_comm (((l ^ 2 : ℕ) : ℚ)) _, ← div_div, div_eq_mul_inv _ (((l ^ 2 : ℕ) : ℚ)), one_div]
    rw [hEq] at he
    linarith
  have hcard : ((columnCandidates a b P r).card : ℚ) ≥ M - 1 := by
    have he := (abs_le.mp (columnDiscrepancy a b hab P hp r)).1
    change -1 ≤ ((columnCandidates a b P r).card : ℚ) - M at he
    linarith
  have hexists : ∃ x ∈ columnCandidates a b P r, Squarefree x.toNat := by
    by_contra! hnone
    have hsub : columnCandidates a b P r ⊆ R.biUnion (badColumn a b P r) := by
      intro x hx
      have hxb := Finset.mem_Ico.mp (Finset.mem_filter.mp hx).1
      have hxnonneg : 0 ≤ x := by omega
      have hxint : (x.toNat : ℤ) = x := Int.toNat_of_nonneg hxnonneg
      have hxpos : 0 < x.toNat := by omega
      obtain ⟨l, hl, hd⟩ : ∃ l : ℕ, l.Prime ∧ l ^ 2 ∣ x.toNat := by
        simpa only [Nat.squarefree_iff_prime_squarefree, not_forall, not_not,
          exists_prop, pow_two] using hnone x hx
      have hxl : (x : ZMod (l ^ 2)) = 0 := by
        rw [← hxint, Int.cast_natCast, ZMod.natCast_eq_zero_iff]
        exact hd
      have hnl : l ∉ P := by
        intro hmem
        have hz := (Finset.mem_filter.mp hx).2 l hmem
        rw [hxl, eq_comm, ZMod.natCast_eq_zero_iff] at hz
        exact (not_le_of_gt (hr l hmem).2) (Nat.le_of_dvd (hr l hmem).1 hz)
      have hpow : ((l ^ 2 : ℕ) : ℤ) < b := by
        have hdle : l ^ 2 ≤ x.toNat := Nat.le_of_dvd hxpos hd
        have hdc : ((l ^ 2 : ℕ) : ℤ) ≤ (x.toNat : ℤ) := by exact_mod_cast hdle
        omega
      exact Finset.mem_biUnion.mpr ⟨l,hcut l hl hnl hpow,Finset.mem_filter.mpr ⟨hx,hxl⟩⟩
    have hLE : ((columnCandidates a b P r).card : ℚ) ≤
        ∑ l ∈ R, ((badColumn a b P r l).card : ℚ) := by
      exact_mod_cast (Finset.card_le_card hsub).trans Finset.card_biUnion_le
    have hLoss : (∑ l ∈ R, ((badColumn a b P r l).card : ℚ)) ≤
        M * (3 / 4) + (R.card : ℚ) := by
      calc
        _ ≤ ∑ l ∈ R, (M * (1 / ((l ^ 2 : ℕ) : ℚ)) + 1) := Finset.sum_le_sum hbad
        _ = M * (∑ l ∈ R, (1 : ℚ) / ((l ^ 2 : ℕ) : ℚ)) + R.card := by
          rw [Finset.sum_add_distrib, Finset.mul_sum]
          simp
        _ ≤ _ := add_le_add_left (mul_le_mul_of_nonneg_left hsum hM) _
    change (R.card : ℚ) + 1 < M / 4 at hMargin
    linarith
  obtain ⟨x,hx,hs⟩ := hexists
  have hxb := Finset.mem_Ico.mp (Finset.mem_filter.mp hx).1
  have hxnonneg : 0 ≤ x := by omega
  have hxint : (x.toNat : ℤ) = x := Int.toNat_of_nonneg hxnonneg
  refine ⟨x.toNat, by omega, by omega, hs, ?_⟩
  intro p h
  have hm := (Finset.mem_filter.mp hx).2 p h
  rw [← hxint, Int.cast_natCast, ZMod.natCast_eq_natCast_iff] at hm
  change x.toNat % p ^ 2 = r p % p ^ 2 at hm
  exact hm.trans (Nat.mod_eq_of_lt (hr p h).2)

#print axioms squarefreeCRTRepresentative

private theorem sumSquaresTelescoping (n : ℕ) :
    (∑ i ∈ range n, (1 : ℚ) / ((i : ℚ) + 3) ^ 2) ≤
      1 / 2 - 1 / ((n : ℚ) + 2) := by
  induction n with
  | zero => norm_num
  | succ n ih =>
    rw [Finset.sum_range_succ, Nat.cast_succ]
    have hn : (0 : ℚ) ≤ n := Nat.cast_nonneg' _
    have hx : (0 : ℚ) < (n : ℚ) + 2 := by positivity
    have hy : (0 : ℚ) < (n : ℚ) + 3 := by positivity
    have hstep : (1 : ℚ) / ((n : ℚ) + 3)^2 ≤
        1 / ((n : ℚ) + 2) - 1 / ((n : ℚ) + 3) := by
      rw [div_sub_div _ _ hx.ne' hy.ne']
      apply (div_le_div_iff₀ (by positivity : (0 : ℚ) < ((n : ℚ) + 3)^2)
        (mul_pos hx hy)).mpr
      ring_nf
      nlinarith
    convert add_le_add ih hstep using 1 <;> ring

/-- Uniform elementary upper bound for any finite sub-sum of reciprocal
squares starting at 2. No zeta evaluation or prime number theorem is used. -/
theorem sumInverseSquaresOfFinset (R : Finset ℕ) (hR : ∀ l ∈ R, 2 ≤ l) :
    (∑ l ∈ R, (1 : ℚ) / ((l ^ 2 : ℕ) : ℚ)) ≤ 3 / 4 := by
  classical
  let R' := R.erase 2
  have h3 (l) (hl : l ∈ R') : 3 ≤ l := by
    have h₂ := hR l (Finset.mem_erase.mp hl).2
    have hn := (Finset.mem_erase.mp hl).1
    omega
  let T := R'.image (fun l => l - 3)
  have hT : (∑ l ∈ R', (1 : ℚ) / ((l ^ 2 : ℕ) : ℚ)) =
      ∑ i ∈ T, (1 : ℚ) / ((i : ℚ) + 3)^2 := by
    unfold T
    rw [Finset.sum_image]
    · refine Finset.sum_congr rfl fun l hl => ?_
      rw [Nat.cast_pow, Nat.cast_sub (h3 l hl)]
      push_cast
      ring
    · intro u hu v hv heq
      have hu := h3 u hu
      have hv := h3 v hv
      change u - 3 = v - 3 at heq
      omega
  have hTsub : T ⊆ range (T.sup id + 1) := by
    intro i hi
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi))
  have hsumT : (∑ i ∈ T, (1 : ℚ) / ((i : ℚ) + 3)^2) ≤ 1 / 2 := by
    calc
      _ ≤ ∑ i ∈ range (T.sup id + 1), (1 : ℚ) / ((i : ℚ) + 3)^2 :=
        Finset.sum_le_sum_of_subset_of_nonneg hTsub (fun i _ _ => by positivity)
      _ ≤ 1 / 2 - 1 / (((T.sup id + 1 : ℕ) : ℚ) + 2) := sumSquaresTelescoping _
      _ ≤ 1 / 2 := sub_le_self _ (by positivity)
  have hsumR' : (∑ l ∈ R', (1 : ℚ) / ((l ^ 2 : ℕ) : ℚ)) ≤ 1 / 2 :=
    hT.symm ▸ hsumT
  by_cases ht : 2 ∈ R
  · have he := Finset.sum_erase_add (s := R) (f := fun l => (1 : ℚ) / ((l ^ 2 : ℕ) : ℚ)) ht
    norm_num at he
    simp only [one_div, Nat.cast_pow, R'] at hsumR' ⊢
    linarith
  · have hsame : R' = R := Finset.erase_eq_of_notMem ht
    rw [hsame] at hsumR'
    linarith

#print axioms sumInverseSquaresOfFinset

set_option maxHeartbeats 500000 in
/-- A concrete interval allowance proves the existence of the whole block
cover. The fourth-power scale avoids rounding of square and fourth roots. -/
theorem squarefreeBlockCoverOfProd (P : Finset ℕ) (U y : ℕ) (hy : 16 ≤ y)
    (hp : ∀ p ∈ P, p.Prime) (hU : ∀ p ∈ P, p ^ 2 ≤ U)
    (hprod : (∏ p ∈ P, p ^ 2) ≤ y) :
    ∃ S : Finset ℕ, S.card ≤ U ∧
      (∀ a ∈ S, y ^ 4 / 2 < a ∧ a < y ^ 4 ∧ Squarefree a) ∧
      (∀ p ∈ P, ∀ r : ℕ, 0 < r → r < p ^ 2 →
        ∃ a ∈ S, a % p ^ 2 = r) := by
  classical
  let x : ℕ := y ^ 4
  let a : ℤ := ((x / 2 + 1 : ℕ) : ℤ)
  let b : ℤ := x
  let R := (range (y ^ 2 + 1)).filter (fun p => p.Prime ∧ p ∉ P)
  have hxpos : 0 < x := by dsimp [x]; positivity
  have hab : a ≤ b := by
    have h := Nat.div_lt_self hxpos (by norm_num : 1 < 2)
    dsimp [a,b]
    exact_mod_cast (show x / 2 + 1 ≤ x by omega)
  have ha : 1 ≤ a := by dsimp [a]; exact_mod_cast (show 1 ≤ x / 2 + 1 by omega)
  have hR (l) (hl : l ∈ R) : l.Prime ∧ l ∉ P := (mem_filter.mp hl).2
  have hcut (l) (hl : l.Prime) (hn : l ∉ P) (hh : ((l ^ 2 : ℕ) : ℤ) < b) :
      l ∈ R := by
    apply Finset.mem_filter.mpr
    refine ⟨mem_range.mpr ?_, hl, hn⟩
    change ((l ^ 2 : ℕ) : ℤ) < (x : ℤ) at hh
    have hlt : l ^ 2 < x := by exact_mod_cast hh
    have h : l ≤ y ^ 2 := by
      by_contra! h
      have hc : (y ^ 2) ^ 2 ≤ l ^ 2 := Nat.pow_le_pow_left h.le 2
      have he : (y ^ 2) ^ 2 = x := by dsimp [x]; ring
      omega
    omega
  have hsum := sumInverseSquaresOfFinset R (fun p h => (hR p h).1.two_le)
  have hRcard : R.card ≤ y ^ 2 + 1 := by
    exact (Finset.card_filter_le _ _).trans_eq (Finset.card_range _)
  have hQ : (0 : ℚ) < ∏ p ∈ P, ((p ^ 2 : ℕ) : ℚ) := by
    apply Finset.prod_pos
    intro p h
    exact_mod_cast (pow_pos (hp p h).pos 2)
  have hQle : (∏ p ∈ P, ((p ^ 2 : ℕ) : ℚ)) ≤ (y : ℚ) := by
    exact_mod_cast hprod
  have hRat : (16 : ℚ) ≤ y := by exact_mod_cast hy
  have hlen : (y : ℚ)^4 / 2 - 1 ≤ ((b : ℚ) - a) := by
    have hd : x / 2 * 2 ≤ x := Nat.div_mul_le_self x 2
    have hd' : ((x / 2 : ℕ) : ℚ) * 2 ≤ (x : ℚ) := by exact_mod_cast hd
    simp only [a,b, Int.cast_add, Int.cast_one, Int.cast_natCast, Nat.cast_add, Nat.cast_one]
    have hxQ : (x : ℚ) = (y : ℚ)^4 := by simp [x]
    rw [← hxQ]
    linarith
  have hMargin : (R.card : ℚ) + 1 <
      (((b : ℚ) - a) / (∏ p ∈ P, ((p ^ 2 : ℕ) : ℚ))) / 4 := by
    rw [div_div]
    apply (lt_div_iff₀ (mul_pos hQ (by norm_num))).2
    have hRc : (R.card : ℚ) + 1 ≤ (y : ℚ)^2 + 2 := by
      have hc : (R.card : ℚ) ≤ (y : ℚ)^2 + 1 := by exact_mod_cast hRcard
      linarith
    have hmain : ((R.card : ℚ) + 1) *
        ((∏ p ∈ P, ((p ^ 2 : ℕ) : ℚ)) * 4) ≤ ((y : ℚ)^2 + 2) * ((y : ℚ) * 4) :=
      mul_le_mul hRc (mul_le_mul_of_nonneg_right hQle (by norm_num))
        (by positivity) (by positivity)
    have hsmall : ((y : ℚ)^2 + 2) * ((y : ℚ) * 4) < (y : ℚ)^4 / 2 - 1 := by
      have hy3 : (0 : ℚ) ≤ (y : ℚ)^3 := by positivity
      have hh := mul_nonneg (show (0 : ℚ) ≤ (y : ℚ) - 16 by linarith) hy3
      have hh' := mul_nonneg (show (0 : ℚ) ≤ (y : ℚ) - 16 by linarith)
        (show (0 : ℚ) ≤ (y : ℚ)^2 + 16 * (y : ℚ) + 256 by positivity)
      have hh'' := mul_nonneg (show (0 : ℚ) ≤ (y : ℚ) - 16 by linarith)
        (show (0 : ℚ) ≤ (y : ℚ)^2 + 16 * (y : ℚ) + 254 by positivity)
      nlinarith only [hh, hh'']
    exact hmain.trans_lt (hsmall.trans_le hlen)
  apply buildBlockCover P U (y ^ 4 / 2) (y ^ 4) hU
  intro j _
  have hrs (p) (h : p ∈ P) :
      0 < columnResidue j (p ^ 2) ∧ columnResidue j (p ^ 2) < p ^ 2 := by
    apply columnResidue_bounds
    have h₂ := (hp p h).two_le
    nlinarith
  obtain ⟨v,hv,hvx,hsf,hr⟩ := squarefreeCRTRepresentative a b ha hab P R hp hR hcut
    (fun p => columnResidue j (p ^ 2)) hrs hsum hMargin
  change ((x / 2 + 1 : ℕ) : ℤ) ≤ (v : ℤ) at hv
  have hv' : x / 2 + 1 ≤ v := by exact_mod_cast hv
  change (v : ℤ) < (x : ℤ) at hvx
  have hvx' : v < x := by exact_mod_cast hvx
  exact ⟨v, by omega, hvx', hsf, hr⟩

#print axioms squarefreeBlockCoverOfProd

/-- Multiplicative greedy packing. Current block has product at most s²;
each closed block has product greater than s, which controls their number. -/
theorem packBlocks {ι : Type*} [DecidableEq ι] (P : Finset ι) (q : ι → ℕ) (s : ℕ)
    (hs : 1 ≤ s) (hsmall : ∀ p ∈ P, 1 ≤ q p ∧ q p ≤ s) :
    ∃ (R : Finset ι) (L : List (Finset ι)),
      R ⊆ P ∧ (∀ V ∈ L, V ⊆ P) ∧
      (∀ p ∈ P, p ∈ R ∨ ∃ V ∈ L, p ∈ V) ∧
      (∏ p ∈ R, q p) ≤ s ^ 2 ∧
      (∀ V ∈ L, s < (∏ p ∈ V, q p) ∧ (∏ p ∈ V, q p) ≤ s ^ 2) ∧
      (∏ p ∈ P, q p) = (∏ p ∈ R, q p) * (L.map (fun V => ∏ p ∈ V, q p)).prod := by
  classical
  induction P using Finset.induction_on with
  | empty =>
    exact ⟨∅, [], by simp, by simp, by simp, by simp [one_le_pow₀ hs],
      by simp, by simp⟩
  | @insert p P hnp ih =>
    have hs' (i) (hi : i ∈ P) := hsmall i (Finset.mem_insert_of_mem hi)
    obtain ⟨R,L,hRP,hLP,hcov,hR,hLs,heq⟩ := ih hs'
    have hp := hsmall p (Finset.mem_insert_self _ _)
    have hnpR : p ∉ R := fun h => hnp (hRP h)
    by_cases hfit : q p * (∏ i ∈ R, q i) ≤ s ^ 2
    · refine ⟨insert p R, L, ?_, ?_, ?_, ?_, hLs, ?_⟩
      · intro i hi
        rcases Finset.mem_insert.mp hi with (rfl | hi)
        · exact Finset.mem_insert_self _ _
        · exact Finset.mem_insert_of_mem (hRP hi)
      · exact fun V hV i hi => Finset.mem_insert_of_mem (hLP V hV hi)
      · intro i hi
        rcases Finset.mem_insert.mp hi with (rfl | hi)
        · exact Or.inl (Finset.mem_insert_self _ _)
        · exact (hcov i hi).imp (fun h => Finset.mem_insert_of_mem h) id
      · rwa [Finset.prod_insert hnpR]
      · rw [Finset.prod_insert hnp, Finset.prod_insert hnpR, heq, mul_assoc]
    · have hclose : s < ∏ i ∈ R, q i := by
        by_contra! h
        apply hfit
        simpa [pow_two] using Nat.mul_le_mul hp.2 h
      refine ⟨{p}, R :: L, by simp, ?_, ?_, ?_, ?_, ?_⟩
      · intro V hV i hi
        rcases List.mem_cons.mp hV with (rfl | hV)
        · exact Finset.mem_insert_of_mem (hRP hi)
        · exact Finset.mem_insert_of_mem (hLP V hV hi)
      · intro i hi
        rcases Finset.mem_insert.mp hi with (rfl | hi)
        · simp
        · rcases hcov i hi with (h | ⟨V,hV,h⟩)
          · exact Or.inr ⟨R, by simp, h⟩
          · exact Or.inr ⟨V, List.mem_cons_of_mem _ hV, h⟩
      · simpa using hp.2.trans (by simpa [pow_two] using Nat.le_mul_of_pos_left s (by omega : 0 < s))
      · intro V hV
        rcases List.mem_cons.mp hV with (rfl | hV)
        · exact ⟨hclose,hR⟩
        · exact hLs V hV
      · rw [Finset.prod_insert hnp, Finset.prod_singleton, heq, List.map_cons, List.prod_cons]

theorem packClosedBound {ι : Type*} [DecidableEq ι] {R : Finset ι} {L : List (Finset ι)}
    {P : Finset ι} {q : ι → ℕ} {s K : ℕ} (hs : 1 < s)
    (hsmall : ∀ p ∈ P, 1 ≤ q p) (hR : R ⊆ P)
    (hL : ∀ V ∈ L, s < ∏ p ∈ V, q p)
    (hprod : (∏ p ∈ P, q p) = (∏ p ∈ R, q p) * (L.map (fun V => ∏ p ∈ V, q p)).prod)
    (hB : (∏ p ∈ P, q p) ≤ s ^ K) :
    L.length ≤ K := by
  have hpow : s ^ L.length ≤ (L.map (fun V => ∏ p ∈ V, q p)).prod := by
    clear hprod hB
    induction L with
    | nil => simp
    | cons V L ih =>
      rw [List.length_cons, pow_succ', List.map_cons, List.prod_cons]
      exact Nat.mul_le_mul (hL V (by simp)).le (ih fun W hW => hL W (by simp [hW]))
  have h₁ : 1 ≤ ∏ p ∈ R, q p :=
    Finset.one_le_prod' fun p hp => hsmall p (hR hp)
  have h₂ : s ^ L.length ≤ s ^ K := by
    calc
      _ ≤ (L.map (fun V => ∏ p ∈ V, q p)).prod := hpow
      _ = 1 * (L.map (fun V => ∏ p ∈ V, q p)).prod := by simp
      _ ≤ (∏ p ∈ R, q p) * (L.map (fun V => ∏ p ∈ V, q p)).prod :=
        Nat.mul_le_mul_right _ h₁
      _ ≤ _ := hprod ▸ hB
  exact (pow_le_pow_iff_right₀ hs).mp h₂

#print axioms packBlocks
#print axioms packClosedBound

private theorem combineListCovers (L : List (Finset ℕ)) (U a b : ℕ)
    (h : ∀ P ∈ L, ∃ S : Finset ℕ, S.card ≤ U ∧
      (∀ x ∈ S, a < x ∧ x < b ∧ Squarefree x) ∧
      (∀ p ∈ P, ∀ r : ℕ, 0 < r → r < p ^ 2 →
        ∃ x ∈ S, x % p ^ 2 = r)) :
    ∃ S : Finset ℕ, S.card ≤ L.length * U ∧
      (∀ x ∈ S, a < x ∧ x < b ∧ Squarefree x) ∧
      (∀ P ∈ L, ∀ p ∈ P, ∀ r : ℕ, 0 < r → r < p ^ 2 →
        ∃ x ∈ S, x % p ^ 2 = r) := by
  induction L with
  | nil => exact ⟨∅, by simp, by simp, by simp⟩
  | cons P L ih =>
    obtain ⟨S,hS,hSa,hSp⟩ := h P (by simp)
    obtain ⟨T,hT,hTa,hTp⟩ := ih fun Q hQ => h Q (List.mem_cons_of_mem _ hQ)
    refine ⟨S ∪ T, ?_, ?_, ?_⟩
    · calc
        _ ≤ S.card + T.card := Finset.card_union_le _ _
        _ ≤ U + L.length * U := Nat.add_le_add hS hT
        _ = _ := by rw [List.length_cons, add_mul, one_mul, add_comm U]
    · intro v hv
      rcases Finset.mem_union.mp hv with (h | h)
      · exact hSa v h
      · exact hTa v h
    · intro Q hQ p hp r hr hlt
      rcases List.mem_cons.mp hQ with (rfl | hQ)
      · obtain ⟨v,hv,he⟩ := hSp p hp r hr hlt
        exact ⟨v,Finset.mem_union_left _ hv,he⟩
      · obtain ⟨v,hv,he⟩ := hTp Q hQ p hp r hr hlt
        exact ⟨v,Finset.mem_union_right _ hv,he⟩

/-- Entire scale cover, with prime product constraints separate from the
greedy packing and squarefree residue selection. -/
theorem coverScale (P : Finset ℕ) (s U K : ℕ) (hs : 4 ≤ s)
    (hp : ∀ p ∈ P, p.Prime) (hU : ∀ p ∈ P, p ^ 2 ≤ U)
    (hsmall : ∀ p ∈ P, p ^ 2 ≤ s) (hprod : (∏ p ∈ P, p ^ 2) ≤ s ^ K) :
    ∃ S : Finset ℕ, S.card ≤ (K+1) * U ∧
      (∀ a ∈ S, s ^ 8 / 2 < a ∧ a < s ^ 8 ∧ Squarefree a) ∧
      (∀ p ∈ P, ∀ r : ℕ, 0 < r → r < p ^ 2 →
        ∃ a ∈ S, a % p ^ 2 = r) := by
  have hpos (p) (h : p ∈ P) : 1 ≤ p ^ 2 := pow_pos (hp p h).pos 2
  obtain ⟨R,L,hRP,hLP,hcov,hR,hL,he⟩ :=
    packBlocks P (fun p => p ^ 2) s (by omega) (fun p h => ⟨hpos p h,hsmall p h⟩)
  have hlength : L.length ≤ K :=
    packClosedBound (by omega : 1 < s) hpos hRP (fun V h => (hL V h).1) he hprod
  have hsub (V) (h : V ∈ R :: L) : V ⊆ P := by
    rcases List.mem_cons.mp h with (rfl | h)
    · exact hRP
    · exact hLP V h
  have hmul (V) (h : V ∈ R :: L) : (∏ p ∈ V,p ^ 2) ≤ s ^ 2 := by
    rcases List.mem_cons.mp h with (rfl | h)
    · exact hR
    · exact (hL V h).2
  have hsy : 16 ≤ s ^ 2 := by nlinarith
  have h8 : (s ^ 2)^4 = s ^ 8 := by ring
  have hone (V) (h : V ∈ R :: L) :=
    squarefreeBlockCoverOfProd V U (s ^ 2) hsy (fun p hp' => hp p (hsub V h hp'))
      (fun p hp' => hU p (hsub V h hp')) (hmul V h)
  simp only [h8] at hone
  obtain ⟨S,hsS,hsV,hsP⟩ := combineListCovers (R :: L) U (s ^ 8 / 2) (s ^ 8) hone
  refine ⟨S, hsS.trans (Nat.mul_le_mul_right U (by simpa using hlength)), hsV, ?_⟩
  intro p hp' r hr hlt
  rcases hcov p hp' with (h | ⟨V,hV,hm⟩)
  · exact hsP R (by simp) p h r hr hlt
  · exact hsP V (List.mem_cons_of_mem _ hV) p hm r hr hlt

#print axioms coverScale

open scoped Nat.Prime

private theorem centralBinom_le_primorial_mul_small (n : ℕ) (hn : 0 < n) :
    n.centralBinom ≤ (2*n) ^ (2*n).sqrt * primorial (2*n) := by
  let P := (range (2*n+1)).filter Nat.Prime
  let f (p : ℕ) := p ^ n.centralBinom.factorization p
  have hf : (∏ p ∈ P, f p) = n.centralBinom := by
    calc
      _ = ∏ p ∈ range (2*n+1), f p := by
        refine Finset.prod_filter_of_ne ?_
        intro p _ hne
        by_contra h
        exact hne (by simp [f, Nat.factorization_eq_zero_of_not_prime _ h])
      _ = _ := n.prod_pow_factorization_centralBinom
  rw [← hf, ← Finset.prod_filter_mul_prod_filter_not P (· ≤ (2*n).sqrt)]
  apply mul_le_mul'
  · refine (Finset.prod_le_prod' fun p _ => (?_ : f p ≤ 2*n)).trans ?_
    · exact Nat.pow_factorization_choose_le (by positivity)
    have hc : ((P.filter fun p => p ≤ (2*n).sqrt).card) ≤ (2*n).sqrt := by
      have hsub : P.filter (fun p => p ≤ (2*n).sqrt) ⊆ Icc 1 (2*n).sqrt := by
        intro p h
        have hp := (Finset.mem_filter.mp (Finset.mem_filter.mp h).1).2
        exact Finset.mem_Icc.mpr ⟨hp.one_lt.le,(Finset.mem_filter.mp h).2⟩
      exact (Finset.card_le_card hsub).trans_eq (by simp)
    rw [Finset.prod_const]
    exact pow_right_mono₀ (by omega : 1 ≤ 2*n) hc
  · have hP : primorial (2*n) = ∏ p ∈ P, p := rfl
    rw [hP]
    refine (Finset.prod_le_prod' fun p hp => (?_ : f p ≤ p)).trans ?_
    · have hp' := (Finset.mem_filter.mp (Finset.mem_filter.mp hp).1).2
      have hlarge : 2*n < p ^ 2 := by
        simpa [pow_two] using Nat.sqrt_lt.mp (lt_of_not_ge (Finset.mem_filter.mp hp).2)
      simpa [f] using (pow_right_mono₀ hp'.one_lt.le
        (Nat.factorization_choose_le_one (n := 2*n) (k := n) hlarge)).trans (pow_one p).le
    · refine Finset.prod_le_prod_of_subset_of_one_le' (Finset.filter_subset _ _) ?_
      intro p hp _
      exact (Finset.mem_filter.mp hp).2.one_lt.le

private theorem heightBound (k : ℕ) (hk : 16 ≤ k) : k + 5 ≤ 2 ^ (k / 2) := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    by_cases h : k < 18
    · have hcases : k = 16 ∨ k = 17 := by omega
      rcases hcases with (rfl | rfl) <;> norm_num
    · have hJ : k - 2 < k := by omega
      have he : k / 2 = (k - 2) / 2 + 1 := by omega
      have hsmall := ih (k - 2) hJ (by omega)
      rw [he,pow_succ]
      omega

private theorem cutoffSquaresBound (k : ℕ) (hk : 16 ≤ k) :
    (32 * 2^k : ℕ)^2 ≤ 2 ^ (2^k) := by
  have h := heightBound k hk
  have hhalf : k / 2 + 1 ≤ k := by omega
  have h1 : 2 ^ (k / 2) * 2 ≤ (2 : ℕ)^k := by
    rw [← pow_succ]
    exact pow_right_mono₀ (by norm_num : 1 ≤ (2 : ℕ)) hhalf
  have h2 : (k + 5) * 2 ≤ 2^k := (Nat.mul_le_mul_right _ h).trans h1
  have he : (32 : ℕ) * 2^k = 2^(k+5) := by rw [pow_add]; norm_num; ring
  rw [he, ← pow_mul]
  exact pow_right_mono₀ (by norm_num) h2

private theorem cutoffSqrtPowerBound (k : ℕ) (hk : 16 ≤ k) :
    (32 * 2^k : ℕ) ^ (32 * 2^k : ℕ).sqrt ≤ 2 ^ (16 * 2^k) := by
  let e := (k + 6) / 2
  have hm : (32 : ℕ) * 2^k = 2^(k+5) := by rw [pow_add]; norm_num; ring
  have he : k+5 ≤ e*2 := by dsimp [e]; omega
  have hs : (32*2^k : ℕ).sqrt ≤ 2^e := by
    have hh : (32*2^k : ℕ) ≤ (2^e)^2 := by
      rw [hm, ← pow_mul]
      exact pow_right_mono₀ (by norm_num) he
    apply Nat.le_of_lt_succ
    apply Nat.sqrt_lt.mpr
    rw [Nat.succ_eq_add_one]
    exact hh.trans_lt (by simpa [pow_two] using Nat.mul_self_lt_mul_self (Nat.lt_succ_self (2^e)))
  have hheight := heightBound k hk
  have hh : k / 2 + e ≤ k + 4 := by dsimp [e]; omega
  have he2 : (k + 5) * (32*2^k : ℕ).sqrt ≤ 16 * 2^k := by
    calc
      _ ≤ 2^(k/2) * 2^e := Nat.mul_le_mul hheight hs
      _ = 2^(k/2+e) := (pow_add _ _ _).symm
      _ ≤ 2^(k+4) := pow_right_mono₀ (by norm_num) hh
      _ = _ := by rw [pow_add]; norm_num; ring
  rw [hm, ← pow_mul]
  convert pow_right_mono₀ (by norm_num : 1 ≤ (2 : ℕ)) he2 using 2 <;> rw [← hm]

private theorem cutoffPrimorialLower (k : ℕ) (hk : 16 ≤ k) :
    2 ^ (8 * 2^k) ≤ primorial (32 * 2^k) := by
  let m : ℕ := 2 ^ k
  have hm : 0 < m := by positivity
  have hmk : 16 ≤ m := by
    change (2 : ℕ)^4 ≤ 2^k
    exact pow_right_mono₀ (by norm_num) (by omega)
  have hc := centralBinom_le_primorial_mul_small (16*m) (by omega)
  have heq : (2 * (16*m) : ℕ) = 32*m := by ring
  rw [heq] at hc
  have hlow := Nat.four_pow_lt_mul_centralBinom (16*m) (by omega)
  have hpow : 4^(16*m) = (2 : ℕ)^(32*m) := by
    change ((2 : ℕ)^2)^(16*m) = _
    rw [← pow_mul]
    ring
  rw [hpow] at hlow
  have hs := cutoffSqrtPowerBound k hk
  change (32*m)^(32*m).sqrt ≤ (2 : ℕ)^(16*m) at hs
  have hlin : 16 * m ≤ (2 : ℕ)^(8*m) := by
    have hcap := cutoffSquaresBound k hk
    change (32*m)^2 ≤ (2 : ℕ)^m at hcap
    exact (show 16*m ≤ (32*m)^2 by nlinarith).trans
      (hcap.trans (pow_right_mono₀ (by norm_num) (by omega)))
  by_contra! hsmall
  change primorial (32*m) < 2^(8*m) at hsmall
  have hbound : (16*m) * (16*m).centralBinom ≤ (2 : ℕ)^(32*m) := by
    calc
      _ ≤ (16*m) * ((32*m)^(32*m).sqrt * primorial (32*m)) :=
        Nat.mul_le_mul_left _ hc
      _ ≤ 2^(8*m) * (2^(16*m) * 2^(8*m)) :=
        Nat.mul_le_mul hlin (Nat.mul_le_mul hs hsmall.le)
      _ = _ := by rw [← pow_add, ← pow_add]; congr 1; omega
  exact (not_le_of_gt hlow) hbound

#print axioms cutoffPrimorialLower
end ObstructionWork

namespace ObstructionWork
def stageM (i : ℕ) : ℕ := 2 ^ (i+16)
def stageS (i : ℕ) : ℕ := 2 ^ stageM i
def stageX (i : ℕ) : ℕ := stageS i ^ 8
def stageP (i : ℕ) : Finset ℕ := (range (32*stageM i+1)).filter Nat.Prime
def stageK : ℕ := 129*(32*2^16)^2

theorem stageX_eq (i : ℕ) : stageX i = 2^(8*stageM i) := by
  unfold stageX stageS
  rw [← pow_mul, Nat.mul_comm (stageM i) 8]

theorem stageX_succ (i : ℕ) : stageX (i+1) = (stageX i)^2 := by
  rw [stageX_eq, stageX_eq, ← pow_mul]
  have h : stageM (i+1) = stageM i * 2 := by
    unfold stageM
    rw [show i+1+16 = (i+16)+1 by omega, pow_succ]
  rw [h, Nat.mul_assoc]

theorem two_le_stageX (i : ℕ) : 2 ≤ stageX i := by
  rw [stageX_eq]
  have h : 0 < stageM i := by unfold stageM; positivity
  convert pow_right_mono₀ (by decide : 1 ≤ (2:ℕ))
    (show 1 ≤ 8*stageM i by omega) using 1

theorem stageX_strict : StrictMono stageX := by
  apply strictMono_nat_of_lt_succ
  intro i
  rw [stageX_succ]
  nlinarith [two_le_stageX i]

theorem stageProd_eq (i : ℕ) :
    (∏ p ∈ stageP i, p^2) = (primorial (32*stageM i))^2 := by
  change (∏ p ∈ stageP i, p^2) = (∏ p ∈ stageP i, p)^2
  exact Finset.prod_pow (stageP i) 2 id

theorem stageProd_large (i : ℕ) : stageX (i+1) ≤ ∏ p ∈ stageP i, p^2 := by
  rw [stageProd_eq, stageX_succ, stageX_eq]
  apply pow_le_pow_left₀ (by positivity)
  exact cutoffPrimorialLower (i+16) (Nat.le_add_left 16 i)

private theorem primorialScaleUpper (m : ℕ) :
    (primorial (32*m))^2 ≤ ((2:ℕ)^m)^128 := by
  calc
    (primorial (32*m))^2 ≤ (4^(32*m))^2 :=
      Nat.pow_le_pow_left (primorial_le_four_pow (32*m)) 2
    _ = _ := by
      rw [show (4 : ℕ) = 2^2 by decide, ← pow_mul, ← pow_mul, ← pow_mul]
      congr 1
      omega

theorem stageCover (i : ℕ) :
    ∃ S : Finset ℕ, S.card ≤ stageK * 4^i ∧
      (∀ a ∈ S, stageX i / 2 < a ∧ a < stageX i ∧ Squarefree a) ∧
      (∀ p ∈ stageP i, ∀ r : ℕ, 0 < r → r < p^2 →
        ∃ a ∈ S, a % p^2 = r) := by
  have hm : 0 < stageM i := by unfold stageM; positivity
  have hm2 : 2 ≤ stageM i := by
    unfold stageM
    simpa using (pow_right_mono₀ (by decide : 1 ≤ (2:ℕ))
      (show 1 ≤ i+16 by omega))
  have hs : 4 ≤ stageS i := by
    unfold stageS
    simpa using (pow_right_mono₀ (by decide : 1 ≤ (2:ℕ)) hm2)
  have hq : ∀ p ∈ stageP i, p^2 ≤ (32*stageM i)^2 := by
    intro p hp
    have hle := mem_range.mp (mem_filter.mp hp).1
    exact Nat.pow_le_pow_left (by omega) 2
  have hprod : (∏ p ∈ stageP i, p ^ 2) ≤ (stageS i)^128 :=
    (stageProd_eq i).le.trans (primorialScaleUpper (stageM i))
  obtain ⟨S, hcard, hS, hrep⟩ :=
    coverScale (stageP i) (stageS i) ((32*stageM i)^2) 128 hs
      (fun _ hp => (mem_filter.mp hp).2) hq
      (fun p hp => (hq p hp).trans (cutoffSquaresBound (i+16) (Nat.le_add_left 16 i))) hprod
  refine ⟨S, hcard.trans_eq ?_,hS,hrep⟩
  change 129*(32*2^(i+16))^2 = stageK*4^i
  unfold stageK
  have h : ((2:ℕ)^i)^2 = (4:ℕ)^i := by
    rw [← pow_mul, Nat.mul_comm i 2, pow_mul]
    rfl
  rw [pow_add, show 32*(2^i*2^16 : ℕ) = (32*2^16)*2^i by ac_rfl, mul_pow, h]
  ring

end ObstructionWork

namespace ObstructionWork
theorem geomFour (i : ℕ) : ∑ k ∈ range (i+1), (4:ℕ)^k ≤ 2*4^i := by
  induction i with
  | zero => norm_num
  | succ i ih =>
    rw [sum_range_succ, pow_succ]
    omega

theorem stageSeparated {i k : ℕ} (hik : i < k) : stageX i ≤ stageX k / 2 := by
  have h := stageX_strict.monotone (show i+1≤k by omega)
  rw [stageX_succ] at h
  have h2 : 2 * stageX i ≤ (stageX i)^2 := by nlinarith [two_le_stageX i]
  omega

theorem stageGrowth (i j v : ℕ) (hj : j ≤ 2*stageK*4^i)
    (hv : stageX i / 2 < v) :
    Real.exp ((Real.log 2 / (2*(stageK:ℝ))) * Real.sqrt j) ≤ v := by
  have hvc : 0 < v := by omega
  have hvR : (0:ℝ) < v := by exact_mod_cast hvc
  have hh : stageX i ≤ 2*v := by omega
  have hhR : (stageX i : ℝ) ≤ 2*(v:ℝ) := by exact_mod_cast hh
  have hlog := Real.strictMonoOn_log.monotoneOn
    (show (stageX i:ℝ) ∈ Set.Ioi 0 by
      change 0 < (stageX i:ℝ)
      exact_mod_cast ((by decide : (0:ℕ)<2).trans_le (two_le_stageX i)))
    (show 2*(v:ℝ) ∈ Set.Ioi 0 by change 0 < 2*(v:ℝ); positivity) hhR
  rw [Real.log_mul (by norm_num) (ne_of_gt hvR), stageX_eq, Nat.cast_pow] at hlog
  norm_num only [Nat.cast_ofNat] at hlog
  rw [Real.log_pow] at hlog
  have hm : (2:ℝ)^i ≤ (stageM i:ℝ) := by
    unfold stageM
    exact_mod_cast (pow_right_mono₀ (by decide : 1 ≤ (2:ℕ)) (show i ≤ i+16 by omega))
  have hpow : (1:ℝ) ≤ 2^i := one_le_pow₀ (by norm_num : (1:ℝ)≤2)
  have hl : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hterm : (2:ℝ)^i * Real.log 2 ≤ Real.log v := by
    push_cast at hlog
    have hx : 1 + (2:ℝ)^i ≤ 8*(stageM i:ℝ) := by linarith
    have hz := mul_le_mul_of_nonneg_right hx hl.le
    rw [add_mul, one_mul] at hz
    linarith only [hz, hlog]
  have hK : (1:ℝ) ≤ 2*(stageK:ℝ) := by norm_num [stageK]
  have hjR : (j:ℝ) ≤ 2*(stageK:ℝ)*((2:ℝ)^i)^2 := by
    have hcast : (j:ℝ) ≤ 2*(stageK:ℝ)*(4:ℝ)^i := by exact_mod_cast hj
    rwa [show (4:ℝ) = 2^2 by norm_num, ← pow_mul, Nat.mul_comm 2 i, pow_mul] at hcast
  have hsq : Real.sqrt (j:ℝ) ≤ (2*(stageK:ℝ)) * (2:ℝ)^i := by
    apply (Real.sqrt_le_iff).2
    refine ⟨by positivity, hjR.trans ?_⟩
    rw [mul_pow]
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    simpa [pow_two] using (mul_le_mul_of_nonneg_right hK (by linarith : (0:ℝ) ≤ 2*(stageK:ℝ)))
  apply (Real.le_log_iff_exp_le hvR).mp
  calc
    _ ≤ Real.log 2 / (2*(stageK:ℝ)) * ((2*(stageK:ℝ)) * (2:ℝ)^i) :=
      mul_le_mul_of_nonneg_left hsq (div_nonneg hl.le (by positivity))
    _ = (2:ℝ)^i * Real.log 2 := by
      have hne : (2*(stageK:ℝ)) ≠ 0 := by linarith
      rw [← mul_assoc, div_mul_cancel₀ _ hne, mul_comm]
    _ ≤ _ := hterm

theorem obstructionTarget : SquarefreeThreshold.ObstructionTarget := by
  classical
  choose S hcard hvals hrep using stageCover
  let A : Set ℕ := {a | ∃ i, a ∈ S i}
  have hne (i : ℕ) : ∃ a, a ∈ S i := by
    have hp : 2 ∈ stageP i := by
      apply mem_filter.mpr
      refine ⟨mem_range.mpr ?_, Nat.prime_two⟩
      have hm : 0 < stageM i := by unfold stageM; positivity
      omega
    obtain ⟨a,ha,_⟩ := hrep i 2 hp 1 (by decide) (by decide)
    exact ⟨a,ha⟩
  have hInf : A.Infinite := by
    intro hfin
    obtain ⟨T,hT⟩ := hfin.bddAbove
    obtain ⟨v,hv⟩ := hne (2*T+2)
    have hh := (hvals _ _ hv).1
    have hi := stageX_strict.id_le (2*T+2)
    have hTv : v ≤ T := hT (show v ∈ A from ⟨_,hv⟩)
    change 2*T+2 ≤ stageX (2*T+2) at hi
    omega
  letI : Infinite A := Set.infinite_coe_iff.mpr hInf
  let a := Nat.orderEmbeddingOfSet A
  have hRange : Set.range a = A := Nat.orderEmbeddingOfSet_range A
  have hA j : a j ∈ A := by
    rw [← hRange]
    exact ⟨j,rfl⟩
  have hcount (j i : ℕ) (hi : a j ∈ S i) : j ≤ 2*stageK*4^i := by
    have hsub : (range (j+1)).image a ⊆ (range (i+1)).biUnion S := by
      intro v hv
      obtain ⟨k,hk,rfl⟩ := mem_image.mp hv
      obtain ⟨l,hl⟩ := hA k
      have hkl : a k ≤ a j := a.monotone (by have := mem_range.mp hk; omega)
      have hli : l ≤ i := by
        by_contra! hc
        exact (not_lt_of_ge hkl) ((hvals i _ hi).2.1.trans_le
          ((stageSeparated hc).trans (hvals l _ hl).1.le))
      exact mem_biUnion.mpr ⟨l,mem_range.mpr (by omega),hl⟩
    calc
      j ≤ ((range (j+1)).image a).card := by
        rw [card_image_of_injective _ a.injective, card_range]; omega
      _ ≤ ((range (i+1)).biUnion S).card := card_le_card hsub
      _ ≤ ∑ k ∈ range (i+1), (S k).card := card_biUnion_le
      _ ≤ ∑ k ∈ range (i+1), stageK*4^k := sum_le_sum (fun k _ => hcard k)
      _ = stageK * ∑ k ∈ range (i+1), 4^k := (mul_sum _ _ _).symm
      _ ≤ _ := by rw [Nat.mul_assoc, Nat.mul_left_comm 2 stageK]; exact Nat.mul_le_mul_left _ (geomFour i)
  refine ⟨Real.log 2 / (2*(stageK:ℝ)), div_pos (Real.log_pos (by norm_num))
    (by norm_num [stageK]), a, a.strictMono, ?_, ⟨0, ?_⟩, ?_⟩
  · intro j
    obtain ⟨i,hi⟩ := hA j
    exact (hvals i _ hi).2.2
  · intro j _
    obtain ⟨i,hi⟩ := hA j
    exact stageGrowth i j _ (hcount j i hi) (hvals i _ hi).1
  · rw [hRange]
    apply SquarefreeThreshold.noPropertyQOfCoveredBlocks A stageX stageX_strict
      ((by decide : 0<2).trans_le (two_le_stageX 0)) stageP
      (fun _ _ hp => (mem_filter.mp hp).2) stageProd_large
    intro i p hp r h0 hr
    obtain ⟨w,hw,he⟩ := hrep i p hp r h0 hr
    exact ⟨w,⟨i,hw⟩,(hvals i _ hw).2.1,he⟩

#print axioms obstructionTarget
end ObstructionWork
