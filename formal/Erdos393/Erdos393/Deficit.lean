import Erdos393.Endpoint

open Finset Nat
open scoped BigOperators

namespace Erdos393
local instance : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩

theorem div_two_le_v2_factorial (n : ℕ) : n / 2 ≤ padicValNat 2 n.factorial := by
  rw [padicValNat_factorial (show Nat.log 2 n < Nat.log 2 n + 2 by omega)]
  have hs : 1 ∈ Ico 1 (Nat.log 2 n + 2) := by simp
  simpa using (Finset.single_le_sum (f := fun k : ℕ => n / 2^k)
    (fun _ _ => Nat.zero_le _) hs)

theorem sharp_deficit_from_interval {n a b : ℕ} (s : Finset ℕ)
    (ha : 0 < a) (hab : a ≤ b) (hs : s ⊆ Icc a b)
    (hp : (∏ x ∈ s, x) = n.factorial) :
    n ≤ (b-a) + Nat.log 2 b + Nat.log 2 (Nat.log 2 b) + 4 := by
  let L := b+1-a
  let h := n-L
  let K := Nat.log 2 b
  have hv : padicValNat 2 h.factorial ≤ K := deficit_v2 s ha hab hs hp
  have hdiv : h / 2 ≤ K := (div_two_le_v2_factorial h).trans hv
  have hnat : h ≤ K + Nat.log 2 h + 1 := deficit_le_nested_log s ha hab hs hp
  have hl : L = b-a+1 := by dsimp [L]; omega
  suffices hle : h ≤ K + Nat.log 2 K + 3 by
    change n ≤ b-a+K+Nat.log 2 K+4
    dsimp [h] at hle
    omega
  by_cases hk : K = 0
  · rw [hk] at hdiv ⊢
    simp
    omega
  · have hK : K < 2^(Nat.log 2 K + 1) :=
      Nat.lt_pow_succ_log_self (by decide) K
    have hm : h < 2^(Nat.log 2 K + 3) := by
      rw [show Nat.log 2 K + 3 = (Nat.log 2 K + 1) + 2 by omega, pow_add]
      norm_num
      omega
    have hh : Nat.log 2 h < Nat.log 2 K + 3 :=
      Nat.log_lt_of_lt_pow' (by omega) hm
    omega

#print axioms sharp_deficit_from_interval
end Erdos393
