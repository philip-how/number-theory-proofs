import Std

namespace FactorialOptimizedSpectralConstants

def Q : Nat := 10^12
def S : Nat := 10^16
def aShort : Nat := 1768285137239
def aLong : Nat := 1343606149682
def upperShort : Nat := 1768286
def upperLong : Nat := 1343607
def scaleUpper : Nat := 10^6

-- q = 84/25, A_short^8 = q^4 * 3/4, A_long^8 = q^4 / 12.
theorem short_lower_eighth : 4*25^4*aShort^8 < 3*84^4*Q^8 := by decide
theorem long_lower_eighth : 12*25^4*aLong^8 < 84^4*Q^8 := by decide
theorem short_upper_eighth : 3*84^4*scaleUpper^8 < 4*25^4*upperShort^8 := by decide
theorem long_upper_eighth : 84^4*scaleUpper^8 < 12*25^4*upperLong^8 := by decide

-- This is (A_short^2 + A_long^2 - 2)/(2(q-1)) < 5/8,
-- using the larger rational brackets.
theorem uniform_slope_bound :
    20*(upperShort^2+upperLong^2-2*scaleUpper^2) < 59*scaleUpper^2 := by decide

-- Lower fixed-point arithmetic for the first 20 terms of the atanh series.
def lowSeries (a b : Nat) : Nat :=
  (List.range 20).foldl (fun total j =>
    total + (2*S*a^(2*j+1))/((2*j+1)*b^(2*j+1))) 0

def lo2 : Nat := lowSeries 1 3
def lo3 : Nat := lo2 + lowSeries 1 5
def lo6 : Nat := 2*lo2 + lowSeries 1 5
def loQ : Nat := lo2 + lowSeries 17 67
def loQMinus : Nat := lo2 + lowSeries 9 109

theorem series_tail_bound : 3*S < 3^41 := by decide
theorem small_log2_upper : lo2+21 < 693148*10^10 := by decide
theorem small_log3_upper : lo3+42 < 1098613*10^10 := by decide
theorem small_log6_upper : lo6+63 < 1791760*10^10 := by decide
theorem small_logq_upper : loQ+42 < 1211942*10^10 := by decide
theorem small_logqm_lower : 858661*10^10 < loQMinus := by decide

-- Upper bound for budget(q) using logs at denominator 10^6,
-- expressed at denominator 59 * 10^6.
def budgetUpperNum : Int :=
  2*59*1211942 + 2*(84*1211942-59*858661) - 4830000*59

-- Doubled archimedean overhead
-- (2/3) log 2 + 1/500 + log 3 + 2 max(0,log 6+budget)
-- scaled by 3*59*10^6, using the preceding coarse log bounds.
def overheadUpperNum : Int :=
  2*59*693148 + 2000*3*59 + 3*59*1098613 +
  6*max 0 (59*1791760+budgetUpperNum)

theorem overhead_lt_381_over_100 :
    100*overheadUpperNum < 381*(3*59*1000000 : Int) := by decide

#print axioms short_lower_eighth
#print axioms long_lower_eighth
#print axioms short_upper_eighth
#print axioms long_upper_eighth
#print axioms uniform_slope_bound
#print axioms series_tail_bound
#print axioms small_log2_upper
#print axioms small_log3_upper
#print axioms small_log6_upper
#print axioms small_logq_upper
#print axioms small_logqm_lower
#print axioms overhead_lt_381_over_100

end FactorialOptimizedSpectralConstants
