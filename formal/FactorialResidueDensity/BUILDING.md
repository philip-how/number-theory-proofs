# Factorial-residue lemmas (Lean 4)

Checked with Lean 4.29.0 and mathlib commit `8a178386ffc0f5fef0b77738bb5449d50efeea95`. Copy [FactorialResidueDensity.lean](FactorialResidueDensity.lean) into that mathlib checkout, install its matching toolchain and cache, and run:

```sh
lake exe cache get FactorialResidueDensity.lean
lake env lean FactorialResidueDensity.lean
```

The source checks the integral and rational irreducibility of the rising-factorial lag polynomial, the two cubic divisibility identities in the specified mod-14 lag classes, absence of linear roots and the derivative formula modulo 2, the factorial transfer identity, the implication from a modular lag root to a factorial collision, and finite exact-mixed-moment identities and the no-collision probability bound under explicit moment hypotheses.

The final fourteen `#print axioms` reports contain only `propext`, `Classical.choice`, and `Quot.sound`. The finite moment hypotheses are not themselves proved via Chebotarev in this file. The analytic prime-ideal estimates, field-degree arguments, Burnside and classification inputs, limiting argument and power-saving exceptional-set theorem remain ordinary mathematical proofs in the [research note](../../proofs/factorial-residues-density-one.md). This is not an end-to-end Lean proof of the density theorem.
