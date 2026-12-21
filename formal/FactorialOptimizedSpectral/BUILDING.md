# Build the optimized factorial-spectral numerical constants

Run on Lean 4.29.0:

```sh
lean FactorialOptimizedSpectralConstants.lean
```

This standalone `Std`-only file verifies the eighth-power brackets for the two spectral weights, their joint slope bound, integer logarithm-series bounds, and the rational archimedean overhead comparison. Every checked theorem reports no axiom dependencies (Lean 4.29.0, commit 98dc76e3c0a9b856c9b98726b713fb04fab16740, exit 0).

The mathematical derivation of the real-log intervals from the convergent series, the local spectral optimization, global height application and tail argument are conventional mathematics in [the proof note](../../proofs/factorial-simple-primes-cyclic-spectral.md#optimized-local-jet-gains-and-a-uniform-smaller-cutoff-21-december). The full finite range is checked by the [separate exact-integer Python verifier](../../checks/factorial-optimized-spectral-cutoff.py), not formalized in this Lean file. No claim of a Lean proof of the full cutoff is made.
