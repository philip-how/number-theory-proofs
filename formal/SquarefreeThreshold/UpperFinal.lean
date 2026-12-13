import UpperGlue
import PrimeSetup
import AnalyticWork
import UpperPadding

open scoped BigOperators
open Finset

namespace SquarefreeThreshold
open PrimeSetup

set_option maxHeartbeats 1500000 in
theorem finiteShiftAboveThreshold (s H : ℕ)
    (hs : 2 ≤ s) (hlog : 64 * Real.log 4 ≤ Real.log (s : ℝ)) (h2 : 2 ≤ H)
    (hH : Real.exp (10000 * Real.sqrt s) ≤ (H : ℝ))
    (B : Finset ℕ) (hB : B.card ≤ s) (hbelow : ∀ b ∈ B, b < H)
    (had : Admissible (B : Set ℕ)) :
    ∃ t : ℕ, H ≤ 2*t ∧ t < H ∧ ∀ b ∈ B, Squarefree (t+b) := by
  classical
  let a : ℕ := (H+1)/2
  let P : ℕ := smallModulus s
  let X : ℚ := ((H : ℚ) - a) / P
  let Q := core s
  let M := medium s
  let F := far s H
  let q (i : Q) := i.val^2
  let n (p : ℕ) := p^2
  let T (i : Q) := forbidden B i.val
  let w (i : Q) : ℚ := ((T i).card : ℚ) / q i
  obtain ⟨ha0,ha,hXreal,hscale'⟩ := halfIntervalScale s H hs h2
  have hP : P ≠ 0 := smallModulus_ne_zero s
  have hXeq : (X : ℝ) = ((H : ℝ) - a) / (P:ℝ) := by
    dsimp [X]
    push_cast
    rfl
  have hX : 0 < (X : ℝ) := by rw [hXeq]; exact hXreal
  have hscale : (H : ℝ) ≤ (X : ℝ) * (P : ℝ) * ((s : ℝ)+1)^2 := by
    rw [hXeq]
    exact hscale'
  have hPrim : (P : ℝ) ≤ (primorial ⌊Real.sqrt (2*(s:ℝ))⌋₊ : ℝ)^2 := by
    unfold P
    rw [smallModulus_eq, Nat.cast_pow]
  have hmr := Analytic.explicitUniformLosses Q M F s H X P
    (by exact_mod_cast hs) hlog hX (by positivity) hPrim hscale hH
    (fun _ hp => (mem_core.mp hp).1) (fun _ hp => (mem_core.mp hp).2.1)
    (fun _ hp => (mem_medium.mp hp).1) (fun _ hp => by exact_mod_cast (mem_medium.mp hp).2.1)
    (fun _ hp => (mem_far.mp hp).1) (fun _ hp => (mem_far.mp hp).2.1)
    (weight B) (fun _ hp => (weightBudgets B hB hp).1)
    (fun _ hp => (weightBudgets B hB hp).2.1) (fun _ hp => (weightBudgets B hB hp).2.2)
  obtain ⟨r,hr,hr0,hloss⟩ := hmr
  let E : ℚ := ((r+1 : ℕ) : ℚ)*(s : ℚ)^(2*r)
  have hE : 0 ≤ E := by dsimp [E]; positivity
  have hbudget : (∑ j ∈ range (r+1), ∑ J ∈ (univ : Finset Q).powersetCard j,
      ∏ i ∈ J, ((T i).card : ℚ)) ≤ E := by
    apply crtBudgetBound _ (fun i => (T i).card) s (by omega)
    · simpa [Q] using coreCard s
    · intro i _
      exact (forbiddenCard B i.val).trans hB
  have hD : (∏ i : Q, (1 - (w i : ℝ))) = ∏ p ∈ Q, (1 - weight B p) := by
    convert Finset.prod_coe_sort (s := Q) (f := fun p : ℕ => 1 - weight B p) using 1
    apply Finset.prod_congr rfl
    intro i _
    simp [w, T, q, weight]
  have hδ : (∑ i : Q, (w i : ℝ)) = ∑ p ∈ Q, weight B p := by
    convert Finset.sum_coe_sort (s := Q) (f := weight B) using 1
    apply Finset.sum_congr rfl
    intro i _
    simp [w, T, q, weight]
  have hshort :
      (s : ℚ) * X * ((∏ i : Q, (1 - w i)) + (∑ i : Q, w i)^r/(r.factorial : ℚ)) *
         (∑ p ∈ M, (1 : ℚ) / n p) + (s : ℚ)*M.card*E +
      (s : ℚ)*X*(∑ p ∈ F, (1 : ℚ)/n p) + (s : ℚ)*F.card <
        X*(∏ i : Q, (1 - w i)) - (X*((∑ i : Q, w i)^r/(r.factorial : ℚ))+E) := by
    apply (Rat.cast_lt (K := ℝ)).mp
    push_cast
    rw [hD,hδ]
    dsimp only at hloss
    have hm' : (s:ℝ)*(M.card:ℝ)*(E:ℝ) ≤ (s:ℝ)*yCut s*(E:ℝ) :=
      mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left (mediumCard s) (by positivity)) (by exact_mod_cast hE)
    have hf' : (s:ℝ)*(F.card:ℝ) ≤ (s:ℝ)*Real.sqrt (2*(H:ℝ)) :=
      mul_le_mul_of_nonneg_left (farCard s H) (by positivity)
    have heq : (E : ℝ) = (r+1:ℝ)*(s:ℝ)^(2*r) := by dsimp [E]; push_cast; ring
    rw [heq] at hm' ⊢
    dsimp [n]
    push_cast
    dsimp [yCut] at hm'
    linarith only [hloss, hm', hf']
  obtain ⟨d,hd⟩ := initialSafeClass B s had
  have hpM (p : ℕ) (hp : p ∈ M ∪ F) : p.Prime :=
    (mem_union.mp hp).elim (fun h => (mem_medium.mp h).1) (fun h => (mem_far.mp h).1)
  obtain ⟨x,hx,hxd,hxcore,hxtail⟩ := splitFiniteSieve (a:ℤ) (H:ℤ)
    (by exact_mod_cast ha.le) P hP d q
    (fun i => pow_ne_zero _ (mem_core.mp i.property).1.ne_zero)
    (coreModulusCompatibility s) (corePairwise s) T r hr hr0 M F n
    (fun p hp => pow_ne_zero _ (hpM p hp).ne_zero)
    (fun p hp => (mem_union.mp hp).elim (mediumModulusCompatibility hs) (farModulusCompatibility hs))
    (fun _ hp => mediumCoreCompatibility hp) (forbidden B) s
    (fun p _ => (forbiddenCard B p).trans hB) E hE hbudget (by simpa [X,w] using hshort)
  obtain ⟨hxlo,hxhi⟩ := Finset.mem_Ico.mp hx
  let t := x.toNat
  have hxt : (t : ℤ) = x := Int.toNat_of_nonneg ((by positivity : 0 ≤ (a:ℤ)).trans hxlo)
  have htlo : a ≤ t := by exact_mod_cast (hxt.symm ▸ hxlo)
  have hthi : t < H := by exact_mod_cast (hxt.symm ▸ hxhi)
  have htcast (m : ℕ) : (t : ZMod m) = (x : ZMod m) := by
    rw [← hxt, Int.cast_natCast]
  refine ⟨t,by dsimp [a] at htlo; omega,hthi,?_⟩
  apply safeOfSurvivor B s H t (ha0.trans_le htlo) hthi hbelow
  · exact hd t (by rw [htcast]; exact hxd)
  · intro p hp
    rw [htcast]
    exact hxcore ⟨p,hp⟩
  · intro p hp
    rw [htcast]
    exact hxtail p (mem_union_left _ hp)
  · intro p hp
    rw [htcast]
    exact hxtail p (mem_union_right _ hp)

theorem finiteShiftSieve : FiniteShiftSieveTarget :=
  finiteShiftOfAboveThreshold finiteShiftAboveThreshold

theorem sharpUpper : SufficiencyTarget :=
  sufficiencyOfAboveThreshold finiteShiftAboveThreshold

#print axioms finiteShiftAboveThreshold
#print axioms finiteShiftSieve
#print axioms sharpUpper

end SquarefreeThreshold
