# Eventual injectivity of every fixed higher power kernel for dyadic shifts

Standalone extension of weighted rank-one quadratic separation and the higher Kummer moving-amplifier note. This is a fixed-shift result.

## Theorem
Fix a prime-power base a=p^u≥2, signed integer c≠0, and fixed integer k≥2. For sufficiently large n with a^n+c>0, let T_k(n) be its positive kth-power-free kernel, obtained by retaining each prime exponent modulo k in [0,k−1].

1. If k is even, all T_k(n) are eventually pairwise distinct.
2. If some odd prime q|k satisfies p not congruent to 1 modulo q (including p=q), all T_k(n) are eventually pairwise distinct.
3. Otherwise every value T_k(n) occurs at most q times among sufficiently large n, for every prime q|k; in particular at most the least prime factor of k.
4. For dyadic bases a=2^u, all fixed k≥2 satisfy exact eventual global injectivity.

This is unconditional and does not require gcd(a,c)=1. It applies to higher kernels of actual cofactors: if z^k is any actual removed kth power divisor, the cofactor (a^n+c)/z^k has exactly T_k(n). Thus in injective cases no two sufficiently large rows can have actual cofactors with the same kth-power kernel, regardless of removal height. This is not an exclusion of a fresh isolated square owner and does not establish fixed-shift squarefree infinitude.

## Reduction to prime exponents
Equality of kth-power kernels of two positive integers is equivalent to their ratio being a rational kth power. If q|k, this implies equality of q-power kernels. For q=2, eventual injectivity for prime-power a and arbitrary signed c is the result of [the quadratic rank-one proof](shifted-power-eventual-kernel-injectivity.md). Thus it suffices to prove the claimed odd-prime q bounds. The cutoff may depend on q (hence k) and a,c; no uniformity in unbounded k is asserted here.

## Common Kummer field and chosen near-one S-units
Suppose n<m share q-power-free kernel D, so a^n+c=D y_n^q, a^m+c=D y_m^q. Take real qth roots (q odd)
x_j=y_j(D/c)^{1/q},    j=n,m.
Then x_j^q=1+a^j/c, and r=x_m/x_n=y_m/y_n is positive rational. Let L=Q(ζ_q,x_n)=Q(ζ_q,x_m), degree ≤q(q−1), with fixed primitive qth root ζ_q and the chosen real embedding of x's into C. Put
U_j=(x_j−ζ_q)/(x_j−1).
The numerator and denominator nonzero. At every embedding τ, |τ(x_j)|=|1+a^j/c|^{1/q}≍_{a,c,q} a^{j/q}, hence τ(U_j)=1+(1−τ(ζ_q))/(τ(x_j)−1) differs from 1 by O(a^{−j/q}), uniformly. Principal log L_j=log U_j has |L_j|≍a^{−j/q}; all embedding-wise principal logs are O(a^{−j/q}).

At the chosen embedding, x_j real, with fixed sign (positive if c>0, negative if c<0), |x_j|>1 and strictly increasing in j for large j. The exact formula
|U_j|²=1+2 x_j(1−Re ζ_q)/(x_j−1)²
shows log|U_j| has constant nonzero sign and strictly decreasing absolute value: for x>1 the function x/(x−1)² decreases, for x<−1 the magnitude is y/(y+1)² with y=−x>1, also decreasing. This monotonicity will guarantee that the global unit below is not 1. It avoids any need for Northcott or regulator bounds.

## Local valuations
Set T_j=u j−v_p(c)>0 for large j. At a finite prime v not above p, if a^j/c has negative valuation (v over a prime dividing c), then x_j also has negative valuation and all x_j−ζ_q^i have the same valuation; if a^j/c is a unit, product ∏_i(x_j−ζ_q^i)=a^j/c is a unit and all factors integral, hence all units. Thus U_j is supported only above p, even at primes above q.

At v|p let e_v=v(p). The element x_j is a unit. For p≠q, q-th roots of unity distinct modulo v imply exactly one factor x_j−ζ_q^i of positive valuation e_v T_j and all others valuation zero. Its index is the orientation. Then v(U_j)=+e_v T_j if distinguished root ζ_q, −e_v T_j if root1, and zero otherwise. Set R_j=T_j in this case.

For p=q, all differences of distinct roots have valuation e_v/(q−1). For j large the factor product valuation e_v T_j forces one factor larger than this threshold; it is unique, and the rest have valuation e_v/(q−1) by the ultrametric inequality. Thus distinguished factor valuation e_v(T_j−1). The U_j valuation is ±(e_v/(q−1))[(q−1)T_j−q] when root ζ_q or 1 is distinguished, zero otherwise. Set R_j=(q−1)T_j−q. The integers R_j are strictly increasing positive and comparable to j beyond a uniformly fixed cutoff, in both cases. Consequently if the orientations match at every v|p for two rows, W=U_m^{R_n}/U_n^{R_m} is a global unit of L. The finite valuations also show h(U_n)≪_{a,c,q} n.

## Alignment and the sharper q multiplicity
Since x_m/x_n=r rational and both x are p-adic units, r is a rational p-unit. Its qth power is (1+a^m/c)/(1+a^n/c)≡1 modulo p. If p≠q and p not congruent1 modulo q, the only rational residue with qth power 1 in F_p^× is 1; hence x_m≡x_n at all v|p and orientations match.

If p=q, r≡1 mod q as well since F_q^× has order q−1. Directly
r^q−1=(a^m/c−a^n/c)/(1+a^n/c)
has rational q-valuation T_n. LTE for odd q yields v_q(r−1)=T_n−1. At every v above q this gives v(x_m−x_n)=e_v(T_n−1)>e_v/(q−1) for large n, forcing the same distinguished root. Thus orientations match in the exceptional local characteristic too.

For p≠q with p≡1 mod q, fix any one sufficiently large row n_0 of the prescribed D. For every other row j, the rational p-unit x_j/x_{n_0} reduces to one of q roots of unity in F_p by the above trace identity. If two rows j,k take the same residue, their own rational ratio ≡1 mod p, and all orientations match. Once aligned repetitions are excluded, at most q rows are possible. This is much sharper than simply counting every possible pattern over primes p.

## Aligned repetition exclusion by the actual small unit
For the common field and aligned rows n<m, take W=U_m^{R_n}/U_n^{R_m}, a global unit. Its chosen complex logarithm is F=R_n L_m−R_m L_n. Since R_m>R_n and the nonzero real parts of L_n,L_m have the same sign and strictly decreasing absolute magnitude, Re F≠0. Hence W≠1. Put V=a^{−n/q}. At every embedding τ, a logarithm of τ(W) is F_τ=R_n log τ(U_m)−R_m log τ(U_n) (the chosen logs principal for near-one elements), with |F_τ|≪_{a,c,q} m V. Thus h(W)≪m V because W is a global unit, and |F|≪mV. Also mV≫1: otherwise for mV sufficiently small, all τ(W)=exp(F_τ) satisfy |τ(W)−1|<1, contradicting the nonzero integer absolute norm |N_{L/Q}(W−1)|≥1 since W≠1 is integral. This elementary argument replaces any unit-height or regulator lower bound.

The exact nonzero form R_m L_n+F=R_n L_m has absolute magnitude O(n a^{−m/q}). Apply complex Matveev Cor.2.3 to the algebraic logarithms of U_n,W with chosen logs L_n,F, coefficients R_m,1 and fixed degree ≤q(q−1). Choose logarithmic-height parameters A_1=C n, A_2=C' mV, since mV uniformly bounded below and heights and absolute logs have the stated upper bounds. Order W last; the weighted parameter is B=max(1,R_m A_1/A_2,1)≪n/V. Thus log(eB)≪n. The lower bound on log absolute value is −C n² mV, while the elementary upper bound is log(C n)−(m/q)log a ≤−c m for large n. Hence n² a^{−n/q}≫1, contradiction for all sufficiently large n, with constants uniform in common Kummer field and orientations. This proves the claimed aligned exclusion and completes the theorem.

Primary logarithmic theorem: E. M. Matveev, Izv. Math. 64:6 (2000), equation (1.3) p1218 and Cor.2.3 p1219, DOI 10.1070/IM2000v064n06ABEH000314. The corollary explicitly allows arbitrary nonzero logarithmic forms, complex, with weighted B=max(1,max_j |b_j|A_j/A_last). Primary pages:
https://m.mathnet.ru/links/99d5f9a0c7b2d21034ac5e3ed959c9f4/im314_eng.pdf#page=2
https://www.mathnet.ru/links/11696330cc866d273c92c771a63da235/im314_eng.pdf#page=3

## Prior overlap and limits
The repository's torsion-anchored-sunit-uniform-field-multiplicity.md §5 already gives uniform bounded multiplicity for every fixed higher kernel of shifted powers via classical unit equations, but it does not give eventual injectivity or the small eventual q bound proved here. The repository's factorial-higher-kernel-recurrence-gaps concerns factorial families, not these shifted powers. The prior shifted-power-odd-c-same-kernel-rigidity.md treated quadratic kernels and a restricted comparison regime, not higher Kummer injectivity. No novelty for the underlying Matveev theorem is claimed. The present distinct content is eventual global injectivity, uniform over the varying fields for fixed base, shift and k, obtained by the actual-small-unit trick.

The result is solely about repeated kth-power classes. A row with arbitrary actual kth-power divisor and a fresh kernel remains possible. No case of Erdős #1102 is closed.


## Extension: non-prime-power bases with rank-one valuation offsets

The same proof gives a broader arbitrary-base statement. Fix a≥2 and signed c≠0; let q be an odd prime. Let e_ℓ=v_ℓ(a), f_ℓ=v_ℓ(c) for ℓ|a. Suppose the vector of effective offsets f_ℓ+1_(ℓ=q) q/(q−1) is proportional over Q to e_ℓ. This includes gcd(a,c)=1 and q∤a. Then every fixed q-power kernel of a^n+c occurs eventually at most q^s times, where s counts the rational prime divisors ℓ of a such that ℓ≡1 mod q. In particular eventual exact injectivity holds when s=0.

Proof: for same q-kernel D use the real radicals x_j=y_j(D/c)^(1/q) and common Kummer field L=Q(ζ_q,x_j) as in the prime-power proof above. Rational ratios x_m/x_n. At a prime v over each ℓ|a, the local product x_j^q−1=a^j/c has valuation e(v/ℓ)(j e_ℓ−f_ℓ). If ℓ≠q, unique distinguished root valuation that amount and others zero. If ℓ=q, unique distinguished root with valuation e(v/ℓ)(j e_ℓ−f_ℓ−1), others e(v/ℓ)/(q−1), so numerator-minus-denominator has nonzero magnitude e(v/ℓ)(j e_ℓ−f_ℓ−q/(q−1)). Outside a, all ratios U=(x−ζ)/(x−1) units as previously. Under the proportionality hypothesis choose common integer r_j=dj−b for a fixed rational offset b/d; every local U valuation is then a fixed rational scalar times r_j determined by the distinguished orientation. For a fixed aligned pattern, W=U_m^{r_n}/U_n^{r_m} is a global unit, and monotonic Re log|U| makes W≠1. Its height and every embedding logarithm O(m a^{-n/q}), so integral norm W−1 gives m a^{-n/q}≫1. The exact same two-log weighted Matveev contradiction n² a^{-n/q}≫1 holds. Therefore aligned repetitions are excluded.

At ℓ=q rational ratio r=x_m/x_n≡1 mod q and LTE give v_q(r−1)=n e_q−f_q−1, forcing same orientation at all places above q. At each ℓ≠q, ratio r reduces to a qth root in F_ℓ, necessarily1 unless ℓ≡1 modq. Fix a reference row for given D; rational ratios to reference yield at most q possible residues at each of the s exceptional primes. Same vector of residues means pair ratio congruent1 at each exceptional prime, and automatic alignment elsewhere. Thus at most q^s rows.

When gcd(a,c)=1 and q exceeds every prime divisor of a, effective offsets vanish and there are no exceptional primes. Hence for any fixed coprime a,c, every sufficiently large odd prime q with q≤κ n/log n (κ=log a/40) and q>max_{ℓ|a} ℓ has exact simultaneous injectivity between n<m. Indeed all local valuations are ℓ≠q and absolute e(v/ℓ) j e_ℓ, so the normalized finite height sum is ≤j Σ e_ℓ log ℓ =j log a, independent of q. The [growing-q weighted Matveev proof](fixed-shift-growing-prime-kernel-separation.md) proceeds with identical d≤q² and V≤n^{-20}, no other modifications. Smaller prime exponents satisfying the same proportionality and s=0 converge by the fixed-q argument. The result does not claim arbitrary base exact separation when offsets are nonproportional or some prime divisor is 1 modulo q.

These are exact repeated-kernel exclusions, not generic actual-owner or fixed-shift squarefree-infinitude theorems.
