import Erdos393.Finalize
import Erdos393.GLower

/-!
# Erdős problem 393: a sharp eventual pointwise lower bound

The only number-theoretic premise in the theorem is the displayed exponent-two ABC
estimate. The stronger classical ABC hypothesis implies that estimate. All
interval, valuation, and finite Selberg sieve ingredients are proved in Lean.
-/

namespace Erdos393

/-- Sharp eventual pointwise width bound, assuming just the exponent-two ABC estimate. -/
theorem sharp_pointwise393_of_abcAtTwo (hABC : ABCAtTwo393) : Pointwise393Bound :=
  sharp_pointwise393_of_abcAtTwo_of_selbergG hABC selbergG_log_eight_lower

/-- In particular, classical ABC implies the sharp eventual bound for Erdős 393. -/
theorem sharp_pointwise393_of_classicalABC (hABC : ClassicalABC393) : Pointwise393Bound :=
  sharp_pointwise393_of_abcAtTwo hABC.atTwo

/-- Classical ABC implies that the minimum span tends to infinity (Erdős 393). -/
theorem erdos393_of_classicalABC (hABC : ClassicalABC393) : FixedWidth393 :=
  fixedWidth393_of_pointwise (sharp_pointwise393_of_classicalABC hABC)

#print axioms sharp_pointwise393_of_abcAtTwo
#print axioms sharp_pointwise393_of_classicalABC
#print axioms erdos393_of_classicalABC

end Erdos393
