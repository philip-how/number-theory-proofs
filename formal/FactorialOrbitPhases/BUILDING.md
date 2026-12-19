# Checking the factorial orbit phase arithmetic

Tested with Lean 4.29.0 and Mathlib commit `8a178386ffc0f5fef0b77738bb5449d50efeea95` (the `v4.29.0` checkout). From that Mathlib workspace run:

```sh
lake env lean /path/to/number-theory-proofs/formal/FactorialOrbitPhases/FactorialOrbitArithmetic.lean
```

The file checks the integer congruence obstruction at twentieths, the square descent and prime exclusion at twenty-fourths, the smaller arithmetic exclusions at eighths and twelfths, the zero-offset trace obstruction at 43, and the two factorial residues modulo 121. The arithmetic theorems assume the corresponding norm and phase congruences from the written proofs. The Gauss-sum calculations and the general counting theorems are not formalized in this file.

The printed axiom lists use only the standard Lean axioms `propext`, `Classical.choice`, and `Quot.sound`. The exact factorial computations use no axioms.
