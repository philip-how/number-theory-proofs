# Exact minimum index and minimizing generators in the reverse factorial cubic

AI-assisted deduction, 30 December 2026. This is a new use of a classical solved family of cubic Thue inequalities, not a new general Thue theorem. It yields a global index classification without a house restriction. It detects the actual exterior square-part index but does not itself exclude arbitrary repeated owners.

## Theorem

Fix c>0 integral and n sufficiently large (threshold depending on c). Put N=n!, decompose N=R U³ with R cube-free and U positive integral, and let

 L=3c R U,  M=2c² R,  s=L/M=3U/(2c),
 f(Z)=Z³+L Z+M.

Then s is a positive integer, f is irreducible with signature (1,1), and for a root θ put K=Q(θ), J=[O_K:Z[θ]], and

 d=∏_(ℓ prime) ℓ^floor(vℓ(M)/3),      ξ=−θ+sθ².

The integer d is bounded in terms of c alone. Both θ/d and ξ/d are integral, and J/d³ is a positive integer. Suppose

                      J³/d³ < L−M+1.                       (1)

Then the exact minimal index of K is

 m(K):=min_(ψ∈O_K\Q)[O_K:Z[ψ]] = J/d³.

Moreover the complete list of integral generators attaining m(K) is

                ± θ/d + Z,       ± ξ/d + Z.                (2)

Condition (1) holds in particular whenever log J=o(log n!), and thus for true singleton exterior repeated owners with log p=o(log n!) and fixed depth, or for any bank of exterior repeated owners with log P=o(log n!), where

 P=∏_(p>n) p^floor(v_p(n!+c)/2).

In every row covered by (1), the entire exterior part P of J occurs in the minimum index with exactly those exponents. A second consequence, not requiring (1), is that at any actual exterior repeated prime p>n, every p-index-free integral generator ψ satisfies

                 J²[O_K:Z[ψ]] ≥ L−M+1.                    (3)

In particular if J²<L−M+1 at any such p, K is not monogenic. For a true singleton exact-depth-two owner, log J=log p+O_c(n), so p≤(n!)^(1/6−ε) for fixed ε>0 implies this nonmonogenicity. The global classification (2), under the stricter (1), holds e.g. if p≤(n!)^(1/9−ε), and more generally whenever the actual P≤(n!)^(1/9−ε).

The nonmonogenicity cutoff immediately above is a sufficient condition from this short Thue argument. The [earlier global principal-norm gap, §§8–10](factorial-cubic-global-principal-norm-gap.md) proves the stronger exponent 1/5−ε by a separate exterior divisibility argument. The new conclusion here is the exact unrestricted minimum and its full signed-translate list in (1), not an improvement of that exponent.

The conclusion is a necessary structural signature of an actual prime-square owner. It does not assert monogenicity on squarefree rows; interior indices can also prevent monogenicity.

## 1. Prior arithmetic and the imported Thue theorem

We use the reverse cubic previously defined in [the reverse cubic index-gap note](factorial-reverse-cubic-elementary-index-gap.md). For completeness f is strictly increasing on R and f(−1)<0<f(0) for late n, so its unique real root is strictly between −1 and 0; the rational root theorem proves irreducibility. Its polynomial discriminant is −108 c³ R²(N+c). Also log R=O(n), by Chebyshev, and log U=(1/3)log N+O(n). Hence s is integral for late rows (vℓ(U)→∞ at every fixed ℓ), and L≥3000 M⁴ eventually.

Write an arbitrary integral ψ as (W+Aθ+Bθ²)/J with W,A,B∈Z; this is possible since J annihilates the additive quotient O_K/Z[θ]. For nonrational ψ, (A,B)≠(0,0). Comparing its three conjugate differences with those of θ gives

     I(ψ)=[O_K:Z[ψ]]=|F(A,B)|/J²,
     F(A,B)=A³+L A B²+M B³.                               (4)

At any exterior prime p>n dividing N+c, p is prime to 6cRU for late n. The mod-p f has a double root r=−c/U and a distinct simple root −2r: using RU³≡−c, verify f(r)=f'(r)=0 and r≠0. Hensel separation of these two factors and the quadratic discriminant calculation at odd p give

                  v_p(J)=floor(v_p(N+c)/2).              (5)

Indeed the two factors have unit resultant and the maximal étale quadratic order has discriminant exponent 0 or 1 according to parity of the polynomial discriminant exponent.

At a good interior prime ℓ≤n with ℓ∤6c, put r_ℓ=vℓ(R)∈{0,1,2}. Here ℓ∤N+c. If r_ℓ=0, polynomial discriminant exponent zero gives vℓ(J)=0. If r_ℓ=1, Eisenstein gives tame total ramification with field discriminant exponent 2, again J exponent zero. If r_ℓ=2, the Newton polygon has slope −2/3, since the coefficient L has valuation at least 2 and M valuation 2. The local field is totally and tamely ramified of degree 3, with field discriminant exponent 2, and polynomial discriminant exponent 4; thus vℓ(J)=1. At the finite bad primes ℓ|6c the polynomial discriminant valuation is bounded in terms of c: vℓ(R)≤2 and vℓ(N+c)=vℓ(c) eventually. In particular

       J=P R2 exp(O_c(1)),   R2=∏_(ℓ≤n, ℓ∤6c, r_ℓ=2) ℓ,

where exp(O_c(1)) here is a positive factor bounded above and below by c-dependent constants. This more precise identity justifies each sufficient asymptotic condition on J or P in the statement.

The classical input is Wakabayashi, *On a family of cubic Thue inequalities*, RIMS Kokyuroku 1160 (2000), pp.80–85, Theorem 3, p.83, https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1160-11.pdf. The later journal article has DOI 10.1016/S0022-314X(02)00010-0; we use the explicitly available preliminary theorem with the larger constant 3000. For positive integers a,b with a≥3000 b⁴, the primitive solutions (x,y), y≥0, to

    |x³+a x y²−b y³|≤a+b+1

are the listed trivial pairs (±1,0), (0,1), (±1,1), and (b/g,a/g) with g=gcd(a,b) (the separately listed zero pair is irrelevant to primitive nonzero vectors). We only use the inclusion in this list, not which pairs attain any smaller threshold.

Apply with a=L,b=M, changing A to −A and flipping both signs if necessary for B≥0. If F(A,B) is nonzero and |F(A,B)|<L−M+1, divide (A,B) by their positive gcd; the primitive value remains below L−M+1, hence below L+M+1. The ratios ±1 cost at least L−M+1 already on primitive pairs, so the only possible lines are

              A/B=∞, 0, w=−M/L=−1/s.                    (6)

## 2. Local obstruction at actual exterior repeated primes

Fix p>n with j=v_p(J)≥1. Work with the three p-adic roots of f in an algebraic closure, writing r for the double residue and −2r for the simple residue as above. Each ψ_i is integral. For a simple-root and a double-root image, θ_i−θ_k is a p-adic unit, and

   ψ_i−ψ_k=(θ_i−θ_k)(A−Bθ_l)/J,

where θ_l is the other double-root image. If B=0, integrality forces v_p(A)≥j. For ratio A/B=0 or w, the ratio is p-integral and is not equal to r modulo p: r is a unit and w=(2/3)r differs from r. Thus A−Bθ_l has valuation v_p(B), again forcing v_p(B)≥j and v_p(A)≥j. In every one of the three lines (6), homogeneity yields v_p(F(A,B))≥3j, so by (4) v_p(I(ψ))≥j.

Consequently if ψ is p-index-free, none of (6) is permitted, and the Thue theorem proves (3). This works for arbitrary actual repeated p, regardless of other repeated primes or the total index.

## 3. Minimal index along each of the three possible lines

For an integral nonrational α whose coefficient pair in the (θ,θ²) basis is a primitive integer pair, let e(α)>0 generate the denominator lattice along its line: the possible rational coefficients t for which tα+a∈O_K for some rational a are exactly (1/e(α))Z. This follows because the projected lattice O_K/Z in K/Q is a rank-two lattice; its intersection with a rational line is a rank-one lattice containing the primitive line Zα. In particular e(α)|J. Equivalently, for a positive denominator e in lowest terms, such a t exists if and only if (α+A)/e is integral for some integer A. Indeed if t=m/e, gcd(m,e)=1, then e(tα+a)−mα=ea∈O_K∩Q=Z, and multiplication by an inverse of m modulo e gives this equivalence. Since the index scales cubically with t and is invariant under rational translation when the resulting element is integral, the minimum index along this line is I(α)/e(α)³.

First take α=θ. We claim e(θ)=d. At actual exterior p|J, a simple-root and double-root difference is a unit, so no p-denominator is possible even after rational translation. At every good interior ℓ|J, θ has normalized valuation 2 at the unique totally ramified prime of index 3, i.e. rationally normalized valuation 2/3, so subtracting a rational number cannot make it divisible by ℓ. Thus only bad fixed primes ℓ|6c can contribute to e(θ). At any such ℓ put q=floor(vℓ(M)/3) and r=vℓ(M)−3q∈{0,1,2}. Since vℓ(L)→∞ and q is bounded, θ'=θ/ℓ^q is integral, satisfying

 Z³+(L/ℓ^(2q))Z+M/ℓ^(3q)=0.

If r>0, the Newton polygon is a single slope −r/3 for late n; all root valuations are r/3, which cannot be canceled by any rational integer translation to produce valuation ≥1. More generally a rational translation of noninteger ℓ-adic valuation is impossible because rational valuations are integral; if the proposed original denominator is ℓ^(q+1), then the translation numerator must itself be divisible by ℓ^q to avoid negative valuation, reducing to the stated normalized case. If r=0, the scaled polynomial discriminant has valuation vℓ(27)∈{0,3} for late n because vℓ(L/ℓ^(2q))→∞. If all conjugates θ'_i plus a rational translation were divisible by ℓ in the algebraic closure, all three pairwise differences would have valuation ≥1, forcing polynomial discriminant valuation ≥6. This is a contradiction. Thus no ℓ-denominator beyond ℓ^q is possible. The lower bound e(θ)≥d holds because θ/d is integral (L divisible by d² eventually, M divisible by d³ by definition). All prime factors of d are fixed bad primes, since vℓ(M)≤2 for ℓ∤6c. Hence e(θ)=d as claimed. Its minimal index is J/d³.

Next take α=ξ=−θ+sθ². It is integral and has primitive coefficient pair (−1,s). The index form gives I(ξ)=J, since F(−1,s)=−1 by L=Ms. At exterior p|J, the same simple/double conjugate difference is multiplied by −1+s(θ_i+θ_k)≡−1−sr=1/2 mod p, since sr=−3/2. This is a unit, so again no exterior denominator even after rational translation. At good interior ℓ|J, ξ=−θ(1−sθ) has the same rationally normalized valuation 2/3 as θ because s is integral and θ has positive valuation. Thus e(ξ) is supported on bad primes and bounded in terms of c. For all late n, s is divisible by every possible such bounded denominator at the bad primes, and ξ+θ=sθ² is divisible by that integer in O_K. Therefore ξ and −θ have exactly the same allowed denominators up to rational translation (apply the congruence for e(ξ) and e(θ) in both directions), so e(ξ)=d. Its minimum index is also J/d³, attained by ξ/d, which is integral by the same congruence.

Finally take α=θ², whose coefficient pair is (0,1) and I(α)=JM. As before exterior p|J is forbidden, either by the simple/double difference (multiply by θ_i+θ_k≡−r, a unit) or the line-0 argument. Thus e(θ²)≤O_c(1) R2, since all good interior factors of J are single powers and the remaining bad factors are bounded. Put R1=∏_(ℓ≤n, ℓ∤6c, r_ℓ=1) ℓ. Then M=2c² R1 R2² times a bounded positive integer, so

   I(θ²)/e(θ²)³ ≫_c J R1/R2.

Every prime in (n/2,n] outside fixed bad primes belongs to R1. Every prime contributing to R2 is at most n/2, but primes in (n/4,n/3] have vℓ(N)=3 for large n and do not contribute. The prime number theorem gives log(R1/R2)≥(1/12+o(1))n. Thus for sufficiently large n this line has minimum strictly above J/d³.

## 4. Completion

An integral generator θ/d exists and has index J/d³, so any minimum-index generator has I≤J/d³. By (1) its nonzero index form value |F(A,B)| is at most J³/d³<L−M+1, hence lies on one of the three lines (6). The preceding section gives exactly J/d³ as the smallest possible index, reached only on the θ and ξ lines, at coefficient ±1/d. Since θ/d and ξ/d are themselves integral and O_K∩Q=Z, the rational translate of each attaining generator must be an integer. This proves (2) and the theorem.

The actual exterior factor P is coprime to d because d is supported in fixed 6c. Formula (5) therefore gives exact exterior exponent preservation in the minimum index. If log P=o(log N), then log J=o(log N) by the interior bound log R2=O(n) and bounded bad factors, whereas log L=(1/3)log N+O(n); thus (1). The explicit fractional-cutoff statements follow from the same strict exponent comparisons.

No comparison of the minimum index with an independent monogenicity theorem for these actual fields is established. In particular squarefree rows can have substantial interior index, so exact exterior detection by the minimum index does not settle #1102.
