# Build the global factorial-comparator finite control lemmas

Standalone Lean 4.29.0, imports Std only. Run:

```sh
lean GlobalComparatorControl.lean
```

The kernel checks the signed deficit update, full-service identity when the new deficit is positive, and finite queue potential inequalities for small and all positive post-reset deficits. These support the counting argument in §4 of [the global comparator note](../../proofs/factorial-global-divisibility-comparators.md). In particular `all_busy_potential` bounds the total count of positive post-reset deficits times half the reset service capacity by the initial backlog plus twice the total large arrivals. No asymptotic, CRT, or theorem about factorial squarefreeness is claimed formalized.

Checked with Lean 4.29.0 at commit 98dc76e3c0a9b856c9b98726b713fb04fab16740, exit 0. All printed axiom dependencies are `propext` and `Quot.sound`; no `sorry` or `native_decide`.

Also run `lean GlobalComparatorBoundary.lean` for the four finite one-sided window lemmas used in §8. Checked on the same toolchain, exiting successfully with only `propext` and `Quot.sound`. The infinite adjacent-swap classification follows by the conventional argument in the note.
