# Pointwise cubic-height obstruction to an invisible native owner, via an oriented residue clique

28 December 2026. AI-assisted proof note. A pointwise arithmetic profile exclusion, not an unrestricted singleton theorem. No priority claim.

Let r>3 prime, p any prime with ord_p(2)=2r, p=1+2rt. Put η=2^(-2) modp, primitive rth root. Let χ(u)=u^((p−1)/r) as an order-r multiplicative character with values in <η>. For z∈F_r^× define e(z)∈F_r by χ(1−η^z)=η^{e(z)}. Define S_i(p)=Σ z^(−i)e(z) for even 2≤i≤r−3, as in [the Bernoulli–Mirimanoff identity](fermat-oriented-growing-rank-residue-signatures.md#6-bernoullimirimanoff-diagonal-moments).

**Theorem.** If all S_i(p)=0, then
    p ≥ 1+r(r−1)(r−2).
Using additionally the recent Cochrane preprint arXiv:2612.36673v1, Proposition 1.3, one gets
    p > 1+r((r−1)/10)^(5/2).
The first bound is unconditional using established Hanson–Petridis theorem; the second is conditional on the indicated recent preprint theorem (not independently proof-audited here). Thus every native p below the respective cubic or 7/2-power cutoff has some nonzero even moment.

Proof: χ(−1)=1 since r odd; χ(η)=η^(2t). Since 1−η^(−z)=−η^(−z)(1−η^z), we have e(−z)=e(z)−2tz. Hence F(z)=e(z)−tz is even on F_r^×. The characters z↦z^i, i=0,2,...,r−3, form a basis of all even functions on F_r^× over F_r, with diagonal coefficient extraction Σ z^(−i)F(z)/(r−1). The linear tz does not contribute to any even moment, so all S_i=0 implies F(z)=d constant and e(z)=tz+d.

For distinct nonzero a,b∈F_r, use x=η^a,y=η^b. Then
    χ(x−y)=η^(t(a+b)+d),
    χ(x−1)=η^(ta+d), χ(y−1)=η^(tb+d),
as follows by factoring y and using χ(−1)=1. With f(x)=1/(x−1), χ(f(x)−f(y))=η^(−d), independent of distinct x,y. Thus A={f(η^a):a≠0} has size r−1 and A−A lies in one fixed multiplicative coset of kerχ, together with zero. Scale A by a scalar carrying coset to kerχ. Hanson–Petridis, Refined estimates concerning sumsets contained in the roots of unity, Proc. London Math. Soc. 122 (2021), 353–358, Theorem1.2, https://arxiv.org/abs/1905.09134, doi:10.1112/plms.12322, says |A||B|−|A∩(−B)|≤|H| when A+B⊂H∪{0} for a proper multiplicative subgroup H of a prime field. Apply with B=−A,H=kerχ of order(p−1)/r. This gives (r−1)(r−2)≤(p−1)/r. Cochrane, Breaking the square-root barrier for Paley cliques and bilinear character sums, arXiv:2612.36673v1 (22 December 2026), https://arxiv.org/html/2612.36673v1, Proposition1.3, says min(|A|,|B|)<10|H|^(2/5) under same hypotheses; giving the stated stronger bound. Both are exact monochromatic-difference conditions; no unsupported character-sum cancellation bound is used.

## Actual square-owner/cofactor consequence

In M=(2^r+1)/3, assume p is the sole repeated prime (in particular exact depth2), and write M=p^h C, h≥2 even (or any 2≤h<r), with C squarefree coprime p. Let V_i be the independently calculated full deterministic Bernoulli–Mirimanoff RHS from that identity. If the ordinary cofactor C already realizes the full even moment vector, namely
    Σ_(q|C) S_i(q)=V_i for all even i,
then actual reciprocity gives h S_i(p)=0 for every i. Since h<r, all S_i(p)=0. Thus the profile is impossible for p below the cubic bound (or the conditional stronger bound). Equivalently, for an actual singleton square owner below that threshold, removal of the owner's entire multiplicity must change at least one even moment of the canonical signature. This is a genuine actual factor/cofactor detection, not an assertion that the ordinary-cofactor equality is automatic. Given arbitrary ordinary factors one cannot conclude the signature of C matches the full vector; no generic exclusion follows. Also applies to a known partial factorization whose residual owner is sole unknown factor and has depth h coprime r.

## Weaker alternative profile when r divides the true index t

Suppose r|t, so χ(η)=χ(2)=1. It suffices that S_i(p)=0 only for indices i with 2^i≠1 modr; other even moments may be arbitrary. Then the even function e(z) itself is invariant under z↦2z (basis argument). Consequently χ(1+η^z)=χ((1−η^(2z))/(1−η^z))=1 for z≠0, and for z=0 also χ(2)=1. Therefore H0+H0⊂kerχ, H0=<η> size r; no zero sums since r odd. Hanson–Petridis with A=B=H0 yields r²≤(p−1)/r (A∩−A empty), hence p≥1+r³. Cochrane likewise p>1+r(r/10)^(5/2). This permits potentially many nonzero moments when ord_r(2) is small, while specifically targeting the high index t divisible by r. Again actual owner may fail this profile, no generic exclusion.

If t not0 modr but the symmetrized F(z)=e(z)−tz is invariant under 2z, then χ(1+η^z)=η^(tz) for z≠0, yet χ(2)=η^(−t), so diagonal z=0 differs. This identity does not directly give a monochromatic additive clique. The next section treats this case by a different transform.
## Large-fiber obstruction under doubling invariance, arbitrary true index

Now allow t arbitrary, and suppose only S_i(p)=0 when 2^i≠1 modr. Thus F(z)=e(z)−tz is even and F(2z)=F(z) for z≠0. Let M0 be the maximum fiber cardinality of F on F_r^×, and set m0=min(M0, floor((r−1)/2)). Choose a subset J of size m0 in one fiber and I=F_r^×\J. For a∈I,b∈J let x=η^a,y=η^b, so x≠y and neither equals1. Since H0 has odd order, x+y≠0. Then χ(x+y)=η^(t(a+b)) from χ(1+η^(a−b))=η^(t(a−b)), because F(2(a−b))=F(a−b). Also χ(x+1)=η^(ta), and χ(1−y)=η^(tb+F(b)). Set
    A={1/(η^a+1):a∈I},
    B={−1/(1−η^b):b∈J}.
The maps are injective, and A+B consists of
    −(x+y)/((x+1)(1−y)),
all nonzero with χ value η^(−F(b)), constant on J. Scale to kerχ. Thus Hanson–Petridis gives
    p ≥ 1+r m0(r−1−m0),
and the recent Cochrane proposition gives
    p > 1+r(m0/10)^(5/2).
No diagonal a=b issue because I,J disjoint. This works for every t, no need r|t.

Consequences: if F takes K distinct values, M0≥(r−1)/K; when p≪r³ the unconditional bound forces many distinct values, K≫r³/p with absolute constants (specifically r−1−m0≥(r−1)/2). If nonzero even moment indices are all divisible by a divisor g of r−1, then F is invariant under multiplication by the subgroup of F_r^× of order g. Every nonempty fiber has at least g elements, and m0≥min(g,floor((r−1)/2)). Thus the same pointwise lower bounds apply in terms of stabilizer g, as long as doubling invariance holds. This allows genuinely nonconstant F and many nonzero moments.

Actual cofactor formulation: in a row M=p^h C with sole repeated native p, h<r, define residual even moments R_i=V_i−Σ_(q|C)S_i(q) = h S_i(p). The profile conditions are exactly equivalent to R_i=0 for indices with 2^i≠1, and, if using the stabilizer version, R_i=0 unless g|i. Inverting the even moment coefficients of R_i/h gives F up to its constant term; fiber cardinalities do not depend on shifting that constant. Hence this is an explicit pointwise owner exclusion from residual ordinary-cofactor arithmetic, with no need to know p's individual column in advance, whenever the residual moment profile and candidate p size violate the displayed bounds. These conditions are not forced by merely having one square owner. No generic conclusion.
## Robust near-affine profile: sparse deviations, no doubling invariance

A general sparse-deviation strengthening is available. Assume the symmetrized F(z)=e(z)−tz equals a constant d on M=r−1−s exponents, where s is number of exceptional exponents (the good set G⊂F_r^×). F even implies the bad set is symmetric. On G join a,b when a−b lies in the bad set. Max degree ≤s, so a greedy independent set I has size m≥ceil(M/(s+1)). For distinct a,b∈I the three F-values at a,b,a−b all equal d. The same reciprocal transform f(η^a)=1/(η^a−1) gives χ(f(η^a)−f(η^b))=η^(−d). Hence HP gives p≥1+r m(m−1), and Cochrane condition gives p>1+r(m/10)^(5/2). This already generalizes affine zero profile without doubling invariance.

There is a stronger asymmetric HP rectangle. Choose any I⊂G of size k with 1≤k≤M and k(s+1)<M. Let J⊂G consist of all b with b∉I and a−b good for every a∈I. Each a forbids at most s bad differences and itself, so |J|≥M−k(s+1)>0. A={1/(η^a−1):a∈I}, B={−1/(η^b−1):b∈J} are injective and A+B lie in constant χ coset η^(−d); no zeros because I,J disjoint. HP now yields
    p ≥ 1+r k [M−k(s+1)].
For M≥2(s+1), take k=floor(M/(2(s+1))) giving |J|≥M/2 and product at least M²/(8(s+1)), hence p≥1+r M²/(8(s+1)). This improves the unconditional sparse-deviation scale from r³/(s+1)^2 to r³/(s+1) when s=o(r). The symmetric greedy clique has better min-side for Cochrane, giving the previous conditional ~r^(7/2)/(s+1)^(5/2), while the asymmetric rectangle optimizes HP. One can take the stronger of both inequalities and of the affine exact bound when s=0.

Actual cofactor formulation unchanged: residual even moments R_i=h S_i(p) reconstruct F up to additive constant by Fourier inversion (gcd(h,r)=1, as actual h<r). Sparse deviations and their count s do not depend on constant. Thus for an actual isolated repeated p, if residual cofactor moment vector determines F with at most s deviations from a constant, the indicated lower bound forces p large or excludes that actual owner under this profile. Unlike earlier weakening, no restriction on t, doubling, stabilizer, or which frequencies survive. Ordinary-cofactor profile is not automatic.
## Quadratic residual phase: second Möbius clique and robust deviations

This is an independent weakening of all-even invisibility: suppose F(z)=d+A z² on all F_r^×, equivalently only S_2(p) may be nonzero among the even moments. A arbitrary, no doubling invariance or assumption on t. Define
    X_a=η^a/(1−η^a)², a≠0.
Then X_a=X_b iff a=±b, since
    X_a−X_b=(η^a−η^b)(1−η^(a+b))/((1−η^a)² (1−η^b)²).
Choose one representative in each ± pair, so |A0={X_a}|=(r−1)/2. For distinct representatives, all factors nonzero. The χ log of difference is exactly
    F(a−b)+F(a+b)−2F(a)−2F(b)
because linear t phases cancel. For quadratic F the expression equals −2d by (a−b)²+(a+b)²=2a²+2b². Thus A0−A0 lies in constant χ coset plus0. Scaling and Hanson–Petridis gives
    p ≥ 1+r [(r−1)/2][(r−3)/2].
Cochrane preprint gives
    p > 1+r((r−1)/20)^(5/2).
This excludes a genuinely nonconstant residual phase, which can have (r−1)/2 distinct values and need not be doubling-invariant. Unlike the prior large-fiber profile, no sparse physical support requirement.

Robust version: suppose F(z)=d+A z² except s exceptional nonzero exponents. The exceptional set E is symmetric, so s even. Choose good representatives G of ± pairs, size M=(r−1−s)/2. For a∈G, bad b∈G if a−b or a+b exceptional: for each z∈E the equations give b=a−z or its negative, hence at most one chosen representative. Thus max bad degree ≤s. Greedy independent I has size ≥ceil(M/(s+1)), and transformed X_a clique yields unconditional p≥1+r m(m−1) and conditional p>1+r(m/10)^(5/2), with m=ceil(M/(s+1)). Stronger asymmetric HP: choose any k good representatives I, let J good representatives outside I with all a±b good for a∈I. Excluding at most k(s+1) gives |J|≥M−k(s+1). Then A={X_a:a∈I}, B={−X_b:b∈J} has all sums nonzero with log −2d; HP gives p≥1+r k(M−k(s+1)), and for M≥2(s+1) this is at least 1+r M²/(8(s+1)). Same actual isolated owner interpretation via residual cofactor moments R_i/h; except for additive constant, F recovered exactly. The profile allows residual polynomial close to quadratic in physical evaluations, not just close to constant. No unrestricted singleton conclusion.

Possible higher-degree analogue: difference log D_F(a,b)=F(a−b)+F(a+b)−2F(a)−2F(b). For quartic terms D_F=12A a²b²−2d, rank-one bilinear phase, no longer constant. Further fractional transforms using X_(2a)=X_a²/(1+4X_a) only give character relations of rational products unless special scaling invariances; no direct higher-degree clique theorem asserted.

