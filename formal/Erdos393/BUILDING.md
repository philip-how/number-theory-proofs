# Erdős #393 in Lean

For all sufficiently large n, the minimum span is between n − ⌊log₂ n⌋ − ⌊log₂ ⌊log₂ n⌋⌋ − 4630 and n − 2, given classical abc. The threshold depends on the ABC bound. Lean states the lower bound by adding the logarithms and constant to the span.

- [`Erdos393.lean`](Erdos393.lean): the sharp interval statement and fixed-width finiteness.
- [`Erdos393/MinimumSpan.lean`](Erdos393/MinimumSpan.lean): the explicit least span, including the upper bound.
- [`Erdos393/ABCInterface.lean`](Erdos393/ABCInterface.lean): an adapter for the exact signature of OpenAI’s `abc.variants.lt_constant_mul`.

Run from this directory with [elan](https://github.com/leanprover/elan) installed:

```sh
lake update
lake exe cache get
lake build Erdos393
lake env lean Erdos393.lean
lake env lean Erdos393/ABCInterface.lean
lake env lean Erdos393/MinimumSpan.lean
```

Lean 4.29.0 and mathlib are pinned. A source build of mathlib also works if the cache is unavailable. The concluding `#print axioms` checks report only `propext`, `Classical.choice`, and `Quot.sound`. Classical abc is an **explicit theorem argument**, not a declared axiom. All steps of the reduction, including the finite Selberg sieve, are checked here. [OpenAI’s abc proof](https://github.com/openai/math/blob/main/preprints/The-abc-conjecture-December-11-2026/README.md) was [independently kernel-checked](https://math.mit.edu/~drew/abc/#classicalabc) on Lean 4.34.1. The upstream proof is not imported by this standalone build.

This is a formalization, not a priority claim for the bound. Compare [Peilin Liu’s mathematical note](https://github.com/peilinliu66-dev/number-theory-notes/blob/2409db4e768b599d7ddb98489daafa2c778f8679/JSP-000324.md), which gives the coefficient-one bound in prose, and [Liu’s separate Lean project](https://github.com/peilinliu66-dev/jsp-000324-lean). The small-factor argument uses a pairwise-gcd bound for radicals; the large-factor argument uses the Selberg sieve. The formalization was produced with AI assistance.
