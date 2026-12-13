import UpperFinal
import ObstructionWork

namespace SquarefreeThreshold

/-- Squarefree witnesses in the obstruction satisfy the same admissibility
    requirement as the upper theorem: they avoid zero modulo each prime square. -/
theorem squarefreeRangeAdmissible (a : ℕ → ℕ) (ha : ∀ j, Squarefree (a j)) :
    Admissible (Set.range a) := by
  intro p hp
  refine ⟨0, pow_pos hp.pos _, ?_⟩
  intro b hb hr
  obtain ⟨j,rfl⟩ := hb
  exact (Nat.squarefree_iff_prime_squarefree.mp (ha j) p hp)
    (by simpa [pow_two] using Nat.dvd_of_mod_eq_zero hr)

/-- The matching sufficiency and obstruction at the exp(sqrt(j)) scale. -/
theorem sharpThreshold : SufficiencyTarget ∧ ObstructionTarget :=
  ⟨sharpUpper, ObstructionWork.obstructionTarget⟩

#print axioms squarefreeRangeAdmissible
#print axioms sharpThreshold

end SquarefreeThreshold
