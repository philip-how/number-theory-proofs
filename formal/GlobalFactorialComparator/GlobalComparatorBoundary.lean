import Std

namespace GlobalFactorialComparatorBoundary

-- m = n−1, B = (n−2)!, a = F_(n−1), r*a = F_n.
-- The previous window is [mB,(m+1)B] and the next [(m+1)mB,(m+2)mB].
theorem ratio_options (m B a r : Nat)
    (hm : 0 < m) (hB : 0 < B)
    (ha0 : m*B ≤ a) (ha1 : a ≤ (m+1)*B)
    (hb0 : (m+1)*(m*B) ≤ r*a) (hb1 : r*a ≤ (m+2)*(m*B)) :
    m ≤ r ∧ r ≤ m+2 := by
  constructor
  · by_cases h : m ≤ r
    · exact h
    · exfalso
      have hlt : r < m := by omega
      have hpos : 0 < (m+1)*B := Nat.mul_pos (by omega) hB
      have h1 := Nat.mul_le_mul_left r ha1
      have h2 := Nat.mul_lt_mul_of_pos_right hlt hpos
      have heq : m*((m+1)*B) = (m+1)*(m*B) := by ac_rfl
      omega
  · by_cases h : r ≤ m+2
    · exact h
    · exfalso
      have hlt : m+2 < r := by omega
      have h1 := Nat.mul_le_mul_left r ha0
      have h2 := Nat.mul_lt_mul_of_pos_right hlt (Nat.mul_pos hm hB)
      omega

theorem lower_ratio_forces_upper_previous (m B a : Nat)
    (hm : 0 < m) (ha1 : a ≤ (m+1)*B)
    (hb0 : (m+1)*(m*B) ≤ m*a) :
    a = (m+1)*B := by
  by_cases h : a = (m+1)*B
  · exact h
  · exfalso
    have hlt : a < (m+1)*B := by omega
    have h1 := Nat.mul_lt_mul_of_pos_left hlt hm
    have heq : m*((m+1)*B) = (m+1)*(m*B) := by ac_rfl
    omega

theorem upper_ratio_forces_exact_previous (m B a : Nat)
    (ha0 : m*B ≤ a)
    (hb1 : (m+2)*a ≤ (m+2)*(m*B)) :
    a = m*B := by
  by_cases h : a = m*B
  · exact h
  · exfalso
    have hlt : m*B < a := by omega
    have h1 := Nat.mul_lt_mul_of_pos_left hlt (by omega : 0 < m+2)
    omega

theorem strict_window_ratio_exact (m B a r : Nat)
    (hm : 0 < m) (hB : 0 < B)
    (ha0 : m*B ≤ a) (ha1 : a < (m+1)*B)
    (hb0 : (m+1)*(m*B) ≤ r*a) (hb1 : r*a < (m+2)*(m*B)) :
    r = m+1 := by
  have h := ratio_options m B a r hm hB ha0 (by omega) hb0 (by omega)
  have hlow : r ≠ m := by
    intro hEq
    subst r
    have heq := lower_ratio_forces_upper_previous m B a hm (by omega) hb0
    omega
  have hhigh : r ≠ m+2 := by
    intro hEq
    rw [hEq] at hb1
    have he := upper_ratio_forces_exact_previous m B a ha0 (by omega)
    rw [he] at hb1
    omega
  omega

#print axioms ratio_options
#print axioms lower_ratio_forces_upper_previous
#print axioms upper_ratio_forces_exact_previous
#print axioms strict_window_ratio_exact

end GlobalFactorialComparatorBoundary
