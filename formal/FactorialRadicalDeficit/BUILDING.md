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


## Effective polynomial radical packing and shared factorial contact

Source: [FactorialContactPacking.lean](FactorialContactPacking.lean). Companion to the [explicit subpower factorial-prefix and shared-contact note](../../proofs/factorial-effective-prefix-and-contact-packing.md). This file imports the earlier elementary radical machinery. Its non-elementary input is the explicit *hypothesis* `PolynomialRadical`, the integer specialization at \(t=1\) of [CastRingHomSeparableCondition_8](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/projects/05-szpiro-fueter-polya-faltings-cosets/src/P/ExplicitAbcCorollaries/PowerFreeValueCounts/ArithmeticExplicitInequalities.lean) with [arithmeticVariants_18](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/projects/05-szpiro-fueter-polya-faltings-cosets/src/P/DiophantineApplications/PowerFreeValueDensities/IntegerAndPrimeArguments.lean). It uses the exact triple tower \(E(q)=3qT_3(4+600(q+7)^2)\); it does not declare the external theorem as an axiom or reprove it.

Principal theorems in namespace `FactorialContactPacking`:

- `packing_log_bound`: constructs the product of distinct linear shifts, proves separability, proves its coefficient and degree bounds, and bounds the sum of logarithmic charges of arbitrary (possibly repeated or composite) square-divisor bases by the explicit polynomial radical budget.
- `marked_block_card_lt`, `marked_interval_card_le`: derives the finite count of marked integers in a block and then the explicit interval count \((L/D+1)(r-1)\), with natural-number division. These are the finite packing/counting steps behind the large-square tail in the prefix proof.
- `prefix_budget_interval_count`: verifies the finite inequalities used to convert the prefix height and logarithmic parameter constraints into that interval count.
- `polynomial_log_deficit_bound`, `two_polynomial_square_contacts`: the logarithmic inequality for arbitrary separable products and the two-square-contact charge, allowing the two square bases to coincide.
- `shared_factorial_divisor_dvd_transfer`: proves directly, without an abc hypothesis, that any common integer divisor of two actual signed shifted factorials divides their transfer polynomial value.
- `leading_coefficient_min`: the elementary inequality \(200(t+2)^3\ge1350(t+1)^2\) for real \(t\ge0\), which explains the leading inner tower coefficient when \(t=1\) is chosen in this packing scheme.

The asymptotic choice of parameters, Bonferroni/prime-shift sieve, and transfer-factor separation and clustering applications in the proof note remain conventional mathematics, not all formalized as a single Lean theorem. There is no claim of fixed-shift squarefree infinitude.

### Reproduce the companion

In a Mathlib checkout at the commit and Lean version above, copy both `FactorialRadicalDeficit.lean` and `FactorialContactPacking.lean` into the project root (after obtaining the required Mathlib compiled imports), then run:

```sh
lake env lean -o .lake/build/lib/lean/FactorialRadicalDeficit.olean FactorialRadicalDeficit.lean
lake env lean FactorialContactPacking.lean
```

On 21 December 2026 the exact published source was read back and compiled with Lean 4.29.0 and Mathlib commit `8a178386ffc0f5fef0b77738bb5449d50efeea95`. Its thirteen `#print axioms` checks list only `propext`, `Classical.choice`, and `Quot.sound`; no `sorry` or `admit` occurs in the source.
