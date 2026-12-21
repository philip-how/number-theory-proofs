import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.CharP.Two
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.RingTheory.Polynomial.GaussLemma
import Mathlib.Algebra.GCDMonoid.IntegrallyClosed
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Polynomial.Derivative

open Polynomial
open scoped BigOperators

namespace FactorialResidueDensity

noncomputable section

/-- The rising-factorial polynomial and its decrement. -/
def lagProd (h : ℕ) : ℤ[X] :=
  ∏ j ∈ Finset.range h, (X + C (j:ℤ))

def lagPoly (h : ℕ) : ℤ[X] := lagProd h - C 1

theorem lagProd_monic (h : ℕ) : (lagProd h).Monic := by
  unfold lagProd
  exact Polynomial.monic_prod_of_monic _ _ (fun j _ => monic_X_add_C _)

theorem lagProd_degree (h : ℕ) : (lagProd h).natDegree = h := by
  unfold lagProd
  rw [Polynomial.natDegree_prod]
  · calc
      (∑ j ∈ Finset.range h, (X + C (j:ℤ)).natDegree) =
          ∑ _j ∈ Finset.range h, (1:ℕ) :=
        Finset.sum_congr rfl (fun j _ => Polynomial.natDegree_X_add_C (j:ℤ))
      _ = h := by simp
  · intro j hj
    exact (monic_X_add_C (j:ℤ)).ne_zero

theorem lagPoly_degree (h : ℕ) : (lagPoly h).natDegree = h := by
  rw [lagPoly, Polynomial.natDegree_sub_C, lagProd_degree]

theorem lagPoly_monic {h : ℕ} (hh : 0<h) : (lagPoly h).Monic := by
  unfold lagPoly
  apply (lagProd_monic h).sub_of_left
  rw [Polynomial.degree_eq_natDegree (lagProd_monic h).ne_zero, lagProd_degree]
  simp [hh]

theorem lagPoly_eval_neg {h j : ℕ} (hj : j<h) :
    (lagPoly h).eval (-(j:ℤ)) = -1 := by
  have hz : (lagProd h).eval (-(j:ℤ)) = 0 := by
    rw [lagProd, Polynomial.eval_prod]
    apply Finset.prod_eq_zero (Finset.mem_range.mpr hj)
    simp
  rw [lagPoly, eval_sub, hz, eval_C]
  ring

theorem monic_factors_eval_sum_zero {g G : ℤ[X]} {h : ℕ} (hf : g*G = lagPoly h)
    {j : ℕ} (hj : j<h) : (g+G).eval (-(j:ℤ)) = 0 := by
  have heq : g.eval (-(j:ℤ)) * G.eval (-(j:ℤ)) = -1 := by
    rw [← eval_mul, hf, lagPoly_eval_neg hj]
  rw [eval_add]
  rcases Int.mul_eq_neg_one_iff_eq_one_or_neg_one.mp heq with h | h
  · rw [h.1,h.2]; norm_num
  · rw [h.1,h.2]; norm_num

/-- Classical irreducibility argument over the integers: a proposed
nonconstant monic factorization forces g+G to vanish at too many points. -/
theorem lagPoly_irreducible {h : ℕ} (hh : 0<h) : Irreducible (lagPoly h) := by
  rw [(lagPoly_monic hh).irreducible_iff_natDegree]
  refine ⟨?_, ?_⟩
  · intro heq
    have := lagPoly_degree h
    rw [heq] at this
    simp at this
    omega
  · intro g G hg hG hp
    by_contra! hnon
    have hsumdeg : g.natDegree+G.natDegree=h := by
      rw [← hg.natDegree_mul hG, hp, lagPoly_degree]
    have hdeg : (g+G).natDegree < Fintype.card (Fin h) := by
      rw [Fintype.card_fin]
      exact (natDegree_add_le _ _).trans_lt (by omega)
    have heval : ∀ j : Fin h, (g+G).eval (-(j.val:ℤ))=0 :=
      fun j => monic_factors_eval_sum_zero hp j.isLt
    have hinj : Function.Injective (fun j : Fin h => -(j.val:ℤ)) := by
      intro i j hij
      apply Fin.ext
      exact_mod_cast neg_inj.mp hij
    have hz := Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero
      (g+G) hinj heval hdeg
    have hneg : g = -G := eq_neg_of_add_eq_zero_left hz
    have hcoeff := congrArg Polynomial.leadingCoeff hneg
    rw [hg.leadingCoeff, leadingCoeff_neg, hG.leadingCoeff] at hcoeff
    norm_num at hcoeff

/-- Shifted even/odd multiplicity form of the polynomial modulo 2. -/
def pairedPoly (k : ℕ) : (ZMod 2)[X] := X^(k+1)*(X+1)^k-1

def cubic₁ : (ZMod 2)[X] := X^3+X+1
def cubic₂ : (ZMod 2)[X] := X^3+X^2+1

/-- First explicit cubic factor certificate over F₂. -/
theorem cubic₁_sub : cubic₁ ∣ (X+1)-(X^3 : (ZMod 2)[X]) := by
  use 1
  dsimp [cubic₁]
  ring_nf
  simp [CharTwo.sub_eq_add]

theorem cubic₁_seven : cubic₁ ∣ (X^7-1 : (ZMod 2)[X]) := by
  use X^4+X^2+X+1
  dsimp [cubic₁]
  ring_nf
  simp [CharTwo.two_eq_zero, CharTwo.neg_eq]

theorem cubic₂_sub : cubic₂ ∣ (X+1)-(X^5 : (ZMod 2)[X]) := by
  use X^2+X+1
  dsimp [cubic₂]
  ring_nf
  simp [CharTwo.two_eq_zero, CharTwo.sub_eq_add]

theorem cubic₂_seven : cubic₂ ∣ (X^7-1 : (ZMod 2)[X]) := by
  use X^4+X^3+X^2+1
  dsimp [cubic₂]
  ring_nf
  simp [CharTwo.two_eq_zero, CharTwo.neg_eq]

/-- Divisibility gives equality in the quotient by the indicated polynomial. -/
private theorem quotient_eq_of_dvd_sub {a b g : (ZMod 2)[X]} (h : g ∣ a-b) :
    Ideal.Quotient.mk (Ideal.span {g}) a =
    Ideal.Quotient.mk (Ideal.span {g}) b := by
  apply sub_eq_zero.mp
  rw [← map_sub]
  exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton.mpr h)

theorem cubic₁_factor (j : ℕ) : cubic₁ ∣ pairedPoly (7*j+5) := by
  let φ := Ideal.Quotient.mk (Ideal.span {cubic₁})
  have ha : φ (X+1) = φ X ^ 3 := by
    simpa only [φ, map_pow] using quotient_eq_of_dvd_sub cubic₁_sub
  have hb : φ X ^ 7 = 1 := by
    simpa only [φ, map_pow, map_one] using quotient_eq_of_dvd_sub cubic₁_seven
  have hz : φ (pairedPoly (7*j+5)) = 0 := by
    unfold pairedPoly
    rw [map_sub, map_mul, map_pow, map_pow, map_one, ha, ← pow_mul, ← pow_add]
    have hexp : (7*j+5+1)+3*(7*j+5)=7*(4*j+3) := by omega
    rw [hexp, pow_mul, hb, one_pow, sub_self]
  exact Ideal.mem_span_singleton.mp (Ideal.Quotient.eq_zero_iff_mem.mp hz)

theorem cubic₂_factor (j : ℕ) : cubic₂ ∣ pairedPoly (7*j+1) := by
  let φ := Ideal.Quotient.mk (Ideal.span {cubic₂})
  have ha : φ (X+1) = φ X ^ 5 := by
    simpa only [φ, map_pow] using quotient_eq_of_dvd_sub cubic₂_sub
  have hb : φ X ^ 7 = 1 := by
    simpa only [φ, map_pow, map_one] using quotient_eq_of_dvd_sub cubic₂_seven
  have hz : φ (pairedPoly (7*j+1)) = 0 := by
    unfold pairedPoly
    rw [map_sub, map_mul, map_pow, map_pow, map_one, ha, ← pow_mul, ← pow_add]
    have hexp : (7*j+1+1)+5*(7*j+1)=7*(6*j+1) := by omega
    rw [hexp, pow_mul, hb, one_pow, sub_self]
  exact Ideal.mem_span_singleton.mp (Ideal.Quotient.eq_zero_iff_mem.mp hz)

theorem lagProd_succ (h : ℕ) : lagProd (h+1)=lagProd h*(X+C (h:ℤ)) := by
  simp [lagProd, Finset.prod_range_succ]

theorem lagProd_mod_two (k : ℕ) :
    (lagProd (2*k+1)).map (Int.castRingHom (ZMod 2)) =
      X^(k+1)*(X+1)^k := by
  induction k with
  | zero => simp [lagProd]
  | succ k ih =>
    rw [show 2*(k+1)+1=(2*k+1)+1+1 by omega, lagProd_succ, lagProd_succ,
      Polynomial.map_mul, Polynomial.map_mul, ih]
    have hodd : ((2*k+1:ℕ):ZMod 2) = 1 := by
      push_cast
      simp [CharTwo.two_eq_zero]
    have heven : ((2*k+2:ℕ):ZMod 2) = 0 := by
      push_cast
      simp [CharTwo.two_eq_zero]
    have hoddc : (Int.castRingHom (ZMod 2)) ((2*k+1:ℕ):ℤ) = 1 := by
      change (((2*k+1:ℕ):ℤ):ZMod 2)=1
      simpa only [Int.cast_natCast] using hodd
    have hevenc : (Int.castRingHom (ZMod 2)) ((2*k+2:ℕ):ℤ) = 0 := by
      change (((2*k+2:ℕ):ℤ):ZMod 2)=0
      simpa only [Int.cast_natCast] using heven
    simp only [Polynomial.map_add, Polynomial.map_X, Polynomial.map_C]
    rw [hoddc, hevenc]
    simp
    rw [pow_succ, pow_succ]
    ring

theorem lagPoly_mod_two (k : ℕ) :
    (lagPoly (2*k+1)).map (Int.castRingHom (ZMod 2)) = pairedPoly k := by
  rw [lagPoly, Polynomial.map_sub, lagProd_mod_two]
  simp [pairedPoly]

/-- Cubic-factor certificates for actual factorial lag polynomials. -/
theorem lag_cubic11 (j : ℕ) :
    cubic₁ ∣ (lagPoly (14*j+11)).map (Int.castRingHom (ZMod 2)) := by
  rw [show 14*j+11=2*(7*j+5)+1 by omega, lagPoly_mod_two]
  exact cubic₁_factor j

theorem lag_cubic3 (j : ℕ) :
    cubic₂ ∣ (lagPoly (14*j+3)).map (Int.castRingHom (ZMod 2)) := by
  rw [show 14*j+3=2*(7*j+1)+1 by omega, lagPoly_mod_two]
  exact cubic₂_factor j

theorem pairedPoly_eval_zero (k : ℕ) : (pairedPoly k).eval 0 ≠ 0 := by
  simp [pairedPoly]

theorem pairedPoly_eval_one {k : ℕ} (hk : 0<k) : (pairedPoly k).eval 1 ≠ 0 := by
  simp [pairedPoly, CharTwo.add_self_eq_zero, zero_pow hk.ne']


/-- Gauss lemma upgrades the monic integer irreducibility to Q. -/
theorem lagPoly_irreducible_rat {h : ℕ} (hh : 0<h) :
    Irreducible ((lagPoly h).map (Int.castRingHom ℚ)) := by
  letI : IsIntegrallyClosed ℤ := GCDMonoid.toIsIntegrallyClosed
  exact ((lagPoly_monic hh).irreducible_iff_irreducible_map_fraction_map (K := ℚ)).mp
    (lagPoly_irreducible hh)

/-- Derivative in even k: it has no possible roots outside 0 and 1. -/
theorem pairedPoly_derivative_even {k : ℕ} (hk : Even k) :
    (pairedPoly k).derivative = X^k*(X+1)^k := by
  have hzero : (k:ZMod 2)=0 := by
    obtain ⟨a, ha⟩ := hk
    rw [ha]
    push_cast
    exact CharTwo.add_self_eq_zero _
  have hone : ((k+1:ℕ):ZMod 2)=1 := by push_cast; simp [hzero]
  simp [pairedPoly, Polynomial.derivative_sub, Polynomial.derivative_mul,
    Polynomial.derivative_pow, hzero, hone]

/-- Derivative in odd k: it again has no possible roots outside 0 and 1. -/
theorem pairedPoly_derivative_odd {k : ℕ} (hk : Odd k) :
    (pairedPoly k).derivative = X^(k+1)*(X+1)^(k-1) := by
  have hone : (k:ZMod 2)=1 := by
    obtain ⟨a, ha⟩ := hk
    rw [ha]
    push_cast
    simp [CharTwo.two_eq_zero]
  have hzero : ((k+1:ℕ):ZMod 2)=0 := by push_cast; simp [hone, CharTwo.add_self_eq_zero]
  simp [pairedPoly, Polynomial.derivative_sub, Polynomial.derivative_mul,
    Polynomial.derivative_pow, hzero, hone]


/-- The actual integer factorial ratio is the rising-product value. -/
theorem factorial_rising_product (n h : ℕ) :
    (n+h).factorial = n.factorial * ∏ j ∈ Finset.range h, (n+j+1) := by
  induction h with
  | zero => simp
  | succ h ih =>
    rw [Nat.add_succ, Nat.factorial_succ, Finset.prod_range_succ, ih]
    ring

/-- The polynomial root is an actual factorial collision, not merely a
generic transition. This identity works before any reduction modulo a prime. -/
theorem lag_factorial_identity (n h : ℕ) :
    ((n+h).factorial:ℤ)-(n.factorial:ℤ) =
      (n.factorial:ℤ)*(lagPoly h).eval ((n+1:ℕ):ℤ) := by
  let P : ℤ := ∏ j ∈ Finset.range h, ((n+j+1:ℕ):ℤ)
  have hprod : ((n+h).factorial:ℤ) = (n.factorial:ℤ)*P := by
    dsimp [P]
    exact_mod_cast factorial_rising_product n h
  have hev : (lagPoly h).eval ((n+1:ℕ):ℤ) = P-1 := by
    unfold lagPoly lagProd
    simp only [eval_sub, eval_prod, eval_add, eval_X, eval_C, Nat.cast_add, Nat.cast_one]
    dsimp [P]
    simp [add_assoc, add_left_comm, add_comm]
  rw [hprod, hev]
  ring

theorem collision_of_lag_root (n h : ℕ) (p : ℤ)
    (hp : p ∣ (lagPoly h).eval ((n+1:ℕ):ℤ)) :
    p ∣ ((n+h).factorial:ℤ)-(n.factorial:ℤ) := by
  rw [lag_factorial_identity]
  exact dvd_mul_of_dvd_right hp _


/-- The exact finite mixed-moment identity behind the coprime-degree sieve.
The empty-subset case of hmoment includes normalization of the weights. -/
theorem finite_product_moment {ι Ω : Type*} [DecidableEq ι]
    (s : Finset ι) (P : Finset Ω) (w : Ω → ℝ) (a : Ω → ι → ℝ) (b : ι → ℝ)
    (hmoment : ∀ t ⊆ s,
      (∑ x ∈ P, w x * ∏ j ∈ t, a x j) = ∏ j ∈ t, b j) :
    (∑ x ∈ P, w x * ∏ j ∈ s, (1-a x j)) = ∏ j ∈ s, (1-b j) := by
  classical
  calc
    _ = ∑ x ∈ P, ∑ t ∈ s.powerset,
        (-1:ℝ)^t.card * (w x * ∏ j ∈ t, a x j) := by
      apply Finset.sum_congr rfl
      intro x hx
      rw [Finset.prod_sub (fun _ => (1:ℝ)) (a x), Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro t ht
      simp [mul_comm, mul_assoc]
    _ = ∑ t ∈ s.powerset, (-1:ℝ)^t.card * (∑ x ∈ P, w x * ∏ j ∈ t, a x j) := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro t ht
      rw [Finset.mul_sum]
    _ = ∑ t ∈ s.powerset, (-1:ℝ)^t.card * ∏ j ∈ t, b j := by
      apply Finset.sum_congr rfl
      intro t ht
      rw [hmoment t (Finset.mem_powerset.mp ht)]
    _ = _ := by
      rw [Finset.prod_sub (fun _ => (1:ℝ)) b]
      simp

/-- The zero-observation mass is at most the product of complements, under
the given exact mixed-moment identities. -/
theorem finite_no_collision_bound {ι Ω : Type*} [DecidableEq ι]
    (s : Finset ι) (P : Finset Ω) (w : Ω → ℝ) (a : Ω → ι → ℝ) (b : ι → ℝ)
    (hw : ∀ x ∈ P, 0≤w x) (ha : ∀ x ∈ P, ∀ j ∈ s, a x j≤1)
    (hmoment : ∀ t ⊆ s,
      (∑ x ∈ P, w x * ∏ j ∈ t, a x j) = ∏ j ∈ t, b j)
    (Q : Finset Ω) (hQ : Q ⊆ P) (hzero : ∀ x ∈ Q, ∀ j ∈ s, a x j=0) :
    (∑ x ∈ Q, w x) ≤ ∏ j ∈ s, (1-b j) := by
  classical
  rw [← finite_product_moment s P w a b hmoment]
  calc
    _ = ∑ x ∈ Q, w x * ∏ j ∈ s, (1-a x j) := by
      apply Finset.sum_congr rfl
      intro x hx
      have hh : (∏ j ∈ s, (1-a x j)) = 1 := by
        apply Finset.prod_eq_one
        intro j hj
        rw [hzero x hx j hj, sub_zero]
      rw [hh, mul_one]
    _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg hQ (fun x hx _ =>
      mul_nonneg (hw x hx) (Finset.prod_nonneg (fun j hj => sub_nonneg.mpr (ha x hx j hj))))


end
end FactorialResidueDensity

#print axioms FactorialResidueDensity.lagPoly_irreducible
#print axioms FactorialResidueDensity.cubic₁_factor
#print axioms FactorialResidueDensity.cubic₂_factor

#print axioms FactorialResidueDensity.lag_cubic11
#print axioms FactorialResidueDensity.lag_cubic3
#print axioms FactorialResidueDensity.pairedPoly_eval_zero
#print axioms FactorialResidueDensity.pairedPoly_eval_one

#print axioms FactorialResidueDensity.lagPoly_irreducible_rat
#print axioms FactorialResidueDensity.pairedPoly_derivative_even
#print axioms FactorialResidueDensity.pairedPoly_derivative_odd

#print axioms FactorialResidueDensity.lag_factorial_identity
#print axioms FactorialResidueDensity.collision_of_lag_root

#print axioms FactorialResidueDensity.finite_product_moment
#print axioms FactorialResidueDensity.finite_no_collision_bound
