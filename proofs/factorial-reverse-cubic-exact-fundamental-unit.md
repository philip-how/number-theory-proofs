# Reverse factorial cubic: exact maximal-order fundamental unit

AI-assisted theorem, 29 December 2026. **Update:** [the elementary full-valuation-mass criterion](factorial-trace-three-classical-unit-criterion.md) now proves this exact factorial unit result by classical inputs alone, with no named effective Ridout or Baker–Wüstholz step. The original independent method below is retained for reference. This extends the [reverse factorial cubic](factorial-reverse-cubic-elementary-index-gap.md), independently of its index gap. The inputs are the classical complex Baker–Wüstholz lower bound for nonzero logarithmic linear forms ([primary source](https://doi.org/10.1515/crll.1993.442.19)) and the separately named explicit-threshold Ridout theorem `ridout_effective` in the [independently comparator-verified Sernau Lean statements](https://math.mit.edu/~drew/abc-lean/index.html), Theorems/Roth.lean. The verification report checks the formal comparator; correspondence of the formal heights and norms with their usual mathematical interpretations is a separate matter, not independently formalized here.

Fix a positive integer c. For all sufficiently large n, write n!=R U³ with R cube-free and consider the irreducible cubic

    F(Z)=Z³+3cRU Z+2c²R.

Let K=Q(θ) with θ its root; the real root is θ₀ and the other two are nonreal conjugates. Define

    N=27 n!/(4c),     ε=1+(3U/(2c))θ.

For large n, N and 3U/(2c) are integers, because the valuations of n! at every fixed prime tend to infinity, and so do the valuations of its cube-root part U. The element ε is an integral unit in Z[θ] with minimal polynomial

    (Z−1)³+N Z = Z³−3Z²+(N+3)Z−1.                           (1)

This follows simply by substituting θ=(2c/(3U))(ε−1) into F. Its real value ε₀ is positive and tends to zero: (1) has its unique real root in (0,1), and ε₀=(1−ε₀)³/N. Hence ε₀=N^−1(1+O(1/N)). The norm is 1 and trace 3. We prove that for every sufficiently large n, ε is the positive fundamental unit in the embedding convention ε₀<1; equivalently ε^−1 generates the positive real units >1. In particular the full maximal-order units already lie in Z[θ].

## 1. Bounding possible exponents independently of n

By Dirichlet's unit theorem K has unit rank one. Suppose ε=η^k where η is the fundamental unit with real value in (0,1), k≥1. Since the only real embedding is positive, the norm of η is 1. For k≥2 let w=η₂/η₃ be the ratio of its complex conjugates in the splitting field, of degree at most six. Its absolute complex modulus is one. Conjugate heights and the multiplicative height inequality imply

    h(w) ≤ 2 h(η) = (2/3) log(1/η₀) ≪ log N/k.

Indeed the two complex absolute values of η are η₀^−1/2 and the real one is η₀<1. Moreover h(η) is bounded below by an absolute strictly positive constant by Northcott's theorem for degree ≤3 and nonroots of unity: only finitely many degree≤3 algebraic numbers have height at most 1. Thus k≪log N, and max(1,h(w))≪log N/k.

Equation (1) gives ε₂+ε₃=3−ε₀ and |ε₂|=|ε₃|=ε₀^−1/2≈N^1/2, so

    w^k=ε₂/ε₃=−1+O(N^−1/2),

and w^k≠−1 since ε₂+ε₃≠0. Choose the principal imaginary logarithm log w and log(−1)=iπ. There is an odd integer m=O(k) with

    0 < |Λ|=|k log w−m log(−1)| ≪ N^−1/2.

For sufficiently large N, w^k is not +1 either, and thus all logarithms used are nonzero. The classical complex Baker–Wüstholz lower bound in bounded number field degree, for two fixed determinations of complex logarithms with absolute imaginary parts at most π, gives

    log|Λ| ≥ −C max(1,h(w)) log(2k)

with absolute C (the logarithm and height of −1 are bounded). Comparing with the upper bound yields, for large N,

    k ≪ log(2k),

so k is bounded by an absolute effective constant. No bound on the repeated part of n!+c is used.

## 2. Uniform elimination of every fixed k≥2

Now fix k in that finite range. The second elementary symmetric sum of conjugates of η is an integer B with

    B=η₂η₃+η₀(η₂+η₃)
      = ε₀^(−1/k)+O(ε₀^(1/(2k)))
      = N^(1/k)+O_k(N^(−1/(2k))).                        (2)

For the last equality, (1) gives ε₀^−1=N+3−3ε₀+ε₀²; the correction N^(1/k−1) is bounded by N^(−1/(2k)) for k≥2.

Write N=L M^k with L positive k-free and M positive integral. Every prime divisor is ≤n for sufficiently large n. Chebyshev gives log L=O_k(n) and log M=(1/k)n log n+O_{c,k}(n). For a prime ℓ∈(n/2,n] not dividing 6c, v_ℓ(N)=1, so v_ℓ(L)=1. Such a prime exists by Bertrand, for large n. Thus α=L^(1/k) is irrational and its minimal integer polynomial Z^k−L is irreducible by Eisenstein at ℓ. Equation (2) supplies the rational approximation

    |B/M−α| ≪_k M^−3/2.                                   (3)

Here B>0 for all sufficiently large n. Reduce B/M to r/q, q∣M. Let S be the set of rational primes at most n. The named effective Ridout theorem applied to Z^k−L and S, with fixed exponent 1/(t+1)<1/2, states that if

    log q ≥ C(k,t)(1+log(1+L)+Σ_{ℓ∈S}log ℓ),

then, choosing its real threshold parameter y=q,

    |r/q−α| ∏_{ℓ∈S}|r|_ℓ |q|_ℓ > q^(−2−1/(t+1)).

Since q is S-supported and the numerator absolute-value product is at most 1, the finite product is at most 1/q. This yields |r/q−α|>q^(−1−1/(t+1))≥M^(−1−1/(t+1)), contradicting (3). If q does not meet the threshold, log q=O_{k,t,c}(n)=o(log M). The approximation and log L=O(n) show that log |r|=O(n) as well. Irrationality gives |(r/q)^k−L|≥q^−k, and the difference-of-powers factor is exp(O(n)), yielding |r/q−α|≥M^(-o(1)), again contradicting (3). This is exactly why the explicit threshold, rather than ordinary fixed-target Ridout alone, is used for the moving target and moving finite set.

The finite list of possible k≥2 is eliminated, proving the claim. Since ε∈Z[θ], both the order and maximal order now have exactly the same unit group. Its regulator (with the real embedding convention) is log(1/ε₀)=log N+O(1/N).

This is an exact structural result for all sufficiently large factorial rows of each fixed positive shift. It does not imply that a particular prime occurs at depth two, nor does it establish fixed-shift squarefree infinitude or settle #1102. The named effective Ridout input is explicit and distinct from ordinary classical results.
