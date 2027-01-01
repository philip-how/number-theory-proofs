# Exact opposite-factor carry and cubic-scale survival for a true factorial square owner

1 January 2027. Direct original fixed-shift integer-divisibility restriction, independent of abc/GRH. If a distant opposite prime has the congruence required to kill a factorial Pell anti-character ray, the actual square contact forces a small integer carry. This excludes ALL such opposite primes for very high actual p (down through cube-root height divided by any fixed power of log n), not merely large CM coindex. The final cubic-scale refinement uses the classical exact rank-zero calculation for fixed elliptic curve 54.a2, cited below. No proof that a killer must exist; hence no arbitrary square-owner exclusion.

Fix c≠0, let F=n!/|c| for large n, s=sign c∈{±1}. Then F is integral and divisible by all primes ≤n, so both F+s and F−s are odd and prime to every prime ≤n. Suppose p>n prime and p²|(F+s); write true cofactor Q=(F+s)/p²>0. Let q be ANY prime divisor of F−s with q≡χ modp for either χ∈{±1}. This is a broader necessary congruence than the actual quadratic Frobenius condition χ=(2/q) for the Pell anti ray (see scope). No bound on other repeated primes or exact depth two is needed.

**Theorem.** If any such q exists, then
    Q ≥ (p−3)/2,       p³ ≤ 2F+O(p²).
More strongly for every fixed B≥0, for all sufficiently large n there is NO such q whenever
    p³ ≥ F/(log n)^B.                                    (T)
Thus in particular every high actual square owner with p at a fixed positive multiple of F^(1/3), or above that height, has no opposite prime congruent to either ±1 modulo p. The theorem asserts no absence of the owner itself.

## 1. Exact carry, using p² not just ordinary contact

The opposite values are coprime (gcd divides2 and odd), so p≠q. Write q=kp+χ with k positive even integer (both primes odd; k≤0 cannot give q≥3). Put t=(F−s)/q>0, odd. The actual identity
    q t=p² Q−2s
gives χ t≡−2s modp and therefore t=ap−2χs for integer a. Positivity and oddness force a≥1 odd, as a≤−1 negative for large p and a=0 even. Multiply:
    (kp+χ)(ap−2χs)=ak p²+χ(a−2s k)p−2s.
Comparison gives the exact carry
    L=(a−2s k)/p ∈ Z,       Q=ak+χL.                      (1)
Here L is odd and nonzero because a odd, k even, p odd. Thus a+2k≥|L|p≥p.

For a=1, k≥(p−1)/2 and |L|≤(1+2k)/p. Hence Q≥k(1−2/p)−1/p≥(p−3)/2 (exact cancellation of the 1/p terms). For a≥3, k≥2, a+2k≤(1/2+2/3)ak=(7/6)ak, so ak≥6p/7 and Q≥ak(1−7/(6p))≥6p/7−1≥(p−3)/2. Multiplying by p² gives the elementary first assertion. No class field input.

## 2. If p³≥F/polylog, actual carry reduces to two moving cubic equations

Assume (T). Then Q≤O_B(p(log n)^B). Since a+2k≤(5/2)ak for every a≥1,k≥2, (1) gives Q≥ak(1−5/(2p)), hence
    ak=O_B(p(log n)^B),   |L|≤(a+2k)/p=O_B((log n)^B).
Also a+2k≥p ⇒ either a≥p/2 or k≥p/4, so the other variable ≤O_B((log n)^B). Since p exponentially large in nlogn by (T), these min bounds separate the two branches for large n. The elementary upper already gives p³≤2F+O(p²), so log p=(1/3+o(1))logF.

(a) Small a odd. Here k grows, so L has sign −s; put H=−sL≥1 odd. Then k=(pH+s a)/2. Substitute Q from (1):
    2F = aH p³ + s(a²−2χH)p² − 2s.                     (2)
Both a,H polylogarithmic and positive odd. The leading and quadratic coefficients are odd; constant has v_2=1, linear zero. Its Newton polygon above2 has slopes −1/2 of length2 and 0 of length1, so the local quadratic root block is irreducible over Q_2 (a rational 2-adic root cannot have half-integral valuation). Hence the cubic is NEVER fully split over Q.

(b) Small k even. Here a grows, forcing L>0 odd. Then a=pL+2s k, Q=kL p+2s k²+χL, so
    F = kL p³ + (2s k²+χL)p² − s.                       (3)
Leading A=kL>0, B0=2s k²+χL integral, both polylogarithmic. We next rule out full rational splitting uniformly in all positive even k and odd L, not just bounded.

## 3. Fixed elliptic curve excludes every fully split case of (3)

If A Z³+B0 Z²−s split into three rational roots, all roots nonzero and by rational-root theorem their numerators (in lowest terms) are ±1. Their reciprocals z1,z2,z3 are nonzero integers satisfying the monic reciprocal polynomial
    z³−s B0 z−s A=0.
Thus Σz_i=0, product z1 z2 z3=s kL, pairwise sum Σ z_i z_j=−s B0. Among these nonzero real numbers, two have one sign and the third opposite, with positive magnitudes u,v and u+v. Allowing repeated roots throughout, this forces
    uv(u+v)=kL,
    u²+uv+v²=sB0=2k²+δ L,   δ=sχ∈{±1}.
Set U=(u+v)/k>0, W=(u−v)/k, and T0=uv/k²=(U²−W²)/4. These equations give
    U²−2=T0(1+δU).
Denominator 1+δU cannot vanish, because then δ=−1, U=1, making left side −1. Put w=δ U and V=(1+w)W. Eliminating T0 yields
    W²=(w³−3w²+8)/(1+w),
    V²=(1+w)(w³−3w²+8).
Now z=1/(1+w) is nonzero rational and ρ=V z² gives
    ρ²=4z³+9z²−6z+1.
With X=4z+3, Y=4ρ this is the rational elliptic curve point
    Y²=X³−51X+142,     X≠3.                            (4)

But this fixed elliptic curve has rank 0 and rational torsion order3. Primary exact LMFDB record https://www.lmfdb.org/EllipticCurve/Q/54/a/2 (Cremona 54a3) lists simplified model precisely Y²=X³−51X+142, MW rank0 and group Z/3, with nonidentity points (3,±4); see displayed simplified model, Mordell–Weil group/generator, and integral points. This is an established rank calculation, not a BSD rank inference. Explicit model conversion if desired: X=4u0+3, Y=8v0+4−12u0 yields v0²−3u0 v0+v0=u0³; substituting u0=x0−1,v0=y0+2x0−2 gives the database minimal model y0²+x0 y0=x0³−x0²−3x0+3. Thus the only finite rational X-coordinate is 3 (the two inverse points), contradiction to z≠0 in (4). This proves no fully split cubic of type (3), with no parameter height bound and no assumption roots distinct. Together with the local Newton polygon, both branches avoid all fully split cases.

## 4. Uniform prohibition of genuine factorial evaluations of these nonsplit cubics

All coefficients of the cubic in (2) or (3) have height polylogarithmic in n, with exponent depending only on fixed B. Write generically A p³+B0 p²−C0=D0 F, A≥1, D0=1 or2, C0=s or2s nonzero fixed. There are only two remaining factorization types over Q: irreducible or linear times irreducible quadratic (including possible fixed multiplicity only within the fully split case already removed).

Irreducible case. Set X0=A p and multiply by A² to get the monic integral cubic
    G(X0)=X0³+B0 X0²−C0 A²=D0 A² F.
Its polynomial discriminant nonzero and polylogarithmic (bounded by a fixed power of coefficients). Apply the abelian/S3 small local derangement lemma proved in the earlier [factorial cube-root exclusion](factorial-cube-root-square-exclusion.md), opening stronger cube-root width section: every irreducible integral cubic has a rational prime ℓ≪sqrt(|Δ_K|) with no local root in Q_ℓ, allowing a ramified prime; weaker polynomial discriminant bound also suffices here. Since |Δ_K|≤|disc G|≤polylog(n), ℓ≤polylog(n). For all large n, v_ℓ(F)≥floor(n/ℓ)−v_ℓ(c)≫loglog n, while v_ℓ(disc G)=O_B(loglog n). As G(X0)=D0 A²F, the latter high valuation exceeds 2 v_ℓ(disc G). Monic polynomial resultant Bézout bound gives v_ℓ(G'(X0))≤v_ℓ(disc G); strong Hensel then gives a Q_ℓ root, contradiction. This is index-safe and does not assume unramified polynomial discriminant. Alternatively use standard effective Chebotarev polynomial discriminant bound for an unramified derangement in the fixed-degree splitting/compositum field; polylog height yields ℓ≪polylog n.

Reducible linear times irreducible quadratic. By Gauss's lemma choose primitive integral factors L1(Z), G2(Z) times rational constant; since original polynomial integral the constant can be taken integer content. All factor coefficient heights are polylog by usual Mahler measure factor bound; all content, leading coefficients and nonzero quadratic discriminant also have polylog size. The quadratic splitting field has nonprincipal primitive quadratic discriminant character of conductor at most (log n)^C for a fixed C(B). Let Y=exp(sqrt(log n)). Every prime ℓ∈[Y,n] exceeds all the possible content, coefficient and discriminant bad primes, and fixed c, for large n. For χ_2(ℓ)=−1 (quadratic inert), G2(p) is an ℓ-unit since irreducible mod ℓ. Thus all v_ℓ(F) of the exact cubic equation are carried by L1(p).

Uniform Siegel–Walfisz prime theorem in progressions or equivalent character form applies for every x∈[Y,n] with modulus≤(log n)^C≤(log x)^(2C). It gives quadratic inert prime logarithmic sum θ_inert(x)=(1/2+o(1))x uniformly in this range, with e.g. arbitrary log-power error (take fixed exponents for this C). Partial summation then yields
    Σ_(Y≤ℓ≤n, inert) log ℓ/(ℓ−1) = (1/2+o(1)) log n.
Since logY=sqrt(logn)=o(logn), the omitted bottom range is harmless. Legendre's formula has total weighted valuation error O(n), as each prime contributes O(log n) and π(n)=O(n/logn). Removing fixed |c| costs O_c(1), so
    Σ_(Y≤ℓ≤n,inert) v_ℓ(F) log ℓ = (1/2+o(1)) logF.
Uniformity includes moving quadratic fields of this polylog discriminant cap. Consequently log|L1(p)|≥(1/2+o(1))logF. But its degree1 coefficients polylog imply log|L1(p)|≤log p+O_B(loglogn)=(1/3+o(1))logF. Nonzero linear value follows nonzero exact product. Contradiction.

Both nonsplit types excluded, proving (T) for every fixed B≥0. No unproved moving-discriminant PNT at polynomial n-sized moduli is assumed; the cap here is polylog, vital for direct SW.

## 5. Interpretation and limitations

For the actual factorial mixed Pell field K=Q(√sf(F(F+s))), at any odd q|F−s we have F≡s, F+s≡2s modq, so F(F+s)≡2 and its quadratic character at q is exactly (2/q). For a nontrivial relative Frobenius in an elementary p anti scalar-action extension with conjugation character χ_K·ω (ω cyclotomic modp), the rational Frobenius must fix that translation, forcing q≡χ_K(q) modp. This is the standard earlier factorial exterior ray reflection condition; q is unramified in K and different from p since rows coprime. The present arithmetic result eliminates EVERY opposite q with either needed sign congruence high enough, independently of unit formula or previous class computations. Hence any such actual canonical anti extension, when present, splits at the entire opposite bank for (T); no killer exists there. We have not proved that some opposite killer MUST exist (and previous class-field norm barriers indicate this need not follow automatically). This remains a direct original p² necessary condition on opposite-bank killing, not exclusion of the p itself nor fixed-shift squarefree infinitude.

The proof is classical apart from the fixed established 54.a2 rational rank calculation (not a named modern conditional conjecture) and standard prime/number-field results already referenced. It does not invoke Effective ABC, Roth, Ridout, GRH or prime-value speculation. For polynomial-height moving cubic coefficients the irreducible argument still works in sufficiently small exponent range, but uniform quadratic inert factorial mass would need additional justified analysis; no extension beyond arbitrary fixed polylog factors in (T) claimed in this note.

## Collective extension

Primality of the owner p is not used beyond oddness and being large. The same proof holds with an odd integer P>n and P² dividing F+s, and an opposite prime q congruent to either sign modulo P. In particular, if P is the product of chosen actual square-divisor prime powers, a common opposite source congruent to the same sign modulo all chosen prime powers is excluded whenever P³≥F/(log n)^B. This restricts shared killers, not the existence of the original square-divisor portfolio.

AI-assisted research note; independently checked internally, not externally refereed.
