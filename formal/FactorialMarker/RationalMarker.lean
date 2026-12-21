import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Ring
import Mathlib.Tactic.ByContra

open Finset
open scoped BigOperators

namespace FactorialMarker

/-- The denominator gcd can only make the reduced leading marker smaller. -/
theorem gcd_cancel_core (D d v e t : ℕ) (hD : 0 < D) (het : e ≤ t) :
    Nat.gcd D ((d*v)^e) ∣ Nat.gcd D (d^t) * Nat.gcd (D / Nat.gcd D (d^t)) (v^e) := by
  let g := Nat.gcd D (d^t)
  change Nat.gcd D ((d*v)^e) ∣ g * Nat.gcd (D/g) (v^e)
  have hg : 0 < g := Nat.gcd_pos_of_pos_left _ hD
  have hD' : g * (D/g) = D := Nat.mul_div_cancel' (Nat.gcd_dvd_left D (d^t))
  have hd' : g * (d^t/g) = d^t := Nat.mul_div_cancel' (Nat.gcd_dvd_right D (d^t))
  have hc : Nat.Coprime (D/g) (d^t/g) := Nat.coprime_div_gcd_div_gcd hg
  have hp : (d*v)^e ∣ d^t*v^e := by
    refine ⟨d^(t-e), ?_⟩
    rw [mul_pow]
    calc
      d^t*v^e = (d^e*d^(t-e))*v^e := by rw [← pow_add, Nat.add_sub_of_le het]
      _ = d^e*v^e*d^(t-e) := by ac_rfl
  have heq : Nat.gcd D (d^t*v^e) = g * Nat.gcd (D/g) (v^e) := calc
    _ = Nat.gcd (g*(D/g)) ((g*(d^t/g))*v^e) := by rw [hD', hd']
    _ = g * Nat.gcd (D/g) ((d^t/g)*v^e) := by rw [mul_assoc, Nat.gcd_mul_left]
    _ = _ := by rw [Nat.Coprime.gcd_mul_left_cancel_right _ hc.symm]
  rw [← heq]
  exact Nat.gcd_dvd_gcd_of_dvd_right D hp

/-- The homogeneous cancellation of a common factor in a nonzero offset marker. -/
theorem marker_cancel_scaled (U U' d g T a v k e t Y u W G1 G2 G1' G2' : ℕ)
    (hd : 0 < d) (hg : 0 < g) (hke : k+e = t+1)
    (hU : U*d^t = g*U') (hG1 : G1 ≤ G1') (hG2 : G2 ≤ g*G2')
    (hmark : U*T*(d*a)^k*(d*v)^e ≤ Y*u*(d*W)*G1*G2) :
    U'*T*a^k*v^e ≤ Y*u*W*G1'*G2' := by
  have hleft : U*T*(d*a)^k*(d*v)^e = (d*g)*(U'*T*a^k*v^e) := by
    rw [mul_pow, mul_pow]
    calc
      U*T*(d^k*a^k)*(d^e*v^e) = (U*d^(k+e))*(T*a^k*v^e) := by rw [pow_add]; ring
      _ = (d*g)*(U'*T*a^k*v^e) := by rw [hke, pow_succ]; calc
        (U*(d^t*d))*(T*a^k*v^e) = d*(U*d^t)*(T*a^k*v^e) := by ring
        _ = (d*g)*(U'*T*a^k*v^e) := by rw [hU]; ring
  have hright : Y*u*(d*W)*G1*G2 ≤ (d*g)*(Y*u*W*G1'*G2') := by
    calc
      Y*u*(d*W)*G1*G2 ≤ Y*u*(d*W)*G1'*(g*G2') := by gcongr
      _ = (d*g)*(Y*u*W*G1'*G2') := by ring
  have h := hmark.trans hright
  rw [hleft] at h
  exact (Nat.le_of_mul_le_mul_left h (Nat.mul_pos hd hg))

/-- Every prime of N not already dividing c, u or W must survive in the
remaining numerator Q after extracting a factor G of c*u^t. -/
theorem marker_rad_dvd (N W U D c u G Q t : ℕ)
    (hN : N*D=U*W^t) (hU : U=G*Q) (hG : G ∣ c*u^t)
    (hX : c*u*W*Q ≠ 0) : (∏ q ∈ N.primeFactors, q) ∣ c*u*W*Q := by
  classical
  have hs : N.primeFactors ⊆ (c*u*W*Q).primeFactors := by
    intro q hq
    rcases Nat.mem_primeFactors.mp hq with ⟨hp, hqN, hNz⟩
    refine Nat.mem_primeFactors.mpr ⟨hp, ?_, hX⟩
    have hqND : q ∣ N*D := dvd_mul_of_dvd_left hqN D
    rw [hN, hU] at hqND
    rcases hp.dvd_mul.mp hqND with hqGQ | hqW
    · rcases hp.dvd_mul.mp hqGQ with hqG | hqQ
      · rcases hp.dvd_mul.mp (dvd_trans hqG hG) with hqc | hqu
        · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left hqc u) W) Q
        · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (hp.dvd_of_dvd_pow hqu) c) W) Q
      · exact dvd_mul_of_dvd_right hqQ (c*u*W)
    · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (hp.dvd_of_dvd_pow hqW) (c*u)) Q
  exact dvd_trans (prod_dvd_prod_of_subset _ _ (fun i ↦ i) hs) (Nat.prod_primeFactors_dvd _)

/-- Pure positive-marker inequality, with exact rational constant 16/9. -/
theorem marker_bound_nat (R c Y M v p Q e : ℕ) (hv : 0 < v) (he : 2 ≤ e)
    (hR : R ≤ c*M*Q) (hQ : Q*v^e ≤ Y*M) (hM : 3*M ≤ 4*v*p) :
    9*R ≤ 16*c*Y*p^2 := by
  have hv2 : v^2 ≤ v^e := Nat.pow_le_pow_right hv he
  have hq : Q*v^2 ≤ Y*M := (Nat.mul_le_mul_left Q hv2).trans hQ
  have h1 : 9*R*v^2 ≤ 9*c*M*(Y*M) := by
    calc
      9*R*v^2 ≤ 9*(c*M*Q)*v^2 := by gcongr
      _ = 9*c*M*(Q*v^2) := by ring
      _ ≤ 9*c*M*(Y*M) := by gcongr
  have h2 : 9*c*M*(Y*M) ≤ 16*c*Y*p^2*v^2 := by
    calc
      9*c*M*(Y*M) = c*Y*(3*M)^2 := by ring
      _ ≤ c*Y*(4*v*p)^2 := by
        gcongr
        exact Nat.zero_le _
      _ = 16*c*Y*p^2*v^2 := by ring
  by_contra! hn
  have hh := Nat.mul_lt_mul_of_pos_right hn (pow_pos hv 2)
  exact (not_lt_of_ge (h1.trans h2)) hh

/-- Lower marker height after denominator cancellation, expressed without logs. -/
theorem reduced_marker_bound (N W U D c u G Q t e v p Y : ℕ)
    (hN : N*D=U*W^t) (hU : U=G*Q) (hG : G ∣ c*u^t)
    (hX : c*u*W*Q ≠ 0) (hv : 0<v) (he : 2≤e)
    (hQ : Q*v^e ≤ Y*(u*W)) (hM : 3*(u*W) ≤ 4*v*p) :
    9*(∏ q ∈ N.primeFactors, q) ≤ 16*c*Y*p^2 := by
  have hr := Nat.le_of_dvd (Nat.pos_of_ne_zero hX) (marker_rad_dvd N W U D c u G Q t hN hU hG hX)
  exact marker_bound_nat _ c Y (u*W) v p Q e hv he (by simpa [Nat.mul_assoc] using hr) hQ hM

#print axioms gcd_cancel_core
#print axioms marker_cancel_scaled
#print axioms marker_rad_dvd
#print axioms marker_bound_nat
#print axioms reduced_marker_bound


/-- Unrestricted rational marker bound. The hypothesis d | a expresses the
divisibility of the absolute offset by the common factor of W and v; it holds
automatically when a = |vp-uW|. The integer inequality hmarker is the positive
leading-term size test after clearing denominators. -/
theorem unrestricted_marker_bound
    (N W U D c u v p a t e k Y : ℕ)
    (hW : 0<W) (hUpos : 0<U) (hD : 0<D) (hc : 0<c)
    (hu : 0<u) (hv : 0<v) (ha : 0<a) (he : 2≤e) (het : e≤t)
    (hk : k+e=t+1)
    (hND : N*D=U*W^t)
    (hDD : D ∣ W^t)
    (hoa : Nat.gcd W v ∣ a)
    (hM : 3*(u*W) ≤ 4*v*p)
    (hmarker : U*t^(e-1)*a^k*v^e ≤
        Y*u*W*Nat.gcd U (c*u^t)*Nat.gcd D (v^e)) :
    9*(∏ q ∈ N.primeFactors, q) ≤ 16*c*Y*p^2 := by
  let d := Nat.gcd W v
  let W' := W/d
  let v' := v/d
  let a' := a/d
  have hd : 0<d := Nat.gcd_pos_of_pos_left _ hW
  have hw' : d*W'=W := Nat.mul_div_cancel' (Nat.gcd_dvd_left W v)
  have hv' : d*v'=v := Nat.mul_div_cancel' (Nat.gcd_dvd_right W v)
  have ha' : d*a'=a := Nat.mul_div_cancel' hoa
  have hwp : 0<W' := Nat.pos_of_ne_zero (fun hz => by
    rw [hz, mul_zero] at hw'
    exact (Nat.ne_of_gt hW) hw'.symm)
  have hvp : 0<v' := Nat.pos_of_ne_zero (fun hz => by
    rw [hz, mul_zero] at hv'
    exact (Nat.ne_of_gt hv) hv'.symm)
  have hap : 0<a' := Nat.pos_of_ne_zero (fun hz => by
    rw [hz, mul_zero] at ha'
    exact (Nat.ne_of_gt ha) ha'.symm)
  have hcop : Nat.Coprime W' v' := Nat.coprime_div_gcd_div_gcd hd
  let g := Nat.gcd D (d^t)
  let D' := D/g
  let b := d^t/g
  let U' := U*b
  have hg : 0<g := Nat.gcd_pos_of_pos_left _ hD
  have hD' : g*D'=D := Nat.mul_div_cancel' (Nat.gcd_dvd_left D (d^t))
  have hb : g*b=d^t := Nat.mul_div_cancel' (Nat.gcd_dvd_right D (d^t))
  have hdb : Nat.Coprime D' b := Nat.coprime_div_gcd_div_gcd hg
  have hbp : 0<b := Nat.pos_of_ne_zero (fun hz => by
    rw [hz, mul_zero] at hb
    exact (Nat.ne_of_gt (pow_pos hd t)) hb.symm)
  have hUp : 0<U' := Nat.mul_pos hUpos hbp
  have hpow : W^t=g*(b*W'^t) := by rw [← hw', mul_pow, ← hb, mul_assoc]
  have hDdvd : D' ∣ W'^t := by
    have h : g*D' ∣ g*(b*W'^t) := by rw [hD', ← hpow]; exact hDD
    exact hdb.dvd_of_dvd_mul_left (Nat.dvd_of_mul_dvd_mul_left hg h)
  have hG2' : Nat.gcd D' (v'^e)=1 :=
    (Nat.Coprime.coprime_dvd_left hDdvd (hcop.pow t e)).gcd_eq_one
  have hscale : U*d^t=g*U' := by
    rw [← hb]
    dsimp [U']
    ring
  have hND' : N*D'=U'*W'^t := by
    apply Nat.eq_of_mul_eq_mul_left hg
    calc
      g*(N*D') = N*D := by rw [← hD']; ring
      _ = U*W^t := hND
      _ = g*(U'*W'^t) := by rw [hpow]; dsimp [U']; ring
  let G := Nat.gcd U (c*u^t)
  let G' := Nat.gcd U' (c*u^t)
  let Q := U'/G'
  have hG'pos : 0<G' := Nat.gcd_pos_of_pos_left _ hUp
  have hU' : U'=G'*Q := (Nat.mul_div_cancel' (Nat.gcd_dvd_left U' (c*u^t))).symm
  have hQpos : 0<Q := Nat.pos_of_ne_zero (fun hz => by
    rw [hz, mul_zero] at hU'
    exact (Nat.ne_of_gt hUp) hU')
  have hGdiv : G ∣ G' := by
    apply Nat.dvd_gcd
    exact dvd_trans (Nat.gcd_dvd_left _ _) (dvd_mul_right U b)
    exact Nat.gcd_dvd_right _ _
  have hGle : G≤G' := Nat.le_of_dvd hG'pos hGdiv
  have hG2div : Nat.gcd D (v^e) ∣ g := by
    have hh := gcd_cancel_core D d v' e t hD het
    rw [hv', hG2'] at hh
    simpa [g, D'] using hh
  have hG2le : Nat.gcd D (v^e) ≤ g*1 := by
    simpa using Nat.le_of_dvd hg hG2div
  have hmarker' : U'*t^(e-1)*a'^k*v'^e ≤ Y*u*W'*G' := by
    have hm : U*t^(e-1)*(d*a')^k*(d*v')^e ≤ Y*u*(d*W')*G*Nat.gcd D (v^e) := by
      rw [ha', hv', hw']; exact hmarker
    simpa using marker_cancel_scaled U U' d g (t^(e-1)) a' v' k e t
      Y u W' G (Nat.gcd D (v^e)) G' 1 hd hg hk hscale hGle hG2le hm
  have htpos : 0<t := by omega
  have hfac : 1≤t^(e-1)*a'^k := Nat.succ_le_of_lt (Nat.mul_pos (pow_pos htpos _) (pow_pos hap _))
  have hsmall : U'*v'^e ≤ Y*(u*W')*G' := by
    calc
      U'*v'^e ≤ U'*(t^(e-1)*a'^k)*v'^e := by
        apply Nat.mul_le_mul_right
        simpa using Nat.mul_le_mul_left U' hfac
      _ = U'*t^(e-1)*a'^k*v'^e := by ring
      _ ≤ Y*u*W'*G' := hmarker'
      _ = Y*(u*W')*G' := by ring
  have hQ : Q*v'^e ≤ Y*(u*W') := by
    rw [hU'] at hsmall
    apply Nat.le_of_mul_le_mul_left _ hG'pos
    calc
      G'*(Q*v'^e) = (G'*Q)*v'^e := by ring
      _ ≤ Y*(u*W')*G' := hsmall
      _ = G'*(Y*(u*W')) := by ring
  have hM' : 3*(u*W') ≤ 4*v'*p := by
    apply Nat.le_of_mul_le_mul_left _ hd
    calc
      d*(3*(u*W')) = 3*(u*W) := by rw [← hw']; ring
      _ ≤ 4*v*p := hM
      _ = d*(4*v'*p) := by rw [← hv']; ring
  exact reduced_marker_bound N W' U' D' c u G' Q t e v' p Y hND' hU'
    (Nat.gcd_dvd_right _ _) (Nat.ne_of_gt (Nat.mul_pos (Nat.mul_pos (Nat.mul_pos hc hu) hwp) hQpos)) hvp he hQ hM'

#print axioms unrestricted_marker_bound

/-- The arithmetic part of the unrestricted marker obstruction with reduced
    quotient `N / W^t = U / D` and nonzero absolute offset `a`.
    The analytic passage from the radical of `n!` to `exp((1/2-o(1))*n)`
    is not included here. -/
theorem rational_marker_bound
    (N W U D c u v p a t e Y : ℕ)
    (hW : 0<W) (hUpos : 0<U) (hD : 0<D) (hc : 0<c)
    (hu : 0<u) (hv : 0<v) (ha : 0<a) (he : 2≤e) (het : e≤t)
    (hND : N*D=U*W^t) (hUD : Nat.Coprime U D)
    (hoff : v*p=u*W+a ∨ u*W=v*p+a) (hrel : 4*a≤u*W)
    (hmarker : U*t^(e-1)*a^(t-e+1)*v^e ≤
        Y*u*W*Nat.gcd U (c*u^t)*Nat.gcd D (v^e)) :
    9*(∏ q ∈ N.primeFactors, q) ≤ 16*c*Y*p^2 := by
  have hDD : D ∣ W^t := by
    have hd : D ∣ U*W^t := by
      rw [← hND]
      exact dvd_mul_left D N
    exact hUD.symm.dvd_of_dvd_mul_left hd
  let d := W.gcd v
  have hmdiv : d ∣ u*W := dvd_mul_of_dvd_right (Nat.gcd_dvd_left W v) u
  have hpdiv : d ∣ v*p := dvd_mul_of_dvd_left (Nat.gcd_dvd_right W v) p
  have hoa : d ∣ a := by
    rcases hoff with h | h
    · rw [h] at hpdiv
      exact (Nat.dvd_add_iff_right hmdiv).2 hpdiv
    · rw [h] at hmdiv
      exact (Nat.dvd_add_iff_right hpdiv).2 hmdiv
  have hM : 3*(u*W)≤4*v*p := by
    have hp : 4*v*p = 4*(v*p) := by ring
    rw [hp]
    rcases hoff with h | h <;> omega
  exact unrestricted_marker_bound N W U D c u v p a t e (t-e+1) Y
    hW hUpos hD hc hu hv ha he het (by omega) hND hDD hoa hM hmarker

#print axioms rational_marker_bound

/-- The strict size test cannot exclude a prime at an exact rational centre
    when the prime does not divide the original integer N. -/
theorem zero_offset_size_barrier
    (N W U D c u v p t e : ℕ)
    (hD : 0<D) (hc : 0<c) (hp : p.Prime) (hpN : ¬p∣N)
    (he : e≤t) (hND : N*D=U*W^t) (hUD : Nat.Coprime U D)
    (huv : Nat.Coprime u v) (hoff : v*p=u*W) :
    p^e * Nat.gcd U (c*u^t) * Nat.gcd D (v^e) ≤ c*D*u^t := by
  have huD : u ∣ p := huv.dvd_of_dvd_mul_left (by rw [hoff]; exact dvd_mul_right u W)
  have hu_cases := (Nat.dvd_prime hp).1 huD
  rcases hu_cases with h | h
  · subst u
    simp only [one_pow, mul_one] at hoff ⊢
    have hW : W=p*v := by simpa [mul_comm] using hoff.symm
    have hPN : Nat.Coprime (p^e) N := (hp.coprime_iff_not_dvd.mpr hpN).pow_left e
    have hpow : (p*v)^e ∣ W^t := by rw [hW]; exact Nat.pow_dvd_pow _ he
    have hP : p^e*v^e ∣ N*D := by rw [← mul_pow, hND]; exact dvd_mul_of_dvd_right hpow U
    have hpeD : p^e∣D := hPN.dvd_of_dvd_mul_left (dvd_trans (dvd_mul_right _ _) hP)
    let D' := D/(p^e)
    have hD' : p^e*D'=D := Nat.mul_div_cancel' hpeD
    have hvD : v^e ∣ N*D' := by
      apply Nat.dvd_of_mul_dvd_mul_left (pow_pos hp.pos e)
      calc
        p^e*v^e ∣ N*D := hP
        _ = p^e*(N*D') := by rw [← hD']; ring
    have hgcd : Nat.gcd D (N*D') = D' := calc
      _ = Nat.gcd (D'*p^e) (D'*N) := by rw [← hD']; ac_rfl
      _ = D'*Nat.gcd (p^e) N := Nat.gcd_mul_left _ _ _
      _ = D' := by rw [hPN.gcd_eq_one, mul_one]
    have hG2dvd : Nat.gcd D (v^e) ∣ D' := by
      rw [← hgcd]
      exact Nat.dvd_gcd (Nat.gcd_dvd_left _ _) (dvd_trans (Nat.gcd_dvd_right _ _) hvD)
    have hprod : p^e*Nat.gcd D (v^e) ∣ D := by
      calc
        p^e*Nat.gcd D (v^e) ∣ p^e*D' := Nat.mul_dvd_mul_left _ hG2dvd
        _ = D := hD'
    have hle := Nat.le_of_dvd hD hprod
    calc
      p^e * Nat.gcd U c * Nat.gcd D (v^e) = Nat.gcd U c * (p^e*Nat.gcd D (v^e)) := by ring
      _ ≤ c*D := by gcongr; exact Nat.gcd_le_right _ hc
  · subst u
    have hUn : U∣N := hUD.dvd_of_dvd_mul_right (by rw [hND]; exact dvd_mul_right U (W^t))
    have hpU : ¬p∣U := fun h => hpN (dvd_trans h hUn)
    have hPU : Nat.Coprime (p^t) U := (hp.coprime_iff_not_dvd.mpr hpU).pow_left t
    have hgcd : Nat.gcd U (c*p^t)=Nat.gcd U c := hPU.gcd_mul_right_cancel_right c
    rw [hgcd]
    have hpe : p^e≤p^t := Nat.pow_le_pow_right hp.pos he
    have hgc : Nat.gcd U c≤c := Nat.gcd_le_right _ hc
    have hgD : Nat.gcd D (v^e)≤D := Nat.gcd_le_left _ hD
    calc
      p^e * Nat.gcd U c * Nat.gcd D (v^e) ≤ p^t*c*D := by gcongr
      _ = c*D*p^t := by ring

#print axioms zero_offset_size_barrier

/-- The radical of n! is the ordinary primorial through n. -/
theorem primeFactors_factorial_eq (n : ℕ) :
    n.factorial.primeFactors = (Finset.range (n+1)).filter Nat.Prime := by
  classical
  ext q
  simp only [Nat.mem_primeFactors, Finset.mem_filter, Finset.mem_range]
  constructor
  · rintro ⟨hq, hdiv, _⟩
    exact ⟨Nat.lt_succ_of_le (hq.dvd_factorial.mp hdiv), hq⟩
  · rintro ⟨hl, hq⟩
    exact ⟨hq, hq.dvd_factorial.mpr (Nat.le_of_lt_succ hl), Nat.factorial_ne_zero _⟩

/-- Equation (19) specialized to the actual factorial and prime product. -/
theorem factorial_rational_marker_bound
    (n W U D c u v p a t e Y : ℕ)
    (hW : 0<W) (hUpos : 0<U) (hD : 0<D) (hc : 0<c)
    (hu : 0<u) (hv : 0<v) (ha : 0<a) (he : 2≤e) (het : e≤t)
    (hND : n.factorial*D=U*W^t) (hUD : Nat.Coprime U D)
    (hoff : v*p=u*W+a ∨ u*W=v*p+a) (hrel : 4*a≤u*W)
    (hmarker : U*t^(e-1)*a^(t-e+1)*v^e ≤
        Y*u*W*Nat.gcd U (c*u^t)*Nat.gcd D (v^e)) :
    9*(∏ q ∈ (Finset.range (n+1)).filter Nat.Prime, q) ≤ 16*c*Y*p^2 := by
  classical
  rw [← primeFactors_factorial_eq]
  exact rational_marker_bound n.factorial W U D c u v p a t e Y
    hW hUpos hD hc hu hv ha he het hND hUD hoff hrel hmarker

#print axioms primeFactors_factorial_eq
#print axioms factorial_rational_marker_bound

end FactorialMarker

