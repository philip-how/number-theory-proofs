import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.NumberTheory.Primorial
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic

open scoped BigOperators
open Filter

namespace Erdos393

/-- The product of the distinct primes dividing a natural number. -/
def rad393 (x : ℕ) : ℕ := ∏ p ∈ x.primeFactors, p

lemma rad393_pos (x : ℕ) : 0 < rad393 x := by
  classical
  unfold rad393
  exact Finset.prod_pos fun p hp ↦ (Nat.prime_of_mem_primeFactors hp).pos

lemma rad393_dvd_self (x : ℕ) : rad393 x ∣ x := by
  exact Nat.prod_primeFactors_dvd x

lemma rad393_le_self {x : ℕ} (hx : 0 < x) : rad393 x ≤ x :=
  Nat.le_of_dvd hx (rad393_dvd_self x)

lemma rad393_mono_dvd {a b : ℕ} (hab : a ∣ b) (hb : 0 < b) : rad393 a ≤ rad393 b := by
  unfold rad393
  exact Finset.prod_le_prod_of_subset_of_one_le' (Nat.primeFactors_mono hab hb.ne')
    (fun p hp _ ↦ (Nat.prime_of_mem_primeFactors hp).one_le)

lemma rad393_mul_le (a b : ℕ) :
    rad393 (a*b) ≤ rad393 a * rad393 b := by
  have h := Nat.prod_primeFactors_gcd_mul_prod_primeFactors_mul a b id
  change rad393 (a.gcd b) * rad393 (a*b) = rad393 a * rad393 b at h
  calc
    rad393 (a*b) = 1 * rad393 (a*b) := by simp
    _ ≤ rad393 (a.gcd b) * rad393 (a*b) :=
      Nat.mul_le_mul_right _ (rad393_pos _)
    _ = _ := h

lemma rad393_factorial (n : ℕ) : rad393 n.factorial = primorial n := by
  classical
  unfold rad393 primorial
  congr 1
  ext p
  simp only [Nat.mem_primeFactors, Finset.mem_filter, Finset.mem_range]
  constructor
  · rintro ⟨hp, hdvd, _⟩
    exact ⟨Nat.lt_succ_iff.mpr (hp.dvd_factorial.mp hdvd), hp⟩
  · rintro ⟨hle, hp⟩
    exact ⟨hp, hp.dvd_factorial.mpr (Nat.lt_succ_iff.mp hle), n.factorial_ne_zero⟩

lemma gcd393_prod_dvd (a : ℕ) (s : Finset ℕ) :
    a.gcd (∏ x ∈ s, x) ∣ ∏ x ∈ s, a.gcd x := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert x s hx ih =>
    rw [Finset.prod_insert hx, Finset.prod_insert hx]
    exact (gcd_mul_dvd_mul_gcd a x (∏ y ∈ s, y)).trans
      (Nat.mul_dvd_mul (dvd_refl _) ih)

lemma pair_gcd_le_of_interval {lo hi a b : ℕ}
    (ha : lo ≤ a ∧ a ≤ hi) (hb : lo ≤ b ∧ b ≤ hi) (hne : a ≠ b) :
    a.gcd b ≤ hi-lo := by
  have H : ∀ x y : ℕ, x < y → lo ≤ x → y ≤ hi → x.gcd y ≤ hi-lo := by
    intro x y hxy hx hy
    have hdvd : x.gcd y ∣ y-x :=
      Nat.dvd_sub (Nat.gcd_dvd_right _ _) (Nat.gcd_dvd_left _ _)
    exact (Nat.le_of_dvd (Nat.sub_pos_of_lt hxy) hdvd).trans (by omega)
  rcases lt_or_gt_of_ne hne with h | h
  · exact H a b h ha.1 hb.2
  · rw [Nat.gcd_comm]
    exact H b a h hb.1 ha.2

/-- Total radical mass, charging every repeated prime occurrence to pairwise gcds. -/
lemma rad393_prod_bound (s : Finset ℕ) (lo hi D : ℕ) (hD : 1 ≤ D)
    (hspan : hi-lo ≤ D) (hpos : ∀ a ∈ s, 0 < a)
    (hin : ∀ a ∈ s, lo ≤ a ∧ a ≤ hi) :
    (∏ a ∈ s, rad393 a) ≤ rad393 (∏ a ∈ s, a) * D ^ (s.card*s.card) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [rad393]
  | @insert a s ha ih =>
    have hspos : ∀ b ∈ s, 0 < b := fun b hb ↦ hpos b (Finset.mem_insert_of_mem hb)
    have hsin : ∀ b ∈ s, lo ≤ b ∧ b ≤ hi := fun b hb ↦ hin b (Finset.mem_insert_of_mem hb)
    have hapos := hpos a (Finset.mem_insert_self a s)
    have hain := hin a (Finset.mem_insert_self a s)
    have hprodpos : 0 < (∏ b ∈ s, b) := Finset.prod_pos hspos
    have hgdpos : 0 < a.gcd (∏ b ∈ s, b) := Nat.gcd_pos_of_pos_left _ hapos
    have hgd : rad393 (a.gcd (∏ b ∈ s, b)) ≤ D ^ s.card := by
      calc
        _ ≤ a.gcd (∏ b ∈ s, b) := rad393_le_self hgdpos
        _ ≤ (∏ b ∈ s, a.gcd b) :=
          Nat.le_of_dvd (Finset.prod_pos fun b hb ↦ Nat.gcd_pos_of_pos_left _ hapos)
            (gcd393_prod_dvd a s)
        _ ≤ ∏ _b ∈ s, D := by
          exact Finset.prod_le_prod (fun _ _ ↦ Nat.zero_le _) fun b hb ↦
            (pair_gcd_le_of_interval hain (hsin b hb) fun hab ↦ ha (hab ▸ hb)).trans hspan
        _ = _ := by simp
    rw [Finset.prod_insert ha, Finset.prod_insert ha, Finset.card_insert_of_notMem ha]
    calc
      rad393 a * (∏ b ∈ s, rad393 b)
        ≤ rad393 a * (rad393 (∏ b ∈ s, b) * D ^ (s.card*s.card)) :=
          Nat.mul_le_mul_left _ (ih hspos hsin)
      _ = rad393 (a * (∏ b ∈ s, b)) *
          (rad393 (a.gcd (∏ b ∈ s, b)) * D ^ (s.card*s.card)) := by
          have h := Nat.prod_primeFactors_gcd_mul_prod_primeFactors_mul a (∏ b ∈ s, b) id
          change rad393 (a.gcd (∏ b ∈ s, b)) * rad393 (a * (∏ b ∈ s, b)) =
            rad393 a * rad393 (∏ b ∈ s, b) at h
          rw [← mul_assoc, ← h, mul_comm (rad393 (a.gcd (∏ b ∈ s, b))), mul_assoc]
      _ ≤ rad393 (a * (∏ b ∈ s, b)) * (D ^ s.card * D ^ (s.card*s.card)) :=
          Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hgd)
      _ ≤ _ := by
        rw [← pow_add]
        apply Nat.mul_le_mul_left
        apply Nat.pow_le_pow_right (by omega)
        simp [Nat.add_mul, Nat.mul_add]
        omega

/-- Classical ABC stated using positive naturals, with the radical of abc. -/
def ClassicalABC393 : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ K : ℝ, 0 < K ∧
    ∀ a b c : ℕ, 0 < a → 0 < b → a + b = c → a.Coprime b →
      (c : ℝ) ≤ K * (rad393 (a*b*c) : ℝ) ^ (1+ε)

/-- Only the fixed exponent two is needed in the factorial argument. -/
def ABCAtTwo393 : Prop :=
  ∃ K : ℕ, 1 ≤ K ∧ ∀ a b c : ℕ, 0 < a → 0 < b → a + b = c → a.Coprime b →
    c ≤ K * rad393 (a*b*c)^2

lemma ClassicalABC393.atTwo (h : ClassicalABC393) : ABCAtTwo393 := by
  obtain ⟨K, hK, h⟩ := h 1 zero_lt_one
  refine ⟨⌈K⌉₊ + 1, by omega, ?_⟩
  intro a b c ha hb hab hc
  have h' := h a b c ha hb hab hc
  rw [show (1+1 : ℝ) = 2 by norm_num, Real.rpow_two] at h'
  have hK' : K ≤ ((⌈K⌉₊ + 1 : ℕ) : ℝ) := by
    push_cast
    linarith [Nat.le_ceil K]
  exact_mod_cast h'.trans (mul_le_mul_of_nonneg_right hK' (sq_nonneg (_ : ℝ)))

lemma abc393_pair {K a b D : ℕ}
    (hc : ∀ x y z : ℕ, 0 < x → 0 < y → x + y = z → x.Coprime y →
      z ≤ K * rad393 (x*y*z)^2)
    (ha : 0 < a) (hab : a < b) (hdlim : b-a ≤ D) :
    b ≤ (K*D^3) * (rad393 a * rad393 b)^2 := by
  let d := b-a
  let g := a.gcd d
  have hd : 0 < d := Nat.sub_pos_of_lt hab
  have hg : 0 < g := Nat.gcd_pos_of_pos_left _ ha
  have hgda : g ∣ a := Nat.gcd_dvd_left _ _
  have hgdd : g ∣ d := Nat.gcd_dvd_right _ _
  have hsum : a+d=b := by omega
  have hgdb : g ∣ b := hsum ▸ (dvd_add hgda hgdd)
  let u := a/g
  let v := d/g
  let w := b/g
  have hu_eq : g*u=a := Nat.mul_div_cancel' hgda
  have hv_eq : g*v=d := Nat.mul_div_cancel' hgdd
  have hw_eq : g*w=b := Nat.mul_div_cancel' hgdb
  have hu : 0 < u := Nat.div_pos (Nat.le_of_dvd ha hgda) hg
  have hv : 0 < v := Nat.div_pos (Nat.le_of_dvd hd hgdd) hg
  have hw : 0 < w := Nat.div_pos (Nat.le_of_dvd (by omega) hgdb) hg
  have huv : u+v=w := by
    change a/g+d/g=b/g
    rw [← Nat.add_div_of_dvd_right hgda, hsum]
  have hcop : u.Coprime v := Nat.coprime_div_gcd_div_gcd hg
  have hradu : rad393 u ≤ rad393 a := by
    apply rad393_mono_dvd _ ha
    exact ⟨g, by rw [mul_comm, hu_eq]⟩
  have hradv : rad393 v ≤ D := (rad393_le_self hv).trans
    ((Nat.div_le_self _ _).trans hdlim)
  have hradw : rad393 w ≤ rad393 b := by
    apply rad393_mono_dvd _ (by omega)
    exact ⟨g, by rw [mul_comm, hw_eq]⟩
  have hrad : rad393 (u*v*w) ≤ rad393 a * D * rad393 b := by
    calc
      _ ≤ rad393 (u*v) * rad393 w := rad393_mul_le _ _
      _ ≤ (rad393 u * rad393 v) * rad393 w :=
        Nat.mul_le_mul_right _ (rad393_mul_le _ _)
      _ ≤ _ := Nat.mul_le_mul (Nat.mul_le_mul hradu hradv) hradw
  have hgw : g ≤ D := (Nat.le_of_dvd hd hgdd).trans hdlim
  calc
    b = g*w := hw_eq.symm
    _ ≤ D * (K * rad393 (u*v*w)^2) := Nat.mul_le_mul hgw (hc u v w hu hv huv hcop)
    _ ≤ D * (K * (rad393 a * D * rad393 b)^2) := by gcongr
    _ = _ := by ring


/-- The algebraic compression behind the small-factor-count branch. -/
theorem factorial_upper_small_card
    (K : ℕ) (hK : 1 ≤ K)
    (hABC : ∀ a b c : ℕ, 0 < a → 0 < b → a + b = c → a.Coprime b →
      c ≤ K * rad393 (a*b*c)^2) (n : ℕ) (hn : 0 < n)
    (s : Finset ℕ) (lo hi : ℕ) (hcard : 2 ≤ s.card)
    (hpos : ∀ a ∈ s, 0 < a)
    (hin : ∀ a ∈ s, lo ≤ a ∧ a ≤ hi)
    (hprod : (∏ a ∈ s, a) = n.factorial)
    (hspan : hi-lo ≤ n) :
    n.factorial ≤ ((K+1)*n^3)^(2*s.card) * (4^n * n^(s.card*s.card))^8 := by
  classical
  have hs : s.Nonempty := Finset.card_pos.mp (by omega)
  have hb : 0 < hi := by
    obtain ⟨x,hx⟩ := hs
    exact (hpos x hx).trans_le (hin x hx).2
  let T := s.image rad393
  have hT : T.Nonempty := hs.image _
  obtain ⟨a, ha, hamin⟩ := Finset.mem_image.mp (Finset.min'_mem T hT)
  have hm (x : ℕ) (hx : x ∈ s) : rad393 a ≤ rad393 x := by
    rw [hamin]
    exact Finset.min'_le _ _ (Finset.mem_image_of_mem _ hx)
  let K' := (K+1)*n^3
  have hK' : 0 < K' := by dsimp [K']; positivity
  let R := ∏ x ∈ s, rad393 x
  have hsbound : R ≤ 4^n * n^(s.card*s.card) := by
    calc
      _ ≤ rad393 (∏ a ∈ s, a) * n^(s.card*s.card) :=
        rad393_prod_bound s lo hi n (by omega) hspan hpos hin
      _ = primorial n * n^(s.card*s.card) := by rw [hprod, rad393_factorial]
      _ ≤ _ := Nat.mul_le_mul_right _ (primorial_le_four_pow n)
  have hpair (x : ℕ) (hx : x ∈ s.erase a) : hi ≤ K' * (rad393 x)^4 := by
    have hxa := (Finset.mem_erase.mp hx).1
    have hxs := (Finset.mem_erase.mp hx).2
    have hlo_a := (hin a ha).1
    have hhi_a := (hin a ha).2
    have hlo_x := (hin x hxs).1
    have hhi_x := (hin x hxs).2
    have hmax : max a x ≤ (K*n^3) * (rad393 a * rad393 x)^2 := by
      rcases lt_or_gt_of_ne hxa with h | h
      · rw [max_eq_left h.le, mul_comm (rad393 a)]
        exact abc393_pair hABC (hpos x hxs) h (by omega)
      · rw [max_eq_right h.le]
        exact abc393_pair hABC (hpos a ha) h (by omega)
    have hxrad : 1 ≤ rad393 x := rad393_pos x
    have hn3 : n ≤ n^3 := by
      simpa using Nat.pow_le_pow_right hn (show 1 ≤ 3 by decide)
    have hmax' : max a x ≤ (K*n^3) * (rad393 x)^4 := by
      apply hmax.trans
      calc
        _ ≤ (K*n^3) * (rad393 x * rad393 x)^2 := by gcongr; exact hm x hxs
        _ = _ := by ring
    have hnd : n ≤ n^3 * (rad393 x)^4 := by
      have hone : 1 ≤ (rad393 x)^4 := Nat.pow_pos (rad393_pos x)
      exact hn3.trans (by simpa using Nat.mul_le_mul_left (n^3) hone)
    calc
      hi ≤ max a x + n := by have := le_max_left a x; omega
      _ ≤ (K*n^3) * (rad393 x)^4 + n^3 * (rad393 x)^4 := Nat.add_le_add hmax' hnd
      _ = _ := by dsimp [K']; ring
  let q := (s.erase a).card
  have hq : q = s.card-1 := Finset.card_erase_of_mem ha
  have hqle : q ≤ s.card := by omega
  have hqge : s.card ≤ 2*q := by omega
  let R' := ∏ x ∈ s.erase a, rad393 x
  have hR' : R' ≤ R := by
    have hr : rad393 a * R' = R := by
      exact Finset.mul_prod_erase _ _ ha
    rw [← hr]
    simpa using Nat.mul_le_mul_right R' (rad393_pos a)
  have hpart : hi^q ≤ K'^q * R^4 := by
    calc
      _ = (∏ _x ∈ s.erase a, hi) := by simp [q]
      _ ≤ ∏ x ∈ s.erase a, K' * (rad393 x)^4 :=
        Finset.prod_le_prod (fun _ _ ↦ Nat.zero_le _) hpair
      _ = K'^q * R'^4 := by
        rw [Finset.prod_mul_distrib, Finset.prod_const, ← Finset.prod_pow]
      _ ≤ _ := by gcongr
  calc
    n.factorial = ∏ a ∈ s, a := hprod.symm
    _ ≤ ∏ _a ∈ s, hi :=
      Finset.prod_le_prod (fun _ _ ↦ Nat.zero_le _) fun a ha ↦ (hin a ha).2
    _ = hi^s.card := by simp
    _ ≤ hi^(2*q) := Nat.pow_le_pow_right hb hqge
    _ = (hi^q)^2 := by rw [← pow_mul, Nat.mul_comm 2]
    _ ≤ (K'^q * R^4)^2 := by gcongr
    _ = K'^(2*q) * R^8 := by rw [mul_pow, ← pow_mul, ← pow_mul, Nat.mul_comm q]
    _ ≤ _ := Nat.mul_le_mul (Nat.pow_le_pow_right hK' (by omega)) (by gcongr)


lemma factorial_log_lower (n : ℕ) (hn : 9 ≤ n) :
    (n : ℝ)/4 * Real.log (n:ℝ) ≤ Real.log (n.factorial:ℝ) := by
  let t := n/2
  have ht_le : t ≤ n := Nat.div_le_self _ _
  have htp : 0 < t := by dsimp [t]; omega
  have htn : n ≤ t*t := by
    have h₁ : n ≤ 2*t+1 := by dsimp [t]; omega
    have h₂ : 4 ≤ t := by dsimp [t]; omega
    nlinarith
  have hdiff : (n:ℝ)/2 ≤ ((n-t : ℕ):ℝ) := by
    have ht₂ : 2*t ≤ n := by dsimp [t]; omega
    rw [Nat.cast_sub ht_le]
    exact (by exact_mod_cast ht₂ : (2:ℝ)*t ≤ n) |> fun hx ↦ by linarith
  have hlogt : Real.log (n:ℝ)/2 ≤ Real.log (t:ℝ) := by
    have htn' : (n:ℝ) ≤ (t:ℝ)^2 := by exact_mod_cast (show n≤t^2 by simpa [pow_two] using htn)
    have hl := Real.log_le_log (show 0 < (n:ℝ) by positivity) htn'
    rw [Real.log_pow] at hl
    norm_num at hl
    linarith
  have hp : t^(n-t) ≤ n.factorial := by
    have hstart : t^(n-t) ≤ t.factorial * t^(n-t) := by
      simpa using Nat.mul_le_mul_right (t^(n-t)) (Nat.factorial_pos t)
    exact hstart.trans (Nat.factorial_mul_pow_sub_le_factorial ht_le)
  have hj := Real.log_le_log (show 0 < (t:ℝ)^(n-t) by positivity)
    (show (t:ℝ)^(n-t) ≤ (n.factorial:ℝ) by exact_mod_cast hp)
  rw [Real.log_pow] at hj
  calc
    _ = ((n:ℝ)/2) * (Real.log (n:ℝ)/2) := by ring
    _ ≤ ((n-t : ℕ):ℝ) * Real.log (t:ℝ) :=
      mul_le_mul hdiff hlogt (by positivity) (by positivity)
    _ ≤ _ := hj

lemma log_cube_le_later : ∀ᶠ n : ℕ in atTop, (Real.log (n:ℝ))^3 ≤ (n:ℝ) := by
  have hx := (isLittleO_log_rpow_rpow_atTop (s := 1) 3 (by norm_num)).bound
    (c := 1) zero_lt_one
  have hR : ∀ᶠ x : ℝ in atTop, (Real.log x)^3 ≤ x := by
    filter_upwards [hx, eventually_ge_atTop (1:ℝ)] with x H hx1
    have hl : 0 ≤ Real.log x := Real.log_nonneg hx1
    change ‖Real.log x ^ (3:ℝ)‖ ≤ (1:ℝ) * ‖x ^ (1:ℝ)‖ at H
    have he : (Real.log x)^ (3:ℝ) = (Real.log x)^ (3:ℕ) := by
      exact (Real.rpow_natCast (Real.log x) 3)
    rw [he, Real.rpow_one, Real.norm_of_nonneg (pow_nonneg hl _),
      Real.norm_of_nonneg (by linarith : 0 ≤ x), one_mul] at H
    exact H
  exact (tendsto_natCast_atTop_atTop (R := ℝ)).eventually hR

lemma log_nat_tendsto : Tendsto (fun n : ℕ ↦ Real.log (n:ℝ)) atTop atTop :=
  Real.tendsto_log_atTop.comp (tendsto_natCast_atTop_atTop (R := ℝ))

lemma factorial_log_upper (K n r : ℕ) (hn : 0 < n)
    (h : n.factorial ≤ ((K+1)*n^3)^(2*r) * (4^n * n^(r*r))^8) :
    Real.log (n.factorial:ℝ) ≤
      (2*(r:ℝ))*(Real.log ((K:ℝ)+1) + 3*Real.log (n:ℝ)) +
        8*((n:ℝ)*Real.log 4 + (r:ℝ)^2 * Real.log (n:ℝ)) := by
  have h' : (n.factorial:ℝ) ≤ (((K:ℝ)+1)*(n:ℝ)^3)^(2*r) *
      ((4:ℝ)^n * (n:ℝ)^(r*r))^8 := by exact_mod_cast h
  have hh := Real.log_le_log (by positivity : 0 < (n.factorial:ℝ)) h'
  rw [Real.log_mul (by positivity) (by positivity)] at hh
  rw [Real.log_pow, Real.log_pow] at hh
  rw [Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity)] at hh
  simp only [Real.log_pow, Nat.cast_mul, Nat.cast_ofNat] at hh
  simpa [pow_two] using hh

/-- Under ABC, a factorization contained in an interval of span at most n has,
eventually, more than four binary logarithms' worth of factors. -/
theorem small_arity_excluded (hABC : ABCAtTwo393) :
    ∀ᶠ n : ℕ in atTop, ∀ (s : Finset ℕ) (lo hi : ℕ), 2 ≤ s.card →
      (∀ a ∈ s, 0 < a) → (∀ a ∈ s, lo ≤ a ∧ a ≤ hi) →
      (∏ a ∈ s, a) = n.factorial → hi-lo ≤ n →
      4 * (Real.log (n:ℝ) / Real.log 2) < (s.card : ℝ) := by
  obtain ⟨K, hK, hABC⟩ := hABC
  let κ : ℝ := 4 / Real.log 2
  have hκ : 0 < κ := div_pos (by norm_num) (Real.log_pos (by norm_num))
  let Lk := Real.log ((K:ℝ)+1)
  have hLk : 0 ≤ Lk := Real.log_nonneg (by linarith [Nat.cast_nonneg (α := ℝ) K])
  let C := 2*κ*(Lk+3)+8*κ^2+8*Real.log 4
  filter_upwards [eventually_ge_atTop (9:ℕ), log_cube_le_later,
    log_nat_tendsto.eventually (eventually_ge_atTop (1:ℝ)),
    log_nat_tendsto.eventually (eventually_gt_atTop (4*C))] with n hn hcube hL hlarge
  intro s lo hi hs hpos hin hprod hspan
  by_contra! hr
  let L := Real.log (n:ℝ)
  have hr' : (s.card:ℝ) ≤ κ*L := by
    calc
      _ ≤ 4*(L/Real.log 2) := hr
      _ = _ := by dsimp [κ]; ring
  have hupper := factorial_log_upper K n s.card (by omega)
    (factorial_upper_small_card K hK hABC n (by omega) s lo hi hs hpos hin hprod hspan)
  have hterm₁ : (2*(s.card:ℝ))*(Lk+3*L) ≤ (2*κ*(Lk+3))*L^3 := by
    have hb : Lk+3*L ≤ (Lk+3)*L := by nlinarith
    have hl2 : L^2 ≤ L^3 := by
      calc
        _ = L^2*1 := by ring
        _ ≤ L^2*L := mul_le_mul_of_nonneg_left hL (sq_nonneg _)
        _ = _ := by ring
    calc
      _ ≤ (2*(κ*L))*((Lk+3)*L) :=
        mul_le_mul (by linarith [hr']) hb (by positivity) (by positivity)
      _ = (2*κ*(Lk+3))*L^2 := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hl2 (by positivity)
  have hterm₂ : (s.card:ℝ)^2 * L ≤ κ^2 * L^3 := by
    calc
      _ ≤ (κ*L)^2*L := mul_le_mul_of_nonneg_right (by gcongr) (by positivity)
      _ = _ := by ring
  have hCn : Real.log (n.factorial:ℝ) ≤ C*n := by
    calc
      _ ≤ (2*κ*(Lk+3)+8*κ^2)*L^3+8*(n:ℝ)*Real.log 4 := by
        dsimp [L, Lk] at hterm₁ hterm₂ ⊢
        linarith
      _ ≤ (2*κ*(Lk+3)+8*κ^2)*n+8*(n:ℝ)*Real.log 4 :=
        add_le_add (mul_le_mul_of_nonneg_left (show L^3 ≤ (n:ℝ) from hcube)
          (show 0 ≤ 2*κ*(Lk+3)+8*κ^2 by positivity)) le_rfl
      _ = _ := by dsimp [C]; ring
  have hlo := factorial_log_lower n hn
  have hnreal : 0 < (n:ℝ) := by positivity
  have hstrict : C*n < (n:ℝ)/4 * L := by
    nlinarith [mul_pos hnreal (sub_pos.mpr hlarge)]
  exact (not_lt_of_ge (hlo.trans hCn)) hstrict

end Erdos393
