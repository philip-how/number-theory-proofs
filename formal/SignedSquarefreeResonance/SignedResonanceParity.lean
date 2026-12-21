import Std
namespace SignedSquarefreeResonance

def pairAcc (t D z : Int) : List Int → Int × Int
  | [] => (1,0)
  | A::as =>
    let (u,b) := pairAcc t D z as
    (u*A-D*z*z*b, u+b*A+t*z*b)

theorem step_first_odd (u b A D z : Int)
    (hu : u % 2 = 1) (hA : A % 2 = 1) (hz : z % 2 = 0) :
    (u*A-D*z*z*b) % 2 = 1 := by
  simp [Int.sub_emod, Int.mul_emod, hu, hA, hz]

theorem step_second_parity (u b A t z : Int)
    (hu : u % 2 = 1) (hA : A % 2 = 1) (hz : z % 2 = 0) :
    (u+b*A+t*z*b) % 2 = (b+1)%2 := by
  simp [Int.add_emod, Int.mul_emod, hu, hA, hz]
  omega

theorem acc_parity (t D z : Int) (hz : z%2=0) (xs : List Int)
    (hodd : ∀ A ∈ xs, A%2=1) :
    (pairAcc t D z xs).1%2=1 ∧
    (pairAcc t D z xs).2%2=(xs.length : Int)%2 := by
  induction xs with
  | nil => simp [pairAcc]
  | cons A as ih =>
    have hA := hodd A (by simp)
    have hAs : ∀ B ∈ as, B%2=1 := by
      intro B hB
      exact hodd B (by simp [hB])
    have ha := ih hAs
    constructor
    · simp only [pairAcc]
      exact step_first_odd _ _ _ D z ha.1 hA hz
    · simp only [pairAcc]
      have ss := step_second_parity (pairAcc t D z as).1
        (pairAcc t D z as).2 A t z ha.1 hA hz
      rw [ss]
      simp only [List.length_cons, Int.natCast_add, Int.natCast_one]
      omega

theorem odd_pair_coefficient_nonzero (t D z : Int) (hz : z%2=0)
    (hz0 : z ≠ 0) (xs : List Int) (hodd : ∀ A ∈ xs, A%2=1)
    (hcount : (xs.length : Int)%2=1) :
    z*(pairAcc t D z xs).2 ≠ 0 := by
  have hb := (acc_parity t D z hz xs hodd).2
  rw [hcount] at hb
  intro hm
  have hzero := Int.mul_eq_zero.mp hm
  rcases hzero with h | h
  · exact hz0 h
  · rw [h] at hb
    omega


def mulQ (t D : Int) (p q : Int × Int) : Int × Int :=
  (p.1*q.1-D*p.2*q.2, p.1*q.2+p.2*q.1+t*p.2*q.2)

theorem pair_step_exact (t D z A u b : Int) :
    mulQ t D (u,z*b) (A,z) =
    (u*A-D*z*z*b, z*(u+b*A+t*z*b)) := by
  simp [mulQ, Int.mul_add, Int.mul_comm,
    Int.mul_left_comm]

theorem pair_factor (t D h i : Int) :
    mulQ t D (-i,1) (-(h-1-i),1) =
    (-D+i*(h-1-i), t-h+1) := by
  simp only [mulQ, Int.mul_one, Int.one_mul, Prod.mk.injEq]
  constructor
  · rw [Int.neg_mul, Int.mul_neg, Int.neg_neg]
    omega
  · omega

theorem both_gaps_multiple_four (h l t : Int) (hh : 0<h) (hl : 0<l)
    (he : h%2=0) (le : l%2=0)
    (left_center : h%4=2 → t=h-1)
    (right_center : l%4=2 → t= -l-1)
    (combined_center : (h+l)%4=2 → t+2*l=h+l-1) :
    h%4=0 ∧ l%4=0 := by
  have hc : h%4=0 ∨ h%4=2 := by omega
  have lc : l%4=0 ∨ l%4=2 := by omega
  rcases hc with hc|hc <;> rcases lc with lc|lc
  · exact ⟨hc,lc⟩
  · have hr := right_center lc
    have hs : (h+l)%4=2 := by omega
    have hcl := combined_center hs
    omega
  · have ht := left_center hc
    have hs : (h+l)%4=2 := by omega
    have hcl := combined_center hs
    omega
  · have ht := left_center hc
    have hr := right_center lc
    omega


def pairProd (t D z : Int) : List Int → Int × Int
  | [] => (1,0)
  | A::as => mulQ t D (pairProd t D z as) (A,z)

theorem pair_prod_eq (t D z : Int) (xs : List Int) :
    pairProd t D z xs = ((pairAcc t D z xs).1,z*(pairAcc t D z xs).2) := by
  induction xs with
  | nil => simp [pairProd,pairAcc]
  | cons A as ih =>
    simp only [pairProd,pairAcc,ih]
    exact pair_step_exact t D z A _ _

theorem odd_pair_rational_forces_center (t D z : Int) (hz : z%2=0)
    (xs : List Int) (hodd : ∀ A ∈ xs, A%2=1)
    (hcount : (xs.length : Int)%2=1) (hp : (pairProd t D z xs).2=0) :
    z=0 := by
  by_cases hz0 : z=0
  · exact hz0
  · have h := odd_pair_coefficient_nonzero t D z hz hz0 xs hodd hcount
    rw [pair_prod_eq] at hp
    exact False.elim (h hp)

theorem odd_pair_constant (D h i : Int) (hD : D%2=1) (hh : h%2=0) :
    (-D+i*(h-1-i))%2=1 := by
  have hc : i%2=0 ∨ i%2=1 := by omega
  have hn : ¬ (2:Int) ∣ D := by omega
  rcases hc with hc|hc <;>
    simp [Int.add_emod,Int.sub_emod,Int.neg_emod,Int.mul_emod,hD,hh,hc,hn]


theorem no_two_squarefree_descents (a b c : Nat)
    (ha:a≤1) (hb:b≤1) (hc:c≤1) : ¬(c<b ∧ b<a) := by omega

theorem four_consecutive_contains_multiple_four (w : Int) :
    w%4=0 ∨ (w+1)%4=0 ∨ (w+2)%4=0 ∨ (w+3)%4=0 := by omega

#print axioms no_two_squarefree_descents
#print axioms four_consecutive_contains_multiple_four
#print axioms odd_pair_constant
#print axioms pair_prod_eq
#print axioms odd_pair_rational_forces_center
#print axioms pair_step_exact
#print axioms pair_factor
#print axioms both_gaps_multiple_four
#print axioms acc_parity
#print axioms odd_pair_coefficient_nonzero
end SignedSquarefreeResonance
