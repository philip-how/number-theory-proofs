import Erdos393.WeightExplicit
import Erdos393.WeightMoment

open Nat Finset

namespace Erdos393

theorem selberg_rough_bound {n b z : ℕ} (hb : n ≤ b) (hz : 1 ≤ z) :
    (roughCount n b z : ℝ) ≤ (n:ℝ)/selbergG z + (z:ℝ)^6 := by
  calc
    _ ≤ ∑ x ∈ Ioc (b-n) b, (∑ d ∈ (Icc 1 z).filter (fun d => d∣x), selbergW z d)^2 :=
      rough_le_selberg_moment hb hz _ (selbergW_one hz)
    _ ≤ ((b:ℝ)-(↑(b-n:ℕ):ℝ)) *
        (∑ a ∈ Icc 1 z, ∑ c ∈ Icc 1 z, selbergW z a*selbergW z c/(a.lcm c:ℝ)) +
      (z:ℝ)^2*((z:ℝ)^2)^2 :=
      selberg_moment_bound (Nat.sub_le b n) hz _ _ (sq_nonneg _) (fun _ => selbergW_abs_le hz)
    _ = _ := by
      rw [selbergW_energy hz, Nat.cast_sub hb]
      ring

#print axioms selberg_rough_bound
end Erdos393
