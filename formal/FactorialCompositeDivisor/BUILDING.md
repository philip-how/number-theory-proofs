# Build the factorial composite-divisor constant certificate

This standalone Lean 4.29.0 file imports Std only, no Mathlib. Run:

```sh
lean FactorialCompositeDivisorCertificate.lean
```

The file checks the entire finite table of composition-factorial sums, the agreement with the defining recursion for every required index, denominator divisibility, all three scaled integer upper bounds for the contributions to the constant, and their combined bound below 0.538. The checked lemmas are the finite numerical part of [the analytic proof](../../proofs/factorial-composite-divisor-count.md#3-the-higher-least-prime-region-and-an-explicit-limsup-constant). The prime-number-theorem limit, factorial fibre estimate, simplex integral identities and alternating-series upper estimates remain conventional proofs. This is not a Lean formalization of the asymptotic counting theorem or a solution of Erdős #1073.

Checked on 21 December 2026 with Lean 4.29.0 (98dc76e3c0a9b856c9b98726b713fb04fab16740). All printed axiom lists are empty or subsets of the standard axioms `propext`, `Quot.sound`. No `sorry` or `native_decide`. The separate [Python exact-rational certificate](../../checks/factorial-composite-divisor-bound.py) also ran successfully, certifying an upper bound 0.5379600390232555 (displayed rounded).
