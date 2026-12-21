# Rational marker inequality (Lean 4)

This file formalizes the **arithmetic** inequality (19) in [the factorial maximal-root note](../../proofs/factorial-maximal-root-asymptotic.md). It does not formalize the prime number theorem, the analytic carry asymptotics, an actual square-divisor exclusion beyond the marker, or the open fixed-shift squarefreeness problem.

The final theorem is `FactorialMarker.rational_marker_bound`. For a reduced rational packet (N/W^t=U/D), a nonzero integer absolute offset (a=|vp-uW|) with (4ale uW), and the positive leading size-marker hypothesis, it proves the integer inequality
[
 9\prod_{q\mid N,;q\,\mathrm{prime}}q\le16cYp^2.
]
No primality of (p) is needed for this arithmetic statement. The abstract theorem uses positive natural (c) for the absolute shift.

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
