
import RationalMarker
import SignedRemainder

open scoped BigOperators
open Finset

namespace FactorialMarker

/-- The reduced rational packet with actual factorial numerator:
a strict quotient below the radical threshold forces opposite signs
and the stated constant/remainder magnitude comparison. -/
theorem factorial_reduced_signed_marker
    (n W U D u v p t e : ℕ) (c a : ℤ)
    (hc : c ≠ 0) (hW : 0<W) (hU : 0<U) (hu : 0<u) (hv : 1≤v)
    (he : 2≤e) (het : e≤t) (ha : a ≠ 0)
    (hND : n.factorial*D = U*W^t)
    (hoff : a = (v*p:ℕ) - (u*W:ℕ))
    (hrel : 4*a.natAbs ≤ u*W)
    (hsmall :
      8*c.natAbs*p^2*(c*(D:ℤ)*(u:ℤ)^t+(U:ℤ)*truncatedRemainder a (v*p:ℕ) t (e-1)).natAbs
        < 3*(∏ q ∈ n.factorial.primeFactors, q)*p^e*Nat.gcd U (c.natAbs*u^t)) :
    let C := c*(D:ℤ)*(u:ℤ)^t
    let B := (U:ℤ)*truncatedRemainder a (v*p:ℕ) t (e-1)
    C*B < 0 ∧ |B| < 2*|C| ∧ 2*|C| < 3*|B| := by
  dsimp only
  let G := Nat.gcd U (c.natAbs*u^t)
  let Q := U/G
  have hG : 0<G := Nat.gcd_pos_of_pos_left _ hU
  have hUeq : U=G*Q := (Nat.mul_div_cancel' (Nat.gcd_dvd_left U (c.natAbs*u^t))).symm
  have hQpos : 0<Q := Nat.pos_of_ne_zero (fun hz => by
    rw [hz, mul_zero] at hUeq
    exact (Nat.ne_of_gt hU) hUeq)
  have hcpos : 0<c.natAbs := Int.natAbs_pos.mpr hc
  have hX : c.natAbs*u*W*Q ≠ 0 := by positivity
  have hrd := marker_rad_dvd n.factorial W U D c.natAbs u G Q t
    hND hUeq (Nat.gcd_dvd_right _ _) hX
  have hr := Nat.le_of_dvd (Nat.pos_of_ne_zero hX) hrd
  have hrG : (∏ q ∈ n.factorial.primeFactors, q)*G ≤ c.natAbs*(u*W)*U := by
    calc
      _ ≤ (c.natAbs*u*W*Q)*G := Nat.mul_le_mul_right G hr
      _ = _ := by rw [hUeq]; ring
  have habs : (a.natAbs:ℤ)=|a| := by
    by_cases hz : 0≤a
    · rw [Int.ofNat_natAbs_of_nonneg hz, abs_of_nonneg hz]
    · have hn : a≤0 := by omega
      rw [Int.ofNat_natAbs_of_nonpos hn, abs_of_nonpos hn]
  have hrelI : 4*(a.natAbs:ℤ) ≤ (u*W:ℕ) := by exact_mod_cast hrel
  rw [habs] at hrelI
  have hale : -a ≤ |a| := neg_le_abs _
  have hMI : 3*((u*W:ℕ):ℤ) ≤ 4*((v*p:ℕ):ℤ) := by omega
  have hMn : 3*(u*W) ≤ 4*(v*p) := by exact_mod_cast hMI
  have hM : 3*(u*W) ≤ 4*v*p := by simpa [Nat.mul_assoc] using hMn
  have hab : |a| ≤ (v*p:ℕ) := by omega
  exact actual_truncated_remainder_forces_cancellation
    (∏ q ∈ n.factorial.primeFactors, q) c.natAbs (u*W) U G p v t e
    a (c*(D:ℤ)*(u:ℤ)^t) hrG hM ha hab hv he het hsmall

#print axioms factorial_reduced_signed_marker



/-- Equation (21) for the actual factorial packet before cancelling
the common denominator factor. The conclusion is about the original
constant and signed truncated terms. -/
theorem factorial_unrestricted_signed_marker
    (n W U D u v p t e : ℕ) (c a : ℤ)
    (hc : c ≠ 0) (hW : 0<W) (hU : 0<U) (hD : 0<D)
    (hu : 0<u) (hv : 1≤v)
    (he : 2≤e) (het : e≤t) (ha : a ≠ 0)
    (hND : n.factorial*D = U*W^t) (hUD : Nat.Coprime U D)
    (hoff : a = (v*p:ℕ) - (u*W:ℕ))
    (hrel : 4*a.natAbs ≤ u*W)
    (hsmall :
      8*c.natAbs*p^2*(c*(D:ℤ)*(u:ℤ)^t+(U:ℤ)*truncatedRemainder a (v*p:ℕ) t (e-1)).natAbs
        < 3*(∏ q ∈ n.factorial.primeFactors, q)*p^e*
          Nat.gcd U (c.natAbs*u^t)*Nat.gcd D (v^e)) :
    let C := c*(D:ℤ)*(u:ℤ)^t
    let B := (U:ℤ)*truncatedRemainder a (v*p:ℕ) t (e-1)
    C*B < 0 ∧ |B| < 2*|C| ∧ 2*|C| < 3*|B| := by
  dsimp only
  let d := Nat.gcd W v
  let W' := W/d
  let v' := v/d
  let a' : ℤ := (v'*p:ℕ) - (u*W':ℕ)
  have hd : 0<d := Nat.gcd_pos_of_pos_left _ hW
  have hw' : d*W'=W := Nat.mul_div_cancel' (Nat.gcd_dvd_left W v)
  have hv' : d*v'=v := Nat.mul_div_cancel' (Nat.gcd_dvd_right W v)
  have hwp : 0<W' := Nat.pos_of_ne_zero (fun hz => by
    rw [hz, mul_zero] at hw'
    exact (Nat.ne_of_gt hW) hw'.symm)
  have hvp : 0<v' := Nat.pos_of_ne_zero (fun hz => by
    rw [hz, mul_zero] at hv'
    omega)
  have hcop : Nat.Coprime W' v' := Nat.coprime_div_gcd_div_gcd hd
  have hascale : a=(d:ℤ)*a' := by
    rw [hoff, ← hw', ← hv']
    dsimp [a']
    ring
  have hap : a' ≠ 0 := fun hz => ha (by rw [hascale,hz,mul_zero])
  have habs : a.natAbs=d*a'.natAbs := by rw [hascale, Int.natAbs_mul]; simp
  have hrel' : 4*a'.natAbs≤u*W' := by
    apply Nat.le_of_mul_le_mul_left _ hd
    calc
      d*(4*a'.natAbs)=4*a.natAbs := by rw [habs]; ring
      _ ≤ u*W := hrel
      _ = d*(u*W') := by rw [← hw']; ring
  let g := Nat.gcd D (d^t)
  let D' := D/g
  let x := d^t/g
  let U' := U*x
  have hg : 0<g := Nat.gcd_pos_of_pos_left _ hD
  have hD' : g*D'=D := Nat.mul_div_cancel' (Nat.gcd_dvd_left D (d^t))
  have hx : g*x=d^t := Nat.mul_div_cancel' (Nat.gcd_dvd_right D (d^t))
  have hdx : Nat.Coprime D' x := Nat.coprime_div_gcd_div_gcd hg
  have hxp : 0<x := Nat.pos_of_ne_zero (fun hz => by
    rw [hz, mul_zero] at hx
    exact (Nat.ne_of_gt (pow_pos hd t)) hx.symm)
  have hUp : 0<U' := Nat.mul_pos hU hxp
  have hDD : D ∣ W^t := by
    have hh : D ∣ U*W^t := by rw [← hND]; exact dvd_mul_left D _
    exact hUD.symm.dvd_of_dvd_mul_left hh
  have hpow : W^t=g*(x*W'^t) := by rw [← hw', mul_pow, ← hx, mul_assoc]
  have hDdvd : D' ∣ W'^t := by
    have hh : g*D' ∣ g*(x*W'^t) := by rw [hD', ← hpow]; exact hDD
    exact hdx.dvd_of_dvd_mul_left (Nat.dvd_of_mul_dvd_mul_left hg hh)
  have hG2' : Nat.gcd D' (v'^e)=1 :=
    (Nat.Coprime.coprime_dvd_left hDdvd (hcop.pow t e)).gcd_eq_one
  have hscale : U*d^t=g*U' := by
    rw [← hx]
    dsimp [U']
    ring
  have hND' : n.factorial*D'=U'*W'^t := by
    apply Nat.eq_of_mul_eq_mul_left hg
    calc
      g*(n.factorial*D')=n.factorial*D := by rw [← hD']; ring
      _ = U*W^t := hND
      _ = g*(U'*W'^t) := by rw [hpow]; dsimp [U']; ring
  let G := Nat.gcd U (c.natAbs*u^t)
  let G' := Nat.gcd U' (c.natAbs*u^t)
  have hG'pos : 0<G' := Nat.gcd_pos_of_pos_left _ hUp
  have hGdiv : G ∣ G' := by
    apply Nat.dvd_gcd
    exact dvd_trans (Nat.gcd_dvd_left _ _) (dvd_mul_right U x)
    exact Nat.gcd_dvd_right _ _
  have hGle : G≤G' := Nat.le_of_dvd hG'pos hGdiv
  have hG2div : Nat.gcd D (v^e) ∣ g := by
    have hh := gcd_cancel_core D d v' e t hD het
    rw [hv', hG2'] at hh
    simpa [g, D'] using hh
  have hG2le : Nat.gcd D (v^e) ≤ g := Nat.le_of_dvd hg hG2div
  let C := c*(D:ℤ)*(u:ℤ)^t
  let B := (U:ℤ)*truncatedRemainder a (v*p:ℕ) t (e-1)
  let C' := c*(D':ℤ)*(u:ℤ)^t
  let B' := (U':ℤ)*truncatedRemainder a' (v'*p:ℕ) t (e-1)
  have hCscale : C=(g:ℤ)*C' := by
    dsimp [C,C']
    rw [← hD']
    push_cast
    ring
  have hBscale : B=(g:ℤ)*B' := by
    dsimp [B,B']
    rw [hascale, ← hv']
    have hcast : ((d*v':ℕ):ℤ)*(p:ℤ)=(d:ℤ)*((v':ℤ)*(p:ℤ)) := by push_cast; ring
    rw [hcast, truncated_remainder_scale a' ((v':ℤ)*(p:ℤ)) (d:ℤ) t (e-1) (by omega)]
    have hscaleI : (U:ℤ)*(d:ℤ)^t=(g:ℤ)*(U':ℤ) := by exact_mod_cast hscale
    calc
      _ = ((U:ℤ)*(d:ℤ)^t)*truncatedRemainder a' ((v':ℤ)*(p:ℤ)) t (e-1) := by ring
      _ = _ := by rw [hscaleI]; ring
  have hRabs : (C+B).natAbs=g*(C'+B').natAbs := by
    rw [hCscale,hBscale, ← mul_add, Int.natAbs_mul]
    simp
  have hsmall0 : 8*c.natAbs*p^2*(C+B).natAbs
        < 3*(∏ q ∈ n.factorial.primeFactors, q)*p^e*G*Nat.gcd D (v^e) := hsmall
  have hsmall' : 8*c.natAbs*p^2*(C'+B').natAbs
        < 3*(∏ q ∈ n.factorial.primeFactors, q)*p^e*G' := by
    apply Nat.lt_of_mul_lt_mul_left (a := g)
    calc
      g*(8*c.natAbs*p^2*(C'+B').natAbs)=8*c.natAbs*p^2*(C+B).natAbs := by rw [hRabs]; ring
      _ < 3*(∏ q ∈ n.factorial.primeFactors, q)*p^e*G*Nat.gcd D (v^e) := hsmall0
      _ ≤ 3*(∏ q ∈ n.factorial.primeFactors, q)*p^e*G'*g := by gcongr
      _ = _ := by ring
  have hresult : C'*B'<0 ∧ |B'|<2*|C'| ∧ 2*|C'|<3*|B'| :=
    factorial_reduced_signed_marker n W' U' D' u v' p t e c a' hc hwp hUp hu
      (by omega) he het hap hND' rfl hrel' hsmall'
  have hgI : (0:ℤ)<g := by exact_mod_cast hg
  change C*B < 0 ∧ |B| < 2*|C| ∧ 2*|C| < 3*|B|
  have habC : |(g:ℤ)*C'|=(g:ℤ)*|C'| := by rw [abs_mul,abs_of_pos hgI]
  have habB : |(g:ℤ)*B'|=(g:ℤ)*|B'| := by rw [abs_mul,abs_of_pos hgI]
  rw [hCscale,hBscale,habC,habB]
  refine ⟨?_, ?_, ?_⟩
  · calc
      _ = ((g:ℤ)*g)*(C'*B') := by ring
      _ < 0 := mul_neg_of_pos_of_neg (mul_pos hgI hgI) hresult.1
  · calc
      _ < (g:ℤ)*(2*|C'|) := mul_lt_mul_of_pos_left hresult.2.1 hgI
      _ = _ := by ring
  · calc
      _ = (g:ℤ)*(2*|C'|) := by ring
      _ < (g:ℤ)*(3*|B'|) := mul_lt_mul_of_pos_left hresult.2.2 hgI
      _ = _ := by ring

#print axioms factorial_unrestricted_signed_marker


/-- Actual factorial divisibility implies divisibility of the exact
truncated numerator, before any compulsory-gcd normalization. -/
theorem factorial_signed_owner_dvd
    (n W U D u v p t e : ℕ) (c a : ℤ)
    (hND : n.factorial*D=U*W^t)
    (hoff : a=(v*p:ℕ)-(u*W:ℕ)) (he : 1≤e) (het : e≤t)
    (howner : (p:ℤ)^e ∣ (n.factorial:ℤ)+c) :
    (p:ℤ)^e ∣ c*(D:ℤ)*(u:ℤ)^t+
       (U:ℤ)*truncatedRemainder a (v*p:ℕ) t (e-1) := by
  have hbase : ((v:ℤ)*(p:ℤ))-a=(u:ℤ)*(W:ℤ) := by
    rw [hoff]
    push_cast
    ring
  have hNI : (n.factorial:ℤ)*(D:ℤ)=(U:ℤ)*(W:ℤ)^t := by exact_mod_cast hND
  have hprod : (U:ℤ)*((v:ℤ)*(p:ℤ)-a)^t =
      (D:ℤ)*(u:ℤ)^t*(n.factorial:ℤ) := by
    rw [hbase,mul_pow, ← mul_assoc]
    calc
      _ = ((U:ℤ)*(W:ℤ)^t)*(u:ℤ)^t := by ring
      _ = _ := by rw [← hNI]; ring
  have heq :
      c*(D:ℤ)*(u:ℤ)^t+(U:ℤ)*truncatedRemainder a (v*p:ℕ) t (e-1) =
      (D:ℤ)*(u:ℤ)^t*((n.factorial:ℤ)+c) -
      (U:ℤ)*(((v:ℤ)*(p:ℤ)-a)^t-truncatedRemainder a ((v:ℤ)*(p:ℤ)) t (e-1)) := by
    push_cast
    rw [mul_sub, hprod]
    ring
  rw [heq]
  exact dvd_sub (dvd_mul_of_dvd_right howner _) (dvd_mul_of_dvd_right
    (omitted_truncated_remainder_dvd a (v:ℤ) (p:ℤ) t e he het) _)

#print axioms factorial_signed_owner_dvd

end FactorialMarker
