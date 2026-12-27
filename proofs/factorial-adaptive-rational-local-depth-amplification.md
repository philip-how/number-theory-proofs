# Multiplicative amplification for deep local tests of adaptive rational owner probes

*AI-assisted proof note, 27 December 2026.* Unconditional. Refines the published elementary deep-local factorial cofactor proof, commit 620a6bc0deb9726d547b179327dbcb6942659445. The prime/composite product amplification and near-full-order statements for rough integer or rough rational probes are already in factorial-square-cofactor-near-full-order.md, factorial-cofactor-order-general-height-rough-divisor.md and factorial-cofactor-all-power-order-and-ray-classes.md. The new point is uniform control of arbitrary rational probes with small-prime support, not necessarily units modulo the whole factorial: project to exterior prime coordinates and strip the smooth nonunit support from the factorial modulus. No general square-owner exclusion.

## 1. Projection lemma

Fix K≥1, X large, P=X^K (constant multiples allowed), odd prime ℓ≤2X and depth k≥1. Let E_ℓ,k be all positive reduced rationals R=A/B with A,B≤P, ℓ∤AB and R^(ℓ−1)≡1 mod ℓ^k. Let U be the union of primes q>X dividing numerators or denominators of members of this bank. Each projected exponent vector v(R)=(v_q(R))_(q>X) has support at most 2K+O(1), since AB≤P² and each such prime exceeds X. Choose a rational-linear basis of these projected vectors from the given bank, with rank d. Every projected vector lies in its span, so
|U|≤(2K+O(1)) d.                                       (1)
This assertion does not count rational probes with only small-prime support; their projection is zero, and they never have to be removed. Products of any selected multiplicatively independent projected basis members with different exponent vectors give distinct rationals, since the exterior valuation projections distinguish them. No assumption on their small-prime factors is necessary.

The rational residues are units at ℓ by definition. Products remain in the subgroup of ℓ−1 roots of X^(ℓ−1)=1 modulo ℓ^k. If ℓ^k>2P^(2r) for an integer r≥1, products of r distinct chosen basis members have reduced numerator/denominator≤P^r and are distinct as residues: nonzero cross-differences have absolute size≤2P^(2r). Thus
binom(d,r)≤ℓ−1,        d≪_r ℓ^(1/r),
and by (1)
|U|≪_(K,r) ℓ^(1/r).                                    (2)
Likewise, if d≥r, all 2^r subset products of r chosen basis members (including empty) give distinct rational residues under the same height criterion, so 2^r≤ℓ−1. Taking r_ℓ=ceil(log_2 ℓ) makes this impossible and forces d<r_ℓ. Hence
|U|≪_K logℓ whenever ℓ^k>2P^(2r_ℓ).                    (3)
For integer prime bases the same argument has P^r height instead of 2P^(2r) in the modulus threshold, since distinct integer products already inject when below the modulus. The projected-basis method replaces the preliminary private-pivot graph argument; it is simpler and stronger (no independence requirement on chosen original ratios beyond projection rank).

## 2. Enlarged all-individual deep local tests

Fix a finite bank of nonzero integer shifts c, X≤n≤2X, and let 2≤Y=o(X^(1/3)), Y≤X. For every odd prime ℓ≤Y choose k_ℓ=min{k≥1:ℓ^k>2P^(2r_ℓ)}, so k_ℓ=O_K(log X) uniformly in ℓ. Apply (3); the union over all tests of exterior primes appearing in any Teichmuller rational of height≤P has size
≪_K Σ_(ℓ≤Y) logℓ ≪_K Y.
Each fixed prime p>X has O(X^(2/3)) actual contacts p|n!+c, n<p, uniformly for each fixed shift c. Indeed consecutive hits with gap h give the monic degree-h congruence ∏_(i=1)^h(n+i)−1=0 mod p; at most h possible earlier starts. Gaps≤H total O(H²), larger gaps O(X/H), choose H≈X^(1/3). Remove all rows contacting any prime in the above union: O_K(X^(2/3)Y)=o(X).

On every retained row, take any actual exterior-supported integer B1>1 with B1^d|S=n!+c for fixed d≥1, T=S/B1^d, and positive adaptive rational R. Suppose D=B1/R reduced has numerator/denominator≤P and retains at least one actual exterior factor p>n dividing S in either numerator or denominator (e.g. R supported on primes≤n). Such D cannot have D^(ℓ−1)≡1 mod ℓ^k_ℓ at any odd ℓ≤Y where it is a unit. As in the prior deep-local proof, with F=n!/c,
Z=(T/c)R^d=(1+F)D^−d.
If ℓ∤d and ℓ∤num(D)den(D), the factorial depth v_ℓ(F)≫k_ℓ uniformly for ℓ≤Y, and LTE gives the exact bound
v_ℓ(Z^(ℓ−1)−1)=v_ℓ(D^(ℓ−1)−1)<k_ℓ=O_K(log X).
In particular actual singleton p² cofactor T/c has all these local wild-depth bounds with R=1; integer prime base threshold may use ℓ^k>P^(r_ℓ), about half the rational depth cutoff. This improves the elementary previous all-individual theorem's range Y=X^δ, δ<1/6, to Y=o(X^(1/3)) while permitting larger depth threshold of order log X. The fixed-r variant (2) yields k_ℓ=min{k:ℓ^k>2P^(2r)} and exception O_(K,r)(X^(2/3)Y^(1+1/r)/logY), density-one for δ<r/[3(r+1)] if Y=X^δ.

## 3. Uniform weighted defect rank for smooth adaptive rational probes

The same projected-basis method gives a near-full weighted depth result across all test bases, not only the all-individual bank. Take fixed r≥4, cutoff 3≤Y≤2X, k_ℓ=min{k:ℓ^k>2P^(2r)}. For each reduced positive rational D of height≤P define bad-base mass
W(D)=Σ_(odd primes ℓ≤Y, ℓ∤num(D)den(D), v_ℓ(D^(ℓ−1)−1)≥k_ℓ) logℓ/(ℓ−1).
For a threshold w>0, choose a maximal linearly independent set of exterior projections from all such D with W(D)>w. Let rank b. At each ℓ, among those basis elements counted bad, any r distinct products inject and remain Teichmuller as in §1, hence at most O_r(ℓ^(1/r)) of the basis elements are bad at that ℓ. Summing W across the basis gives
b w < Σ_(basis) W(D) ≪_r Σ_(ℓ≤Y) ℓ^(1/r) logℓ/(ℓ−1) ≪_r Y^(1/r)
by partial summation of Chebyshev’s estimate. Since the entire bad-ratio exterior support lies in the union of basis supports, it has cardinality O_(K,r)(Y^(1/r)/w). Delete rows contacting any such exterior prime: O_(K,r)(X^(2/3)Y^(1/r)/w). This is uniform even when the probe D contains arbitrary extra small-prime factors or denominators; D need not be a unit modulo any full factorial. The bank is selected once, before the actual probes.

In particular take Y=2X,w=1 and fixed r>3. On all remaining rows (exception O_(K,r)(X^(2/3+1/r))), every polynomial-height adaptive D retaining any actual exterior factor has W(D)≤1. Put F=n!/c as above and define M_D=|F| after removing all prime-power factors at primes dividing the reduced numerator or denominator of D; equivalently M_D=∏_(ℓ≤n, ℓ∤num(D)den(D)) ℓ^v_ℓ(F). For odd ℓ|M_D write a_ℓ=v_ℓ(F), b_ℓ=v_ℓ(D^(ℓ−1)−1). On good bases b_ℓ<k_ℓ (positive finite value for D≠1); on bad bases use trivial ≤a_ℓ. Thus
E_D=Σ_(odd ℓ|M_D) min(a_ℓ,b_ℓ) logℓ
≤ Σ_(ℓ≤2X) k_ℓ logℓ + n W(D)
≪_(K,r) X.
Here k_ℓ logℓ≤2r logP+O(logℓ), the sums are O(X) by prime counting. The entire removed-factor mass satisfies
log|F|−log M_D = Σ_(ℓ|num(D)den(D), ℓ≤n) a_ℓ logℓ =O_K(n loglog n).
Indeed a_ℓ≤n/(ℓ−1)+O_c(1); split these ℓ at (log X)^2, use Mertens below and Σ_{ℓ|num den}logℓ≤2logP above, giving weighted sum O(loglog X)+O(logX/(logX)^2). Therefore log M_D=log|F|−O_K(n loglog n).

For D a rational unit modulo M_D, LTE gives the ℓ-primary local order ≥ℓ^max(0,a_ℓ−b_ℓ); lcm over odd bases and discard full 2-power mass O(n). Hence the exact stripped-modulus estimate is
log ord_(M_D)(D) ≥ log M_D−O_(K,r)(n) ≥ log|F|−O_(K,r)(n loglog n).
This extends previously published full-factorial order results for rough/unit probes to arbitrary adaptive smooth-factor comparisons with explicit stripped modulus and no representation restriction on the actual cofactor. The second bound is weaker than full-factorial O(n) loss because the comparison may have nonunit small factors; the first maintains O(n) relative to the correct modulus.

## 4. All powers and actual cofactor comparisons

Use v_ℓ(0)=∞, if Z=±1. For actual Z=(T/c)R^d=(1+F)D^−d unit modulo M_D, the bound extends to every positive integer t uniformly. This is the same lifting argument as the earlier all-power note, now applied after stripping the arbitrary small nonunit support. At odd ℓ|M_D set a=a_ℓ, b=b_ℓ+v_ℓ(d). If b<a, LTE gives v_ℓ(Z^(ℓ−1)−1)=b; if b>a, the term (1+F)^(ℓ−1)−1 has exact valuation a, so v_ℓ(Z^(ℓ−1)−1)=a. If b=a there may be cancellation, but in all cases
min(t a,v_ℓ(Z^(ℓ−1)−1))≤t min(a,b).
Summing against logℓ and using min(a,b_ℓ+vℓ(d))≤min(a,b_ℓ)+vℓ(d) gives
log ord_(M_D^t)(Z) ≥ t log M_D−O_(K,r)(t n+t log d)
for all t≥1. For actual positive integer d with B1^d|S and B1>n, d=O(n) and logd term negligible. Thus this cofactor comparison has essentially full multiplicative order even for all powers of the stripped factorial, despite its possibly enormous height. At t=1 it is also immediate from Z≡D^−d mod M_D and the elementary order loss factor at most d.

The precise all-local test statement is a depth-sensitive necessary condition and the order statement is a high-order compression obstruction. Neither says arbitrary cofactors must have a small smooth representative or low order: the actual singleton may satisfy both. No global fixed-shift closure.
