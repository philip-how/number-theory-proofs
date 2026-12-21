import FactorialRadicalDeficit
import Mathlib.FieldTheory.Separable
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Degree.Operations

open scoped BigOperators
open Polynomial FactorialRadicalDeficit

namespace FactorialContactPacking

noncomputable section

/-- Logarithmic radical deficit, on positive natural numbers. -/
def logDef (m : ℕ) : ℝ := Real.log (m:ℝ) - Real.log (radN m:ℝ)

theorem logDef_eq (m : ℕ) (hm : 0<m) : logDef m = Real.log (deficitN m:ℝ) := by
  have hp : (0:ℝ)<(radN m:ℝ) := by exact_mod_cast Nat.pos_of_ne_zero (radN_ne_zero m)
  have hq : (0:ℝ)<(deficitN m:ℝ) := by exact_mod_cast deficitN_pos m hm
  have heq : (radN m:ℝ)*(deficitN m:ℝ) = (m:ℝ) := by exact_mod_cast radN_mul_deficitN m
  unfold logDef
  rw [← heq, Real.log_mul hp.ne' hq.ne']
  ring

theorem square_divisor_charges (m p : ℕ) (hm : 0<m) (hp : p^2 ∣ m) :
    Real.log (p:ℝ) ≤ logDef m := by
  rw [logDef_eq m hm]
  simpa using log_power_base_le_deficit m p 2 hm (by decide) hp

theorem logDef_mul (a b : ℕ) (ha : 0<a) (hb : 0<b) :
    logDef a + logDef b ≤ logDef (a*b) := by
  have ha' : (0:ℝ)<a := by exact_mod_cast ha
  have hb' : (0:ℝ)<b := by exact_mod_cast hb
  have hpa : (0:ℝ)<radN a := by exact_mod_cast Nat.pos_of_ne_zero (radN_ne_zero a)
  have hpb : (0:ℝ)<radN b := by exact_mod_cast Nat.pos_of_ne_zero (radN_ne_zero b)
  have hpab : (0:ℝ)<radN (a*b) := by exact_mod_cast Nat.pos_of_ne_zero (radN_ne_zero (a*b))
  have hprod : (radN (a*b):ℝ) ≤ (radN a:ℝ)*(radN b:ℝ) := by
    exact_mod_cast radN_mul_le a b
  have hlog := Real.log_le_log hpab hprod
  rw [Real.log_mul hpa.ne' hpb.ne'] at hlog
  unfold logDef
  push_cast
  rw [Real.log_mul ha'.ne' hb'.ne']
  linarith

theorem logDef_product {ι : Type*} (s : Finset ι) (m : ι → ℕ)
    (hm : ∀ i ∈ s, 0<m i) :
    (∑ i ∈ s, logDef (m i)) ≤ logDef (∏ i ∈ s, m i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [logDef, radN]
  | insert i s hi ih =>
    rw [Finset.sum_insert hi, Finset.prod_insert hi]
    have hi' := hm i (Finset.mem_insert_self i s)
    have hs : ∀ j ∈ s, 0<m j := fun j hj => hm j (Finset.mem_insert_of_mem hj)
    have hp : 0<∏ j ∈ s, m j := Nat.pos_of_ne_zero
      (Finset.prod_ne_zero_iff.mpr fun j hj => (hs j hj).ne')
    have h₁ := ih hs
    have h₂ := logDef_mul (m i) (∏ j ∈ s, m j) hi' hp
    linarith

/-- Polynomial radical input at t=1, specialized from
CastRingHomSeparableCondition_8 in the upstream Lean development.
It is an explicit hypothesis, not an axiom asserted here. -/
def exponent (q : ℕ) : ℕ := 3*q*tower 3 (4+600*(q+7)^2)

def PolynomialRadical : Prop :=
  ∀ (f : ℤ[X]) (B z : ℕ), 2≤B → 1≤z →
    (f.map (Int.castRingHom ℚ)).Separable →
    (∀ i, |f.coeff i| ≤ (B:ℤ)) → f.eval (z:ℤ) ≠ 0 →
    (z:ℝ)^((f.natDegree:ℝ)-3/2) ≤
      (B:ℝ)^(exponent f.natDegree) *
        (radN (f.eval (z:ℤ)).natAbs:ℝ)

/-- The product of shifts, before coefficient casting. -/
def packPoly {r : ℕ} (d : Fin r → ℕ) : ℕ[X] :=
  ∏ i, (X + C (d i))

theorem packPoly_eval {r : ℕ} (d : Fin r → ℕ) (z : ℕ) :
    (packPoly d).eval z = ∏ i, (z+d i) := by
  simp [packPoly, Polynomial.eval_prod]

theorem packPoly_degree {r : ℕ} (d : Fin r → ℕ) :
    (packPoly d).natDegree = r := by
  unfold packPoly
  rw [Polynomial.natDegree_prod]
  · calc
      (∑ i : Fin r, (X + C (d i)).natDegree) = ∑ _i : Fin r, (1:ℕ) :=
        Finset.sum_congr rfl fun i _ => Polynomial.natDegree_X_add_C (d i)
      _ = r := by simp
  · intro i hi
    exact (monic_X_add_C (d i)).ne_zero

theorem coeff_le_eval_one (f : ℕ[X]) (i : ℕ) : f.coeff i ≤ f.eval 1 := by
  rw [Polynomial.eval_eq_sum_range]
  simp only [one_pow, mul_one]
  by_cases hi : i ≤ f.natDegree
  · exact Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_range.mpr (by omega))
  · rw [Polynomial.coeff_eq_zero_of_natDegree_lt (by omega : f.natDegree < i)]
    exact Nat.zero_le _

theorem packPoly_coeff {r : ℕ} (d : Fin r → ℕ) (D : ℕ)
    (hd : ∀ i, d i ≤ D) (i : ℕ) :
    (packPoly d).coeff i ≤ (D+1)^r := by
  apply (coeff_le_eval_one _ _).trans
  rw [packPoly_eval]
  calc
    _ ≤ ∏ i : Fin r, (D+1) := Finset.prod_le_prod' fun i _ => by have := hd i; omega
    _ = _ := by simp

theorem packPoly_separable {r : ℕ} (d : Fin r → ℕ) (hinj : Function.Injective d) :
    (((packPoly d).map (Nat.castRingHom ℤ)).map (Int.castRingHom ℚ)).Separable := by
  have heq : (((packPoly d).map (Nat.castRingHom ℤ)).map (Int.castRingHom ℚ)) =
      ∏ i : Fin r, (X - C (-(d i:ℚ))) := by simp [packPoly, sub_neg_eq_add, Polynomial.map_prod]
  rw [heq, Polynomial.separable_prod_X_sub_C_iff]
  intro i j hij
  apply hinj
  exact_mod_cast (neg_inj.mp hij)

/-- The logarithmic packing inequality. The witnesses can be repeated,
and they need not be prime. -/
theorem packing_log_bound (hRad : PolynomialRadical) {r z D : ℕ}
    (hr : 0<r) (hz : 0<z) (hD : 0<D)
    (d p : Fin r → ℕ) (hinj : Function.Injective d) (hd : ∀ i, d i ≤ D)
    (hp : ∀ i, p i ^ 2 ∣ z+d i) :
    (∑ i, Real.log (p i:ℝ)) ≤
      (3/2:ℝ)*Real.log (z:ℝ) +
        ((exponent r:ℝ)+1)*(r:ℝ)*Real.log ((D+1:ℕ):ℝ) := by
  let f : ℤ[X] := (packPoly d).map (Nat.castRingHom ℤ)
  let B : ℕ := (D+1)^r
  let m : ℕ := ∏ i, (z+d i)
  have hB : 2≤B := by
    dsimp [B]
    calc
      2 ≤ D+1 := by omega
      _ ≤ (D+1)^r := by
        conv_lhs => rw [← pow_one (D+1)]
        exact Nat.pow_le_pow_right (by omega) (by omega)
  have hm : 0<m := Nat.pos_of_ne_zero (Finset.prod_ne_zero_iff.mpr
    fun i _ => by have := hz; omega)
  have hfeval : f.eval (z:ℤ) = (m:ℤ) := by
    dsimp [f]
    rw [Polynomial.eval_map]
    change Polynomial.eval₂ (Nat.castRingHom ℤ) ((Nat.castRingHom ℤ) z) (packPoly d) = _
    rw [Polynomial.eval₂_at_apply, packPoly_eval]
    rfl
  have hdeg : f.natDegree = r := by
    dsimp [f]
    rw [Polynomial.natDegree_map_eq_of_injective (Nat.cast_injective) _]
    exact packPoly_degree d
  have hcoeff : ∀ i, |f.coeff i| ≤ (B:ℤ) := by
    intro i
    dsimp [f]
    rw [Polynomial.coeff_map]
    change |((packPoly d).coeff i:ℤ)| ≤ _
    rw [abs_of_nonneg (by positivity)]
    exact_mod_cast packPoly_coeff d D hd i
  have hs := packPoly_separable d hinj
  have hABC := hRad f B z hB (by omega) hs hcoeff (by rw [hfeval]; exact_mod_cast hm.ne')
  rw [hdeg, hfeval, Int.natAbs_natCast] at hABC
  have hz' : (0:ℝ)<z := by exact_mod_cast hz
  have hB' : (0:ℝ)<B := by exact_mod_cast (by omega : 0<B)
  have hrad' : (0:ℝ)<radN m := by exact_mod_cast Nat.pos_of_ne_zero (radN_ne_zero m)
  have hL := Real.log_le_log (Real.rpow_pos_of_pos hz' _) hABC
  rw [Real.log_rpow hz', Real.log_mul (pow_ne_zero _ hB'.ne') hrad'.ne',
    Real.log_pow] at hL
  have hzD : (0:ℝ)<(D+1:ℕ) := by positivity
  have hBlog : Real.log (B:ℝ) = (r:ℝ)*Real.log ((D+1:ℕ):ℝ) := by
    dsimp [B]
    push_cast
    rw [Real.log_pow]
  rw [hBlog] at hL
  have hmle : m ≤ z^r * (D+1)^r := by
    dsimp [m]
    calc
      _ ≤ ∏ i : Fin r, (z*(D+1)) := Finset.prod_le_prod' fun i _ => by
        have hh := hd i
        calc
          z+d i ≤ z+D := Nat.add_le_add_left hh _
          _ ≤ z*(D+1) := by
            rw [Nat.mul_add, Nat.mul_one]
            have hmul : D ≤ z*D := by simpa using Nat.mul_le_mul_right D (by omega : 1≤z)
            omega
      _ = _ := by simp [mul_pow]
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  have hmle' : (m:ℝ) ≤ (z:ℝ)^r * ((D+1:ℕ):ℝ)^r := by exact_mod_cast hmle
  have hlogm := Real.log_le_log hm' hmle'
  rw [Real.log_mul (pow_ne_zero _ hz'.ne') (pow_ne_zero _ hzD.ne'), Real.log_pow,
    Real.log_pow] at hlogm
  have hcharge :
      (∑ i, Real.log (p i:ℝ)) ≤ logDef m := by
    have hs₁ : (∑ i, Real.log (p i:ℝ)) ≤ ∑ i, logDef (z+d i) :=
      Finset.sum_le_sum fun i _ => square_divisor_charges _ _ (by omega) (hp i)
    exact hs₁.trans (logDef_product Finset.univ _ (fun i _ => by omega))
  unfold logDef at hcharge
  have haux : (∑ i, Real.log (p i:ℝ)) ≤
      (3/2:ℝ)*Real.log (z:ℝ)+((exponent r:ℝ)+1)*((r:ℝ)*Real.log ((D+1:ℕ):ℝ)) := by
    linarith
  convert haux using 1; ring

/-- If r distinct integers in one block carry square divisors with bases
larger than P, their logarithmic charge exceeds the input budget. -/
theorem no_packed_square_divisors (hRad : PolynomialRadical) {r z D P : ℕ}
    (hr : 0<r) (hz : 0<z) (hD : 0<D) (hP : 0<P)
    (hbudget : (3/2:ℝ)*Real.log (z:ℝ) +
      ((exponent r:ℝ)+1)*(r:ℝ)*Real.log ((D+1:ℕ):ℝ) < (r:ℝ)*Real.log (P:ℝ))
    (d p : Fin r → ℕ) (hinj : Function.Injective d) (hd : ∀ i, d i ≤ D)
    (hp : ∀ i, p i ^ 2 ∣ z+d i) (hlarge : ∀ i, P<p i) : False := by
  have h := packing_log_bound hRad hr hz hD d p hinj hd hp
  have hP' : (0:ℝ)<P := by exact_mod_cast hP
  have hsum : (r:ℝ)*Real.log (P:ℝ) ≤ ∑ i, Real.log (p i:ℝ) := by
    calc
      _ = ∑ _i : Fin r, Real.log (P:ℝ) := by simp [nsmul_eq_mul]
      _ ≤ _ := Finset.sum_le_sum fun i _ => Real.log_le_log hP' (by exact_mod_cast (hlarge i).le)
  linarith

/-- The finite cardinality version: a block has fewer than r marked values. -/
theorem marked_block_card_lt (hRad : PolynomialRadical) {r z D P : ℕ}
    (hr : 0<r) (hz : 0<z) (hD : 0<D) (hP : 0<P)
    (hbudget : (3/2:ℝ)*Real.log (z:ℝ) +
      ((exponent r:ℝ)+1)*(r:ℝ)*Real.log ((D+1:ℕ):ℝ) < (r:ℝ)*Real.log (P:ℝ))
    (S : Finset ℕ) (hS : ∀ m ∈ S, z ≤ m ∧ m ≤ z+D)
    (hmark : ∀ m ∈ S, ∃ p, P<p ∧ p^2 ∣ m) : S.card < r := by
  classical
  by_contra! hcard
  obtain ⟨T, hTS, hTr⟩ := Finset.exists_subset_card_eq hcard
  let e : Fin r ≃ T := (T.equivFinOfCardEq hTr).symm
  let m : Fin r → ℕ := fun i => (e i).val
  have hm : ∀ i, m i ∈ S := fun i => hTS (e i).property
  let d : Fin r → ℕ := fun i => m i-z
  have hzd : ∀ i, z + d i = m i := fun i => Nat.add_sub_of_le (hS _ (hm i)).1
  have hinj : Function.Injective d := by
    intro i j hij
    apply e.injective
    apply Subtype.ext
    change m i = m j
    rw [← hzd i, ← hzd j, hij]
  have hd : ∀ i, d i≤D := fun i => Nat.sub_le_iff_le_add.mpr (by
    have h := (hS _ (hm i)).2
    omega)
  choose p hlarge hp using (fun i => hmark _ (hm i))
  have hp' : ∀ i, p i^2 ∣ z+d i := by
    intro i
    rw [hzd i]
    exact hp i
  exact no_packed_square_divisors hRad hr hz hD hP hbudget d p hinj hd hp' hlarge

/-- A uniform finite packing count over an interval, by partition into blocks. -/
theorem marked_interval_card_le (hRad : PolynomialRadical) {r z D L P : ℕ}
    (hr : 0<r) (hz : 0<z) (hD : 0<D) (hP : 0<P)
    (hbudget : (3/2:ℝ)*Real.log ((z+L:ℕ):ℝ) +
      ((exponent r:ℝ)+1)*(r:ℝ)*Real.log ((D+1:ℕ):ℝ) < (r:ℝ)*Real.log (P:ℝ))
    (S : Finset ℕ) (hS : ∀ m ∈ S, z ≤ m ∧ m ≤ z+L)
    (hmark : ∀ m ∈ S, ∃ p, P<p ∧ p^2 ∣ m) :
    S.card ≤ (L/D+1)*(r-1) := by
  classical
  let blocks : ℕ → Finset ℕ := fun i => S.filter (fun m => z+i*D ≤ m ∧ m ≤ z+i*D+D)
  have hcov : S ⊆ (Finset.range (L/D+1)).biUnion blocks := by
    intro m hm
    let i := (m-z)/D
    have hi : i ≤ L/D := Nat.div_le_div_right (by have := (hS m hm).2; omega)
    refine Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr (by omega), ?_⟩
    apply Finset.mem_filter.mpr
    refine ⟨hm, ?_⟩
    have hlow : i*D ≤ m-z := Nat.div_mul_le_self _ _
    have hmod : (m-z)%D < D := Nat.mod_lt _ hD
    have hmod_eq := Nat.mod_add_div (m-z) D
    rw [Nat.mul_comm D] at hmod_eq
    change z + i*D ≤ m ∧ m ≤ z+i*D+D
    have hmz := (hS m hm).1
    dsimp [i] at *
    omega
  have hblock : ∀ i ∈ Finset.range (L/D+1), (blocks i).card ≤ r-1 := by
    intro i hi
    have hi' : i ≤ L/D := by simpa using hi
    have hstart : z+i*D ≤ z+L := by
      have hmul : i*D ≤ (L/D)*D := Nat.mul_le_mul_right _ hi'
      have hdiv := Nat.div_mul_le_self L D
      omega
    have hstartpos : 0<z+i*D := by omega
    have hstartpos' : (0:ℝ) < ((z+i*D:ℕ):ℝ) := by exact_mod_cast hstartpos
    have hstartlog : Real.log ((z+i*D:ℕ):ℝ) ≤ Real.log ((z+L:ℕ):ℝ) :=
      Real.log_le_log hstartpos' (by exact_mod_cast hstart)
    have hbudget' : (3/2:ℝ)*Real.log ((z+i*D:ℕ):ℝ) +
      ((exponent r:ℝ)+1)*(r:ℝ)*Real.log ((D+1:ℕ):ℝ) < (r:ℝ)*Real.log (P:ℝ) := by linarith
    have hc := marked_block_card_lt hRad hr hstartpos hD hP hbudget' (blocks i)
      (fun m hm => (Finset.mem_filter.mp hm).2)
      (fun m hm => hmark m (Finset.mem_filter.mp hm).1)
    omega
  calc
    _ ≤ ((Finset.range (L/D+1)).biUnion blocks).card := Finset.card_le_card hcov
    _ ≤ ∑ i ∈ Finset.range (L/D+1), (blocks i).card := Finset.card_biUnion_le
    _ ≤ ∑ _i ∈ Finset.range (L/D+1), (r-1) := Finset.sum_le_sum hblock
    _ = _ := by simp


/-- A generic logarithmic consequence of the stated polynomial radical input.
The value-size bound follows from an l¹ coefficient bound in the application. -/
theorem polynomial_log_deficit_bound (hRad : PolynomialRadical)
    (f : ℤ[X]) (B z : ℕ) (hB : 2≤B) (hz : 0<z)
    (hsep : (f.map (Int.castRingHom ℚ)).Separable)
    (hcoeff : ∀ i, |f.coeff i| ≤ (B:ℤ)) (hnev : f.eval (z:ℤ) ≠ 0)
    (hval : (f.eval (z:ℤ)).natAbs ≤ B * z^f.natDegree) :
    logDef (f.eval (z:ℤ)).natAbs ≤ (3/2:ℝ)*Real.log (z:ℝ) +
      ((exponent f.natDegree:ℝ)+1)*Real.log (B:ℝ) := by
  let m := (f.eval (z:ℤ)).natAbs
  have hm : 0<m := Nat.pos_of_ne_zero (by simpa [m] using hnev)
  have h := hRad f B z (by omega) (by omega) hsep hcoeff hnev
  have hz' : (0:ℝ)<z := by exact_mod_cast hz
  have hB' : (0:ℝ)<B := by exact_mod_cast (by omega : 0<B)
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  have hrad' : (0:ℝ)<radN m := by exact_mod_cast Nat.pos_of_ne_zero (radN_ne_zero m)
  have hlog := Real.log_le_log (Real.rpow_pos_of_pos hz' _) h
  change Real.log ((z:ℝ)^((f.natDegree:ℝ)-3/2)) ≤
    Real.log ((B:ℝ)^exponent f.natDegree*(radN m:ℝ)) at hlog
  rw [Real.log_rpow hz', Real.log_mul (pow_ne_zero _ hB'.ne') hrad'.ne',
    Real.log_pow] at hlog
  have hval' : (m:ℝ) ≤ (B:ℝ)*(z:ℝ)^f.natDegree := by exact_mod_cast hval
  have hv := Real.log_le_log hm' hval'
  rw [Real.log_mul hB'.ne' (pow_ne_zero _ hz'.ne'), Real.log_pow] at hv
  change logDef m ≤ _
  unfold logDef
  nlinarith

/-- If a separable product of two transfer factors has the stated coefficient
and height bound, two actual square contacts must fit in its radical budget. -/
theorem two_polynomial_square_contacts (hRad : PolynomialRadical)
    (f g : ℤ[X]) (B z p q : ℕ)
    (hB : 2≤B) (hz : 0<z)
    (hsep : ((f*g).map (Int.castRingHom ℚ)).Separable)
    (hcoeff : ∀ i, |(f*g).coeff i| ≤ (B:ℤ))
    (hf : f.eval (z:ℤ) ≠ 0) (hg : g.eval (z:ℤ) ≠ 0)
    (hval : ((f*g).eval (z:ℤ)).natAbs ≤ B*z^(f*g).natDegree)
    (hp : p^2 ∣ (f.eval (z:ℤ)).natAbs)
    (hq : q^2 ∣ (g.eval (z:ℤ)).natAbs) :
    Real.log (p:ℝ)+Real.log (q:ℝ) ≤ (3/2:ℝ)*Real.log (z:ℝ) +
      ((exponent (f*g).natDegree:ℝ)+1)*Real.log (B:ℝ) := by
  have hfp : 0<(f.eval (z:ℤ)).natAbs := Nat.pos_of_ne_zero (by simpa using hf)
  have hgp : 0<(g.eval (z:ℤ)).natAbs := Nat.pos_of_ne_zero (by simpa using hg)
  have hfg : (f*g).eval (z:ℤ) ≠ 0 := by rw [Polynomial.eval_mul]; exact mul_ne_zero hf hg
  have hsum := add_le_add (square_divisor_charges _ _ hfp hp) (square_divisor_charges _ _ hgp hq)
  have hm := logDef_mul _ _ hfp hgp
  have hb := polynomial_log_deficit_bound hRad (f*g) B z hB hz hsep hcoeff hfg hval
  rw [Polynomial.eval_mul, Int.natAbs_mul] at hb
  exact hsum.trans (hm.trans hb)

/-- Exact consecutive-factor transfer for natural factorials. -/
theorem factorial_transfer_product (n h : ℕ) :
    (n+h).factorial = n.factorial * ∏ i ∈ Finset.range h, (n+i+1) := by
  induction h with
  | zero => simp
  | succ h ih =>
    rw [Nat.add_succ, Nat.factorial_succ, Finset.prod_range_succ, ih]
    ring

def transferPoly (h : ℕ) (c b : ℤ) : ℤ[X] :=
  C c * (∏ i ∈ Finset.range h, (X+C ((i+1:ℕ):ℤ))) - C b

/-- An actual common divisor of two shifted factorials divides the transfer
polynomial value, without any primality or size assumption. -/
theorem shared_factorial_divisor_dvd_transfer (n h : ℕ) (c b k : ℤ)
    (hu : k ∣ (n.factorial:ℤ)+c) (hv : k ∣ ((n+h).factorial:ℤ)+b) :
    k ∣ (transferPoly h c b).eval (n:ℤ) := by
  let P : ℤ := ∏ i ∈ Finset.range h, ((n+i+1:ℕ):ℤ)
  have heq : ((n+h).factorial:ℤ) = (n.factorial:ℤ)*P := by
    dsimp [P]
    exact_mod_cast factorial_transfer_product n h
  have hval : (transferPoly h c b).eval (n:ℤ) = c*P-b := by
    simp [transferPoly, P, Polynomial.eval_prod, add_assoc]
  rw [hval]
  have hmul : k ∣ ((n.factorial:ℤ)+c)*P := dvd_mul_of_dvd_left hu _
  have ht := dvd_sub hmul hv
  rw [heq] at ht
  convert ht using 1; ring


/-- A convenient sufficient budget for the prefix application. All finite
logarithmic scale inequalities are explicit parameters. -/
theorem prefix_budget_interval_count
    (hRad : PolynomialRadical) {r z D L P M X : ℕ}
    (hr : 0<r) (hz : 0<z) (hD : 0<D) (hP : 0<P)
    (hM : 0<M) (hX : 1<X) (hheight : z+L ≤ 4*M)
    (hlarge : (3/2:ℝ)*Real.log 4 < Real.log (X:ℝ))
    (hcharge : (3/2:ℝ)*Real.log (M:ℝ)+2*Real.log (X:ℝ) ≤
       (r:ℝ)*Real.log (P:ℝ))
    (hcost : ((exponent r:ℝ)+1)*(r:ℝ)*Real.log ((D+1:ℕ):ℝ) ≤
       Real.log (X:ℝ)/2)
    (S : Finset ℕ) (hS : ∀ m ∈ S, z ≤ m ∧ m ≤ z+L)
    (hmark : ∀ m ∈ S, ∃ p, P<p ∧ p^2 ∣ m) :
    S.card ≤ (L/D+1)*(r-1) := by
  have hheight' : ((z+L:ℕ):ℝ) ≤ 4*(M:ℝ) := by exact_mod_cast hheight
  have hz' : (0:ℝ)<((z+L:ℕ):ℝ) := by exact_mod_cast (by omega : 0<z+L)
  have hM' : (0:ℝ)<M := by exact_mod_cast hM
  have hlog := Real.log_le_log hz' hheight'
  rw [Real.log_mul (by norm_num) hM'.ne'] at hlog
  have hXpos : (0:ℝ)<(X:ℝ) := by positivity
  have hXgt : (1:ℝ)<X := by exact_mod_cast hX
  have hlogX := Real.log_pos hXgt
  have hbudget : (3/2:ℝ)*Real.log ((z+L:ℕ):ℝ) +
      ((exponent r:ℝ)+1)*(r:ℝ)*Real.log ((D+1:ℕ):ℝ) <
      (r:ℝ)*Real.log (P:ℝ) := by linarith
  exact marked_interval_card_le hRad hr hz hD hP hbudget S hS hmark

/-- Algebraic optimization of the inner tower coefficient within this packing
scheme: 200*(t+2)^3/(t+1)^2 is minimized at t=1. -/
theorem leading_coefficient_min (t : ℝ) (ht : 0≤t) :
    (1350:ℝ)*(t+1)^2 ≤ 200*(t+2)^3 := by
  have hh : (0:ℝ)≤(t-1)^2*(4*t+5) := mul_nonneg (sq_nonneg _) (by linarith)
  nlinarith [hh]


end
end FactorialContactPacking

#print axioms FactorialContactPacking.square_divisor_charges
#print axioms FactorialContactPacking.logDef_product
#print axioms FactorialContactPacking.packPoly_coeff
#print axioms FactorialContactPacking.packPoly_separable
#print axioms FactorialContactPacking.packing_log_bound
#print axioms FactorialContactPacking.no_packed_square_divisors

#print axioms FactorialContactPacking.marked_block_card_lt
#print axioms FactorialContactPacking.marked_interval_card_le

#print axioms FactorialContactPacking.polynomial_log_deficit_bound
#print axioms FactorialContactPacking.two_polynomial_square_contacts
#print axioms FactorialContactPacking.shared_factorial_divisor_dvd_transfer

#print axioms FactorialContactPacking.prefix_budget_interval_count
#print axioms FactorialContactPacking.leading_coefficient_min
