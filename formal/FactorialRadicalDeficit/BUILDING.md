# Effective rational abc consequences for shifted factorials (Lean 4)

Source: [FactorialRadicalDeficit.lean](FactorialRadicalDeficit.lean). This file formalizes the positive-shift specialization of the [sharper effective radical-deficit theorem](../../proofs/factorial-radical-deficit-checked-abc.md#sharper-effective-rate-from-the-checked-three-level-rational-bound), including its leading coefficient and consequences for arbitrary composite higher-power divisors, valuation-one prime mass, repeated-factor mass and the odd-valuation kernel.

**Input and scope.** `RationalAbc` is an explicit *hypothesis*, not an axiom declared in this file. Its statement matches the checked rational abc theorem of Alpöge–Anonymous–Claude, as given in [AbcInequalityRationals.lean](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean). Andrew Sutherland's [independent verification, row 2](https://math.mit.edu/~drew/alpoge-anon-claude/) checks the external proof on Lean 4.34.1. This companion formalization uses Lean 4.29.0 and does not import or re-prove that large proof development. The hypotheses are passed to the derived theorems explicitly.

Definitions: `radN` is the product of the distinct prime factors, `deficitN m = m / radN m`, `onceN` is the product of valuation-one primes, and `kernelN` is the product of primes of odd valuation. The file includes the exact equality between `m/onceN m` and the product of the full prime powers with valuation at least two.

Principal theorem names in namespace `FactorialRadicalDeficit`:

- `rational_abc_factorial_deficit_bound` and `rational_abc_factorial_power_bound`: the natural integer inequalities with the explicit triple-exponential multiplier `tower 3 (12*j+90)`; the latter covers any composite higher-power divisor `d^h | n!+c`.
- `rational_abc_factorial_log_deficit_explicit`: a parameter-free finite bound. For positive `c`, `n > 1` and `log log n ≥ 92 log 2`, it proves
  \[\log D\le\frac{\log(n!+c)}{(\log\log n)/(12\log2)-7}+n\log4+2\log c+\sqrt n,\]
  where \(D=(n!+c)/\operatorname{rad}(n!+c)\). The floor-index choice and the exact double-level cutoff are part of the checked proof.
- `rational_abc_factorial_radical_deficit_rate`: the eventual form of the improved coefficient, i.e. for every fixed positive integer `c` and every positive real `ε`, for all sufficiently large `n`,
  \[\log D\le(12\log2+\epsilon)\frac{n\log n}{\log\log n}.\]
- `rational_abc_factorial_all_power_divisors_rate`: the same right side bounds `(h−1) log d` simultaneously for every `h≥1` and `d^h | n!+c`.
- `rational_abc_factorial_once_rate` and `rational_abc_factorial_repeated_mass_and_kernel_rate`: the eventual factor `24 log 2 + ε` for repeated mass, the valuation-one mass deficit, and the squarefree kernel deficit.

These results do **not** exclude isolated intermediate prime squares or establish the fixed-shift squarefree infinitude required for the remaining factorial case.

## Reproduce

Lean 4.29.0, Mathlib commit `8a178386ffc0f5fef0b77738bb5449d50efeea95`, the same pin as the companion Erdős 393 workspace. From a prepared checkout:

```sh
cd formal/Erdos393
lake env lean ../FactorialRadicalDeficit/FactorialRadicalDeficit.lean
```

Alternatively use `lake env lean /path/to/FactorialRadicalDeficit.lean` from a Mathlib checkout at that pinned commit. The file depends only on Mathlib; all abc-dependent results use an explicit theorem hypothesis, and the purely elementary results require none.

On 21 December 2026 the file compiled with Lean 4.29.0 and the indicated Mathlib revision. All 34 `#print axioms` checks list only the standard axioms `propext`, `Classical.choice`, and `Quot.sound`. The source contains no `sorry` or `admit`. The independently verified external rational abc theorem is used as a hypothesis, not taken as a private additional axiom. The growing-degree and matching extensions in the mathematical notes remain conventional proofs.
