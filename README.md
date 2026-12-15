# Number theory proofs

Proofs, LaTeX sources, and Lean formalizations collected in December 2026.

## Selected results

- **Harmonic power sums modulo a prime.** Every block of `N` values takes at least a constant times `N^(6/11)` distinct residues, for every fixed power. This proves Garaev, Luca and Shparlinski’s Conjecture 8. [Reconstructed proof](proofs/harmonic-power-sums.pdf)
- **Erdős #393.** For every sufficiently large `n`, the minimum span in a distinct-factor factorization of `n!` is at least `n − log₂ n − O(log log n)`, using classical abc. The same bound holds on a density-one set without abc. [Pointwise proof](proofs/erdos-393-pointwise.pdf) · [Lean formalization](formal/Erdos393/BUILDING.md) · [Density-one proof](proofs/erdos-393-factorial-spans.pdf)
- **Base-2 non-Wieferich primes.** An explicit lower relative natural density of **32.93%**, via a refinement of Bachmann’s determinant argument and a tail-capped count. [Determinant proof](proofs/non-wieferich-density.pdf) · [32.93% certificate](proofs/non-wieferich-density-tail-certificate.md)
- **Exact dyadic class orders for even powers of two.** For the real quadratic field of the parity kernel of `2^(2m)+1`, the class order of either prime over 2 is `m−1`, with the sole exception `m=5`. This gives quartic kernel growth up to logarithms. [Proof](proofs/dyadic-class-order-certificates.md)
- **Sharp squarefree translation threshold.** Both directions of the `exp(Θ(√j))` growth threshold for property Q, checked in Lean. This does not settle the remaining fixed-shift cases of Erdős #1102. [Proof](proofs/squarefree-threshold.pdf) · [Lean](formal/SquarefreeThreshold/)

## Proof index

| Result | What it proves | Files |
| --- | --- | --- |
| Erdős #393: factorial factorization spans | The minimum span is at least `n − log₂ n − O(log log n)` for all sufficiently large `n`, using classical abc. Independent derivation, not a priority claim; [Liu’s write-up](https://github.com/peilinliu66-dev/number-theory-notes/blob/2409db4e768b599d7ddb98489daafa2c778f8679/JSP-000324.md) gives a sharper secondary term. | [PDF](proofs/erdos-393-pointwise.pdf) · [TeX](source/erdos-393-pointwise.tex) · [Lean](formal/Erdos393/BUILDING.md) |
| Erdős #393: density-one bound | The same lower bound outside an exceptional set of size `O(X⁵⁄⁶ (log(2X))⁴⁄³)` up to `X`, without using abc. | [PDF](proofs/erdos-393-factorial-spans.pdf) · [TeX](source/erdos-393-factorial-spans.tex) |
| Erdős #1102: large cyclotomic layers | For almost every odd exponent, all polynomially large layers are free of imprimitive prime factors, uniformly over dyadic anchors. Primitive Wieferich square factors remain open. | [Proof note](proofs/erdos-1102-large-cyclotomic-layers.md) |
| Erdős #1102: odd valuations at dyadic anchors | Squarefree odd indices give nonsquare cyclotomic layers, with superpolynomial parity kernels on density-one exponent rows. This does not show whole values are squarefree. | [Proof note](proofs/odd-valuations-dyadic-cyclotomic-layers.md) |
| Squarefree kernels near smooth integers | Pointwise lower bounds for kernels of fixed shifts, and uniform extensions to sublinear shifts. This excludes near-maximal squares, not intermediate prime squares. | [Proof note](proofs/squarefree-kernels-smooth-neighbours.md) |
| Property Q: sharp growth scale | Both directions of the `exp(Θ(√j))` threshold for admissible sets. The Lean proof checks this theorem, not the remaining fixed-shift cases of Erdős #1102. | [PDF](proofs/squarefree-threshold.pdf) · [TeX](source/squarefree-threshold.tex) · [Lean](formal/SquarefreeThreshold/) |
| Base-2 non-Wieferich primes | An explicit lower relative natural density of at least 32.93%. The determinant estimate is in the original proof; the stronger constant is in the supplement. | [PDF](proofs/non-wieferich-density.pdf) · [TeX](source/non-wieferich-density.tex) · [32.93% certificate](proofs/non-wieferich-density-tail-certificate.md) |
| Large prime factors of shifted factorials | Raises the limsup lower bound for `P(n! + f(n))/n` to `1 + 16 log 2` for fixed nonzero integer polynomials `f`, with a density bound along the way. | [PDF](proofs/factorial-prime-divisor-bound.pdf) · [TeX](source/factorial-prime-divisor-bound.tex) |
| Factorial valuations and Frobenius classes | Weighted equidistribution of prime valuations in fixed power bands, with a finiteness consequence for Berend–Harmse Example 6.1. | [PDF](proofs/factorial-frobenius.pdf) · [TeX](source/factorial-frobenius.tex) |
| Fixed polynomial–factorial equations | A polylogarithmic counting bound for `F(n)n! = P(x)`. The Brocard–Ramanujan application bounds the number of solutions; it does not prove finiteness. | [PDF](proofs/factorial-polylog-bound.pdf) · [TeX](source/factorial-polylog-bound.tex) |
| Ordinary square sieve for fixed odd shifts | For `2^n+3`, positive-density odd rows avoid ordinary prime squares through `1.15 n log n`; other progressions also avoid every prime square through a growing small-prime cutoff. | [Proof note](proofs/ordinary-square-sieve-prime-exponents.md) |
| Nonsquare Gaussian half-layers | Elementary two-half certificates and stronger bounds on possible prime squares in the largest layer; also an eventual fundamental-unit formula for each sibling. | [Proof note](proofs/gaussian-half-layer-nonsquares.md) |
| Confinement of actual square witnesses for `2^n+1` | On selected exponent families, ordinary squares are absent and any Wieferich square witness lies in an explicit subexponential range. | [Proof note](proofs/fermat-square-witness-confinement.md) |
| Exact dyadic class order for `2^(2m)+1` | The order is `m−1` except at `m=5`. This bounds near-maximal square divisors, but does not settle Fermat squarefreeness. | [Proof note](proofs/dyadic-class-order-certificates.md) |
| Averaged factorial residue fibres | Across primes near `X`, the largest factorial fibre averages `O(X^(3/5) (log X)^(1/5))`, including modulo prime squares and with polynomial normalization. | [Proof note](proofs/factorial-residue-fibre-average.md) |
| Same-prime hits at nonsplit factorial anchors | Excludes simultaneous divisibility at all three denominator-seven residue-orbit anchors, even with logarithmic offsets; includes square-lift criteria at other denominators. | [Proof note](proofs/factorial-nonsplit-anchor-orbits.md) |
| Factorial prime divisors near split rational anchors | Excludes prime divisors near every fixed nonmiddle split rational anchor on density-one rows, for fixed polynomial shifts. | [Proof note](proofs/factorial-rational-anchor-corridors.md) |
| Small parity kernels of shifted factorials | Only `O((log X)^3)` rows up to `X` admit a polynomial-size shift with parity kernel at most `n^C` for fixed `C`; a subexponential cutoff holds on density-one rows. | [Proof note](proofs/factorial-small-parity-kernels.md) |
| Odd-valuation prime matchings in short intervals | Matches `2n − O(n/log n)` of the first `2n` offsets after `n!` to distinct primes greater than `n` of odd valuation. | [Proof note](proofs/short-interval-odd-prime-matchings.md) |
| Varying polynomial–factorial equations | A five-function Padé argument gives `O(X⁵⁄⁶)` solutions counted by index up to `X` for `F(n)n! = P(n,x)`, allowing the coefficients to depend on `n`. | [PDF](proofs/brocard-pade-bound.pdf) · [TeX](source/brocard-pade-bound.tex) |
| Harmonic power sums | A uniform `N^(6/11)` lower bound on distinct residues, with a six-sum representation corollary. | [PDF](proofs/harmonic-power-sums.pdf) · [TeX](source/harmonic-power-sums.tex) |
| Binary recurrence LCMs | The product-to-LCM logarithmic ratio is 1 for independent ratios; the dependent case has an explicit totient formula. Includes the independent-case answer to Luca’s question. | [PDF](proofs/binary-recurrence-lcm.pdf) · [TeX](source/binary-recurrence-lcm.tex) |

The harmonic-sums and binary-recurrence notes are reconstructed editions, not copies of the original PDFs.
