import Erdos393.Endpoint
import Erdos393.SmallArity

open scoped BigOperators
open Filter

namespace Erdos393
local instance : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩

theorem v2_prod393 (s : Finset ℕ) (hf : ∀ x ∈ s, 0 < x) :
    padicValNat 2 (∏ x ∈ s, x) = ∑ x ∈ s, padicValNat 2 x := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    have hapos := hf a (Finset.mem_insert_self a s)
    have hpos (x : ℕ) (hx : x ∈ s) := hf x (Finset.mem_insert_of_mem hx)
    rw [Finset.prod_insert ha, padicValNat.mul hapos.ne' (Finset.prod_pos hpos).ne',
      ih hpos, Finset.sum_insert ha]

lemma v2_truncate_eight (x : ℕ) (hx : 0 < x) :
    padicValNat 2 x ≤ 3 + (if 8 ∣ x then padicValNat 2 (x/8) else 0) := by
  split
  next h =>
    have hq : 0 < x/8 := Nat.div_pos (Nat.le_of_dvd hx h) (by decide)
    have hh : x = 8*(x/8) := (Nat.mul_div_cancel' h).symm
    calc
      _ = padicValNat 2 (8*(x/8)) := congrArg (padicValNat 2) hh
      _ ≤ _ := by rw [padicValNat.mul (by decide) hq.ne', show padicValNat 2 8 = 3 by exact padicValNat.prime_pow 3]
  next h =>
    have hf : ¬ (2 : ℕ)^3 ∣ x := by simpa using h
    have hn : ¬ 3 ≤ padicValNat 2 x := fun hle ↦ hf ((padicValNat_dvd_iff_le hx.ne').2 hle)
    omega

theorem interval_v2_split8 {n a b : ℕ} (s : Finset ℕ)
    (ha : 0 < a) (hab : a ≤ b) (hs : s ⊆ Finset.Icc a b)
    (hw : b-a ≤ n) (hp : (∏ x ∈ s, x) = n.factorial) :
    padicValNat 2 n.factorial ≤ 3*s.card + n/8 + Nat.log 2 b + 2 := by
  classical
  let t := s.filter fun x => 8 ∣ x
  let u := t.image fun x => x/8
  have spos (x : ℕ) (hx : x ∈ s) : 0 < x :=
    ha.trans_le (Finset.mem_Icc.mp (hs hx)).1
  have tpos (x : ℕ) (hx : x ∈ t) : 0 < x/8 :=
    Nat.div_pos (Nat.le_of_dvd (spos x (Finset.mem_filter.mp hx).1) (Finset.mem_filter.mp hx).2)
      (by decide)
  have upos (x : ℕ) (hx : x ∈ u) : 0 < x := by
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hx
    exact tpos y hy
  have hinj : Set.InjOn (fun x : ℕ => x/8) ↑t := by
    intro x hx y hy hh
    have hx' := Nat.mul_div_cancel' (Finset.mem_filter.mp hx).2
    have hy' := Nat.mul_div_cancel' (Finset.mem_filter.mp hy).2
    exact hx'.symm.trans ((congrArg (fun k : ℕ => 8*k) hh).trans hy')
  have H : padicValNat 2 n.factorial ≤ 3*s.card + padicValNat 2 (∏ x ∈ u, x) := by
    rw [← hp, v2_prod393 s spos, v2_prod393 u upos]
    calc
      _ ≤ ∑ x ∈ s, (3 + if 8 ∣ x then padicValNat 2 (x/8) else 0) :=
        Finset.sum_le_sum (fun x hx ↦ v2_truncate_eight x (spos x hx))
      _ = 3*s.card + ∑ x ∈ t, padicValNat 2 (x/8) := by
        rw [Finset.sum_add_distrib, Finset.sum_filter]
        simp [mul_comm]
      _ = _ := by rw [Finset.sum_image hinj]
  by_cases hu : u.Nonempty
  · let A := max 1 (a/8)
    let B := b/8
    have hAB : u ⊆ Finset.Icc A B := by
      intro x hx
      obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hx
      have hmem := Finset.mem_Icc.mp (hs (Finset.mem_filter.mp hy).1)
      have hxpos := tpos y hy
      apply Finset.mem_Icc.mpr
      constructor
      · exact max_le (by omega) (Nat.div_le_div_right hmem.1)
      · exact Nat.div_le_div_right hmem.2
    have hab' : A ≤ B := by
      obtain ⟨x, hx⟩ := hu
      exact (Finset.mem_Icc.mp (hAB hx)).1.trans (Finset.mem_Icc.mp (hAB hx)).2
    have hAp : 0 < A := lt_of_lt_of_le Nat.zero_lt_one (le_max_left _ _)
    let L := B+1-A
    have hLb : L ≤ B := by dsimp [L]; omega
    have hL : L ≤ n/8+2 := by
      dsimp [L, A, B]
      have hm := le_max_right 1 (a/8)
      omega
    have hfull := interval_choose_factorial hAp hab'
    change (∏ x ∈ Finset.Icc A B, x) = B.choose L * L.factorial at hfull
    have hchoose : B.choose L ≠ 0 := Nat.choose_ne_zero hLb
    have hdiv := Finset.prod_dvd_prod_of_subset u (Finset.Icc A B) id hAB
    change (∏ x ∈ u, x) ∣ (∏ x ∈ Finset.Icc A B, x) at hdiv
    rw [hfull] at hdiv
    have hv := v2_mono_dvd (Finset.prod_ne_zero_iff.mpr fun x hx ↦ (upos x hx).ne')
      (mul_ne_zero hchoose (Nat.factorial_ne_zero L)) hdiv
    rw [padicValNat.mul hchoose (Nat.factorial_ne_zero L)] at hv
    have hl1 := v2_choose_le_log hLb
    have hl2 : padicValNat 2 L.factorial ≤ L := by
      have he := @sub_one_mul_padicValNat_factorial 2 inferInstance L
      simp only [Nat.reduceSub, one_mul] at he
      omega
    have hbl : Nat.log 2 B ≤ Nat.log 2 b := Nat.log_mono_right (Nat.div_le_self _ _)
    omega
  · have he : u = ∅ := Finset.not_nonempty_iff_eq_empty.mp hu
    simp [he] at H
    omega

theorem all_ge_sub_span_bound {n a b : ℕ} (s : Finset ℕ)
    (hw : b-a ≤ n) (hab : a ≤ b) (hs : s ⊆ Finset.Icc a b)
    (hp : (∏ x ∈ s, x) = n.factorial) :
    (b-n)^s.card ≤ n^n := by
  calc
    _ = ∏ _x ∈ s, (b-n) := by simp
    _ ≤ ∏ x ∈ s, x := Finset.prod_le_prod (fun _ _ ↦ Nat.zero_le _) (by
      intro x hx
      have ha := (Finset.mem_Icc.mp (hs hx)).1
      omega)
    _ = n.factorial := hp
    _ ≤ _ := Nat.factorial_le_pow n

theorem log2_bound_if_long {n a b : ℕ} (s : Finset ℕ) (hn : 2 ≤ n)
    (hab : a ≤ b) (hs : s ⊆ Finset.Icc a b)
    (hw : b-a ≤ n) (hp : (∏ x ∈ s, x) = n.factorial)
    (hr : 4*(Real.log (n:ℝ)/Real.log 2) < (s.card:ℝ))
    (hl : Nat.log 2 n ≤ n/4) :
    Nat.log 2 b ≤ n/4+2 := by
  let M := n/4+1
  have hpot : b < n + 2^M := by
    by_contra! hbad
    have hbase : 2^M ≤ b-n := by omega
    have hpow := (Nat.pow_le_pow_left hbase s.card).trans
      (all_ge_sub_span_bound s hw hab hs hp)
    have hreal : ((2:ℝ)^M)^s.card ≤ (n:ℝ)^n := by exact_mod_cast hpow
    have hlog := Real.log_le_log (by positivity : 0 < ((2:ℝ)^M)^s.card) hreal
    simp only [Real.log_pow] at hlog
    have hlo : (n:ℝ)/4 ≤ M := by
      have ht : n ≤ M*4 := by dsimp [M]; omega
      have ht' : (n:ℝ) ≤ (M:ℝ)*4 := by exact_mod_cast ht
      linarith
    have hp2 : 0 < Real.log (2:ℝ) := Real.log_pos (by norm_num)
    have hrr : 4*Real.log (n:ℝ) < (s.card:ℝ)*Real.log 2 := by
      have hh := (div_lt_iff₀ hp2).mp
        (show Real.log (n:ℝ)/Real.log 2 < (s.card:ℝ)/4 by linarith)
      nlinarith
    have hpos : 0 < (M:ℝ) := by
      dsimp [M]; positivity
    have hlt : (n:ℝ)*Real.log (n:ℝ) < (s.card:ℝ)*((M:ℝ)*Real.log 2) := by
      have h1 := mul_lt_mul_of_pos_left hrr hpos
      have h2 := mul_le_mul_of_nonneg_right hlo
        (show 0≤4*Real.log (n:ℝ) by
          have := Real.log_nonneg (show 1 ≤ (n:ℝ) by exact_mod_cast (show n≥1 by omega))
          positivity)
      nlinarith
    exact (not_lt_of_ge hlog) hlt
  have hnM : n ≤ 2^M := by
    exact (Nat.lt_pow_succ_log_self (by decide) n).le.trans (Nat.pow_le_pow_right (by decide) (by
      dsimp [M]; omega))
  have hbound : b < 2^(M+1) := by
    rw [pow_succ]
    omega
  have := Nat.log_lt_of_lt_pow' (by omega : M+1 ≠ 0) hbound
  dsimp [M] at this
  omega

theorem arity_eighth_from_logs {n a b : ℕ} (s : Finset ℕ) (hn : 64 ≤ n)
    (ha : 0 < a) (hab : a ≤ b) (hs : s ⊆ Finset.Icc a b)
    (hw : b-a ≤ n) (hp : (∏ x ∈ s, x) = n.factorial)
    (hr : 4*(Real.log (n:ℝ)/Real.log 2) < (s.card:ℝ))
    (hl : Nat.log 2 n ≤ n/8) :
    n < 8*s.card := by
  have hlo := binary_digit_sum_le n
  have hv := @sub_one_mul_padicValNat_factorial 2 inferInstance n
  simp only [Nat.reduceSub, one_mul] at hv
  have huv := interval_v2_split8 s ha hab hs hw hp
  have hb := log2_bound_if_long s (by omega) hab hs hw hp hr (by omega)
  omega

theorem endpoint_polynomial {n a b : ℕ} (s : Finset ℕ) (hn : 2 ≤ n)
    (hab : a ≤ b) (hs : s ⊆ Finset.Icc a b)
    (hw : b-a ≤ n) (hp : (∏ x ∈ s, x) = n.factorial)
    (hr : n < 8*s.card) :
    b ≤ n+n^8 := by
  by_contra! hh
  have hbase : n^8 < b-n := by omega
  have hpow := Nat.pow_lt_pow_left hbase (by omega : s.card ≠ 0)
  rw [← pow_mul] at hpow
  have hnn := Nat.pow_le_pow_right (by omega : 0<n) hr.le
  have hall := all_ge_sub_span_bound s hw hab hs hp
  omega

lemma eventually_log2_le_eighth :
    ∀ᶠ n : ℕ in atTop, Nat.log 2 n ≤ n/8 := by
  have h2 : 0 < Real.log (2:ℝ) := Real.log_pos (by norm_num)
  filter_upwards [log_cube_le_later, log_nat_tendsto.eventually (eventually_ge_atTop (16/Real.log 2)),
    eventually_gt_atTop (0:ℕ)] with n hcube hlarge hn
  have hreal : ((2:ℝ)^(Nat.log 2 n)) ≤ (n:ℝ) := by
    exact_mod_cast Nat.pow_log_le_self 2 hn.ne'
  have hl := Real.log_le_log (by positivity : 0 < (2:ℝ)^(Nat.log 2 n)) hreal
  rw [Real.log_pow] at hl
  have hlarge' := (div_le_iff₀ h2).mp hlarge
  have hbound : (8:ℝ)*(Nat.log 2 n:ℝ) ≤ (n:ℝ) := by
    have H : Real.log (n:ℝ)≥0 := Real.log_nonneg (by exact_mod_cast hn)
    have H₁ : (Real.log (n:ℝ))^2*Real.log 2 ≥ 8 := by
      have hlog2 : (Real.log 2:ℝ) ≤ 1 := by
        linarith [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)]
      nlinarith [mul_nonneg H (sub_nonneg.mpr hlarge'),
        mul_nonneg h2.le (sq_nonneg (Real.log (n:ℝ)-1))]
    have H₂ := mul_le_mul_of_nonneg_right H₁ H
    have H₃ := mul_le_mul_of_nonneg_right hcube h2.le
    have H₄ : (8:ℝ)*(Nat.log 2 n:ℝ)*Real.log 2 ≤ (n:ℝ)*Real.log 2 := by
      nlinarith [hl]
    exact le_of_mul_le_mul_right H₄ h2
  have hn8 : 8*Nat.log 2 n ≤ n := by exact_mod_cast hbound
  omega

#print axioms interval_v2_split8
#print axioms arity_eighth_from_logs
#print axioms endpoint_polynomial
#print axioms eventually_log2_le_eighth
end Erdos393
