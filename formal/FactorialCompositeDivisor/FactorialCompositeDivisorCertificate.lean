import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace FactorialCompositeDivisorBound

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fac n

-- A finite table of sums of products of factorials over weak compositions.
-- Kernel checks below validate its base row and every recurrence entry used.
def table : List (List Nat) := [
  [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [1, 1, 2, 6, 24, 120, 720, 5040, 40320, 362880, 3628800, 39916800, 479001600, 6227020800, 87178291200, 1307674368000, 20922789888000],
  [1, 2, 5, 16, 64, 312, 1812, 12288, 95616, 840960, 8254080, 89441280, 1060369920, 13649610240, 189550368000, 2824077312000, 44927447040000],
  [1, 3, 9, 31, 126, 606, 3428, 22572, 170856, 1467432, 14123808, 150644448, 1763377344, 22466496960, 309371685120, 4577183527680, 72390548206080],
  [1, 4, 14, 52, 217, 1040, 5768, 36992, 272584, 2285184, 21550656, 226071744, 2611146384, 32911082496, 449243785728, 6598780563456, 103734755882496],
  [1, 5, 20, 80, 345, 1661, 9090, 56990, 409360, 3349520, 30929312, 318859680, 3631497360, 45258173520, 612173210400, 8925038762976, 139434910934400],
  [1, 6, 27, 116, 519, 2526, 13721, 84432, 592296, 4731544, 42758172, 432881472, 4857994864, 59832158112, 801641711088, 11597177799936, 180025033234176]
]

def comp (k m : Nat) : Nat := (table.getD k []).getD m 0

theorem comp_base :
    (List.range 17).all (fun m => comp 0 m == (if m=0 then 1 else 0)) = true := by decide

theorem comp_recurrence :
    (List.range 6).all (fun k => (List.range 17).all (fun m =>
      comp (k+1) m == (List.range (m+1)).foldl
        (fun acc a => acc + fac a * comp k (m-a)) 0)) = true := by decide

-- The table recurrence agrees with the defining composition recursion
-- throughout the finite rectangle used by the certificate.
def compositionFactorials : Nat → Nat → Nat
  | 0, m => if m = 0 then 1 else 0
  | k+1, m => (List.range (m+1)).foldl
      (fun acc a => acc + fac a * compositionFactorials k (m-a)) 0

theorem foldl_congr_members (l : List Nat) (f g : Nat → Nat → Nat)
    (h : ∀ a ∈ l, ∀ acc, f acc a = g acc a) (acc : Nat) :
    l.foldl f acc = l.foldl g acc := by
  induction l generalizing acc with
  | nil => rfl
  | cons a l ih =>
    simp only [List.foldl_cons]
    rw [h a (by simp) acc]
    apply ih
    intro b hb z
    exact h b (by simp [hb]) z

theorem comp_correct (k m : Nat) (hk : k ≤ 6) (hm : m ≤ 16) :
    comp k m = compositionFactorials k m := by
  induction k generalizing m with
  | zero =>
    rw [compositionFactorials]
    exact beq_iff_eq.mp ((List.all_eq_true.mp comp_base) m
      (List.mem_range.mpr (by omega)))
  | succ k ih =>
    have hrow := (List.all_eq_true.mp comp_recurrence) k
      (List.mem_range.mpr (by omega))
    have hentry := beq_iff_eq.mp ((List.all_eq_true.mp hrow) m
      (List.mem_range.mpr (by omega)))
    rw [hentry, compositionFactorials]
    apply foldl_congr_members
    intro a ha acc
    rw [ih (m-a) (by omega) (by omega)]

-- A common denominator for terms (k+C) C^(m+k-1)/(k!(m+k-1)!), C=3/5.
def D : Nat := 5^22 * fac 6 * fac 21

def den (k m : Nat) : Nat := 5^(m+k) * fac k * fac (m+k-1)

def term (k m : Nat) : Nat :=
  (5*k+3)*3^(m+k-1)*comp k m*(D / den k m)

def signedTerm (k m : Nat) : Int :=
  if m % 2 = 0 then Int.ofNat (term k m) else -(Int.ofNat (term k m))

def sumFor (k : Nat) : Int :=
  (List.range 17).foldl (fun a m => a + signedTerm k m) 0

def sumNumerator : Int :=
  (List.range 4).foldl (fun a j => a + sumFor (j+3)) 0

-- Check divisibility of the common denominator for all evaluated terms.
theorem common_denominator :
    (List.range 4).all (fun j => (List.range 17).all
      (fun m => D % den (j+3) m == 0)) = true := by decide

theorem simplex_sum_bound :
    sumNumerator * 1000000 < Int.ofNat (67957 * D) := by decide

-- ln(8/5) = 2 atanh(3/13), with twelve terms and the geometric tail.
def logD : Nat := 13^25 * fac 25 * 160
def logDen (j : Nat) : Nat := 13^(2*j+1) * (2*j+1)
def logNum (j : Nat) : Nat := 2*3^(2*j+1)*(logD / logDen j)
def logTailDen : Nat := 13^25 * 25 * 160
def logTailNum : Nat := 2*3^25*169*(logD / logTailDen)
def logUpperNum : Nat :=
  (List.range 12).foldl (fun a j => a + logNum j) 0 + logTailNum

theorem log_common_denominator :
    ((List.range 12).all (fun j => logD % logDen j == 0)) = true ∧
      logD % logTailDen = 0 := by decide

theorem log_upper_bound : logUpperNum * 1000000 < 470004 * logD := by decide

-- Ratio of consecutive crude tail terms is <1/50 for k>=7;
-- its first bound is (38/8)*(3/5)^6/(7!*6!), multiplied by 50/49.
theorem tail_ratio_bound : 129*50 < (10640 : Nat) := by decide
theorem tail_upper_bound :
    38*3^6*50*1000000000 < 63*(5^6*fac 7*fac 6*8*49) := by decide

-- Combine the three convenient rational upper bounds at denominator 10^9.
theorem combined_bound :
    470004000 + 67957000 + 63 < (538000000 : Nat) := by decide

#print axioms comp_base
#print axioms comp_recurrence
#print axioms comp_correct
#print axioms common_denominator
#print axioms simplex_sum_bound
#print axioms log_common_denominator
#print axioms log_upper_bound
#print axioms tail_ratio_bound
#print axioms tail_upper_bound
#print axioms combined_bound

end FactorialCompositeDivisorBound
