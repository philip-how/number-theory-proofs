# Rational and signed marker inequalities (Lean 4)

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

## Signed remainder verification

Two additional files formalize the arithmetic parts of the signed extension in the note:

- [SignedRemainder.lean](SignedRemainder.lean) proves the signed binomial tail recurrence, its exact finite-sum identity, the lower and upper inequalities in (20) for both offset signs, homogeneous common-factor cancellation, and the exact strict-threshold sign and magnitude criterion. The lower sign bound is proved via Pascal recurrence rather than integration.
- [FactorialSignedMarker.lean](FactorialSignedMarker.lean) combines the arithmetic radical-divisibility theorem with those signed lemmas. The main theorem, `FactorialMarker.factorial_unrestricted_signed_marker`, proves the conclusion of (21) directly for the signed rational factorial packet, including arbitrary overpacking and the common denominator cancellation. The reduced companion theorem dispenses with the common-factor step. The additional `factorial_signed_owner_dvd` theorem checks the forward divisibility `p^e ∣ n!+c → p^e ∣ C+B`, via `omitted_truncated_remainder_dvd`.

The checked inequality is the integer form with denominators cleared:

\[8|c|p^2|C+B| < 3\operatorname{rad}(n!)p^e G_1G_2 \ \Longrightarrow\ CB<0,\quad |B|<2|C|,\quad 2|C|<3|B|,\]

where \(C=cDu^t,\ B=U S\), \(S\) is the actual truncated binomial sum, and \(G_1,G_2\) are as defined in the note. The theorem is about the strict size test; it does **not** assume primality or prove squarefreeness. The subsequent classical-abc asymptotic lower bounds (23)–(26), mixed-packet extension, and conditional Pell construction remain conventional proofs, not Lean formalizations in these files.

To reproduce all three modules in the prepared Lake workspace:

```sh
cd formal/Erdos393
root=../FactorialMarker
lake env lean -R "$root" -o "$root/RationalMarker.olean" "$root/RationalMarker.lean"
lake env lean -R "$root" -o "$root/SignedRemainder.olean" "$root/SignedRemainder.lean"
LEAN_PATH="$root" lake env lean -R "$root" "$root/FactorialSignedMarker.lean"
```

The same commands work from the indicated Mathlib checkout with `root` set to the path containing the three source files. On 21 December 2026 all three modules compiled against Lean 4.29.0 and the exact Mathlib pin above. The newly committed signed source files were fetched back and compiled again. Every checked declaration reports only standard Lean axioms; the signed files contain no `sorry` or `admit`.
