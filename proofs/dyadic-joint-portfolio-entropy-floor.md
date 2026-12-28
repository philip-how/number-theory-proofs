# A rank-free joint word floor for actual +3 reciprocal cofactor portfolios (ordinary and Wieferich)

AI-assisted proof, 28 Dec 2026. Uses only the scalar Rudolph–Johnson positive-entropy theorem and the previously proved [r-block norm injection](dyadic-equal-block-resultant-digit-law.md). It concerns actual amplified quotient digit portfolios, not full exclusion of arbitrary square owners. It improves marginal portfolio normality to an averaged multi-coordinate lower law, with no exponential-sum hypothesis.

## 1. Actual integer setting and the portfolio approximation

Let r≥2 be any fixed number of equal blocks, D→∞ an odd actual divisor of 2^n+3, D≤n^A for a fixed A, with gcd(D,3r)=1. No ordinary assumption. Pad t=re−n∈{0,...,r−1}, where e=ceil(n/r), N=re, S=2^N, y=2^e, C=3·2^t, Q'=(S+C)/D=2^t(2^n+3)/D. Thus y^r+C≡0 mod D and X^r+C is Eisenstein at 3, preserving the exact norm-injection argument. Let T=ord_D(2). Choose integers K→∞, K=o(n). Write
  ρ=liminf log min(KN,T)/log D ∈[0,1].
For k=0,...,K−1 define nominal N-bit padded block
  A_k = ((−C)^k Q') mod S
with residues in [0,S−1]. Split into r equal e-bit blocks. These are genuine deterministic integer functions of the actual cofactor; no independent random blocks are introduced.

The true kth N-bit reciprocal block is
  R_k = floor(S·{2^{kN}/D}),
and 2^{kN}≡(−C)^k mod D. Since S=DQ'−C,
  R_k ≡ (−C)^k Q' + floor((−C)^{k+1}/D) mod S.
The correction is an integer of magnitude exp(O_r(k+1)), hence changes O_r(k+log D+1) terminal bits only: its low-bit addition/subtraction can cause at most one carry/borrow into the remaining prefix, and runs of identical binary bits in a reciprocal expansion of nonzero denominator-D residues have length at most ceil(log₂D). This follows because all iterates have fractional part in the interior of the denominator-D grid. For fixed word length b, any coordinate word at aligned start i which avoids the changed suffix in the entire N-bit block is unaffected. The aggregate fraction of starts with any discrepancy is O_r((K+log D+b)/e)=o(1). Word starts must satisfy 0≤i≤e−b; adding or omitting the final O(b) starts has negligible effect.

## 2. Entropy lower bound on the actual joint stationary limit

Consider r-dimensional points
  Z_j=({2^{j+i e}/D})_{i=0,...,r−1}
sampled at exactly j=kN+u with 0≤k<K and 0≤u<e. These are aligned positions in the true reciprocal portfolio. Multiplication by 2 shifts u by one, and multiplication by −C shifts k by one. Their empirical measures have respective total variation invariance errors at most 1/e and 1/K. On any subsequence we may take the bounded padding t constant; thus C is fixed. Every weak limit μ is invariant by ×2 and ×(−C), hence ×C². Since C²=9·2^{2t}, invariance under ×2 implies invariance under ×9.

For entropy, code every point by its infinite one-sided synchronous sequence of r binary digits, alphabet size 2^r, with standard nonterminating reciprocal expansion (none of the original denominators is even). At L=ceil(log₂(r M_C D^{1/r})), M_C=max(1,C), the previously proved norm injection says complete r-vector L-word tuples coincide only at equal j modulo T. Over the sampled interval of length KN, any such tuple occurs at most 1+KN/T times among K e starts. Their empirical length-L word entropy is therefore at least
  log(K e/(1+KN/T)) ≥ log min(KN,T)−log(2r)
in natural units. The symbolic empirical measure is within TV ≤1/e of its shift. For any fixed b, divide an L-word into floor(L/b) consecutive b-words plus a remainder. Entropy subadditivity bounds the L-word entropy by the sum of the shifted b-word entropies plus r b log2. All shifts through L are within TV L/e=o(1) of the unshifted measure, so by finite-alphabet continuity their b-word entropies differ from the unshifted entropy by o(1) uniformly. Passing to any subsequential symbolic weak limit ν, cylinder probabilities converge, and h_ν(shift)=inf_b H_ν(b)/b≥rρ log2. The limit is stationary by the invariance error. Binary evaluation to the circle in each coordinate is continuous, intertwines shift with ×2, and has fibers of size at most 2^r, so it preserves entropy (finite-to-one factor has zero relative entropy). Its pushforward is the torus limit μ above. Thus
  h_μ(×2) ≥ rρ log2.
This avoids any assumption that dyadic-boundary hyperplanes have zero limit mass.

## 3. A scalar-Rudolph–Johnson lemma classifying enough projections of a higher-dimensional measure

Let η be any probability on T^r invariant and ergodic for the semigroup ×2,×9. For each integer character h∈Z^r, the factor h·x mod1 is jointly invariant and ergodic, so by Rudolph–Johnson (for multiplicatively independent 2 and 9) it is either Haar or has zero entropy for ×2. Set V_0={h∈Z^r: this factor has zero entropy}. This includes h=0 and is a subgroup: the joint factor of two zero-entropy factors has zero entropy (entropy subadditivity for joined partitions); negatives and sums are factors of that join. The subgroup is saturated: if m h∈V_0 for m≠0 and h were not zero-entropy, its projection would be Haar, and multiplying a Haar measure by m remains Haar, contradicting m h∈V_0. Thus by integer Smith normal form an integral unimodular transform of T^r makes a basis of this subgroup the first d coordinate characters, where d=rank V_0. The projection to these d coordinates has zero entropy by subadditivity, and the last r−d coordinates have entropy at most (r−d)log2 (the standard generating binary partitions, at most 2^(r−d) cells per digit). Entropy subadditivity for the full-coordinate partition gives
  h_η(×2) ≤ (r−d)log2.
Put s=r−d. The images of the r coordinate unit vectors in Q^r/(V_0⊗Q) span dimension s; choose s of them forming a basis. For EVERY subset J of size b0≤s among those chosen coordinates, the projection η_J is exactly b0-dimensional Haar: otherwise it has a nonzero Fourier character with nonzero coefficient. The corresponding integer vector h supported on J then has a non-Haar scalar projection, hence belongs to V_0, contradicting independence. Therefore at least binom(s,b0) of ALL coordinate subsets of size b0 have exactly Haar projection.

For arbitrary jointly invariant μ, decompose into joint ergodic components η (standard ergodic decomposition for commuting endomorphisms). Entropy is affine under such invariant decompositions, so E[s]≥h_μ(×2)/log2≥rρ. Let Φ_b0(z) be the convex piecewise-linear interpolation between integers 0≤s≤r of binom(s,b0) with binom=0 for s<b0; convexity follows because successive differences are binom(s,b0−1), nondecreasing. Thus by Jensen the expected fraction of Haar b0-coordinate projections is at least
  β_{r,b0}(ρ)=Φ_b0(rρ)/binom(r,b0).
In particular b0=r gives β_{r,r}(ρ)=max(0,rρ−r+1), an actual full-joint Haar-component lower bound. For each fixed b0 and ρ>0, as r→∞ this coefficient tends to ρ^{b0}.

Primary scalar theorem: Rudolph, ×2 and ×3 invariant measures and entropy, ETDS 10 (1990), and Johnson's extension to multiplicatively independent integers; see statement and explanation in Einsiedler–Lindenstrauss, Theorem 1.1, https://www.cambridge.org/core/journals/ergodic-theory-and-dynamical-systems/article/rigidity-properties-for-commuting-automorphisms-on-tori-and-solenoids/B5B7471AB9A282B5B179E35040809159. Only scalar RJ is invoked; no higher-dimensional measure-classification theorem needed.

## 4. Concrete word frequency floor

Fix b0≤r and binary word length b≥1, with a specified ordered b0-tuple of words (same ordered tuple tested on every sorted coordinate subset J of size b0). Choose J uniformly among all such subsets and independently choose a portfolio block k and aligned start u. In each limiting ergodic component whose J projection is Haar, the interior of the corresponding dyadic rectangle has measure 2^{−b0 b}. Binary coding of interior points is unambiguous. Therefore the average frequency in every subsequential stationary limit is at least β_{r,b0}(ρ) 2^{−b0 b}: integrate component rectangle masses, which are nonnegative in all other components, and sum over finitely many J. By continuity of fixed symbolic cylinders, and the negligible actual-versus-nominal suffix transfer in §1, the same liminf lower bound holds for the concrete integer blocks A_k:
  liminf average frequency ≥ β_{r,b0}(ρ)·2^{−b0 b}.
For fixed b0 one can then choose arbitrarily large fixed r, yielding a coefficient arbitrarily close to ρ^{b0}, apart from any requirement p∤r (automatic for prime denominators tending to infinity). For D=p², ordinary p→∞, p≤n^{A0}, choose K=floor(n/log²n). Since T≥p, ρ≥min(1/2,1/A0). Thus e.g. for A0≤2 the lower averaged two-block coefficient approaches 1/4 as r grows, with no tame rank restriction. At nonordinary prime-square witnesses the bound remains valid whenever actual T contributes positive ρ (e.g. T≥n^κ gives ρ≥κ/(2A0), capped using K n scale). The statement concerns averaged subsets, not every prescribed subset; the latter would not follow from the entropy alone. The cofactor words are not independent across arbitrary offsets, and no conclusion of full squarefreeness follows.
