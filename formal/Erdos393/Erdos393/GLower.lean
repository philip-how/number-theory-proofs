import Erdos393.WeightExplicit

open Nat Finset
open scoped ArithmeticFunction.Moebius
namespace Erdos393

private theorem reciprocal_sq_tail (n : ℕ) :
    (∑ i ∈ range n, 1 / (((i : ℝ) + 3)^2)) ≤ 1 / 2 - 1 / ((n : ℝ) + 2) := by
  induction n with
  | zero => norm_num
  | succ n ih =>
    rw [Finset.sum_range_succ, Nat.cast_succ]
    have h : 1 / (((n : ℝ) + 3)^2) ≤ 1 / ((n : ℝ) + 2) - 1 / ((n : ℝ) + 1 + 2) := by
      have hn : 0 ≤ (n : ℝ) := by positivity
      have h2 : (n : ℝ) + 2 ≠ 0 := by positivity
      have h3 : (n : ℝ) + 3 ≠ 0 := by positivity
      rw [show (n : ℝ) + 1 + 2 = (n : ℝ) + 3 by ring]
      field_simp [h2,h3]
      nlinarith
    linarith

private theorem reciprocal_sq_bound (n : ℕ) :
    (∑ i ∈ range n, 1 / (((i : ℝ) + 2)^2)) ≤ 3 / 4 := by
  cases n with
  | zero => norm_num
  | succ n =>
    rw [Finset.sum_range_succ']
    have h := reciprocal_sq_tail n
    have hp : 0 ≤ ((n : ℝ) + 2)⁻¹ := by positivity
    simp only [Nat.cast_succ, Nat.cast_zero, zero_add] at *
    have he : (∑ i ∈ range n, 1 / (((i : ℝ) + 1 + 2)^2)) =
        (∑ i ∈ range n, 1 / (((i : ℝ) + 3)^2)) := by
      congr 1
      ext i
      ring
    rw [he]
    norm_num at h ⊢
    linarith

noncomputable def squarefreeUpTo (x : ℕ) : Finset ℕ :=
  (Icc 1 x).filter Squarefree

theorem squarefreeUpTo_card_lower (x : ℕ) :
    (x : ℝ)/4 ≤ ((squarefreeUpTo x).card : ℝ) := by
  classical
  let bad := (Icc 1 x).filter (fun d => ¬ Squarefree d)
  let T (i : ℕ) := ((range (x+1)).filter (fun t => t ≠ 0 ∧ (i+2)*(i+2) ∣ t))
  have hb : bad ⊆ (range x).biUnion T := by
    intro n hn
    have hn' := Finset.mem_filter.mp hn
    have hnx := Finset.mem_Icc.mp hn'.1
    have hex : ∃ p : ℕ, p.Prime ∧ p*p ∣ n := by
      simpa only [Nat.squarefree_iff_prime_squarefree, not_forall, not_not, exists_prop] using hn'.2
    obtain ⟨p,hp,hd⟩ := hex
    have hp2 := hp.two_le
    have hpx : p ≤ x := by
      exact (Nat.le_of_dvd (by omega) (dvd_trans (dvd_mul_right p p) hd)).trans hnx.2
    refine Finset.mem_biUnion.mpr ⟨p-2, Finset.mem_range.mpr (by omega), ?_⟩
    have ht : p-2+2=p := by omega
    exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), by simpa only [ht] using And.intro (show n ≠ 0 by omega) hd⟩
  have hb' : bad.card ≤ ∑ i ∈ range x, x / ((i+2)*(i+2)) := by
    refine (Finset.card_le_card hb).trans (Finset.card_biUnion_le.trans (Finset.sum_le_sum ?_))
    intro i _
    exact (Nat.card_multiples' x ((i+2)*(i+2))).le
  have hbR : (bad.card : ℝ) ≤ (x : ℝ)* (3/4) := calc
    (bad.card : ℝ) ≤ ((∑ i ∈ range x, x / ((i+2)*(i+2))) : ℕ) := by exact_mod_cast hb'
    _ = ∑ i ∈ range x, ((x / ((i+2)*(i+2)) : ℕ) : ℝ) := by push_cast; rfl
    _ ≤ ∑ i ∈ range x, (x : ℝ) * (1 / (((i : ℝ)+2)^2)) := by
      apply Finset.sum_le_sum
      intro i _
      have h := (Nat.cast_div_le (α := ℝ) (m := x) (n := (i+2)*(i+2)))
      simpa only [Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat, pow_two, mul_one_div] using h
    _ ≤ (x : ℝ)*(3/4) := by
      rw [← Finset.mul_sum]
      exact mul_le_mul_of_nonneg_left (reciprocal_sq_bound x) (by positivity)
  have hs := Finset.card_filter_add_card_filter_not (s := Icc 1 x) Squarefree
  have heq : (squarefreeUpTo x).card + bad.card = x := by
    simpa only [squarefreeUpTo, bad, Nat.card_Icc, Nat.add_sub_cancel] using hs
  have heqR : ((squarefreeUpTo x).card : ℝ) + (bad.card : ℝ) = (x : ℝ) := by exact_mod_cast heq
  linarith

noncomputable def sqfreeH (x : ℕ) : ℝ :=
  ∑ d ∈ squarefreeUpTo x, 1 / (d : ℝ)

private theorem squarefreeUpTo_mono {x y : ℕ} (h : x ≤ y) :
    squarefreeUpTo x ⊆ squarefreeUpTo y := by
  intro d hd
  rcases Finset.mem_filter.mp hd with ⟨hd, hs⟩
  rcases Finset.mem_Icc.mp hd with ⟨hd1, hdx⟩
  exact Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨hd1, hdx.trans h⟩, hs⟩

private theorem sqfreeH_mono {x y : ℕ} (h : x ≤ y) : sqfreeH x ≤ sqfreeH y := by
  unfold sqfreeH
  exact Finset.sum_le_sum_of_subset_of_nonneg (squarefreeUpTo_mono h)
    (fun _ _ _ => by positivity)

private theorem sqfreeH_eightstep (x : ℕ) (hx : 0 < x) :
    sqfreeH x + 1/8 ≤ sqfreeH (8*x) := by
  let B := squarefreeUpTo (8*x) \ squarefreeUpTo x
  have hsub : squarefreeUpTo x ⊆ squarefreeUpTo (8*x) :=
    squarefreeUpTo_mono (by omega)
  have hcard : B.card = (squarefreeUpTo (8*x)).card - (squarefreeUpTo x).card := by
    dsimp [B]
    rw [Finset.card_sdiff, Finset.inter_eq_left.mpr hsub]
  have hc1 : (squarefreeUpTo x).card ≤ x := by
    have h := Finset.card_le_card (Finset.filter_subset Squarefree (Icc 1 x))
    simpa [squarefreeUpTo, Nat.card_Icc] using h
  have hc2 := squarefreeUpTo_card_lower (8*x)
  have hcR : (B.card : ℝ) =
      ((squarefreeUpTo (8*x)).card : ℝ) - ((squarefreeUpTo x).card : ℝ) := by
    rw [hcard, Nat.cast_sub (Finset.card_le_card hsub)]
  have hB : (x : ℝ) ≤ (B.card : ℝ) := by
    have hc1R : ((squarefreeUpTo x).card : ℝ) ≤ (x : ℝ) := by exact_mod_cast hc1
    push_cast at hc2
    linarith
  have hBhar : (1:ℝ)/8 ≤ ∑ d ∈ B, 1 / (d : ℝ) := calc
    (1:ℝ)/8 = (x : ℝ) * (1/((8*x : ℕ):ℝ)) := by
      push_cast
      have hxR : (x:ℝ) ≠ 0 := by exact_mod_cast hx.ne'
      field_simp
    _ ≤ (B.card : ℝ) * (1/((8*x : ℕ):ℝ)) :=
      mul_le_mul_of_nonneg_right hB (by positivity)
    _ = ∑ _d ∈ B, (1/((8*x : ℕ):ℝ)) := by simp [nsmul_eq_mul]
    _ ≤ _ := by
      apply Finset.sum_le_sum
      intro d hd
      have hm := (Finset.mem_Icc.mp (Finset.mem_filter.mp (Finset.mem_sdiff.mp hd).1).1)
      exact one_div_le_one_div_of_le (by exact_mod_cast hm.1) (by exact_mod_cast hm.2)
  have hsum : (∑ d ∈ B, 1 / (d : ℝ)) + sqfreeH x = sqfreeH (8*x) :=
    Finset.sum_sdiff hsub
  linarith

private theorem sqfreeH_pow_eight (k : ℕ) : (k : ℝ)/8 ≤ sqfreeH (8^k) := by
  induction k with
  | zero =>
    simp only [Nat.cast_zero, zero_div]
    exact Finset.sum_nonneg (fun _ _ => by positivity)
  | succ k ih =>
    have hstep := sqfreeH_eightstep (8^k) (by positivity)
    rw [pow_succ', Nat.cast_succ]
    linarith

private theorem sqfreeH_le_selbergG (z : ℕ) : sqfreeH z ≤ selbergG z := by
  classical
  unfold sqfreeH squarefreeUpTo selbergG
  rw [Finset.sum_filter]
  apply Finset.sum_le_sum
  intro d hd
  split_ifs with hs
  · have hsR : ((μ d : ℤ) : ℝ)^2 = 1 := by
      exact_mod_cast ArithmeticFunction.moebius_sq_eq_one_of_squarefree hs
    rw [hsR]
    have hpos : (0 : ℝ) < d.totient := by
      exact_mod_cast Nat.totient_pos.mpr (Finset.mem_Icc.mp hd).1
    exact one_div_le_one_div_of_le hpos (by exact_mod_cast Nat.totient_le d)
  · positivity

theorem selbergG_log_eight_lower (z : ℕ) : (Nat.log 8 z : ℝ)/8 ≤ selbergG z := by
  by_cases hz : z = 0
  · subst z
    norm_num [selbergG]
  have hpow : 8 ^ Nat.log 8 z ≤ z := Nat.pow_log_le_self 8 hz
  exact (sqfreeH_pow_eight _).trans ((sqfreeH_mono hpow).trans (sqfreeH_le_selbergG z))

#print axioms squarefreeUpTo_card_lower
#print axioms selbergG_log_eight_lower
end Erdos393

