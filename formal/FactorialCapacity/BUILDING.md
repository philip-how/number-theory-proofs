# Factorial gap capacity (Lean 4)

The file [FactorialCapacity.lean](FactorialCapacity.lean) checks the finite arithmetic rigidity behind the [weighted capacity proof](../../proofs/factorial-many-row-shared-factors.md#a-stronger-cumulative-witness-criterion-and-iterated-logarithm-weights).

Replayed using Lean 4.29.0 and mathlib commit `8a178386ffc0f5fef0b77738bb5449d50efeea95`. In a checkout of that revision, copy the source to the mathlib root, install the matching toolchain and cached imports, then run:

```sh
lake exe cache get Mathlib/Data/Nat/Choose/Factorization.lean Mathlib/NumberTheory/PrimeCounting.lean Mathlib/Data/Nat/ModEq.lean Mathlib/Data/Int/ModEq.lean Mathlib/Data/Nat/Prime/Factorial.lean Mathlib/Algebra/Order/BigOperators/Group/Finset.lean
lake env lean FactorialCapacity.lean
```

The exact committed source was fetched and independently recompiled from the matching checkout, with exit code 0. All 21 printed axiom reports have no additional axioms beyond `propext`, `Classical.choice`, and `Quot.sound` (the mixed-transfer lemma needs just `propext`).

## Scope

- Factorization bounds on binomial coefficients; the sufficient integer inequality that forces a prime above a specified bound to divide an ascending factorial.
- Existence of an interval element divisible by a prime divisor of the interval product; the private-prime argument for products in nearby disjoint intervals.
- Reduced-product cancellation modulo the prime-power modulus; actual same-shift factorial-hit transfer and the mixed-shift transfer for natural shifts.
- Exact signed integer mixed-shift transfer, cancellation for equal rational shift ratios, and private-prime bucket rigidity with signed targets (equal rational ratios, even for different ordered pairs).
- The combined finite impossibility theorem for four actual factorial hits under explicit growth and reduced-product bounds; the finite injection into length buckets and the resulting cardinality inequality under the stated interval/disjointness hypotheses.

The asymptotic choice of real length buckets, prime-counting bound, logarithmic integrals and weighted density/counting limits are ordinary mathematical proofs in the cited note, not formalized here. The asymptotic summation over the fixed finite signed menu is in the ordinary proof; the finite signed ratio comparison and bucket obstruction itself are verified. This is not an end-to-end formalization of the weighted asymptotic theorem and does not prove fixed-shift squarefree infinitude.
