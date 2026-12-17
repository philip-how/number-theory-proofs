# The sharp square-root growth scale for property Q

`FullThreshold.lean` combines both directions as
`SquarefreeThreshold.sharpThreshold`. In the formalisation, sequence indices
start at zero. The constants in the exponents are not optimized.

- `UpperFinal.lean`: `SquarefreeThreshold.sharpUpper` proves an absolute C
  exists such that every admissible strictly increasing positive sequence
  with a_j ≥ exp(C√j) infinitely often has property Q.
- `ObstructionWork.lean`: `ObstructionWork.obstructionTarget` constructs an
  obstruction: a strictly increasing sequence of squarefree integers with
  a_j ≥ exp(c√j) from some point on, for an absolute c > 0, and no property Q.
  The aggregate file also checks admissibility of such squarefree sequences.

To reproduce, use Lean 4.29.0 with the bundled toolchain and mathlib pins.
From this folder, run:

    lake update
    lake exe cache get
    lake build

The axiom audit for the main theorem prints exactly Lean's standard
`propext`, `Classical.choice` and `Quot.sound`. The theorem validates the
two stated directions; it does not assert novelty or settle every form of
Erdős Problem 1102. The [accompanying proof note](../../proofs/squarefree-threshold.pdf) gives the mathematical argument.

A [companion note](../../proofs/sharp-growth-threshold-property-q.md) gives a uniform count with its singular series, an extension to longer offsets, and the analogous sharp-order threshold for higher power-free translates. These extensions are not claimed as part of the Lean formalization here.
