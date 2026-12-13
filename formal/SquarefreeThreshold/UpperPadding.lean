import PrimeSetup

open Finset

namespace SquarefreeThreshold

/-- The finite-shift statement only needs a proof in the explicit large
parameter regime; padding a bound on a finite set does not alter the set. -/
theorem finiteShiftOfAboveThreshold
    (hLarge : ∀ s H : ℕ, 2 ≤ s → 64 * Real.log 4 ≤ Real.log (s : ℝ) → 2 ≤ H →
      Real.exp (10000 * Real.sqrt s) ≤ (H : ℝ) →
      ∀ B : Finset ℕ, B.card ≤ s → (∀ b ∈ B, b < H) → Admissible (B : Set ℕ) →
      ∃ t : ℕ, H ≤ 2*t ∧ t < H ∧ ∀ b ∈ B, Squarefree (t+b)) :
    FiniteShiftSieveTarget := by
  let s₀ : ℕ := 4^64
  have h₀ : 2 ≤ s₀ := by norm_num [s₀]
  refine ⟨10000 * Real.sqrt (s₀:ℝ), ?_, ?_⟩
  · have hh : 0 < (s₀:ℝ) := by exact_mod_cast (show 0 < s₀ by omega)
    positivity
  · intro s H hs hH B hB hbelow had
    let s' := max s s₀
    have hs' : 2 ≤ s' := h₀.trans (le_max_right s s₀)
    have hlogs : 64 * Real.log 4 ≤ Real.log (s':ℝ) :=
      Analytic.logFromFixedThreshold s' (le_max_right s s₀)
    have hH' : Real.exp (10000*Real.sqrt (s':ℝ)) ≤ (H:ℝ) :=
      (Analytic.clearFixedSmallRange s s₀ hs (by omega)).trans hH
    exact hLarge s' H hs' hlogs (PrimeSetup.heightAtLeastTwo hs' hH') hH'
      B (hB.trans (le_max_left s s₀)) hbelow had

theorem sufficiencyOfAboveThreshold
    (hLarge : ∀ s H : ℕ, 2 ≤ s → 64 * Real.log 4 ≤ Real.log (s : ℝ) → 2 ≤ H →
      Real.exp (10000 * Real.sqrt s) ≤ (H : ℝ) →
      ∀ B : Finset ℕ, B.card ≤ s → (∀ b ∈ B, b < H) → Admissible (B : Set ℕ) →
      ∃ t : ℕ, H ≤ 2*t ∧ t < H ∧ ∀ b ∈ B, Squarefree (t+b)) :
    SufficiencyTarget :=
  sufficiencyOfFiniteShiftSieve (finiteShiftOfAboveThreshold hLarge)

#print axioms finiteShiftOfAboveThreshold
#print axioms sufficiencyOfAboveThreshold

end SquarefreeThreshold
