import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

open scoped BigOperators

namespace FactorialMarker

private def tail (a b : ℤ) : ℕ → ℕ → ℤ
  | 0, 0 => 1
  | 0, _+1 => 0
  | t+1, 0 => (b-a)^(t+1)
  | t+1, k+1 => b * tail a b t (k+1) + a * tail a b t k

private theorem tail_nonneg (a b : ℤ) (ha : 0 ≤ a) (hab : a ≤ b) (t k : ℕ) :
    0 ≤ tail a b t k := by
  induction t generalizing k with
  | zero => cases k <;> simp [tail]
  | succ t ih =>
    cases k with
    | zero => exact pow_nonneg (sub_nonneg.mpr hab) _
    | succ k =>
      simp only [tail]
      exact add_nonneg (mul_nonneg (ha.trans hab) (ih _)) (mul_nonneg ha (ih _))

private theorem tail_above (a b : ℤ) (t k : ℕ) (h : t < k) : tail a b t k = 0 := by
  induction t generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ k => simp [tail]
  | succ t ih =>
    cases k with
    | zero => omega
    | succ k =>
      simp [tail, ih (k+1) (by omega), ih k (by omega)]

private theorem tail_diag (a b : ℤ) (t : ℕ) : tail a b t t = a^t := by
  induction t with
  | zero => simp [tail]
  | succ t ih => simp [tail, tail_above a b t (t+1) (by omega), ih, pow_succ, mul_comm]

private theorem tail_lower (a b : ℤ) (ha : 0 ≤ a) (hab : a ≤ b) (t k : ℕ)
    (hk : 1 ≤ k) (hkt : k ≤ t) : a^k * b^(t-k) ≤ tail a b t k := by
  induction t generalizing k with
  | zero => omega
  | succ t ih =>
    by_cases heq : k = t+1
    · subst k; simp [tail_diag]
    · cases k with
      | zero => omega
      | succ k =>
        have hb : 0 ≤ b := ha.trans hab
        have h1 := ih (k+1) (by omega) (by omega)
        have hs : t+1-(k+1)=t-(k+1)+1 := by omega
        change a^(k+1)*b^(t+1-(k+1)) ≤ b*tail a b t (k+1)+a*tail a b t k
        calc
          _ = b*(a^(k+1)*b^(t-(k+1))) := by rw [hs,pow_succ]; ring
          _ ≤ b*tail a b t (k+1) := mul_le_mul_of_nonneg_left h1 hb
          _ ≤ _ := le_add_of_nonneg_right (mul_nonneg ha (tail_nonneg a b ha hab t k))

private def trm (a b : ℤ) (t k i : ℕ) : ℤ :=
  (-1:ℤ)^i * (Nat.choose t (k+i):ℤ) * a^(k+i) * b^(t-(k+i))

/-- The binomial tail after removing its alternating overall sign. -/
def signedBinomialTail (a b : ℤ) (t k : ℕ) : ℤ :=
  ∑ i ∈ Finset.range (t+1-k), trm a b t k i

private theorem cls_above (a b : ℤ) (t k : ℕ) (h:t<k) : signedBinomialTail a b t k=0 := by
  simp [signedBinomialTail, show t+1-k=0 by omega]

private theorem cls_zero (a b : ℤ) (t : ℕ) : signedBinomialTail a b t 0=(b-a)^t := by
  simp only [signedBinomialTail, trm, Nat.sub_zero, Nat.zero_add]
  rw [show b-a=(-1:ℤ)*a+b by ring, add_pow]
  apply Finset.sum_congr rfl
  intro i hi
  rw [mul_pow]
  ring

private theorem cls_succ (a b : ℤ) (t k : ℕ) (h:k≤t) :
    signedBinomialTail a b (t+1) (k+1)=b*signedBinomialTail a b t (k+1)+a*signedBinomialTail a b t k := by
  have hz : trm a b t (k+1) (t-k)=0 := by
    unfold trm
    rw [show k+1+(t-k)=t+1 by omega, Nat.choose_eq_zero_of_lt (by omega : t<t+1)]
    simp
  have hs : (∑ i ∈ Finset.range (t+1-k), trm a b t (k+1) i) =
      ∑ i ∈ Finset.range (t-k), trm a b t (k+1) i := by
    rw [show t+1-k=(t-k)+1 by omega, Finset.sum_range_succ, hz, add_zero]
  unfold signedBinomialTail
  rw [show t+1+1-(k+1)=t+1-k by omega, show t+1-(k+1)=t-k by omega, ← hs]
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  have hi' := Finset.mem_range.mp hi
  unfold trm
  rw [show k+1+i=(k+i)+1 by omega, Nat.choose_succ_succ, Nat.cast_add,
      show t+1-((k+i)+1)=t-(k+i) by omega, pow_succ a (k+i)]
  by_cases heq : k+i=t
  · have hc : Nat.choose t ((k+i)+1)=0 := Nat.choose_eq_zero_of_lt (by omega)
    rw [hc]
    push_cast
    ring
  · rw [show t-(k+i)=(t-((k+i)+1))+1 by omega, pow_succ b (t-((k+i)+1))]
    ring

private theorem cls_eq_tail (a b : ℤ) (t k : ℕ) : signedBinomialTail a b t k=tail a b t k := by
  induction t generalizing k with
  | zero =>
    cases k with
    | zero => simp [signedBinomialTail,trm,tail]
    | succ k => rw [cls_above a b 0 (k+1) (by omega)]; rfl
  | succ t ih =>
    cases k with
    | zero => rw [cls_zero]; rfl
    | succ k =>
      by_cases h:k≤t
      · rw [cls_succ a b t k h, ih (k+1), ih k]; rfl
      · rw [cls_above a b (t+1) (k+1) (by omega), tail_above a b (t+1) (k+1) (by omega)]

/-- The alternating binomial tail has nonnegative sign-normalized value. -/
theorem signed_binomial_tail_nonnegative (a b : ℤ) (ha : 0 ≤ a) (hab : a ≤ b)
    (t k : ℕ) : 0 ≤ signedBinomialTail a b t k := by
  rw [cls_eq_tail]
  exact tail_nonneg a b ha hab t k

/-- In a nonempty tail with positive starting index the first-monomial
lower bound holds after removal of the overall sign. -/
theorem signed_binomial_tail_lower (a b : ℤ) (ha : 0 ≤ a) (hab : a ≤ b)
    (t k : ℕ) (hk : 1 ≤ k) (hkt : k ≤ t) :
    a^k * b^(t-k) ≤ signedBinomialTail a b t k := by
  rw [cls_eq_tail]
  exact tail_lower a b ha hab t k hk hkt

#print axioms signed_binomial_tail_nonnegative
#print axioms signed_binomial_tail_lower


/-- The actual polynomial obtained by retaining powers of b up to m. -/
def truncatedRemainder (a b : ℤ) (t m : ℕ) : ℤ :=
  ∑ i ∈ Finset.range (m+1), (Nat.choose t i : ℤ) * b^i * (-a)^(t-i)

/-- Reindexing relates the actual truncated remainder to its
sign-normalized binomial tail. -/
theorem truncated_remainder_eq (a b : ℤ) (t m : ℕ) (hm : m ≤ t) :
    truncatedRemainder a b t m =
      (-1 : ℤ)^(t-m) * signedBinomialTail a b t (t-m) := by
  unfold truncatedRemainder signedBinomialTail
  rw [show t+1-(t-m)=m+1 by omega]
  rw [← Finset.sum_range_reflect
    (fun i => (Nat.choose t i : ℤ) * b^i * (-a)^(t-i)) (m+1)]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  have hi' := Finset.mem_range.mp hi
  unfold trm
  rw [show m+1-1-i=m-i by omega]
  rw [← Nat.choose_symm (by omega : m-i ≤ t)]
  rw [show t-(m-i)=t-m+i by omega, show t-(t-m+i)=m-i by omega]
  rw [show -a = (-1:ℤ)*a by ring, mul_pow, pow_add (-1:ℤ) (t-m) i]
  ring

/-- Equation (20), positive-offset case: multiplying by the exact sign
yields the asserted lower bound. -/
theorem truncated_remainder_positive_offset (a b : ℤ) (ha : 0 ≤ a) (hab : a ≤ b)
    (t m : ℕ) (hm : m < t) :
    a^(t-m) * b^m ≤ (-1 : ℤ)^(t-m) * truncatedRemainder a b t m := by
  rw [truncated_remainder_eq a b t m (by omega)]
  rw [← mul_assoc, ← mul_pow]
  norm_num
  have h := signed_binomial_tail_lower a b ha hab t (t-m) (by omega) (by omega)
  rw [show t-(t-m)=m by omega] at h
  exact h

/-- Equation (20), negative-offset case: the terms have the same sign. -/
theorem truncated_remainder_negative_offset (a b : ℤ) (ha : a ≤ 0) (hb : 0 ≤ b)
    (t m : ℕ) (hm : m ≤ t) :
    (-a)^(t-m) * b^m ≤ truncatedRemainder a b t m := by
  unfold truncatedRemainder
  have hp : (0:ℤ) ≤ -a := by omega
  have hc : (1:ℤ) ≤ (Nat.choose t m : ℤ) := by
    exact_mod_cast (Nat.choose_pos hm)
  have hnon : ∀ i ∈ Finset.range (m+1),
      (0:ℤ) ≤ (Nat.choose t i : ℤ) * b^i * (-a)^(t-i) := by
    intro i hi
    exact mul_nonneg (mul_nonneg (by positivity) (pow_nonneg hb _)) (pow_nonneg hp _)
  calc
    _ = 1 * (b^m * (-a)^(t-m)) := by ring
    _ ≤ (Nat.choose t m : ℤ) * (b^m * (-a)^(t-m)) :=
      mul_le_mul_of_nonneg_right hc (mul_nonneg (pow_nonneg hb _) (pow_nonneg hp _))
    _ = (Nat.choose t m : ℤ) * b^m * (-a)^(t-m) := by ring
    _ ≤ _ := Finset.single_le_sum hnon (Finset.mem_range.mpr (by omega))

/-- If a sum is less than half the magnitude of its second term,
the signs are opposite and the magnitudes comparable. -/
theorem external_cancellation (A B : ℤ)
    (h : 2 * |A+B| < |B|) :
    A*B < 0 ∧ |B| < 2*|A| ∧ 2*|A| < 3*|B| := by
  by_cases hA : 0 ≤ A <;> by_cases hB : 0 ≤ B
  · rw [abs_of_nonneg hA, abs_of_nonneg hB] at *
    have hAB : 0 ≤ A+B := by omega
    rw [abs_of_nonneg hAB] at h
    omega
  · have hBn : B ≤ 0 := by omega
    rw [abs_of_nonneg hA, abs_of_nonpos hBn] at *
    have hab : -(A+B) ≤ |A+B| := neg_le_abs _
    have hab' : A+B ≤ |A+B| := le_abs_self _
    refine ⟨mul_neg_of_pos_of_neg (by omega) (by omega), ?_, ?_⟩ <;> omega
  · have hAn : A ≤ 0 := by omega
    rw [abs_of_nonpos hAn, abs_of_nonneg hB] at *
    have hab : -(A+B) ≤ |A+B| := neg_le_abs _
    have hab' : A+B ≤ |A+B| := le_abs_self _
    refine ⟨mul_neg_of_neg_of_pos (by omega) (by omega), ?_, ?_⟩ <;> omega
  · have hAn : A ≤ 0 := by omega
    have hBn : B ≤ 0 := by omega
    rw [abs_of_nonpos hAn, abs_of_nonpos hBn] at *
    have hAB : A+B ≤ 0 := by omega
    rw [abs_of_nonpos hAB] at h
    omega

#print axioms truncated_remainder_eq
#print axioms truncated_remainder_positive_offset
#print axioms truncated_remainder_negative_offset
#print axioms external_cancellation


/-- Absolute-value form of the lower inequality in equation (20).
This combines the two possible signs of the offset. -/
theorem truncated_remainder_abs_lower (a b : ℤ) (hb : 0 ≤ b) (ha : a ≤ b)
    (t m : ℕ) (hm : m < t) :
    |a|^(t-m) * b^m ≤ |truncatedRemainder a b t m| := by
  by_cases h : 0 ≤ a
  · rw [abs_of_nonneg h]
    calc
      _ ≤ (-1 : ℤ)^(t-m) * truncatedRemainder a b t m :=
        truncated_remainder_positive_offset a b h ha t m hm
      _ ≤ |(-1 : ℤ)^(t-m) * truncatedRemainder a b t m| := le_abs_self _
      _ = _ := by rw [abs_mul, abs_pow]; norm_num
  · rw [abs_of_nonpos (by omega : a ≤ 0)]
    exact le_trans (truncated_remainder_negative_offset a b (by omega) hb t m (by omega))
      (le_abs_self _)

/-- Arithmetic step of the reduced signed remainder height obstruction.
Here S and R denote the absolute magnitudes of the signed sums. -/
theorem signed_remainder_height_nat
    (radN c M U G p v S R e : ℕ)
    (hr : radN*G ≤ c*M*U) (hM : 3*M ≤ 4*v*p)
    (hS : (v*p)^(e-1) ≤ S) (hR : U*S ≤ 2*R)
    (hv : 1 ≤ v) (he : 2 ≤ e) :
    3*radN*p^e*G ≤ 8*c*p^2*R := by
  have hvpow : v ≤ v^(e-1) := by
    simpa using Nat.pow_le_pow_right (by omega : 0 < v) (by omega : 1 ≤ e-1)
  have hpows : p*p^e = p^2*p^(e-1) := by
    calc
      p*p^e = p^(e+1) := by rw [pow_succ]; ring
      _ = p^(2+(e-1)) := by congr 1; omega
      _ = _ := by rw [pow_add]
  have hSpow : v*p^(e-1) ≤ S := by
    calc
      _ ≤ v^(e-1)*p^(e-1) := Nat.mul_le_mul_right _ hvpow
      _ = (v*p)^(e-1) := by rw [mul_pow]
      _ ≤ S := hS
  calc
    _ = (3*p^e)*(radN*G) := by ring
    _ ≤ (3*p^e)*(c*M*U) := Nat.mul_le_mul_left _ hr
    _ = (3*M)*(c*U*p^e) := by ring
    _ ≤ (4*v*p)*(c*U*p^e) := Nat.mul_le_mul_right _ hM
    _ = 4*c*U*v*(p*p^e) := by ring
    _ = 4*c*U*v*(p^2*p^(e-1)) := by rw [hpows]
    _ = (4*c*p^2*U)*(v*p^(e-1)) := by ring
    _ ≤ (4*c*p^2*U)*S := Nat.mul_le_mul_left _ hSpow
    _ = (4*c*p^2)*(U*S) := by ring
    _ ≤ (4*c*p^2)*(2*R) := Nat.mul_le_mul_left _ hR
    _ = _ := by ring

#print axioms truncated_remainder_abs_lower
#print axioms signed_remainder_height_nat


/-- Absolute summation gives the upper inequality in (20), independently
of the sign of the offset. -/
theorem truncated_remainder_abs_upper (a b : ℤ) (hb : |a| ≤ b)
    (t m : ℕ) (hm : m ≤ t) :
    |truncatedRemainder a b t m| ≤ 2^t * (|a|^(t-m) * b^m) := by
  have hb0 : 0 ≤ b := (abs_nonneg a).trans hb
  have hP : 0 ≤ |a|^(t-m) * b^m :=
    mul_nonneg (pow_nonneg (abs_nonneg _) _) (pow_nonneg hb0 _)
  unfold truncatedRemainder
  calc
    _ ≤ ∑ i ∈ Finset.range (m+1),
      |(Nat.choose t i : ℤ) * b^i * (-a)^(t-i)| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i ∈ Finset.range (m+1), (Nat.choose t i : ℤ) * (|a|^(t-m)*b^m) := by
      apply Finset.sum_le_sum
      intro i hi
      have hi' := Finset.mem_range.mp hi
      have him : i ≤ m := by omega
      have hc : (0:ℤ) ≤ (Nat.choose t i : ℤ) := by positivity
      rw [abs_mul, abs_mul, abs_pow, abs_pow, abs_neg, abs_of_nonneg hc,
        abs_of_nonneg hb0, show t-i=t-m+(m-i) by omega, pow_add]
      calc
        _ = ((Nat.choose t i : ℤ)*|a|^(t-m))*(b^i*|a|^(m-i)) := by ring
        _ ≤ ((Nat.choose t i : ℤ)*|a|^(t-m))*(b^i*b^(m-i)) :=
          mul_le_mul_of_nonneg_left
            (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg a) hb _)
              (pow_nonneg hb0 _))
            (mul_nonneg hc (pow_nonneg (abs_nonneg _) _))
        _ = _ := by rw [← pow_add, show i+(m-i)=m by omega]; ring
    _ = (∑ i ∈ Finset.range (m+1), (Nat.choose t i : ℤ)) * (|a|^(t-m)*b^m) := by
      rw [Finset.sum_mul]
    _ ≤ (∑ i ∈ Finset.range (t+1), (Nat.choose t i : ℤ)) * (|a|^(t-m)*b^m) := by
      apply mul_le_mul_of_nonneg_right _ hP
      exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega))
        (by intro i hi hj; positivity)
    _ = _ := by
      have hh : (∑ i ∈ Finset.range (t+1), (Nat.choose t i : ℤ)) = (2:ℤ)^t := by
        exact_mod_cast Nat.sum_range_choose t
      rw [hh]

#print axioms truncated_remainder_abs_upper


/-- Truncated binomial remainders are homogeneous of their full degree. -/
theorem truncated_remainder_scale (a b d : ℤ) (t m : ℕ) (hm : m ≤ t) :
    truncatedRemainder (d*a) (d*b) t m = d^t * truncatedRemainder a b t m := by
  unfold truncatedRemainder
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  have hi' := Finset.mem_range.mp hi
  rw [show -(d*a)=d*(-a) by ring, mul_pow, mul_pow]
  calc
    _ = d^i * d^(t-i) * ((Nat.choose t i : ℤ)*b^i*(-a)^(t-i)) := by ring
    _ = _ := by rw [← pow_add, show i+(t-i)=t by omega]

/-- The homogeneous numerator cancellation used for signed remainders. -/
theorem signed_numerator_scale (c D D' u U U' a b d g : ℤ) (t m : ℕ)
    (hm : m ≤ t) (hD : D=g*D') (hU : U*d^t=g*U') :
    c*D*u^t + U*truncatedRemainder (d*a) (d*b) t m =
      g*(c*D'*u^t + U'*truncatedRemainder a b t m) := by
  rw [truncated_remainder_scale a b d t m hm, hD]
  calc
    _ = g*(c*D'*u^t) + (U*d^t)*truncatedRemainder a b t m := by ring
    _ = _ := by rw [hU]; ring

private theorem natAbs_cast_eq_abs (z : ℤ) : (z.natAbs:ℤ)=|z| := by
  by_cases hz : 0 ≤ z
  · rw [Int.ofNat_natAbs_of_nonneg hz, abs_of_nonneg hz]
  · have hn : z ≤ 0 := by omega
    rw [Int.ofNat_natAbs_of_nonpos hn, abs_of_nonpos hn]

/-- A strict quotient below the reduced radical threshold forces external
cancellation, in the precise sign and magnitude form. -/
theorem small_signed_quotient_forces_cancellation
    (radN c M U G p v e : ℕ) (S C : ℤ)
    (hr : radN*G ≤ c*M*U) (hM : 3*M ≤ 4*v*p)
    (hS : (v*p)^(e-1) ≤ S.natAbs)
    (hv : 1 ≤ v) (he : 2 ≤ e)
    (hsmall : 8*c*p^2*(C+(U:ℤ)*S).natAbs < 3*radN*p^e*G) :
    C*((U:ℤ)*S) < 0 ∧ |(U:ℤ)*S| < 2*|C| ∧ 2*|C| < 3*|(U:ℤ)*S| := by
  have hlt : 2*(C+(U:ℤ)*S).natAbs < U*S.natAbs := by
    by_contra! hn
    have ht := signed_remainder_height_nat radN c M U G p v S.natAbs
      (C+(U:ℤ)*S).natAbs e hr hM hS hn hv he
    exact (not_lt_of_ge ht) hsmall
  have hnat : 2*(C+(U:ℤ)*S).natAbs < ((U:ℤ)*S).natAbs := by
    simpa [Int.natAbs_mul] using hlt
  have hint : 2*((C+(U:ℤ)*S).natAbs:ℤ) < (((U:ℤ)*S).natAbs:ℤ) := by
    exact_mod_cast hnat
  rw [natAbs_cast_eq_abs, natAbs_cast_eq_abs] at hint
  exact external_cancellation C ((U:ℤ)*S) hint

#print axioms truncated_remainder_scale
#print axioms signed_numerator_scale
#print axioms small_signed_quotient_forces_cancellation


/-- The actual reduced truncated remainder satisfies the strict-threshold
cancellation conclusion, not just an assumed magnitude lower bound. -/
theorem actual_truncated_remainder_forces_cancellation
    (radN c M U G p v t e : ℕ) (a C : ℤ)
    (hr : radN*G ≤ c*M*U) (hM : 3*M ≤ 4*v*p)
    (ha : a ≠ 0) (hab : |a| ≤ (v*p:ℕ))
    (hv : 1 ≤ v) (he : 2 ≤ e) (het : e ≤ t)
    (hsmall : 8*c*p^2*(C+(U:ℤ)*truncatedRemainder a (v*p:ℕ) t (e-1)).natAbs
      < 3*radN*p^e*G) :
    let S := truncatedRemainder a (v*p:ℕ) t (e-1)
    C*((U:ℤ)*S) < 0 ∧ |(U:ℤ)*S| < 2*|C| ∧ 2*|C| < 3*|(U:ℤ)*S| := by
  dsimp only
  let S := truncatedRemainder a (v*p:ℕ) t (e-1)
  have hab' : a ≤ (v*p:ℕ) := (le_abs_self _).trans hab
  have hB : (0:ℤ) ≤ (v*p:ℕ) := by positivity
  have hmin : (1:ℤ) ≤ |a| := by
    have hpos : 0 < |a| := abs_pos.mpr ha
    omega
  have hpow : (1:ℤ) ≤ |a|^(t-(e-1)) := one_le_pow₀ hmin
  have hlower := truncated_remainder_abs_lower a (v*p:ℕ) hB hab' t (e-1) (by omega)
  have hSint : ((v*p:ℕ):ℤ)^(e-1) ≤ |S| := by
    calc
      _ = 1 * ((v*p:ℕ):ℤ)^(e-1) := by ring
      _ ≤ |a|^(t-(e-1)) * ((v*p:ℕ):ℤ)^(e-1) :=
        mul_le_mul_of_nonneg_right hpow (pow_nonneg hB _)
      _ ≤ _ := hlower
  have hS : (v*p)^(e-1) ≤ S.natAbs := by
    rw [← natAbs_cast_eq_abs] at hSint
    exact_mod_cast hSint
  exact small_signed_quotient_forces_cancellation radN c M U G p v e S C
    hr hM hS hv he hsmall

#print axioms actual_truncated_remainder_forces_cancellation



/-- Omitted binomial terms contain the required power of the candidate
divisor, independently of whether it is an owner. -/
theorem omitted_truncated_remainder_dvd (a v p : ℤ) (t e : ℕ)
    (he : 1≤e) (het : e≤t) :
    p^e ∣ (v*p-a)^t - truncatedRemainder a (v*p) t (e-1) := by
  let f := fun i : ℕ => (Nat.choose t i:ℤ)*(v*p)^i*(-a)^(t-i)
  have hfull : (v*p-a)^t = ∑ i ∈ Finset.range (t+1), f i := by
    rw [sub_eq_add_neg, add_pow]
    apply Finset.sum_congr rfl
    intro i hi
    dsimp [f]
    ring
  have htrunc : truncatedRemainder a (v*p) t (e-1) =
      ∑ i ∈ Finset.range e, f i := by
    unfold truncatedRemainder
    rw [show e-1+1=e by omega]
  rw [hfull,htrunc,show t+1=e+(t+1-e) by omega, Finset.sum_range_add]
  simp only [add_sub_cancel_left]
  apply Finset.dvd_sum
  intro i hi
  have hp : p^e ∣ p^(e+i) := pow_dvd_pow p (by omega)
  have hdiv : p^e ∣ (v*p)^(e+i) := by
    rw [mul_pow]
    exact dvd_mul_of_dvd_right hp _
  exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right hdiv _) _

#print axioms omitted_truncated_remainder_dvd

end FactorialMarker
