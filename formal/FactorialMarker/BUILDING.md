# Rational marker inequality (Lean 4)

This file formalizes the **arithmetic** inequality (19) in [the factorial maximal-root note](../../proofs/factorial-maximal-root-asymptotic.md). It does not formalize the prime number theorem, the analytic carry asymptotics, an actual square-divisor exclusion beyond the marker, or the open fixed-shift squarefreeness problem.

The general theorem is `FactorialMarker.rational_marker_bound`; `FactorialMarker.factorial_rational_marker_bound` specializes it to `N=n!` and proves the radical is exactly the product of primes through `n`. For a reduced rational packet `N/W^t = U/D`, a nonzero integer absolute offset `a = |vp − uW|` with `4a ≤ uW`, and the positive leading size-marker hypothesis, it proves the integer inequality

`9 rad(N) ≤ 16 c Y p²`.

Here `rad(N)` is the product of the distinct prime divisors of `N`. No primality of `p` is needed for this arithmetic statement. The abstract theorem uses positive natural `c` for the absolute shift.

The supplementary theorem `FactorialMarker.zero_offset_size_barrier` proves that the strict size test cannot give an exclusion at an exact rational center `vp = uW` when `p` is prime and does not divide `N`. It proves the required inequality after clearing the denominator `p^e`, not a claim about cancellation-based enlarged tests.

## Reproduce

Lean 4.29.0, Mathlib commit `8a178386ffc0f5fef0b77738bb5449d50efeea95` (the same pin as the companion Erdős 393 project).

From a prepared checkout of the repository's `formal/Erdos393` Lake workspace with its dependencies available:

```sh
cd formal/Erdos393
lake env lean ../FactorialMarker/RationalMarker.lean
```

Alternatively check the file directly with `lake env lean /path/to/RationalMarker.lean` from a Mathlib checkout at the indicated commit.

## Verification

On 21 December 2026, the file was compiled successfully with Lean 4.29.0 against that exact Mathlib revision. The committed file was fetched back from GitHub and compiled again. Every theorem's `#print axioms` contains only the standard Lean axioms `propext`, `Quot.sound`, and, where needed, `Classical.choice`. No `sorry`, `admit`, or additional axioms are used. The full analytic asymptotics in the linked note remain conventional mathematical proofs, not Lean formalizations.
