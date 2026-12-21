import Mathlib.Data.Nat.Choose.Factorization
import Mathlib.NumberTheory.PrimeCounting
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Int.ModEq
import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.Algebra.Order.BigOperators.Group.Finset

open scoped BigOperators
namespace FactorialCapacity

/-- The prime-power factor of a binomial coefficient is at most its upper index. -/
theorem binomial_prime_power_le (N h q : ℕ) (hN : 0 < N) :
    q ^ (N.choose h).factorization q ≤ N :=
  Nat.pow_factorization_choose_le hN

/-- If a binomial coefficient exceeds the maximum possible product from all
primes at most B, at least one prime factor exceeds B. -/
theorem exists_prime_gt_of_choose (N h B : ℕ) (hN : 0 < N) (hh : h ≤ N)
    (hbig : N ^ B.primeCounting < N.choose h) :
    ∃ q : ℕ, q.Prime ∧ B < q ∧ q ∣ N.choose h := by
  classical
  by_contra hn
  have hc : N.choose h ≠ 0 := (Nat.choose_pos hh).ne'
  have hs : (N.choose h).primeFactors ⊆ (B+1).primesBelow := by
    intro q hq
    have hp := Nat.prime_of_mem_primeFactors hq
    have hqle : q ≤ B := by
      by_contra hbad
      exact hn ⟨q,hp,by omega,Nat.dvd_of_mem_primeFactors hq⟩
    exact Nat.mem_primesBelow.mpr ⟨by omega,hp⟩
  have hb : N.choose h ≤ N ^ B.primeCounting := calc
    _ = ∏ q ∈ (N.choose h).primeFactors, q ^ (N.choose h).factorization q := by
        rw [← Nat.prod_factorization_eq_prod_primeFactors,
            Nat.prod_factorization_pow_eq_self hc]
    _ ≤ ∏ _q ∈ (N.choose h).primeFactors, N := by
      apply Finset.prod_le_prod'
      intro q hq
      exact Nat.pow_factorization_choose_le hN
    _ = N ^ (N.choose h).primeFactors.card := by simp
    _ ≤ N ^ B.primeCounting := by
      apply Nat.pow_le_pow_right hN
      rw [Nat.primeCounting, ← Nat.primesBelow_card_eq_primeCounting']
      exact Finset.card_le_card hs
  exact (not_lt_of_ge hb) hbig

/-- An integer-only growth test sufficient for a large binomial coefficient. -/
theorem pow_lt_choose_of_growth (n h B m : ℕ)
    (hg : h.factorial * B^m < (n+1)^h) : B^m < (n+h).choose h := by
  have hlo : (n+1)^h ≤ h.factorial*(n+h).choose h := by
    simpa only [Nat.ascFactorial_eq_factorial_mul_choose] using
      Nat.pow_succ_le_ascFactorial (n+1) h
  by_contra! hbad
  exact (not_lt_of_ge (hlo.trans (Nat.mul_le_mul_left _ hbad))) hg

theorem pow_lt_choose_of_simple_growth (n h B m : ℕ)
    (hg : h^h * B^m < (n+1)^h) : B^m < (n+h).choose h := by
  apply pow_lt_choose_of_growth
  exact lt_of_le_of_lt (Nat.mul_le_mul_right _ (Nat.factorial_le_pow h)) hg

theorem pow_lt_choose_of_ratio (n h B m C : ℕ) (hh : 0 < h)
    (hC : h*C ≤ n+1) (hg : B^m < C^h) : B^m < (n+h).choose h := by
  apply pow_lt_choose_of_simple_growth
  calc
    h^h * B^m < h^h * C^h := Nat.mul_lt_mul_of_pos_left hg (Nat.pow_pos hh)
    _ = (h*C)^h := by rw [mul_pow]
    _ ≤ (n+1)^h := Nat.pow_le_pow_left hC h

/-- Quantitative integer form of the private-prime existence criterion. -/
theorem private_prime_asc_of_growth (n h B : ℕ) (hN : 0 < n+h)
    (hg : h^h*(n+h)^B.primeCounting < (n+1)^h) :
    ∃ q : ℕ, q.Prime ∧ B < q ∧ q ∣ (n+1).ascFactorial h := by
  obtain ⟨q,hq,hqB,hqd⟩ := exists_prime_gt_of_choose (n+h) h B hN (by omega)
       (pow_lt_choose_of_simple_growth n h (n+h) B.primeCounting hg)
  refine ⟨q,hq,hqB,?_⟩
  rw [Nat.ascFactorial_eq_factorial_mul_choose]
  exact dvd_mul_of_dvd_right hqd _

theorem prime_dvd_asc_has_label {q n h : ℕ} (hq : q.Prime)
    (hd : q ∣ n.ascFactorial h) : ∃ i < h, q ∣ n+i := by
  induction h with
  | zero =>
    simp only [Nat.ascFactorial_zero] at hd
    have hp := hq.two_le
    have hle : q ≤ 1 := Nat.le_of_dvd (by decide) hd
    omega
  | succ h ih =>
    rw [Nat.ascFactorial_succ, hq.dvd_mul] at hd
    rcases hd with hf | ht
    · exact ⟨h,by omega,hf⟩
    · obtain ⟨i,hi,hd'⟩ := ih ht
      exact ⟨i,by omega,hd'⟩

theorem reduced_eq {M d a b : ℕ}
    (ha : d * a ≡ 1 [MOD M]) (hb : d * b ≡ 1 [MOD M])
    (hla : a < M) (hlb : b < M) : a = b := by
  have hc : d.Coprime M := Nat.coprime_of_mul_modEq_one a ha
  have hcop : Nat.gcd M d = 1 := Nat.coprime_iff_gcd_eq_one.mp hc.symm
  exact (Nat.ModEq.cancel_left_of_coprime hcop (ha.trans hb.symm)).eq_of_lt_of_lt hla hlb

theorem reduced_eq_of_dvd {M d A B : ℕ}
    (hdA : d ∣ A) (hdB : d ∣ B)
    (ha : A ≡ 1 [MOD M]) (hb : B ≡ 1 [MOD M])
    (hla : A / d < M) (hlb : B / d < M) : A = B := by
  have ea : d * (A / d) = A := by simpa [Nat.mul_comm] using Nat.div_mul_cancel hdA
  have eb : d * (B / d) = B := by simpa [Nat.mul_comm] using Nat.div_mul_cancel hdB
  have ha' : d * (A / d) ≡ 1 [MOD M] := by simpa only [ea] using ha
  have hb' : d * (B / d) ≡ 1 [MOD M] := by simpa only [eb] using hb
  calc
    A = d * (A / d) := ea.symm
    _ = d * (B / d) := congrArg (fun x => d*x) (reduced_eq ha' hb' hla hlb)
    _ = B := eb

/-- Disjoint short intervals cannot share a prime greater than the diameter. -/
theorem private_interval_prime {q n m h k T H : ℕ}
    (hq : q.Prime) (hDisj : n + h ≤ m) (hStart : m ≤ n + T)
    (hk : k ≤ H) (hbig : T + H < q)
    (hqa : q ∣ (n+1).ascFactorial h) : ¬q ∣ (m+1).ascFactorial k := by
  rcases prime_dvd_asc_has_label hq hqa with ⟨i, hi, hdi⟩
  intro hqb
  rcases prime_dvd_asc_has_label hq hqb with ⟨j, hj, hdj⟩
  have hp : 0 < (m+1+j) - (n+1+i) := by omega
  have hl : (m+1+j) - (n+1+i) < q := by omega
  exact (not_lt_of_ge (Nat.le_of_dvd hp (Nat.dvd_sub hdj hdi))) hl

/-- Two separated factorial intervals whose reduced products are smaller than
the modulus cannot both represent one if a prime distinguishes them. -/
theorem bucket_impossible {M q n m h k T H a : ℕ}
    (hq : q.Prime) (hDisj : n+h ≤ m) (hStart : m ≤ n+T)
    (hk : k ≤ H) (hbig : T+H < q)
    (hah : a ≤ h) (hak : a ≤ k)
    (hqa : q ∣ (n+1).ascFactorial h)
    (hmod1 : (n+1).ascFactorial h ≡ 1 [MOD M])
    (hmod2 : (m+1).ascFactorial k ≡ 1 [MOD M])
    (hsmall1 : (n+1).ascFactorial h / a.factorial < M)
    (hsmall2 : (m+1).ascFactorial k / a.factorial < M) : False := by
  have hd1 : a.factorial ∣ (n+1).ascFactorial h :=
    dvd_trans (Nat.factorial_dvd_factorial hah) (Nat.factorial_dvd_ascFactorial (n+1) h)
  have hd2 : a.factorial ∣ (m+1).ascFactorial k :=
    dvd_trans (Nat.factorial_dvd_factorial hak) (Nat.factorial_dvd_ascFactorial (m+1) k)
  have heq := reduced_eq_of_dvd hd1 hd2 hmod1 hmod2 hsmall1 hsmall2
  exact private_interval_prime hq hDisj hStart hk hbig hqa (heq ▸ hqa)

/-- A same-shift pair of actual factorial hits below a unit modulus transfers
to the congruence for the intervening product, not to a surrogate sequence. -/
theorem factorial_hits_transfer {M c n h : ℕ}
    (hco : M.Coprime n.factorial)
    (ha : M ∣ n.factorial + c)
    (hb : M ∣ (n+h).factorial + c) : (n+1).ascFactorial h ≡ 1 [MOD M] := by
  have ha' : n.factorial + c ≡ 0 [MOD M] := Nat.modEq_zero_iff_dvd.mpr ha
  have hb' : (n+h).factorial + c ≡ 0 [MOD M] := Nat.modEq_zero_iff_dvd.mpr hb
  have ht : (n+h).factorial ≡ n.factorial [MOD M] :=
    Nat.ModEq.add_right_cancel' c (hb'.trans ha'.symm)
  have hm : n.factorial * (n+1).ascFactorial h ≡ n.factorial * 1 [MOD M] := by
    simpa only [Nat.factorial_mul_ascFactorial, Nat.mul_one] using ht
  exact Nat.ModEq.cancel_left_of_coprime (Nat.coprime_iff_gcd_eq_one.mp hco) hm

theorem prime_power_hits_transfer {p e c n h : ℕ}
    (hp : p.Prime) (he : 0 < e) (hn : n < p)
    (ha : p^e ∣ n.factorial + c)
    (hb : p^e ∣ (n+h).factorial + c) :
    (n+1).ascFactorial h ≡ 1 [MOD p^e] :=
  factorial_hits_transfer ((Nat.coprime_pow_left_iff he p n.factorial).mpr
    (hp.coprime_factorial_of_lt hn)) ha hb

/-- Fully combined finite obstruction for four actual shifted factorial hits,
given the proved integer growth condition and reduced product bounds. -/
theorem four_factorial_hits_impossible {p e c n m h k T H a : ℕ}
    (hp : p.Prime) (he : 0 < e) (hn : n < p) (hm : m < p)
    (hDisj : n+h ≤ m) (hStart : m ≤ n+T) (hk : k ≤ H)
    (hah : a ≤ h) (hak : a ≤ k) (hN : 0 < n+h)
    (hgrowth : h^h*(n+h)^(T+H).primeCounting < (n+1)^h)
    (h1 : p^e ∣ n.factorial + c) (h2 : p^e ∣ (n+h).factorial + c)
    (h3 : p^e ∣ m.factorial + c) (h4 : p^e ∣ (m+k).factorial + c)
    (hsmall1 : (n+1).ascFactorial h / a.factorial < p^e)
    (hsmall2 : (m+1).ascFactorial k / a.factorial < p^e) : False := by
  obtain ⟨q,hq,hqB,hqa⟩ := private_prime_asc_of_growth n h (T+H) hN hgrowth
  exact bucket_impossible hq hDisj hStart hk hqB hah hak hqa
    (prime_power_hits_transfer hp he hn h1 h2)
    (prime_power_hits_transfer hp he hm h3 h4) hsmall1 hsmall2


/-- Actual hits at possibly different shifts imply the mixed transfer
congruence, with no sign convention ambiguity for natural shifts. -/
theorem mixed_factorial_hits_transfer {M c d n h : ℕ}
    (ha : M ∣ n.factorial + c)
    (hb : M ∣ (n+h).factorial + d) :
    c * (n+1).ascFactorial h ≡ d [MOD M] := by
  have ha' : n.factorial + c ≡ 0 [MOD M] := Nat.modEq_zero_iff_dvd.mpr ha
  have hb' : (n+h).factorial + d ≡ 0 [MOD M] := Nat.modEq_zero_iff_dvd.mpr hb
  have ht : (n+h).factorial + c * (n+1).ascFactorial h ≡ 0 [MOD M] := by
    simpa only [Nat.add_mul, Nat.factorial_mul_ascFactorial, Nat.zero_mul] using
      ha'.mul_right ((n+1).ascFactorial h)
  exact Nat.ModEq.add_left_cancel' (n+h).factorial (ht.trans hb'.symm)

/-- The analogous finite reduced-product rigidity at a nonunit target,
assuming only the necessary coprimality of the cancelled coefficient. -/
theorem mixed_reduced_eq_of_dvd {M c d a A B : ℕ}
    (hco : M.Coprime (c*a)) (hdA : a ∣ A) (hdB : a ∣ B)
    (ha : c*A ≡ d [MOD M]) (hb : c*B ≡ d [MOD M])
    (hla : A/a < M) (hlb : B/a < M) : A = B := by
  have ea : a * (A/a) = A := by simpa [Nat.mul_comm] using Nat.div_mul_cancel hdA
  have eb : a * (B/a) = B := by simpa [Nat.mul_comm] using Nat.div_mul_cancel hdB
  have hab : (c*a) * (A/a) ≡ (c*a) * (B/a) [MOD M] := by
    simpa only [Nat.mul_assoc, ea, eb] using ha.trans hb.symm
  have hq := Nat.ModEq.cancel_left_of_coprime (Nat.coprime_iff_gcd_eq_one.mp hco) hab
  have heq := hq.eq_of_lt_of_lt hla hlb
  calc
    A = a*(A/a) := ea.symm
    _ = a*(B/a) := congrArg (fun x => a*x) heq
    _ = B := eb

theorem mixed_bucket_impossible {M q c d n m h k T H a : ℕ}
    (hq : q.Prime) (hDisj : n+h ≤ m) (hStart : m ≤ n+T)
    (hk : k ≤ H) (hbig : T+H < q)
    (hah : a ≤ h) (hak : a ≤ k)
    (hco : M.Coprime (c * a.factorial))
    (hqa : q ∣ (n+1).ascFactorial h)
    (hmod1 : c * (n+1).ascFactorial h ≡ d [MOD M])
    (hmod2 : c * (m+1).ascFactorial k ≡ d [MOD M])
    (hsmall1 : (n+1).ascFactorial h / a.factorial < M)
    (hsmall2 : (m+1).ascFactorial k / a.factorial < M) : False := by
  have hd1 : a.factorial ∣ (n+1).ascFactorial h :=
    dvd_trans (Nat.factorial_dvd_factorial hah) (Nat.factorial_dvd_ascFactorial (n+1) h)
  have hd2 : a.factorial ∣ (m+1).ascFactorial k :=
    dvd_trans (Nat.factorial_dvd_factorial hak) (Nat.factorial_dvd_ascFactorial (m+1) k)
  have heq := mixed_reduced_eq_of_dvd hco hd1 hd2 hmod1 hmod2 hsmall1 hsmall2
  exact private_interval_prime hq hDisj hStart hk hbig hqa (heq ▸ hqa)

/-- Finite injection into a length-bucket set. Each pair is a start and
length; the hypotheses explicitly encode disjoint actual-hit intervals,
shortness, and the integer growth and quotient bounds. -/
theorem short_bucket_card_le {ι : Type*} [Fintype ι] [DecidableEq ι]
    (s : Finset (ℕ × ℕ)) (bucket : ℕ × ℕ → ι) (a : ι → ℕ)
    {p e c B T H : ℕ} (hp : p.Prime) (he : 0 < e)
    (hstart : ∀ g ∈ s, B ≤ g.1 ∧ g.1 ≤ B+T)
    (hstartsDistinct : ∀ x ∈ s, ∀ y ∈ s, x.1 = y.1 → x = y)
    (hdisj : ∀ x ∈ s, ∀ y ∈ s, x.1 < y.1 → x.1+x.2 ≤ y.1)
    (hlen : ∀ g ∈ s, 0 < g.2 ∧ g.2 ≤ H ∧ a (bucket g) ≤ g.2)
    (hbefore : ∀ g ∈ s, g.1 < p)
    (hgrowth : ∀ g ∈ s, g.2^g.2*(g.1+g.2)^(T+H).primeCounting < (g.1+1)^g.2)
    (hleft : ∀ g ∈ s, p^e ∣ g.1.factorial + c)
    (hright : ∀ g ∈ s, p^e ∣ (g.1+g.2).factorial + c)
    (hsmall : ∀ g ∈ s, (g.1+1).ascFactorial g.2 / (a (bucket g)).factorial < p^e) :
    s.card ≤ Fintype.card ι := by
  classical
  have hordered : ∀ x ∈ s, ∀ y ∈ s, x.1 < y.1 → bucket x = bucket y → False := by
    intro x hx y hy hxy heq
    have hxstart := hstart x hx
    have hystart := hstart y hy
    have hxlen := hlen x hx
    have hylen := hlen y hy
    have hYa : a (bucket x) ≤ y.2 := by rw [heq]; exact hylen.2.2
    have hYs : (y.1+1).ascFactorial y.2 / (a (bucket x)).factorial < p^e := by
      rw [heq]; exact hsmall y hy
    exact four_factorial_hits_impossible hp he (hbefore x hx) (hbefore y hy)
      (hdisj x hx y hy hxy) (by omega) hylen.2.1 hxlen.2.2 hYa
      (by omega : 0 < x.1+x.2) (hgrowth x hx) (hleft x hx) (hright x hx)
      (hleft y hy) (hright y hy) (hsmall x hx) hYs
  have hinj : Set.InjOn bucket (s : Set (ℕ × ℕ)) := by
    intro x hx y hy heq
    rcases lt_trichotomy x.1 y.1 with hlt | hsame | hgt
    · exact (hordered x hx y hy hlt heq).elim
    · exact hstartsDistinct x hx y hy hsame
    · exact (hordered y hy x hx hgt heq.symm).elim
  calc
    s.card = (s.image bucket).card := (Finset.card_image_of_injOn hinj).symm
    _ ≤ Fintype.card ι := Finset.card_le_univ _


/-- With a signed fixed shift at each endpoint, the actual factorial hits
still transfer to the required signed integer congruence. -/
theorem signed_mixed_factorial_hits_transfer {M n h : ℕ} {c d : ℤ}
    (ha : (M : ℤ) ∣ (n.factorial : ℤ) + c)
    (hb : (M : ℤ) ∣ ((n+h).factorial : ℤ) + d) :
    c * ((n+1).ascFactorial h : ℤ) ≡ d [ZMOD M] := by
  have ha' : (n.factorial : ℤ) + c ≡ 0 [ZMOD M] := Int.modEq_zero_iff_dvd.mpr ha
  have hb' : ((n+h).factorial : ℤ) + d ≡ 0 [ZMOD M] := Int.modEq_zero_iff_dvd.mpr hb
  have ht : ((n+h).factorial : ℤ) + c * ((n+1).ascFactorial h : ℤ) ≡ 0 [ZMOD M] := by
    simpa only [add_mul, ← Nat.cast_mul, Nat.factorial_mul_ascFactorial, zero_mul] using
      ha'.mul_right ((n+1).ascFactorial h : ℤ)
  exact Int.ModEq.add_left_cancel' ((n+h).factorial : ℤ) (ht.trans hb'.symm)

/-- Equal rational ratios of signed shifts can be placed in one bucket,
even when their ordered pairs are different. -/
theorem signed_ratio_transfer {M A B : ℕ} {c₁ d₁ c₂ d₂ : ℤ}
    (hM : 0 < M) (hcop : Int.gcd (M : ℤ) (c₁*c₂) = 1)
    (hratio : d₁*c₂ = d₂*c₁)
    (h1 : c₁*(A : ℤ) ≡ d₁ [ZMOD M])
    (h2 : c₂*(B : ℤ) ≡ d₂ [ZMOD M]) :
    A ≡ B [MOD M] := by
  have hmid : (c₁*(A : ℤ))*c₂ ≡ (c₂*(B : ℤ))*c₁ [ZMOD M] :=
    (h1.mul_right c₂).trans (hratio ▸ (h2.mul_right c₁).symm)
  have hmain : (c₁*c₂)*(A : ℤ) ≡ (c₁*c₂)*(B : ℤ) [ZMOD M] := by
    simpa [mul_comm, mul_left_comm, mul_assoc] using hmid
  have h := Int.ModEq.cancel_left_div_gcd (by exact_mod_cast hM : (0 : ℤ) < M) hmain
  have h' : (A : ℤ) ≡ (B : ℤ) [ZMOD M] := by simpa [hcop] using h
  exact Int.natCast_modEq_iff.mp h'

theorem reduced_eq_of_congruent_dvd {M a A B : ℕ}
    (hco : M.Coprime a) (hdA : a ∣ A) (hdB : a ∣ B)
    (ha : A ≡ B [MOD M]) (hla : A/a < M) (hlb : B/a < M) : A = B := by
  have ea : a * (A/a) = A := by simpa [Nat.mul_comm] using Nat.div_mul_cancel hdA
  have eb : a * (B/a) = B := by simpa [Nat.mul_comm] using Nat.div_mul_cancel hdB
  have hab : a * (A/a) ≡ a * (B/a) [MOD M] := by simpa only [ea, eb] using ha
  have hq := Nat.ModEq.cancel_left_of_coprime (Nat.coprime_iff_gcd_eq_one.mp hco) hab
  have heq := hq.eq_of_lt_of_lt hla hlb
  calc
    A = a*(A/a) := ea.symm
    _ = a*(B/a) := congrArg (fun x => a*x) heq
    _ = B := eb

theorem signed_ratio_bucket_impossible {M q n m h k T H a : ℕ}
    {c₁ d₁ c₂ d₂ : ℤ}
    (hM : 0 < M) (hcop : Int.gcd (M : ℤ) (c₁*c₂) = 1)
    (hratio : d₁*c₂ = d₂*c₁)
    (hq : q.Prime) (hDisj : n+h ≤ m) (hStart : m ≤ n+T)
    (hk : k ≤ H) (hbig : T+H < q)
    (hah : a ≤ h) (hak : a ≤ k) (hco : M.Coprime a.factorial)
    (hqa : q ∣ (n+1).ascFactorial h)
    (hmod1 : c₁ * ((n+1).ascFactorial h : ℤ) ≡ d₁ [ZMOD M])
    (hmod2 : c₂ * ((m+1).ascFactorial k : ℤ) ≡ d₂ [ZMOD M])
    (hsmall1 : (n+1).ascFactorial h / a.factorial < M)
    (hsmall2 : (m+1).ascFactorial k / a.factorial < M) : False := by
  have hd1 : a.factorial ∣ (n+1).ascFactorial h :=
    dvd_trans (Nat.factorial_dvd_factorial hah) (Nat.factorial_dvd_ascFactorial (n+1) h)
  have hd2 : a.factorial ∣ (m+1).ascFactorial k :=
    dvd_trans (Nat.factorial_dvd_factorial hak) (Nat.factorial_dvd_ascFactorial (m+1) k)
  have hmod := signed_ratio_transfer hM hcop hratio hmod1 hmod2
  have heq := reduced_eq_of_congruent_dvd hco hd1 hd2 hmod hsmall1 hsmall2
  exact private_interval_prime hq hDisj hStart hk hbig hqa (heq ▸ hqa)

end FactorialCapacity

#print axioms FactorialCapacity.binomial_prime_power_le
#print axioms FactorialCapacity.exists_prime_gt_of_choose
#print axioms FactorialCapacity.pow_lt_choose_of_growth
#print axioms FactorialCapacity.pow_lt_choose_of_simple_growth
#print axioms FactorialCapacity.pow_lt_choose_of_ratio
#print axioms FactorialCapacity.private_prime_asc_of_growth
#print axioms FactorialCapacity.prime_dvd_asc_has_label
#print axioms FactorialCapacity.reduced_eq_of_dvd
#print axioms FactorialCapacity.private_interval_prime
#print axioms FactorialCapacity.bucket_impossible
#print axioms FactorialCapacity.factorial_hits_transfer
#print axioms FactorialCapacity.prime_power_hits_transfer
#print axioms FactorialCapacity.four_factorial_hits_impossible

#print axioms FactorialCapacity.mixed_factorial_hits_transfer
#print axioms FactorialCapacity.mixed_reduced_eq_of_dvd
#print axioms FactorialCapacity.mixed_bucket_impossible
#print axioms FactorialCapacity.short_bucket_card_le

#print axioms FactorialCapacity.signed_mixed_factorial_hits_transfer
#print axioms FactorialCapacity.signed_ratio_transfer
#print axioms FactorialCapacity.reduced_eq_of_congruent_dvd
#print axioms FactorialCapacity.signed_ratio_bucket_impossible
