import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Tactic

open Nat Finset

namespace Erdos393

theorem interval_multiples {u v r : ℕ} (huv : u ≤ v) :
    ((Ioc u v).filter (fun x => r ∣ x)).card = v/r-u/r := by
  let V := (range (v+1)).filter (fun x => x ≠ 0 ∧ r∣x)
  let U := (range (u+1)).filter (fun x => x ≠ 0 ∧ r∣x)
  have hsub : U ⊆ V := by
    intro x hx
    simp only [U,V,Finset.mem_filter,Finset.mem_range] at hx ⊢
    omega
  have he : (Ioc u v).filter (fun x => r ∣ x) = V \ U := by
    ext x
    simp only [V,U,Finset.mem_filter,Finset.mem_range,Finset.mem_Ioc,Finset.mem_sdiff]
    omega
  rw [he,Finset.card_sdiff_of_subset hsub]
  exact congrArg₂ (·-·) (Nat.card_multiples' v r) (Nat.card_multiples' u r)

theorem interval_multiples_error {u v r : ℕ} (huv : u ≤ v) (hr : 0 < r) :
    |(((Ioc u v).filter (fun x => r ∣ x)).card : ℝ) - ((v:ℝ)-u)/r| ≤ 1 := by
  rw [interval_multiples huv, Nat.cast_sub (Nat.div_le_div_right huv)]
  have hru : ((u/r:ℕ) : ℝ)*r + (u%r:ℕ) = (u:ℝ) := by
    exact_mod_cast (by simpa [Nat.mul_comm, Nat.add_comm] using Nat.mod_add_div u r : u/r*r+u%r=u)
  have hrv : ((v/r:ℕ) : ℝ)*r + (v%r:ℕ) = (v:ℝ) := by
    exact_mod_cast (by simpa [Nat.mul_comm, Nat.add_comm] using Nat.mod_add_div v r : v/r*r+v%r=v)
  have hrr : (0:ℝ)<r := by exact_mod_cast hr
  have h (x : ℕ) : (0:ℝ) ≤ (x%r:ℕ) ∧ ((x%r:ℕ):ℝ) < r := by
    constructor
    · positivity
    · exact_mod_cast Nat.mod_lt x hr
  have he : ((v/r:ℕ):ℝ) - ((u/r:ℕ):ℝ) - ((v:ℝ)-u)/r =
      (((u%r:ℕ):ℝ)-((v%r:ℕ):ℝ))/r := by
    field_simp
    linarith [hru,hrv]
  rw [he, abs_le, le_div_iff₀ hrr, div_le_iff₀ hrr]
  constructor <;> linarith [h u,h v]

#print axioms interval_multiples_error
end Erdos393
