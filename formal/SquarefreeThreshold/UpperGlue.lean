import SquarefreeThreshold

open scoped BigOperators
open Finset

namespace SquarefreeThreshold

private theorem twoResidueClasses (m n : ℕ) (h : m.Coprime n) (d : ZMod m) (e : ZMod n)
    (x : ℤ) :
    (x : ZMod (m*n)) = (ZMod.chineseRemainder h).symm (d,e) ↔
      (x : ZMod m) = d ∧ (x : ZMod n) = e := by
  let eqv := ZMod.chineseRemainder h
  change _ = eqv.symm (d,e) ↔ _
  constructor
  · intro h'
    have he := congrArg (fun z => eqv z) h'
    dsimp only at he
    rw [map_intCast, eqv.apply_symm_apply] at he
    exact Prod.mk.inj he
  · rintro ⟨h₁,h₂⟩
    apply eqv.injective
    rw [map_intCast, eqv.apply_symm_apply]
    exact Prod.ext h₁ h₂

theorem intervalTwoClasses (a b : ℤ) (hab : a ≤ b) (m n : ℕ)
    (hm : m ≠ 0) (hn : n ≠ 0) (h : m.Coprime n) (d : ZMod m) (e : ZMod n) :
    |(((Ico a b).filter (fun x : ℤ => (x : ZMod m) = d ∧ (x : ZMod n) = e)).card : ℚ) -
      (((b : ℚ) - a) / m) / n| ≤ 1 := by
  letI : NeZero (m*n) := ⟨Nat.mul_ne_zero hm hn⟩
  have h' := intervalZModDiscrepancy a b (m*n) hab
    ({(ZMod.chineseRemainder h).symm (d,e)} : Finset (ZMod (m*n)))
  simpa only [Finset.mem_singleton, twoResidueClasses, Finset.card_singleton,
    Nat.cast_one, Nat.cast_mul, one_mul, div_div] using h'

section Uniform
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The same sieve estimate holds after further conditioning on one coprime
    congruence. No additional discrepancy term is incurred. -/
theorem uniformSecondCondition (a b : ℤ) (hab : a ≤ b)
    (m n : ℕ) (hm : m ≠ 0) (hn : n ≠ 0) (hmn : m.Coprime n)
    (d : ZMod m) (e : ZMod n)
    (q : ι → ℕ) (hq : ∀ i, q i ≠ 0)
    (hc : ∀ i, Nat.Coprime m (q i)) (hnc : ∀ i, Nat.Coprime n (q i))
    (hpair : Pairwise (fun i j => Nat.Coprime (q i) (q j)))
    (B : ∀ i, Finset (ZMod (q i))) (r : ℕ) (hr : Even r) (hpos : 0 < r) :
    let X : ℚ := ((b : ℚ) - a) / m / n
    let w : ι → ℚ := fun i => ((B i).card : ℚ) / q i
    let S := (Ico a b).filter (fun x : ℤ => (x : ZMod m) = d ∧ (x : ZMod n) = e)
    |(survivorCount S univ (fun i (x : ℤ) => (x : ZMod (q i)) ∈ B i) : ℚ)
        - X * (∏ i, (1 - w i))| ≤
      X * ((∑ i, w i) ^ r / (r.factorial : ℚ)) +
        ∑ j ∈ range (r+1), ∑ J ∈ univ.powersetCard j, ∏ i ∈ J, ((B i).card : ℚ) := by
  dsimp only
  have hbase := conditionedSieve a b hab (m*n) (Nat.mul_ne_zero hm hn)
    ((ZMod.chineseRemainder hmn).symm (d,e)) q hq
    (fun i => (hc i).mul_left (hnc i)) hpair B r hr hpos
  dsimp only at hbase
  have hS : (Ico a b).filter (fun x : ℤ =>
      (x : ZMod (m*n)) = (ZMod.chineseRemainder hmn).symm (d,e)) =
    (Ico a b).filter (fun x : ℤ => (x : ZMod m) = d ∧ (x : ZMod n) = e) := by
    ext x; simp only [Finset.mem_filter, twoResidueClasses]
  simpa only [hS, Nat.cast_mul, div_div] using hbase

end Uniform

#print axioms intervalTwoClasses
#print axioms uniformSecondCondition


section Split

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

set_option maxHeartbeats 1000000 in
theorem splitFiniteSieve
    (a b : ℤ) (hab : a ≤ b) (m : ℕ) (hm : m ≠ 0) (d : ZMod m)
    (q : ι → ℕ) (hq : ∀ i, q i ≠ 0) (hc : ∀ i, Nat.Coprime m (q i))
    (hpair : Pairwise (fun i j => Nat.Coprime (q i) (q j)))
    (B : ∀ i, Finset (ZMod (q i))) (r : ℕ) (hr : Even r) (hpos : 0 < r)
    (M F : Finset ℕ) (n : ℕ → ℕ)
    (hn : ∀ p ∈ M ∪ F, n p ≠ 0) (hmn : ∀ p ∈ M ∪ F, m.Coprime (n p))
    (hnc : ∀ p ∈ M, ∀ i, (n p).Coprime (q i))
    (R : ∀ p, Finset (ZMod (n p))) (s : ℕ)
    (hs : ∀ p ∈ M ∪ F, (R p).card ≤ s)
    (E : ℚ) (hE : 0 ≤ E)
    (hBudget : (∑ j ∈ range (r+1), ∑ J ∈ univ.powersetCard j, ∏ i ∈ J, ((B i).card : ℚ)) ≤ E)
    (hLoss :
      let X : ℚ := ((b : ℚ) - a) / m
      let w : ι → ℚ := fun i => ((B i).card : ℚ) / q i
      let D : ℚ := ∏ i, (1 - w i)
      let δ : ℚ := (∑ i, w i)^r / (r.factorial : ℚ)
      (s : ℚ) * X * (D+δ) * (∑ p ∈ M, (1 : ℚ) / n p) + (s : ℚ) * M.card * E +
      (s : ℚ) * X * (∑ p ∈ F, (1 : ℚ) / n p) + (s : ℚ) * F.card <
        X * D - (X * δ + E)) :
    ∃ x ∈ Ico a b, (x : ZMod m) = d ∧
      (∀ i, (x : ZMod (q i)) ∉ B i) ∧
      ∀ p ∈ M ∪ F, (x : ZMod (n p)) ∉ R p := by
  let X : ℚ := ((b : ℚ) - a) / m
  let w : ι → ℚ := fun i => ((B i).card : ℚ) / q i
  let D : ℚ := ∏ i, (1 - w i)
  let δ : ℚ := (∑ i, w i)^r / (r.factorial : ℚ)
  let K := (Ico a b).filter (fun x : ℤ => (x : ZMod m) = d)
  let S := K.filter (fun x : ℤ => ∀ i, (x : ZMod (q i)) ∉ B i)
  let A (p : ℕ) (e : ZMod (n p)) := S.filter (fun x : ℤ => (x : ZMod (n p)) = e)
  let events (p : ℕ) := (R p).biUnion (A p)
  have hX : 0 ≤ X := by
    have hh : (a : ℚ) ≤ b := by exact_mod_cast hab
    exact div_nonneg (sub_nonneg.mpr hh) (by positivity)
  have hw (i : ι) : 0 ≤ w i := by dsimp [w]; positivity
  have hw1 (i : ι) : w i ≤ 1 := by
    letI : NeZero (q i) := ⟨hq i⟩
    have hcard : (B i).card ≤ q i := by
      simpa only [ZMod.card] using (Finset.card_le_univ (B i))
    exact div_le_one_of_le₀ (by exact_mod_cast hcard) (by positivity)
  have hD : 0 ≤ D := Finset.prod_nonneg (fun i _ => sub_nonneg.mpr (hw1 i))
  have hδ : 0 ≤ δ :=
    div_nonneg (pow_nonneg (Finset.sum_nonneg (fun i _ => hw i)) _) (by positivity)
  have hS : X*D-(X*δ+E) ≤ (S.card : ℚ) := by
    have h := conditionedSieve a b hab m hm d q hq hc hpair B r hr hpos
    have h' := h.trans (add_le_add_right hBudget _)
    have hcount : survivorCount K univ (fun i (x : ℤ) => (x : ZMod (q i)) ∈ B i) =
        (S.card : ℤ) := by
      unfold survivorCount
      congr 1
      congr 1
      ext x; simp [S]
    rw [show (Ico a b).filter (fun x : ℤ => (x : ZMod m) = d) = K from rfl, hcount] at h'
    push_cast at h'
    have hh := (abs_le.mp h').1
    change -(X*δ+E) ≤ (S.card : ℚ) - X*D at hh
    linarith
  have hMedium (p : ℕ) (hp : p ∈ M) (e : ZMod (n p)) :
      ((A p e).card : ℚ) ≤ X / (n p) * (D+δ) + E := by
    have hp' : p ∈ M ∪ F := mem_union_left _ hp
    have h := uniformSecondCondition a b hab m (n p) hm (hn p hp') (hmn p hp') d e
      q hq hc (hnc p hp) hpair B r hr hpos
    have h' := h.trans (add_le_add_right hBudget _)
    have hcount : survivorCount
        ((Ico a b).filter (fun x : ℤ => (x : ZMod m) = d ∧ (x : ZMod (n p)) = e))
        univ (fun i (x : ℤ) => (x : ZMod (q i)) ∈ B i) = ((A p e).card : ℤ) := by
      unfold survivorCount
      congr 1
      congr 1
      ext x
      simp only [A, S, K, mem_filter, mem_univ, true_implies]
      tauto
    rw [hcount] at h'
    push_cast at h'
    have htop := (abs_le.mp h').2
    change ((A p e).card : ℚ) - (X / (n p))*D ≤ (X / (n p))*δ + E at htop
    rw [mul_add]
    linarith
  have hFar (p : ℕ) (hp : p ∈ F) (e : ZMod (n p)) :
      ((A p e).card : ℚ) ≤ X / (n p) + 1 := by
    have hp' : p ∈ M ∪ F := mem_union_right _ hp
    have h := intervalTwoClasses a b hab m (n p) hm (hn p hp') (hmn p hp') d e
    have hsub : A p e ⊆ (Ico a b).filter (fun x : ℤ => (x : ZMod m) = d ∧ (x : ZMod (n p)) = e) := by
      intro x hx
      simp only [A,S,K,mem_filter] at hx ⊢
      tauto
    have hcast : ((A p e).card : ℚ) ≤
        (((Ico a b).filter (fun x : ℤ => (x : ZMod m) = d ∧
          (x : ZMod (n p)) = e)).card : ℚ) := by exact_mod_cast Finset.card_le_card hsub
    have htop := (abs_le.mp h).2
    change _ - X / (n p) ≤ 1 at htop
    linarith
  have eventBound (p : ℕ) (hp : p ∈ M ∪ F) (u : ℚ) (hu : 0 ≤ u)
      (hcard : ∀ e ∈ R p, ((A p e).card : ℚ) ≤ u) :
        ((events p).card : ℚ) ≤ (s : ℚ)*u := by
    calc
      _ ≤ ∑ e ∈ R p, ((A p e).card : ℚ) := by
        exact_mod_cast (Finset.card_biUnion_le (s := R p) (t := A p))
      _ ≤ ∑ _e ∈ R p, u := Finset.sum_le_sum hcard
      _ = ((R p).card : ℚ)*u := by rw [Finset.sum_const, nsmul_eq_mul]
      _ ≤ _ := mul_le_mul_of_nonneg_right (by exact_mod_cast hs p hp) hu
  let f (p : ℕ) : ℚ := s*(X/(n p)*(D+δ)+E)
  let g (p : ℕ) : ℚ := s*(X/(n p)+1)
  have hDiv (p : ℕ) : 0 ≤ X/(n p) := div_nonneg hX (Nat.cast_nonneg _)
  have hf (p : ℕ) (hp : p ∈ M) : ((events p).card : ℚ) ≤ f p :=
    eventBound p (mem_union_left _ hp) (X/(n p)*(D+δ)+E)
      (add_nonneg (mul_nonneg (hDiv p) (add_nonneg hD hδ)) hE) (fun e _ => hMedium p hp e)
  have hg (p : ℕ) (hp : p ∈ F) : ((events p).card : ℚ) ≤ g p :=
    eventBound p (mem_union_right _ hp) (X/(n p)+1)
      (add_nonneg (hDiv p) zero_le_one) (fun e _ => hFar p hp e)
  have hsumF : ∑ p ∈ F, g p = (s : ℚ)*X*(∑ p ∈ F, (1 : ℚ)/n p) + (s : ℚ)*F.card := by
    dsimp [g]
    simp only [mul_add, Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, mul_one,
      Finset.mul_sum]
    congr 1
    · refine Finset.sum_congr rfl (fun p _ => ?_)
      ring
    · ring
  have hsumM : ∑ p ∈ M, f p =
      (s : ℚ)*X*(D+δ)*(∑ p ∈ M, (1 : ℚ)/n p)+(s : ℚ)*M.card*E := by
    calc
      _ = ∑ p ∈ M, ((s:ℚ)*X*(D+δ)*((1:ℚ)/n p) + (s:ℚ)*E) := by
        apply Finset.sum_congr rfl
        intro p _
        dsimp [f]
        ring
      _ = _ := by
        rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul]
        ring
  have hEnough : ∑ p ∈ M, f p + ∑ p ∈ F, g p < (S.card : ℚ) := by
    rw [hsumM, hsumF]
    exact (by simpa [add_assoc] using hLoss :
      (s : ℚ)*X*(D+δ)*(∑ p ∈ M, (1 : ℚ)/n p)+(s : ℚ)*M.card*E +
      ((s : ℚ)*X*(∑ p ∈ F, (1 : ℚ)/n p)+(s : ℚ)*F.card) < X*D-(X*δ+E)).trans_le hS
  obtain ⟨x,hx,havoidM,havoidF⟩ := survivorAfterTwoLosses S M F events events f g hf hg hEnough
  simp only [S,K,mem_filter] at hx
  refine ⟨x,hx.1.1,hx.1.2,hx.2,?_⟩
  intro p hp hr
  have he : x ∈ events p := Finset.mem_biUnion.mpr
    ⟨(x : ZMod (n p)),hr,Finset.mem_filter.mpr ⟨by simpa only [S,K,mem_filter] using hx,rfl⟩⟩
  exact (mem_union.mp hp).elim (fun h => havoidM p h he) (fun h => havoidF p h he)

end Split

#print axioms splitFiniteSieve

end SquarefreeThreshold
