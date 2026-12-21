import Mathlib.NumberTheory.Primorial
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Ring
import Mathlib.Tactic.ByContra

open scoped BigOperators

namespace FactorialRadicalDeficit

private theorem prod_primes_ne_zero (s : Finset ℕ)
    (hs : ∀ q ∈ s, Nat.Prime q) : (∏ q ∈ s, q) ≠ 0 := by
  exact Finset.prod_ne_zero_iff.mpr (fun q hq => (hs q hq).ne_zero)

private theorem fac_prod_primes (s : Finset ℕ) (hs : ∀ q ∈ s, Nat.Prime q) (p : ℕ) :
    (∏ q ∈ s, q).factorization p = if p ∈ s then 1 else 0 := by
  classical
  rw [Nat.factorization_prod_apply (fun q hq => (hs q hq).ne_zero)]
  calc
    _ = ∑ q ∈ s, (if q=p then 1 else 0) := by
      apply Finset.sum_congr rfl
      intro q hq
      simp [(hs q hq).factorization, Finsupp.single_apply, eq_comm]
    _ = _ := by simp

/-- Product of the distinct prime factors of m. -/
def radN (m : ℕ) : ℕ := ∏ p ∈ m.primeFactors, p

/-- Product of prime factors of multiplicity exactly one. -/
def onceN (m : ℕ) : ℕ := ∏ p ∈ m.primeFactors.filter (fun p => m.factorization p=1), p

theorem radN_ne_zero (m : ℕ) : radN m ≠ 0 :=
  prod_primes_ne_zero _ (fun _ hq => Nat.prime_of_mem_primeFactors hq)

theorem radN_fac (m p : ℕ) : (radN m).factorization p = if p∈m.primeFactors then 1 else 0 :=
  fac_prod_primes _ (fun _ hq => Nat.prime_of_mem_primeFactors hq) p

theorem onceN_ne_zero (m : ℕ) : onceN m ≠ 0 :=
  prod_primes_ne_zero _ (fun _ hq => Nat.prime_of_mem_primeFactors (Finset.mem_filter.mp hq).1)

theorem onceN_fac (m p : ℕ) :
    (onceN m).factorization p = if p∈m.primeFactors ∧ m.factorization p=1 then 1 else 0 := by
  unfold onceN
  rw [fac_prod_primes _ (fun _ hq => Nat.prime_of_mem_primeFactors (Finset.mem_filter.mp hq).1)]
  simp

/-- All powers of d beyond its first factor fit in the radical deficit. -/
theorem rad_mul_pow_pred_dvd (m d h : ℕ) (hm : 0<m) (hh : 1≤h) (hdvd : d^h ∣ m) :
    radN m * d^(h-1) ∣ m := by
  have hd : d ≠ 0 := by
    intro hz; subst d
    simp [zero_pow (by omega : h ≠ 0)] at hdvd
    omega
  have hfac := (Nat.factorization_le_iff_dvd (pow_ne_zero h hd) hm.ne').2 hdvd
  apply (Nat.factorization_le_iff_dvd (mul_ne_zero (radN_ne_zero m) (pow_ne_zero _ hd)) hm.ne').1
  intro p
  have hbound := hfac p
  simp only [Nat.factorization_pow, Finsupp.smul_apply, nsmul_eq_mul] at hbound
  rw [Nat.factorization_mul (radN_ne_zero m) (pow_ne_zero _ hd)]
  simp only [Finsupp.add_apply, radN_fac, Nat.factorization_pow, Finsupp.smul_apply, nsmul_eq_mul]
  have heq : h*d.factorization p=(h-1)*d.factorization p+d.factorization p := by
    calc
      h*d.factorization p=((h-1)+1)*d.factorization p := by rw [Nat.sub_add_cancel hh]
      _ = _ := by ring
  change h*d.factorization p ≤ m.factorization p at hbound
  change (if p∈m.primeFactors then 1 else 0) + (h-1)*d.factorization p ≤ m.factorization p
  rw [heq] at hbound
  by_cases hp : p∈m.primeFactors
  · have hp' : m.factorization p ≠ 0 := by
      apply Finsupp.mem_support_iff.mp
      simpa only [Nat.support_factorization] using hp
    simp only [hp, if_true]
    by_cases hz : d.factorization p=0
    · simp [hz]; omega
    · omega
  · have hp0 : m.factorization p = 0 := by
      by_contra! hn
      apply hp
      simpa only [Nat.support_factorization] using (Finsupp.mem_support_iff.mpr hn : p ∈ m.factorization.support)
    simp only [hp, if_false, zero_add]
    omega

/-- Twice the log radical minus log m is a lower bound for the
logarithmic multiplicity-one mass, at the exact divisibility level. -/
theorem rad_sq_dvd_mul_once (m : ℕ) (hm : 0<m) : radN m ^ 2 ∣ m * onceN m := by
  apply (Nat.factorization_le_iff_dvd (pow_ne_zero _ (radN_ne_zero m)) (mul_ne_zero hm.ne' (onceN_ne_zero m))).1
  intro p
  rw [Nat.factorization_mul hm.ne' (onceN_ne_zero m)]
  simp only [Nat.factorization_pow, Finsupp.smul_apply, nsmul_eq_mul, Finsupp.add_apply, radN_fac, onceN_fac]
  by_cases hp : p∈m.primeFactors
  · have hp' : m.factorization p ≠ 0 := by
      apply Finsupp.mem_support_iff.mp
      simpa only [Nat.support_factorization] using hp
    by_cases hv : m.factorization p=1 <;> simp [hp,hv]
    all_goals omega
  · simp [hp]

theorem rad_sq_le_mul_once (m : ℕ) (hm : 0<m) : radN m ^ 2 ≤ m*onceN m :=
  Nat.le_of_dvd (Nat.mul_pos hm (Nat.pos_of_ne_zero (onceN_ne_zero m))) (rad_sq_dvd_mul_once m hm)

#print axioms rad_mul_pow_pred_dvd
#print axioms rad_sq_dvd_mul_once
#print axioms rad_sq_le_mul_once



/-- Divisibility monotonicity of the radical, for nonzero target. -/
theorem radN_mono (a b : ℕ) (hb : 0<b) (h : a ∣ b) : radN a ≤ radN b := by
  apply Nat.le_of_dvd (Nat.pos_of_ne_zero (radN_ne_zero b))
  dsimp [radN]
  rw [← Nat.radical_eq_prod_primeFactors, ← Nat.radical_eq_prod_primeFactors]
  exact UniqueFactorizationMonoid.radical_dvd_radical h hb.ne'

/-- The radical of a product is bounded by the product of the radicals. -/
theorem radN_mul_le (a b : ℕ) : radN (a*b) ≤ radN a * radN b := by
  apply Nat.le_of_dvd (Nat.mul_pos (Nat.pos_of_ne_zero (radN_ne_zero a))
    (Nat.pos_of_ne_zero (radN_ne_zero b)))
  dsimp [radN]
  rw [← Nat.radical_eq_prod_primeFactors, ← Nat.radical_eq_prod_primeFactors,
    ← Nat.radical_eq_prod_primeFactors]
  exact UniqueFactorizationMonoid.radical_mul_dvd

/-- The natural-number form of rational abc with exponent 1+1/(j+1).
This is the exact power inequality obtained by raising the real statement
to the (j+1)-th power. -/
def NatABCAt (K j : ℕ) : Prop :=
  ∀ a b z : ℕ, 0<a → 0<b → a.Coprime b → a+b=z →
    z^(j+1) ≤ K^(j+1)*(radN (a*b*z))^(j+2)

/-- Under the arithmetized abc hypothesis every multiplier of the radical
that fits into the shifted value satisfies the following bound. -/
theorem abc_nat_deficit_factor_bound (K j N c d : ℕ)
    (hN : 0 < N) (hc : 0 < c) (hd : radN (N+c)*d ≤ N+c)
    (hABC : NatABCAt K j) :
    d^(j+2) ≤ K^(j+1)*(radN N*radN c)^(j+2)*(N+c)*(N.gcd c)^(j+1) := by
  obtain ⟨a,b,hab,hNa,hcb⟩ := Nat.exists_coprime N c
  let g := N.gcd c
  let Z := N+c
  have hNa' : N = a*g := by simpa [g] using hNa
  have hcb' : c = b*g := by simpa [g] using hcb
  have ha : 0 < a := by
    by_contra! hzero
    have ha0 : a = 0 := by omega
    simp [ha0] at hNa'
    omega
  have hb : 0 < b := by
    by_contra! hzero
    have hb0 : b = 0 := by omega
    simp [hb0] at hcb'
    omega
  have hZpos : 0 < Z := by dsimp [Z]; omega
  have hZeq : (a+b)*g = Z := by rw [add_mul, ← hNa', ← hcb']
  have hrad : radN (a*b*(a+b)) ≤ radN N*radN c*radN Z := by
    have haR := radN_mono a N hN ⟨g,hNa'⟩
    have hbR := radN_mono b c hc ⟨g,hcb'⟩
    have hzR := radN_mono (a+b) Z hZpos ⟨g,hZeq.symm⟩
    calc
      radN (a*b*(a+b)) ≤ radN (a*b)*radN (a+b) := radN_mul_le _ _
      _ ≤ radN a*radN b*radN (a+b) := Nat.mul_le_mul_right _ (radN_mul_le a b)
      _ ≤ radN N*radN c*radN Z := Nat.mul_le_mul (Nat.mul_le_mul haR hbR) hzR
  have hB : (a+b)^(j+1) ≤ K^(j+1)*(radN N*radN c*radN Z)^(j+2) := by
    refine (hABC a b (a+b) ha hb hab rfl).trans ?_
    gcongr
  have hZ : Z^(j+1) ≤ K^(j+1)*(radN N*radN c*radN Z)^(j+2)*g^(j+1) := by
    calc
      Z^(j+1) = (a+b)^(j+1)*g^(j+1) := by rw [← hZeq,mul_pow]
      _ ≤ _ := Nat.mul_le_mul_right _ hB
  have hP : radN Z*d ≤ Z := by simpa [Z] using hd
  have hZpow : Z^(j+2) = Z^(j+1)*Z := by rw [show j+2 = (j+1)+1 by omega,pow_succ]
  have hbig : Z^(j+1)*d^(j+2) ≤
      Z^(j+1)*(K^(j+1)*(radN N*radN c)^(j+2)*Z*g^(j+1)) := by
    calc
      Z^(j+1)*d^(j+2) ≤ (K^(j+1)*(radN N*radN c*radN Z)^(j+2)*g^(j+1))*d^(j+2) :=
        Nat.mul_le_mul_right _ hZ
      _ = K^(j+1)*(radN N*radN c)^(j+2)*(radN Z*d)^(j+2)*g^(j+1) := by
        simp only [mul_pow]; ring
      _ ≤ K^(j+1)*(radN N*radN c)^(j+2)*Z^(j+2)*g^(j+1) := by gcongr
      _ = _ := by rw [hZpow]; ring
  simpa [Z,g] using (Nat.le_of_mul_le_mul_left hbig (pow_pos hZpos (j+1)))

/-- Under the arithmetized abc hypothesis the base of every composite
higher-power divisor of a positive shifted integer satisfies this bound. -/
theorem abc_nat_power_bound (K j N c d h : ℕ)
    (hN : 0 < N) (hc : 0 < c) (hh : 1 ≤ h) (hd : d^h ∣ N+c)
    (hABC : NatABCAt K j) :
    d^((h-1)*(j+2)) ≤ K^(j+1)*(radN N*radN c)^(j+2)*(N+c)*(N.gcd c)^(j+1) := by
  rw [pow_mul]
  exact abc_nat_deficit_factor_bound K j N c (d^(h-1)) hN hc
    (Nat.le_of_dvd (Nat.add_pos_left hN _) (rad_mul_pow_pred_dvd (N+c) d h (Nat.add_pos_left hN _) hh hd)) hABC

/-- Specialization to a fixed positive translate of the factorial. -/
theorem abc_factorial_power_bound (K j n c d h : ℕ)
    (hc : 0 < c) (hh : 1 ≤ h) (hd : d^h ∣ n.factorial+c)
    (hABC : NatABCAt K j) :
    d^((h-1)*(j+2)) ≤ K^(j+1)*(radN n.factorial*radN c)^(j+2)
      *(n.factorial+c)*(n.factorial.gcd c)^(j+1) :=
  abc_nat_power_bound K j n.factorial c d h (Nat.factorial_pos _) hc hh hd hABC

/-- The explicit tower appearing in the checked rational abc theorem. -/
def tower : ℕ → ℕ → ℕ
  | 0, x => x
  | h+1, x => 2 ^ tower h x

/-- This hypothesis is the rational abc statement of
Alpöge–Anonymous–Claude (with radN as the natural radical).
It is not introduced as an axiom. -/
def RationalAbc : Prop :=
  ∀ j a b z : ℕ, 0<a → 0<b → a.Coprime b → a+b=z →
    (z:ℝ) ≤ (tower 3 (12*j+90):ℕ) * ((radN (a*b*z)):ℝ) ^ (1 + 1 / ((j:ℝ)+1))

/-- Raise the proved rational multiplier inequality to its integer exponent. -/
theorem rational_abc_to_nat (hABC : RationalAbc) (j : ℕ) :
    NatABCAt (tower 3 (12*j+90)) j := by
  intro a b z ha hb hab hz
  have H := hABC j a b z ha hb hab hz
  have hp := pow_le_pow_left₀ (by positivity : (0:ℝ)≤z) H (j+1)
  have heq : (1 + 1/((j:ℝ)+1))*((j+1:ℕ):ℝ) = ((j+2:ℕ):ℝ) := by
    push_cast
    have hj : (j:ℝ)+1 ≠ 0 := by positivity
    field_simp [hj]
    ring
  have hpow : (((radN (a*b*z)):ℝ) ^ (1+1/((j:ℝ)+1)))^(j+1) = ((radN (a*b*z)):ℝ)^(j+2) := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by positivity), heq, Real.rpow_natCast]
  rw [mul_pow, hpow] at hp
  exact_mod_cast hp

/-- Exact upper bound for every composite power divisor under the checked
three-level rational abc theorem. The real statement is an explicit
hypothesis, so the present file does not purport to reprove abc. -/
theorem rational_abc_factorial_power_bound (hABC : RationalAbc) (j n c d h : ℕ)
    (hc : 0<c) (hh : 1≤h) (hd : d^h ∣ n.factorial+c) :
    d^((h-1)*(j+2)) ≤ (tower 3 (12*j+90))^(j+1)
       *(radN n.factorial*radN c)^(j+2)*(n.factorial+c)*(n.factorial.gcd c)^(j+1) :=
  abc_factorial_power_bound (tower 3 (12*j+90)) j n c d h hc hh hd
    (rational_abc_to_nat hABC j)

#print axioms radN_mono
#print axioms radN_mul_le
#print axioms abc_nat_power_bound
#print axioms abc_factorial_power_bound
#print axioms rational_abc_to_nat
#print axioms rational_abc_factorial_power_bound


/-- The full repeated-factor deficit, as an integer. -/
def deficitN (m : ℕ) : ℕ := m/radN m

theorem radN_mul_deficitN (m : ℕ) : radN m*deficitN m=m := by
  exact Nat.mul_div_cancel' (Nat.prod_primeFactors_dvd m)

theorem deficitN_pos (m : ℕ) (hm : 0<m) : 0<deficitN m := by
  have hr := radN_mul_deficitN m
  apply Nat.pos_of_ne_zero
  intro hn
  rw [hn,mul_zero] at hr
  exact hm.ne' hr.symm

/-- The valuation-one component loses at most twice the logarithmic
radical deficit. This is its integer form. -/
theorem self_le_once_mul_deficit_sq (m : ℕ) (hm : 0<m) :
    m≤onceN m*deficitN m^2 := by
  have hr := radN_mul_deficitN m
  have hh := rad_sq_le_mul_once m hm
  apply Nat.le_of_mul_le_mul_left _ hm
  calc
    m*m = (radN m*deficitN m)^2 := by rw [hr]; ring
    _ = radN m^2*deficitN m^2 := by rw [mul_pow]
    _ ≤ (m*onceN m)*deficitN m^2 := Nat.mul_le_mul_right _ hh
    _ = _ := by ring

/-- The exact integer inequality on the full deficit under the checked
three-level rational abc statement, as an explicit hypothesis. -/
theorem rational_abc_factorial_deficit_bound (hABC : RationalAbc) (j n c : ℕ)
    (hc : 0<c) :
    (deficitN (n.factorial+c))^(j+2) ≤
      (tower 3 (12*j+90))^(j+1)*(radN n.factorial*radN c)^(j+2)
      *(n.factorial+c)*(n.factorial.gcd c)^(j+1) := by
  apply abc_nat_deficit_factor_bound _ _ _ _ _ (Nat.factorial_pos _) hc
  · exact (radN_mul_deficitN _).le
  · exact rational_abc_to_nat hABC j

theorem tower_pos (h x : ℕ) (hx : 0<x) : 0<tower h x := by
  cases h with
  | zero => exact hx
  | succ h => exact pow_pos (by decide) _

private theorem log_power_bound (K Z G R1 R2 D j : ℕ)
    (hK : 0<K) (hZ : 0<Z) (hG : 0<G) (hR1 : 0<R1) (hR2 : 0<R2) (hD : 0<D)
    (hnat : D^(j+2) ≤ K^(j+1)*(R1*R2)^(j+2)*Z*G^(j+1)) :
    Real.log (D:ℝ) ≤
      (((j:ℝ)+1)*Real.log (K:ℝ)+((j:ℝ)+2)*(Real.log (R1:ℝ)+Real.log (R2:ℝ))
        + Real.log (Z:ℝ)+((j:ℝ)+1)*Real.log (G:ℝ))/((j:ℝ)+2) := by
  have hreal : (D:ℝ)^(j+2) ≤
      (K:ℝ)^(j+1)*((R1:ℝ)*(R2:ℝ))^(j+2)*(Z:ℝ)*(G:ℝ)^(j+1) := by
    exact_mod_cast hnat
  have hD' : 0 < (D:ℝ) := by exact_mod_cast hD
  have hlog := Real.log_le_log (pow_pos hD' (j+2)) hreal
  rw [Real.log_pow] at hlog
  have hK' : (K:ℝ) ≠ 0 := by exact_mod_cast hK.ne'
  have hG' : (G:ℝ) ≠ 0 := by exact_mod_cast hG.ne'
  have hZ' : (Z:ℝ) ≠ 0 := by exact_mod_cast hZ.ne'
  have hR1' : (R1:ℝ) ≠ 0 := by exact_mod_cast hR1.ne'
  have hR2' : (R2:ℝ) ≠ 0 := by exact_mod_cast hR2.ne'
  have hKP : (K:ℝ)^(j+1) ≠ 0 := pow_ne_zero _ hK'
  have hGP : (G:ℝ)^(j+1) ≠ 0 := pow_ne_zero _ hG'
  have hRP : ((R1:ℝ)*(R2:ℝ))^(j+2) ≠ 0 :=
    pow_ne_zero _ (mul_ne_zero hR1' hR2')
  rw [Real.log_mul (mul_ne_zero (mul_ne_zero hKP hRP) hZ') hGP,
    Real.log_mul (mul_ne_zero hKP hRP) hZ',
    Real.log_mul hKP hRP,
    Real.log_pow, Real.log_pow, Real.log_pow,
    Real.log_mul hR1' hR2'] at hlog
  push_cast at hlog
  apply (le_div_iff₀ (by positivity : (0:ℝ)<(j:ℝ)+2)).2
  calc
    _ = ((j:ℝ)+2)*Real.log (D:ℝ) := by ring
    _ ≤ _ := hlog

/-- Taking logs of the exact integer bound. This is the estimate used
with j growing like log log n divided by 12 log 2. The choice of j and
the iterated-log asymptotic are not formalized here. -/
theorem rational_abc_factorial_log_deficit (hABC : RationalAbc) (j n c : ℕ) (hc : 0<c) :
    Real.log (deficitN (n.factorial+c):ℝ) ≤
      (((j:ℝ)+1)*Real.log (tower 3 (12*j+90):ℝ)
        + ((j:ℝ)+2)*(Real.log (radN n.factorial:ℝ)+Real.log (radN c:ℝ))
        + Real.log (n.factorial+c:ℕ)
        + ((j:ℝ)+1)*Real.log (n.factorial.gcd c:ℝ))/((j:ℝ)+2) := by
  exact log_power_bound (tower 3 (12*j+90)) (n.factorial+c) (n.factorial.gcd c)
      (radN n.factorial) (radN c) (deficitN (n.factorial+c)) j
      (tower_pos _ _ (by omega)) (Nat.add_pos_left (Nat.factorial_pos _) _)
      (Nat.gcd_pos_of_pos_left _ (Nat.factorial_pos _))
      (Nat.pos_of_ne_zero (radN_ne_zero _)) (Nat.pos_of_ne_zero (radN_ne_zero _))
      (deficitN_pos _ (Nat.add_pos_left (Nat.factorial_pos _) _))
      (rational_abc_factorial_deficit_bound hABC j n c hc)

/-- Logarithmic form of the exact-once mass bound. -/
theorem log_once_lower (m : ℕ) (hm : 0<m) :
    Real.log (m:ℝ) - 2*Real.log (deficitN m:ℝ) ≤ Real.log (onceN m:ℝ) := by
  have hnat := self_le_once_mul_deficit_sq m hm
  have hreal : (m:ℝ)≤(onceN m:ℝ)*(deficitN m:ℝ)^2 := by exact_mod_cast hnat
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  have hD' : (0:ℝ)<(deficitN m:ℝ) := by exact_mod_cast deficitN_pos m hm
  have hO' : (0:ℝ)<(onceN m:ℝ) := by
    exact_mod_cast Nat.pos_of_ne_zero (onceN_ne_zero m)
  have hlog := Real.log_le_log hm' hreal
  rw [Real.log_mul hO'.ne' (pow_ne_zero _ hD'.ne'), Real.log_pow] at hlog
  norm_num at hlog
  linarith only [hlog]

#print axioms abc_nat_deficit_factor_bound
#print axioms radN_mul_deficitN
#print axioms deficitN_pos
#print axioms self_le_once_mul_deficit_sq
#print axioms rational_abc_factorial_deficit_bound
#print axioms rational_abc_factorial_log_deficit
#print axioms log_once_lower


/-- A higher-power divisor is bounded by the full radical deficit. -/
theorem power_base_pow_le_deficit (m d h : ℕ) (hm : 0<m) (hh : 1≤h) (hd : d^h ∣ m) :
    d^(h-1)≤deficitN m := by
  apply Nat.le_of_mul_le_mul_left _ (Nat.pos_of_ne_zero (radN_ne_zero m))
  calc
    _ ≤ m := Nat.le_of_dvd hm (rad_mul_pow_pred_dvd m d h hm hh hd)
    _ = _ := (radN_mul_deficitN m).symm

/-- Every composite higher-power divisor consumes its corresponding
logarithmic deficit, uniformly in the depth. -/
theorem log_power_base_le_deficit (m d h : ℕ) (hm : 0<m) (hh : 1≤h) (hd : d^h ∣ m) :
    (h-1:ℕ)*Real.log (d:ℝ) ≤ Real.log (deficitN m:ℝ) := by
  have hdpos : 0<d := by
    by_contra! hn
    have hz : d=0 := by omega
    rw [hz,zero_pow (by omega : h≠0)] at hd
    simp at hd
    omega
  have hd' : (0:ℝ)<d := by exact_mod_cast hdpos
  have hpow : (d:ℝ)^(h-1) ≤ (deficitN m:ℝ) := by
    exact_mod_cast power_base_pow_le_deficit m d h hm hh hd
  have hlog := Real.log_le_log (pow_pos hd' _) hpow
  simpa only [Real.log_pow] using hlog

/-- The elementary factorial radical is the primorial. -/
theorem radN_factorial_eq_primorial (n : ℕ) : radN n.factorial = primorial n := by
  classical
  unfold radN primorial
  have hs : n.factorial.primeFactors = (Finset.range (n+1)).filter Nat.Prime := by
    ext q
    simp only [Nat.mem_primeFactors, Finset.mem_filter, Finset.mem_range]
    constructor
    · rintro ⟨hq, hdiv, _⟩
      exact ⟨Nat.lt_succ_of_le (hq.dvd_factorial.mp hdiv), hq⟩
    · rintro ⟨hl, hq⟩
      exact ⟨hq, hq.dvd_factorial.mpr (Nat.le_of_lt_succ hl), Nat.factorial_ne_zero _⟩
  rw [hs]

/-- Elementary upper bound on the factorial radical, requiring no prime
number theorem. -/
theorem log_radN_factorial_le (n : ℕ) :
    Real.log (radN n.factorial:ℝ) ≤ (n:ℝ)*Real.log 4 := by
  have hp : 0<radN n.factorial := Nat.pos_of_ne_zero (radN_ne_zero _)
  have hp' : (0:ℝ)<radN n.factorial := by exact_mod_cast hp
  have hn : radN n.factorial≤4^n := by rw [radN_factorial_eq_primorial]; exact primorial_le_four_pow n
  have hreal : (radN n.factorial:ℝ)≤(4:ℝ)^n := by exact_mod_cast hn
  simpa only [Real.log_pow] using Real.log_le_log hp' hreal

private theorem log_two_power_le_sqrt (B n : ℕ) (hcut : B^2≤n) :
    Real.log ((2^B:ℕ):ℝ)≤Real.sqrt (n:ℝ) := by
  have hB : (0:ℝ)≤B := by positivity
  have hcut' : (B:ℝ)^2≤(n:ℝ) := by exact_mod_cast hcut
  have hb : (B:ℝ)≤Real.sqrt (n:ℝ) := Real.le_sqrt_of_sq_le hcut'
  rw [Nat.cast_pow, Real.log_pow]
  have hln : Real.log 2≤1 := by
    have hh := Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)
    linarith only [hh]
  calc
    _ ≤ (B:ℝ)*1 := mul_le_mul_of_nonneg_left hln hB
    _ = (B:ℝ) := mul_one _
    _ ≤ _ := hb

/-- A double-level tower cutoff is sufficient to make the logarithm
of the triple-level abc multiplier at most square root of n. -/
theorem rational_abc_log_multiplier_le_sqrt (j n : ℕ)
    (hcut : (tower 2 (12*j+90))^2≤n) :
    Real.log (tower 3 (12*j+90):ℝ) ≤ Real.sqrt (n:ℝ) :=
  log_two_power_le_sqrt (tower 2 (12*j+90)) n hcut

/-- Fully explicit logarithmic bound at a double-level input cutoff.
For fixed c the last two terms besides the factorial logarithm are
lower order when j is chosen near log log n/(12 log 2). -/
theorem rational_abc_factorial_log_deficit_at_cutoff (hABC : RationalAbc) (j n c : ℕ)
    (hc : 0<c) (hcut : (tower 2 (12*j+90))^2≤n) :
    Real.log (deficitN (n.factorial+c):ℝ) ≤
      Real.log (n.factorial+c:ℕ)/((j:ℝ)+2) +
        (n:ℝ)*Real.log 4 + 2*Real.log (c:ℝ) + Real.sqrt (n:ℝ) := by
  have hbase := rational_abc_factorial_log_deficit hABC j n c hc
  have hZ : (0:ℝ)<(n.factorial+c:ℕ) := by
    exact_mod_cast Nat.add_pos_left (Nat.factorial_pos n) c
  have hrc : (0:ℝ)<radN c := by
    exact_mod_cast Nat.pos_of_ne_zero (radN_ne_zero c)
  have hgc : (0:ℝ)<n.factorial.gcd c := by
    exact_mod_cast Nat.gcd_pos_of_pos_left c (Nat.factorial_pos n)
  have hrad : radN c ≤ c := Nat.le_of_dvd hc (Nat.prod_primeFactors_dvd c)
  have hgcd : n.factorial.gcd c ≤ c := Nat.gcd_le_right _ hc
  have hrcL : Real.log (radN c:ℝ) ≤ Real.log (c:ℝ) :=
    Real.log_le_log hrc (by exact_mod_cast hrad)
  have hgcL : Real.log (n.factorial.gcd c:ℝ) ≤ Real.log (c:ℝ) :=
    Real.log_le_log hgc (by exact_mod_cast hgcd)
  have hNlog := log_radN_factorial_le n
  have hKlog := rational_abc_log_multiplier_le_sqrt j n hcut
  have hclog : 0≤Real.log (c:ℝ) := Real.log_nonneg (by exact_mod_cast hc)
  have hsqrt : 0≤Real.sqrt (n:ℝ) := Real.sqrt_nonneg _
  have hj : (0:ℝ)<(j:ℝ)+2 := by positivity
  have h1 : ((j:ℝ)+1)*Real.log (tower 3 (12*j+90):ℝ) ≤
      ((j:ℝ)+2)*Real.sqrt (n:ℝ) := by
    calc
      _ ≤ ((j:ℝ)+1)*Real.sqrt (n:ℝ) := mul_le_mul_of_nonneg_left hKlog (by positivity)
      _ ≤ _ := mul_le_mul_of_nonneg_right (by linarith) hsqrt
  have h2 : ((j:ℝ)+2)*(Real.log (radN n.factorial:ℝ)+Real.log (radN c:ℝ)) ≤
      ((j:ℝ)+2)*((n:ℝ)*Real.log 4+Real.log (c:ℝ)) :=
    mul_le_mul_of_nonneg_left (add_le_add hNlog hrcL) hj.le
  have h3 : ((j:ℝ)+1)*Real.log (n.factorial.gcd c:ℝ) ≤
      ((j:ℝ)+2)*Real.log (c:ℝ) := by
    calc
      _ ≤ ((j:ℝ)+1)*Real.log (c:ℝ) := mul_le_mul_of_nonneg_left hgcL (by positivity)
      _ ≤ _ := mul_le_mul_of_nonneg_right (by linarith) hclog
  apply le_trans hbase
  apply (div_le_iff₀ hj).2
  have hcancel : Real.log (n.factorial+c:ℕ)/((j:ℝ)+2)*((j:ℝ)+2) = Real.log (n.factorial+c:ℕ) :=
    div_mul_cancel₀ _ hj.ne'
  calc
    _ ≤ ((j:ℝ)+2)*Real.sqrt (n:ℝ) +
        ((j:ℝ)+2)*((n:ℝ)*Real.log 4+Real.log (c:ℝ)) +
        Real.log (n.factorial+c:ℕ)+((j:ℝ)+2)*Real.log (c:ℝ) :=
      add_le_add (add_le_add (add_le_add h1 h2) (le_refl _)) h3
    _ = (Real.log (n.factorial+c:ℕ)/((j:ℝ)+2))*((j:ℝ)+2) +
          ((n:ℝ)*Real.log 4 + 2*Real.log (c:ℝ) + Real.sqrt (n:ℝ))*((j:ℝ)+2) := by
      rw [hcancel]
      ring
    _ = _ := by ring

/-- The explicit cutoff bound for every genuine square or higher-power
divisor, including composite divisors. -/
theorem rational_abc_factorial_log_power_at_cutoff (hABC : RationalAbc)
    (j n c d h : ℕ) (hc : 0<c) (hh : 1≤h)
    (hd : d^h ∣ n.factorial+c) (hcut : (tower 2 (12*j+90))^2≤n) :
    (h-1:ℕ)*Real.log (d:ℝ) ≤
      Real.log (n.factorial+c:ℕ)/((j:ℝ)+2) +
        (n:ℝ)*Real.log 4 + 2*Real.log (c:ℝ) + Real.sqrt (n:ℝ) :=
  le_trans (log_power_base_le_deficit _ _ _ (Nat.add_pos_left (Nat.factorial_pos _) _) hh hd)
    (rational_abc_factorial_log_deficit_at_cutoff hABC j n c hc hcut)

#print axioms power_base_pow_le_deficit
#print axioms log_power_base_le_deficit
#print axioms radN_factorial_eq_primorial
#print axioms log_radN_factorial_le
#print axioms rational_abc_log_multiplier_le_sqrt
#print axioms rational_abc_factorial_log_deficit_at_cutoff
#print axioms rational_abc_factorial_log_power_at_cutoff


private theorem tower_two_sq_cutoff (a n : ℕ) (hn : 1<n)
    (ha : ((a:ℝ)+2)*Real.log 2≤Real.log (Real.log (n:ℝ))) :
    (tower 2 a)^2≤n := by
  have hn' : (1:ℝ)<n := by exact_mod_cast hn
  have hlnpos := Real.log_pos hn'
  have hlog : Real.log ((2:ℝ)^(a+2))≤Real.log (Real.log (n:ℝ)) := by
    rw [Real.log_pow]
    push_cast
    exact ha
  have hp : (2:ℝ)^(a+2)≤Real.log (n:ℝ) :=
    (Real.log_le_log_iff (by positivity) hlnpos).mp hlog
  have hln2 : Real.log 2≤1 := by
    have hh := Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)
    linarith only [hh]
  have hpow : (0:ℝ)≤(2:ℝ)^a := by positivity
  have hcalc : Real.log (((2:ℝ)^(2^a : ℕ))^2)≤Real.log (n:ℝ) := by
    rw [Real.log_pow, Real.log_pow]
    push_cast
    calc
      _ = 2*((2:ℝ)^a)*Real.log 2 := by ring
      _ ≤ (2*((2:ℝ)^a))*1 := mul_le_mul_of_nonneg_left hln2 (by positivity)
      _ ≤ (2:ℝ)^(a+2) := by rw [pow_add]; norm_num; linarith
      _ ≤ _ := hp
  have hreal : ((2:ℝ)^(2^a : ℕ))^2≤(n:ℝ) :=
    (Real.log_le_log_iff (by positivity) (by linarith)).mp hcalc
  change ((2:ℕ)^(2^a : ℕ))^2≤n
  exact_mod_cast hreal

/-- An explicit integer exponent parameter extracted from the two
logarithms of the factorial index. -/
noncomputable def effectiveIndex (n : ℕ) : ℕ :=
  ⌊(Real.log (Real.log (n:ℝ))/Real.log 2 - 92)/12⌋₊

private theorem loglog_div_split (n : ℕ) :
    Real.log (Real.log (n:ℝ))/(12*Real.log 2) =
      (Real.log (Real.log (n:ℝ))/Real.log 2)/12 := by
  have h : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  field_simp [h]

/-- The chosen index satisfies the checked double-level cutoff, and
its reciprocal exponent is controlled by the displayed denominator. -/
theorem effectiveIndex_spec (n : ℕ) (hn : 1<n)
    (hlarge : 92*Real.log 2≤Real.log (Real.log (n:ℝ))) :
    (tower 2 (12*effectiveIndex n+90))^2≤n ∧
    Real.log (Real.log (n:ℝ))/(12*Real.log 2)-7 < ((effectiveIndex n:ℕ):ℝ)+2 := by
  let L := Real.log (Real.log (n:ℝ))
  let x := (L/Real.log 2-92)/12
  have hl2 := Real.log_pos (by norm_num : (1:ℝ)<2)
  have h92 : (92:ℝ)≤L/Real.log 2 := by
    exact (le_div_iff₀ hl2).mpr hlarge
  have hx : 0≤x := by dsimp [x]; linarith
  have hfloor : ((effectiveIndex n:ℕ):ℝ)≤x := Nat.floor_le hx
  have hfloor' : x<((effectiveIndex n:ℕ):ℝ)+1 := Nat.lt_floor_add_one x
  have hJ : (12*((effectiveIndex n:ℕ):ℝ)+92)≤L/Real.log 2 := by
    dsimp [x] at hfloor
    linarith only [hfloor]
  constructor
  · apply tower_two_sq_cutoff _ n hn
    push_cast
    have hh := (le_div_iff₀ hl2).mp hJ
    convert hh using 1
    ring
  · rw [loglog_div_split]
    dsimp [x,L] at hfloor'
    linarith only [hfloor']

/-- A parameter-free effective logarithmic deficit estimate. The explicit
denominator has leading term log log n / (12 log 2); this is the finite
inequality underlying the improved asymptotic coefficient. -/
theorem rational_abc_factorial_log_deficit_explicit (hABC : RationalAbc)
    (n c : ℕ) (hn : 1<n) (hc : 0<c)
    (hlarge : 92*Real.log 2≤Real.log (Real.log (n:ℝ))) :
    Real.log (deficitN (n.factorial+c):ℝ) ≤
      Real.log (n.factorial+c:ℕ) /
        (Real.log (Real.log (n:ℝ))/(12*Real.log 2)-7) +
        (n:ℝ)*Real.log 4 + 2*Real.log (c:ℝ) + Real.sqrt (n:ℝ) := by
  obtain ⟨hcut,hden⟩ := effectiveIndex_spec n hn hlarge
  have hl2 := Real.log_pos (by norm_num : (1:ℝ)<2)
  have h92 : (92:ℝ)≤Real.log (Real.log (n:ℝ))/Real.log 2 :=
    (le_div_iff₀ hl2).mpr hlarge
  have hpos : 0<Real.log (Real.log (n:ℝ))/(12*Real.log 2)-7 := by
    rw [loglog_div_split]
    linarith only [h92]
  have hzpos : (1:ℝ)≤(n.factorial+c:ℕ) := by
    exact_mod_cast (show 1≤n.factorial+c from Nat.add_pos_left (Nat.factorial_pos _) _)
  have hlog := Real.log_nonneg hzpos
  have hfrac := div_le_div_of_nonneg_left hlog hpos hden.le
  exact le_trans (rational_abc_factorial_log_deficit_at_cutoff hABC (effectiveIndex n) n c hc hcut)
    (by linarith only [hfrac])

#print axioms effectiveIndex_spec
#print axioms rational_abc_factorial_log_deficit_explicit


open Filter Topology

private theorem factorial_shift_log_le (n c : ℕ) (hn : 1≤n) :
    Real.log (n.factorial+c:ℕ) ≤ (n:ℝ)*Real.log (n:ℝ)+Real.log (c+1:ℕ) := by
  have hpow : 1≤n^n := Nat.one_le_pow _ _ hn
  have hnat : n.factorial+c ≤ (c+1)*n^n := by
    calc
      _ ≤ n^n+c := Nat.add_le_add_right n.factorial_le_pow _
      _ ≤ n^n+c*n^n := by
        apply Nat.add_le_add_left
        simpa using Nat.mul_le_mul_left c hpow
      _ = _ := by ring
  have hz : (0:ℝ)<(n.factorial+c:ℕ) := by
    exact_mod_cast Nat.add_pos_left (Nat.factorial_pos n) c
  have hreal : ((n.factorial+c:ℕ):ℝ)≤((c+1:ℕ):ℝ)*(n:ℝ)^n := by exact_mod_cast hnat
  have hlog := Real.log_le_log hz hreal
  have hn' : (0:ℝ)<n := by exact_mod_cast (show 0<n by omega)
  rw [Real.log_mul (by positivity) (pow_ne_zero _ hn'.ne'), Real.log_pow] at hlog
  simpa only [add_comm] using hlog

/-- The leading effective radical-deficit rate, as an eventual inequality
for each fixed positive shift. This is established from the stated
rational abc hypothesis using the explicit cutoff and elementary
factorial/primorial bounds; no prime number theorem is needed. -/
theorem rational_abc_factorial_radical_deficit_rate (hABC : RationalAbc) (c : ℕ)
    (hc : 0<c) (ε : ℝ) (hε : 0<ε) :
    ∀ᶠ n : ℕ in atTop,
      Real.log (deficitN (n.factorial+c):ℝ) ≤
        (12*Real.log 2+ε)*((n:ℝ)*Real.log (n:ℝ))/Real.log (Real.log (n:ℝ)) := by
  let A : ℝ := 12*Real.log 2
  let B : ℝ := Real.log 4+2*Real.log (c:ℝ)+1
  have hA : 0<A := mul_pos (by norm_num) (Real.log_pos (by norm_num))
  have hc' : (1:ℝ)≤c := by exact_mod_cast hc
  have hclog : 0≤Real.log (c:ℝ) := Real.log_nonneg hc'
  have hB : 0<B := by dsimp [B]; linarith [Real.log_pos (by norm_num : (1:ℝ)<4)]
  let δ := min 1 (ε/(A+3))
  have hδ : 0<δ := lt_min (by norm_num) (div_pos hε (by linarith))
  have hδ1 : δ≤1 := min_le_left _ _
  have hδε : δ*(A+3)≤ε := (le_div_iff₀ (by linarith : 0<A+3)).mp (min_le_right _ _)
  have hnT : Tendsto (fun n:ℕ=>(n:ℝ)) atTop atTop := tendsto_natCast_atTop_atTop
  have hlogT : Tendsto (fun n:ℕ=>Real.log (n:ℝ)) atTop atTop :=
    Real.tendsto_log_atTop.comp hnT
  have hLT : Tendsto (fun n:ℕ=>Real.log (Real.log (n:ℝ))) atTop atTop :=
    Real.tendsto_log_atTop.comp hlogT
  have hratio : Tendsto (fun n:ℕ=>Real.log (Real.log (n:ℝ))/Real.log (n:ℝ)) atTop (𝓝 0) :=
    Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero.comp hlogT
  filter_upwards [eventually_ge_atTop (2:ℕ),
    hLT.eventually_ge_atTop (92*Real.log 2),
    hLT.eventually_ge_atTop (7*A*(A+δ)/δ),
    hlogT.eventually_ge_atTop (Real.log (c+1:ℕ)/δ),
    hratio.eventually_lt_const (div_pos hδ hB)] with n hn hlarge hLlarge hloglarge hrat
  let L := Real.log (Real.log (n:ℝ))
  let F := (n:ℝ)*Real.log (n:ℝ)
  have hn' : (1:ℝ)<n := by exact_mod_cast (show 1<n by omega)
  have hn1 : (1:ℝ)≤n := hn'.le
  have hnpos : (0:ℝ)<n := by linarith
  have hln : 0<Real.log (n:ℝ) := Real.log_pos hn'
  have hLpos : 0<L := by
    dsimp [L]
    have h2 := Real.log_pos (by norm_num : (1:ℝ)<2)
    linarith
  have hFpos : 0<F := mul_pos hnpos hln
  have hdenpos : 0<L/A-7 := by
    have h92 : (92:ℝ)≤L/Real.log 2 := by
      apply (le_div_iff₀ (Real.log_pos (by norm_num : (1:ℝ)<2))).2
      exact hlarge
    have hsplit : L/A=(L/Real.log 2)/12 := by
      exact loglog_div_split n
    rw [hsplit]
    linarith
  have hDcoef : 1/(L/A-7) ≤ (A+δ)/L := by
    apply (div_le_div_iff₀ hdenpos hLpos).2
    have hmul : 7*A*(A+δ)≤L*δ := (div_le_iff₀ hδ).mp hLlarge
    have hmul' : 7*(A+δ) ≤ (L*δ)/A := by
      apply (le_div_iff₀ hA).2
      calc
        _ = 7*A*(A+δ) := by ring
        _ ≤ _ := hmul
    have hh : δ*(L/A)=(L*δ)/A := by ring
    rw [← hh] at hmul'
    have hcalc : (A+δ)*(L/A-7)=L+(δ*(L/A)-7*(A+δ)) := by
      field_simp [hA.ne']
      <;> ring
    rw [hcalc]
    linarith only [hmul']
  have hc1 : Real.log (c+1:ℕ)≤δ*Real.log (n:ℝ) := by
    simpa [mul_comm] using (div_le_iff₀ hδ).mp hloglarge
  have hc2 : Real.log (c+1:ℕ)≤δ*F := by
    calc
      _ ≤ δ*Real.log (n:ℝ) := hc1
      _ = 1*(δ*Real.log (n:ℝ)) := by ring
      _ ≤ (n:ℝ)*(δ*Real.log (n:ℝ)) :=
        mul_le_mul_of_nonneg_right hn1 (mul_nonneg hδ.le hln.le)
      _ = _ := by dsimp [F]; ring
  have hZup : Real.log (n.factorial+c:ℕ)≤(1+δ)*F := by
    have hz := factorial_shift_log_le n c (by omega)
    dsimp [F] at hc2 ⊢
    nlinarith only [hz,hc2]
  have hZnon : 0≤Real.log (n.factorial+c:ℕ) := Real.log_nonneg (by
    exact_mod_cast (show 1≤n.factorial+c from Nat.add_pos_left (Nat.factorial_pos _) _))
  have hmain : Real.log (n.factorial+c:ℕ)/(L/A-7) ≤ (1+δ)*(A+δ)*F/L := by
    calc
      _ = Real.log (n.factorial+c:ℕ)*(1/(L/A-7)) := by ring
      _ ≤ Real.log (n.factorial+c:ℕ)*((A+δ)/L) :=
        mul_le_mul_of_nonneg_left hDcoef hZnon
      _ ≤ ((1+δ)*F)*((A+δ)/L) :=
        mul_le_mul_of_nonneg_right hZup (by positivity)
      _ = _ := by ring
  have hrat' : L/Real.log (n:ℝ) < δ/B := hrat
  have hBmul : B*L≤δ*Real.log (n:ℝ) := by
    have hh := (div_le_div_iff₀ hln hB).mp hrat'.le
    simpa [mul_comm] using hh
  have herr : (n:ℝ)*Real.log 4+2*Real.log (c:ℝ)+Real.sqrt (n:ℝ) ≤ δ*F/L := by
    have hsq : Real.sqrt (n:ℝ)≤n := Real.sqrt_le_iff.mpr ⟨hnpos.le, by nlinarith⟩
    have hcN : 2*Real.log (c:ℝ)≤(n:ℝ)*(2*Real.log (c:ℝ)) := by
      calc
        _ = 1*(2*Real.log (c:ℝ)) := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_right hn1 (by positivity)
    have herr0 : (n:ℝ)*Real.log 4+2*Real.log (c:ℝ)+Real.sqrt (n:ℝ) ≤ (n:ℝ)*B := by
      dsimp [B]
      nlinarith only [hcN,hsq]
    apply herr0.trans
    apply (le_div_iff₀ hLpos).2
    calc
      (n:ℝ)*B*L = (n:ℝ)*(B*L) := by ring
      _ ≤ (n:ℝ)*(δ*Real.log (n:ℝ)) := mul_le_mul_of_nonneg_left hBmul hnpos.le
      _ = δ*F := by dsimp [F]; ring
  have hbase := rational_abc_factorial_log_deficit_explicit hABC n c (by omega) hc hlarge
  have hcoef : (1+δ)*(A+δ)+δ≤A+ε := by nlinarith only [hδε,mul_le_mul_of_nonneg_left hδ1 hδ.le]
  change Real.log (deficitN (n.factorial+c):ℝ) ≤ (A+ε)*F/L
  calc
    _ ≤ Real.log (n.factorial+c:ℕ)/(L/A-7) +
        (n:ℝ)*Real.log 4 + 2*Real.log (c:ℝ)+Real.sqrt (n:ℝ) := hbase
    _ ≤ ((1+δ)*(A+δ)*F/L)+(δ*F/L) := by linarith only [hmain,herr]
    _ = ((1+δ)*(A+δ)+δ)*(F/L) := by ring
    _ ≤ (A+ε)*(F/L) := mul_le_mul_of_nonneg_right hcoef (div_nonneg hFpos.le hLpos.le)
    _ = _ := by ring

#print axioms rational_abc_factorial_radical_deficit_rate


/-- The effective rate controls every composite higher-power divisor
simultaneously, without restricting its depth. -/
theorem rational_abc_factorial_all_power_divisors_rate (hABC : RationalAbc) (c : ℕ)
    (hc : 0<c) (ε : ℝ) (hε : 0<ε) :
    ∀ᶠ n : ℕ in atTop, ∀ d h : ℕ, 1≤h → d^h ∣ n.factorial+c →
      (h-1:ℕ)*Real.log (d:ℝ) ≤
        (12*Real.log 2+ε)*((n:ℝ)*Real.log (n:ℝ))/Real.log (Real.log (n:ℝ)) := by
  filter_upwards [rational_abc_factorial_radical_deficit_rate hABC c hc ε hε] with n hn
  intro d h hh hd
  exact (log_power_base_le_deficit _ _ _
    (Nat.add_pos_left (Nat.factorial_pos _) _) hh hd).trans hn

/-- The logarithmic mass of valuation-one primes loses at most twice
the leading radical-deficit coefficient. -/
theorem rational_abc_factorial_once_rate (hABC : RationalAbc) (c : ℕ)
    (hc : 0<c) (ε : ℝ) (hε : 0<ε) :
    ∀ᶠ n : ℕ in atTop,
      Real.log (n.factorial+c:ℕ) -
        (24*Real.log 2+ε)*((n:ℝ)*Real.log (n:ℝ))/Real.log (Real.log (n:ℝ))
        ≤ Real.log (onceN (n.factorial+c):ℝ) := by
  filter_upwards [rational_abc_factorial_radical_deficit_rate hABC c hc
    (ε/2) (by positivity)] with n hn
  calc
    _ = Real.log (n.factorial+c:ℕ) -
        2*((12*Real.log 2+ε/2)*((n:ℝ)*Real.log (n:ℝ))/Real.log (Real.log (n:ℝ))) := by ring
    _ ≤ Real.log (n.factorial+c:ℕ) -
        2*Real.log (deficitN (n.factorial+c):ℝ) := by linarith only [hn]
    _ ≤ _ := log_once_lower _ (Nat.add_pos_left (Nat.factorial_pos _) _)

#print axioms rational_abc_factorial_all_power_divisors_rate
#print axioms rational_abc_factorial_once_rate


/-- Product of primes of odd valuation (the squarefree kernel). -/
def kernelN (m : ℕ) : ℕ := ∏ p ∈ m.primeFactors.filter (fun p => Odd (m.factorization p)), p

theorem onceN_dvd_kernelN (m : ℕ) : onceN m ∣ kernelN m := by
  classical
  unfold onceN kernelN
  apply Finset.prod_dvd_prod_of_subset _ _
  intro p hp
  rcases Finset.mem_filter.mp hp with ⟨hm,hv⟩
  exact Finset.mem_filter.mpr ⟨hm, by simp [hv]⟩

theorem onceN_dvd_self (m : ℕ) : onceN m ∣ m := by
  classical
  exact (Finset.prod_dvd_prod_of_subset _ _ (fun i ↦ i) (Finset.filter_subset _ _)).trans
    (Nat.prod_primeFactors_dvd m)

theorem kernelN_ne_zero (m : ℕ) : kernelN m ≠ 0 :=
  prod_primes_ne_zero _ (fun _ hp => Nat.prime_of_mem_primeFactors (Finset.mem_filter.mp hp).1)

/-- The squarefree kernel contains the multiplicity-one product. -/
theorem log_kernel_lower (m : ℕ) (hm : 0<m) :
    Real.log (m:ℝ)-2*Real.log (deficitN m:ℝ) ≤ Real.log (kernelN m:ℝ) := by
  have hnat := Nat.le_of_dvd (Nat.pos_of_ne_zero (kernelN_ne_zero m)) (onceN_dvd_kernelN m)
  have hreal : (onceN m:ℝ) ≤ kernelN m := by exact_mod_cast hnat
  have hO : (0:ℝ)<(onceN m:ℝ) := by exact_mod_cast Nat.pos_of_ne_zero (onceN_ne_zero m)
  exact (log_once_lower m hm).trans (Real.log_le_log hO hreal)

/-- The product of the full prime powers of multiplicity at least two
is bounded by the square of the radical deficit. -/
theorem repeated_part_le_deficit_sq (m : ℕ) (hm : 0<m) :
    m / onceN m ≤ deficitN m ^ 2 := by
  have heq : onceN m*(m/onceN m)=m := Nat.mul_div_cancel' (onceN_dvd_self m)
  apply Nat.le_of_mul_le_mul_left _ (Nat.pos_of_ne_zero (onceN_ne_zero m))
  rw [heq]
  exact self_le_once_mul_deficit_sq m hm

/-- The leading rate for the whole repeated-factor mass and the squarefree
kernel, not just individual prime powers. -/
theorem rational_abc_factorial_repeated_mass_and_kernel_rate (hABC : RationalAbc)
    (c : ℕ) (hc : 0<c) (ε : ℝ) (hε : 0<ε) :
    ∀ᶠ n : ℕ in atTop,
      Real.log ((n.factorial+c)/onceN (n.factorial+c):ℕ) ≤
        (24*Real.log 2+ε)*((n:ℝ)*Real.log (n:ℝ))/Real.log (Real.log (n:ℝ)) ∧
      Real.log (n.factorial+c:ℕ) -
        (24*Real.log 2+ε)*((n:ℝ)*Real.log (n:ℝ))/Real.log (Real.log (n:ℝ))
        ≤ Real.log (kernelN (n.factorial+c):ℝ) := by
  filter_upwards [rational_abc_factorial_radical_deficit_rate hABC c hc
    (ε/2) (by positivity)] with n hn
  let Z := n.factorial+c
  have hZ : 0<Z := Nat.add_pos_left (Nat.factorial_pos _) _
  have hR : 0<Z/onceN Z := by
    have heq : onceN Z*(Z/onceN Z)=Z := Nat.mul_div_cancel' (onceN_dvd_self Z)
    apply Nat.pos_of_ne_zero
    intro hn0
    rw [hn0,mul_zero] at heq
    exact hZ.ne' heq.symm
  have hre : (Z/onceN Z:ℕ) ≤ deficitN Z^2 := repeated_part_le_deficit_sq Z hZ
  have hreal : ((Z/onceN Z:ℕ):ℝ) ≤ (deficitN Z:ℝ)^2 := by exact_mod_cast hre
  have hR' : (0:ℝ)<(Z/onceN Z:ℕ) := by exact_mod_cast hR
  have hlog := Real.log_le_log hR' hreal
  rw [Real.log_pow] at hlog
  norm_num at hlog
  constructor
  · calc
      _ ≤ 2*Real.log (deficitN Z:ℝ) := hlog
      _ ≤ 2*((12*Real.log 2+ε/2)*((n:ℝ)*Real.log (n:ℝ))/Real.log (Real.log (n:ℝ))) :=
        mul_le_mul_of_nonneg_left hn (by norm_num)
      _ = _ := by ring
  · calc
      _ = Real.log (Z:ℝ) -
          2*((12*Real.log 2+ε/2)*((n:ℝ)*Real.log (n:ℝ))/Real.log (Real.log (n:ℝ))) := by ring
      _ ≤ Real.log (Z:ℝ)-2*Real.log (deficitN Z:ℝ) := by linarith only [hn]
      _ ≤ _ := log_kernel_lower Z hZ

#print axioms onceN_dvd_kernelN
#print axioms onceN_dvd_self
#print axioms log_kernel_lower
#print axioms repeated_part_le_deficit_sq
#print axioms rational_abc_factorial_repeated_mass_and_kernel_rate


/-- The quotient by the valuation-one prime product is exactly the
product of all prime powers of multiplicity at least two. -/
theorem repeated_part_eq_product (m : ℕ) (hm : 0<m) :
    m/onceN m = ∏ p ∈ m.primeFactors.filter (fun p => 2≤m.factorization p),
      p^(m.factorization p) := by
  classical
  have hpos : 0<onceN m := Nat.pos_of_ne_zero (onceN_ne_zero m)
  have hdiv := Nat.mul_div_cancel' (onceN_dvd_self m)
  apply Nat.eq_of_mul_eq_mul_left hpos
  rw [hdiv]
  unfold onceN
  rw [Finset.prod_filter, Finset.prod_filter, ← Finset.prod_mul_distrib]
  symm
  calc
    _ = ∏ p ∈ m.primeFactors, p^(m.factorization p) := by
      apply Finset.prod_congr rfl
      intro p hp
      have hv : m.factorization p ≠ 0 := by
        apply Finsupp.mem_support_iff.mp
        simpa only [Nat.support_factorization] using hp
      by_cases heq : m.factorization p=1
      · simp [heq]
      · have ht : 2≤m.factorization p := by omega
        simp [heq,ht]
    _ = m := by
      rw [← Nat.prod_factorization_eq_prod_primeFactors]
      exact Nat.prod_factorization_pow_eq_self hm.ne'

#print axioms repeated_part_eq_product

end FactorialRadicalDeficit
