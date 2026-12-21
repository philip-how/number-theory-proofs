# Lean verification of signed squarefree transfer-resonance components

The three standalone files here compile with Lean 4.29.0 (release commit `98dc76e3c0a9b856c9b98726b713fb04fab16740`) and its bundled Std, without Mathlib or any external libraries. On 21 December 2026 all three were compiled successfully after matching their GitHub contents byte-for-byte. No `sorry`, custom axioms or `native_decide` are used.

From this directory:

```sh
lean --version
lean SignedResonanceParity.lean
lean SignedResonanceConstants.lean
lean SignedResonanceLocal.lean
```

* `SignedResonanceParity.lean`: formalizes the paired-factor multiplication and parity invariant, the implication that an odd number of paired factors forces the trace center if their product is rational, the combination of the two blocks with their combined product (both gap lengths must be multiples of four under the center implications), and elementary valuation-descent and multiple-of-four facts. Twelve theorems compile; the printed main theorem axiom dependencies are subsets of `propext`, `Classical.choice` and `Quot.sound`.
* `SignedResonanceConstants.lean`: six exact certificate arithmetic lemmas (rational exponential-sum bounds and numerical cutoff/trace margins), each depending on no axioms.
* `SignedResonanceLocal.lean`: 23 exact residue computations for the last ten gaps (including both branches for gap four, the other two exhausted pairs, trace singleton lists, and the no-trace scan) depend on no axioms. Five additional theorems bridge those computations to membership/quantified exclusion statements, with only standard Lean axiom dependencies. The integer arithmetic models the quadratic residue ring directly.

SHA-256 of the checked sources:

```
8b7485ffe52a846502d2782766385793d06fb589f55fa8229322d2c9c5b95f77  SignedResonanceParity.lean
78468a6215342cb5df771dc27d5a6fdc73187a8a483f5d99471c8b6eb0389a39  SignedResonanceLocal.lean
a404c6bb4c6ccb2e32b48c322fb957bc2519d30f86973681a48c501d1b0a99fc  SignedResonanceConstants.lean
```

**Verification scope:** these are machine-checked components of the [written signed classification](../../proofs/factorial-signed-squarefree-quadratic-resonance.md). The full initial 7,559,750-pair gap sieve is the separately executed [exact JavaScript checker](../../checks/factorial-signed-squarefree-quadratic-resonance.js), not a Lean proof. Neither the analytic ERH/split-prime input, the common-root reduction, the interpretation of the local valuation conditions, nor the full classification and its factorial applications is claimed to be formalized here. In particular this does not formalize or solve Erdős #1102.