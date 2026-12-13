import Erdos393.SizeControl

open Finset Nat
open scoped BigOperators

namespace Erdos393

noncomputable def roughCount (n b z : ℕ) : ℕ := by
  classical
  exact
  ((Icc (b-n+1) b).filter (fun x => ¬ ∃ p ∈ (Icc 1 z).filter Nat.Prime, p ∣ x)).card

theorem card_deficit_le_rough_add {n a b : ℕ} (s : Finset ℕ) (z : ℕ)
    (hn : 2 ≤ n) (ha : 0 < a) (hab : a ≤ b) (hw : b-a < n)
    (hs : s ⊆ Icc a b) (hprod : (∏ x ∈ s, x) = n.factorial) :
    n-s.card ≤ roughCount n b z + z * Nat.log 2 b := by
  classical
  let I := Icc (b-n+1) b
  let S := I \ s
  let P := (Icc 1 z).filter Nat.Prime
  let A := I.filter (fun x => ¬ ∃ p ∈ P, p ∣ x)
  let B := P.biUnion (fun p => S.filter (fun x => p ∣ x))
  have hb := max_ge_index s hn ha hs hprod
  have hsub : s ⊆ I := by
    intro x hx
    have hh := Finset.mem_Icc.mp (hs hx)
    exact Finset.mem_Icc.mpr (by omega)
  have hcard : I.card = n := by
    dsimp [I]
    rw [Nat.card_Icc]
    omega
  have hS : S.card = n-s.card := by dsimp [S]; rw [Finset.card_sdiff_of_subset hsub,hcard]
  have hSsub : S ⊆ A ∪ B := by
    intro x hx
    have hxI : x ∈ I := (Finset.mem_sdiff.mp hx).1
    by_cases h : ∃ p ∈ P, p ∣ x
    · rcases h with ⟨p,hp,hxp⟩
      apply Finset.mem_union_right
      exact Finset.mem_biUnion.mpr ⟨p,hp,Finset.mem_filter.mpr ⟨hx,hxp⟩⟩
    · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hxI,h⟩)
  have hB : B.card ≤ z * Nat.log 2 b := by
    calc
      B.card ≤ ∑ p ∈ P, (S.filter (fun x => p ∣ x)).card := Finset.card_biUnion_le
      _ ≤ ∑ p ∈ P, Nat.log 2 b := by
        apply Finset.sum_le_sum
        intro p hp
        have hprime : p.Prime := (Finset.mem_filter.mp hp).2
        exact (omissions_multiples_le_log s hn ha hab hw hs hprod hprime).trans
          (Nat.log_anti_left (by decide) hprime.two_le)
      _ = P.card * Nat.log 2 b := by simp
      _ ≤ z * Nat.log 2 b := by
        apply Nat.mul_le_mul_right
        exact (Finset.card_filter_le _ _).trans_eq (by rw [Nat.card_Icc]; omega)
  calc
    _ = S.card := hS.symm
    _ ≤ (A ∪ B).card := Finset.card_le_card hSsub
    _ ≤ A.card + B.card := Finset.card_union_le _ _
    _ ≤ _ := by simpa [A, roughCount, I, P] using Nat.add_le_add_left hB A.card

#print axioms card_deficit_le_rough_add
end Erdos393
