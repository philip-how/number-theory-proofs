import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.RingTheory.IntegralDomain
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Ring

/-!
Arithmetic part of the factorial orbit phase argument.
The Gauss-sum phase identities are hypotheses, not formalized here.
-/
set_option maxHeartbeats 1200000

namespace FactorialOrbitArithmetic

theorem twentieth_unit_impossible (p a b k : ℤ)
    (hp : p % 20 = 9) (hn : p = a ^ 2 + 5 * b ^ 2)
    (hlo : -4 ≤ k) (hhi : k ≤ 4)
    (h : k * p = 1 + 4 * a ^ 2 ∨ k * p = 1 - 4 * a ^ 2) : False := by
  have hpa : a ^ 2 % 5 = 4 := by omega
  interval_cases k <;> rcases h with h | h <;> omega

theorem twentieth_phase_excludes (p a b : ℤ)
    (hp : p % 20 = 9) (hpos : 2 ≤ p) (hn : p = a ^ 2 + 5 * b ^ 2)
    (h : p ∣ 1 + 4 * a ^ 2 ∨ p ∣ 1 - 4 * a ^ 2) : False := by
  have ha : a^2 ≤ p := by nlinarith [sq_nonneg b]
  have ha0 : 0 ≤ a^2 := sq_nonneg a
  obtain ⟨k, hk⟩ : ∃ k : ℤ, k*p = 1 + 4*a^2 ∨ k*p = 1 - 4*a^2 := by
    rcases h with ⟨k,hk⟩ | ⟨k,hk⟩
    · exact ⟨k, Or.inl (by simpa [mul_comm] using hk.symm)⟩
    · exact ⟨k, Or.inr (by simpa [mul_comm] using hk.symm)⟩
  have hlow : -5*p < k*p := by rcases hk with h | h <;> omega
  have hhigh : k*p < 5*p := by rcases hk with h | h <;> omega
  have hkl : -4 ≤ k := by
    by_contra! HH
    have HH' := Int.mul_le_mul_of_nonneg_right (show k ≤ -5 by omega)
      (show 0 ≤ p by omega)
    omega
  have hkh : k ≤ 4 := by
    by_contra! HH
    have HH' := Int.mul_le_mul_of_nonneg_right (show 5 ≤ k by omega)
      (show 0 ≤ p by omega)
    omega
  exact twentieth_unit_impossible p a b k hp hn hkl hkh hk

theorem twentyfourth_pell (p a b : ℕ)
    (hp : Nat.Prime p) (hp8 : p % 8 = 3)
    (hn : p = 2 * a ^ 2 + 3 * b ^ 2) (hd : p ∣ 1 + 8 * a ^ 2) :
    9 * b ^ 2 = 2 * a ^ 2 + 1 := by
  obtain ⟨k, hk⟩ := hd
  have hk0 : 0 < k := by
    by_contra! H
    have hkz : k = 0 := by omega
    simp [hkz] at hk
  have hk4 : k ≤ 4 := by
    by_contra! H
    have H' := Nat.mul_le_mul_left p (show 5 ≤ k by omega)
    have hp1 := hp.two_le
    omega
  interval_cases k <;> norm_num at hk <;> omega

private theorem next_twice_square (u s : ℕ) (hu : u % 3 = 1)
    (h : u * (u + 1) = 2 * s ^ 2) : ∃ B : ℕ, u + 1 = 2 * B ^ 2 := by
  have hc : u.Coprime (u + 1) :=
    Nat.coprime_self_add_right.mpr (Nat.coprime_one_right _)
  by_cases he : u % 2 = 0
  · let q := u / 2
    have hq : u = 2 * q := by dsimp [q]; omega
    have hd : q ∣ u := ⟨2, by omega⟩
    have hcp : q.Coprime (u + 1) := hc.coprime_dvd_left hd
    have hm : q * (u + 1) = s ^ 2 := by
      calc
        q * (u + 1) = u * (u + 1) / 2 := by rw [hq]; simp [Nat.mul_assoc]
        _ = s ^ 2 := by rw [h]; omega
    obtain ⟨v,hv⟩ := exists_eq_pow_of_mul_eq_pow (Nat.isUnit_iff.mpr hcp.gcd_eq_one) hm
    have hv3 : v ^ 2 % 3 ≠ 2 := by
      rw [Nat.pow_mod]
      have HV := Nat.mod_lt v (by decide : 0 < 3)
      rcases (show v % 3 = 0 ∨ v % 3 = 1 ∨ v % 3 = 2 by omega) with E | E | E <;> norm_num [E]
    rw [hv] at hq
    omega
  · let q := (u + 1) / 2
    have hq : u + 1 = 2 * q := by dsimp [q]; omega
    have hd : q ∣ u + 1 := ⟨2, by omega⟩
    have hcp : q.Coprime u := hc.symm.coprime_dvd_left hd
    have hm : q * u = s ^ 2 := by
      calc
        q * u = (u + 1) * u / 2 := by rw [hq]; simp [Nat.mul_assoc]
        _ = s ^ 2 := by rw [mul_comm, h]; omega
    obtain ⟨B,hB⟩ := exists_eq_pow_of_mul_eq_pow (Nat.isUnit_iff.mpr hcp.gcd_eq_one) hm
    exact ⟨B, by omega⟩

theorem twentyfourth_only_eleven (p a b : ℕ)
    (hp : Nat.Prime p) (hp8 : p % 8 = 3)
    (hn : p = 2 * a ^ 2 + 3 * b ^ 2) (hd : p ∣ 1 + 8 * a ^ 2) :
    p = 11 := by
  have hPell := twentyfourth_pell p a b hp hp8 hn hd
  have hbSq : b ^ 2 % 2 = 1 := by omega
  have hb : b % 2 = 1 := by
    rw [Nat.pow_mod] at hbSq
    have HB := Nat.mod_lt b (by decide : 0 < 2)
    rcases (show b % 2 = 0 ∨ b % 2 = 1 by omega) with E | E
    · norm_num [E] at hbSq
    · exact E
  have hbSq4 : b ^ 2 % 4 = 1 := by
    rw [Nat.pow_mod]
    have HB := Nat.mod_lt b (by decide : 0 < 4)
    rcases (show b % 4 = 1 ∨ b % 4 = 3 by omega) with E | E <;> norm_num [E]
  have haSq : a ^ 2 % 2 = 0 := by omega
  have ha : a % 2 = 0 := by
    rw [Nat.pow_mod] at haSq
    have HA := Nat.mod_lt a (by decide : 0 < 2)
    rcases (show a % 2 = 0 ∨ a % 2 = 1 by omega) with E | E
    · exact E
    · norm_num [E] at haSq
  let h := (3 * b - 1) / 2
  let s := a / 2
  have hx : 3 * b = 2 * h + 1 := by dsimp [h]; omega
  have hsa : a = 2 * s := by dsimp [s]; omega
  have h3 : h % 3 = 1 := by omega
  have hhs : h * (h + 1) = 2 * s ^ 2 := by
    have H : (3*b)^2 = 2*a^2 + 1 := by nlinarith
    rw [hx,hsa] at H
    nlinarith
  obtain ⟨B,hB⟩ := next_twice_square h s h3 hhs
  have hX : 3 * b + 1 = 4 * B ^ 2 := by omega
  have hb3' : 3 * p + 3 = 4 * (3*b)^2 := by nlinarith
  by_cases hsB : B ≥ 2
  · let F := 8 * B ^ 2 - (1 + 4 * B)
    let G := 8 * B ^ 2 + 4 * B - 1
    have hBS : 2 * B ≤ B^2 := by nlinarith
    have hFa : F + (1 + 4 * B) = 8 * B ^ 2 := by dsimp [F]; omega
    have hGa : G + 1 = 8 * B ^ 2 + 4 * B := by dsimp [G]; omega
    have hF : 3 < F := by omega
    have hG : 3 < G := by omega
    have hXi : (3:ℤ) * (b : ℤ) + 1 = 4 * (B : ℤ)^2 := by exact_mod_cast hX
    have hFi : (F:ℤ) + (1 + 4 * (B:ℤ)) = 8 * (B:ℤ)^2 := by exact_mod_cast hFa
    have hGi : (G:ℤ) + 1 = 8 * (B:ℤ)^2 + 4 * (B:ℤ) := by exact_mod_cast hGa
    have hb3i : 3 * (p:ℤ) + 3 = 4 * (3*(b:ℤ))^2 := by exact_mod_cast hb3'
    have hF' : (F:ℤ) = 8 * (B:ℤ)^2 - 1 - 4 * (B:ℤ) := by omega
    have hG' : (G:ℤ) = 8 * (B:ℤ)^2 - 1 + 4 * (B:ℤ) := by omega
    have hx' : 3*(b:ℤ) = 4*(B:ℤ)^2-1 := by omega
    have fac : (3:ℤ) * p = (F:ℤ) * (G:ℤ) := by
      rw [hF',hG']
      rw [hx'] at hb3i
      nlinarith only [hb3i]
    have facN : 3 * p = F * G := by exact_mod_cast fac
    have hpFG : p ∣ F*G := ⟨3, by rw [mul_comm p, facN]⟩
    rcases hp.dvd_mul.mp hpFG with hpF | hpG
    · have hf := Nat.le_of_dvd (show 0 < F by omega) hpF
      have H : 4 * p ≤ 3 * p := calc
        4 * p ≤ p * G := by simpa [Nat.mul_comm] using
          Nat.mul_le_mul_left p (show 4 ≤ G by omega)
        _ ≤ F * G := Nat.mul_le_mul_right G hf
        _ = 3*p := facN.symm
      have hp1 := hp.two_le
      omega
    · have hg := Nat.le_of_dvd (show 0 < G by omega) hpG
      have H : 4 * p ≤ 3 * p := calc
        4*p ≤ F*p := Nat.mul_le_mul_right p (show 4 ≤ F by omega)
        _ ≤ F*G := Nat.mul_le_mul_left F hg
        _ = 3*p := facN.symm
      have hp1 := hp.two_le
      omega
  · rcases (show B = 0 ∨ B = 1 by omega) with E | E
    · rw [E] at hX
      norm_num at hX
    · rw [E] at hX
      norm_num at hX
      have hb1 : b = 1 := by omega
      rw [hb1] at hPell hn
      norm_num at hPell hn
      omega

theorem forty_third_trace_order_obstruction (p v : ℕ)
    (h : 4*p = 1 + 43*v^2) (hord : p^7 % 43 ≠ 1) : False := by
  have hp : p % 43 = 11 := by omega
  apply hord
  rw [Nat.pow_mod, hp]

theorem octic_unit_only_three (p a b : ℕ) (hp : Nat.Prime p) (hm : p % 4 = 3)
    (hn : p = a^2 + 2*b^2) (ha : 1 ≤ a) (h : p ∣ 4*a^2-1) : p = 3 := by
  obtain ⟨k,hk⟩ := h
  have hapos : 1 ≤ a^2 := by nlinarith
  have hkpos : 1 ≤ k := by
    by_contra! H
    have hkz : k = 0 := by omega
    rw [hkz, mul_zero] at hk
    omega
  have hk3 : k ≤ 3 := by
    by_contra! H
    have h0 := Nat.mul_le_mul_left p (show 4 ≤ k by omega)
    omega
  have hkp : k = 1 := by
    interval_cases k <;> norm_num at hk <;> omega
  rw [hkp, mul_one] at hk
  by_cases hab : 2 ≤ a
  · let F := 2*a - 1
    let G := 2*a + 1
    have hF : 1 < F := by dsimp[F]; omega
    have hG : 1 < G := by dsimp[G]; omega
    have hFi : (F:ℤ)+1=2*(a:ℤ) := by
      exact_mod_cast (show F+1=2*a by dsimp[F]; omega)
    have hGi : (G:ℤ)=2*(a:ℤ)+1 := by dsimp [G]
    have hpi : (p:ℤ)+1=4*(a:ℤ)^2 := by
      exact_mod_cast (show p+1=4*a^2 by omega)
    have faci : (p:ℤ)=(F:ℤ)*(G:ℤ) := by nlinarith
    have fac : p=F*G := by exact_mod_cast faci
    have hdiv : p ∣ F*G := fac ▸ dvd_refl p
    rcases hp.dvd_mul.mp hdiv with hf | hg
    · have HF := Nat.le_of_dvd (show 0 < F by omega) hf
      have q : 2*p ≤ p := calc
        2*p ≤ p*G := by simpa [Nat.mul_comm] using
          Nat.mul_le_mul_left p (show 2 ≤ G by omega)
        _ ≤ F*G := Nat.mul_le_mul_right G HF
        _ = p := fac.symm
      have hp2 := hp.two_le
      omega
    · have HG := Nat.le_of_dvd (show 0 < G by omega) hg
      have q : 2*p ≤ p := calc
        2*p ≤ F*p := Nat.mul_le_mul_right p (show 2 ≤ F by omega)
        _ ≤ F*G := Nat.mul_le_mul_left F HG
        _ = p := fac.symm
      have hp2 := hp.two_le
      omega
  · have ha1 : a=1 := by omega
    rw [ha1] at hk
    norm_num at hk
    omega

theorem twelfth_unit_only_five (p a b : ℕ) (hp : Nat.Prime p) (hm : p % 4 = 1)
    (hn : p = a^2+b^2) (h : p ∣ 1+4*a^2) : p = 5 := by
  obtain ⟨k,hk⟩ := h
  have hkpos : 1 ≤ k := by
    by_contra! H
    have hkz : k = 0 := by omega
    simp [hkz] at hk
  have hk4 : k ≤ 4 := by
    by_contra! H
    have h0 := Nat.mul_le_mul_left p (show 5 ≤ k by omega)
    have hp2 := hp.two_le
    omega
  have hkp : k = 1 := by
    interval_cases k <;> norm_num at hk <;> omega
  rw [hkp, mul_one] at hk
  by_cases hab : 3 ≤ b
  · let F := 2*b-1
    let G := 2*b+1
    have hF : 3 < F := by dsimp[F]; omega
    have hG : 3 < G := by dsimp[G]; omega
    have hFi : (F:ℤ)+1=2*(b:ℤ) := by
      exact_mod_cast (show F+1=2*b by dsimp[F]; omega)
    have hGi : (G:ℤ)=2*(b:ℤ)+1 := by dsimp [G]
    have hpi : 3*(p:ℤ)+1=4*(b:ℤ)^2 := by
      exact_mod_cast (show 3*p+1=4*b^2 by omega)
    have faci : 3*(p:ℤ)=(F:ℤ)*(G:ℤ) := by nlinarith
    have fac : 3*p=F*G := by exact_mod_cast faci
    have hdiv : p ∣ F*G := ⟨3, by rw [mul_comm p,fac]⟩
    rcases hp.dvd_mul.mp hdiv with hf | hg
    · have HF := Nat.le_of_dvd (show 0 < F by omega) hf
      have q : 4*p ≤ 3*p := calc
        4*p ≤ p*G := by simpa [Nat.mul_comm] using
          Nat.mul_le_mul_left p (show 4 ≤ G by omega)
        _ ≤ F*G := Nat.mul_le_mul_right G HF
        _ = 3*p := fac.symm
      have hp2 := hp.two_le
      omega
    · have HG := Nat.le_of_dvd (show 0 < G by omega) hg
      have q : 4*p ≤ 3*p := calc
        4*p ≤ F*p := Nat.mul_le_mul_right p (show 4 ≤ F by omega)
        _ ≤ F*G := Nat.mul_le_mul_left F HG
        _ = 3*p := fac.symm
      have hp2 := hp.two_le
      omega
  · have hp2 := hp.two_le
    interval_cases b <;> norm_num at hn <;> omega

theorem eleven_factorials : Nat.factorial 5 % 121 = 120 ∧ Nat.factorial 10 % 121 = 10 := by
  decide

#print axioms twentieth_phase_excludes
#print axioms forty_third_trace_order_obstruction
#print axioms octic_unit_only_three
#print axioms twelfth_unit_only_five
#print axioms twentyfourth_only_eleven
#print axioms eleven_factorials
end FactorialOrbitArithmetic
