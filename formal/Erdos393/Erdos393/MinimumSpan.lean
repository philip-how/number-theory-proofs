import Erdos393
import Mathlib.Data.Nat.Lattice

open scoped BigOperators
open Filter

namespace Erdos393

/-- Widths of integer intervals containing at least two distinct positive
factors whose product is the given factorial. -/
def spans (n : ℕ) : Set ℕ :=
  {m | ∃ (s : Finset ℕ) (a b : ℕ), 2 ≤ s.card ∧ 0 < a ∧ a ≤ b ∧
      s ⊆ Finset.Icc a b ∧ (∏ x ∈ s, x) = n.factorial ∧ m = b-a}

/-- The least possible width, for n ≥ 3. Taking the least enclosing interval
makes this the same as minimizing the maximum minus the minimum factor. -/
noncomputable def minimumSpan (n : ℕ) : ℕ := sInf (spans n)

lemma standard_span_mem {n : ℕ} (hn : 3 ≤ n) : n-2 ∈ spans n := by
  refine ⟨Finset.Icc 2 n, 2, n, ?_, by decide, by omega, subset_rfl, ?_, rfl⟩
  · rw [Nat.card_Icc]
    omega
  · have hset : Finset.Icc 2 n = Finset.Ico 2 (n+1) := by
      ext x
      simp
    rw [hset, ← Finset.prod_Ico_id_eq_factorial]
    have hh := Finset.prod_Ico_consecutive (fun x : ℕ ↦ x)
      (show 1 ≤ 2 by decide) (show 2 ≤ n+1 by omega)
    simpa using hh

theorem minimumSpan_upper {n : ℕ} (hn : 3 ≤ n) : minimumSpan n ≤ n-2 :=
  Nat.sInf_le (standard_span_mem hn)

theorem minimumSpan_sharp_of_classicalABC (abc : ClassicalABC393) :
    ∃ C : ℕ, ∀ᶠ n : ℕ in atTop,
      n ≤ minimumSpan n + Nat.log 2 n + Nat.log 2 (Nat.log 2 n) + C
      ∧ minimumSpan n ≤ n-2 := by
  obtain ⟨C, hC⟩ := sharp_pointwise393_of_classicalABC abc
  refine ⟨C, ?_⟩
  filter_upwards [hC, eventually_ge_atTop (3 : ℕ)] with n h hn
  obtain ⟨s,a,b,hcard,ha,hab,hsub,hprod,hm⟩ :=
    Nat.sInf_mem (show (spans n).Nonempty from ⟨n-2, standard_span_mem hn⟩)
  have hmin : minimumSpan n = b-a := hm
  exact ⟨by rw [hmin]; exact h s a b hcard ha hab hsub hprod, minimumSpan_upper hn⟩

#print axioms minimumSpan_sharp_of_classicalABC
end Erdos393
