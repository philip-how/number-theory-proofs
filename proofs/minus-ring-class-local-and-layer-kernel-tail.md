# Minus-branch ring class extension and quartic-per-layer arbitrary-owner bound

2 January 2027. AI-assisted partial result. This note extends the existing plus-only ring-class theorem [Ring-class kernels record square depths in 2^n+1](plus-one-ring-class-square-depth.md) to the minus sign, fills its omitted even-2-adic and ramified-3 local cases, and derives a stronger quantitative upper bound on every actual squarepart of even minus rows from the known even-plus class-order theorem. The fixed-shift squarefree-infinitude cases remain open.

## 1. Exact new scope

Write N=2^n+σ=d z², σ=±1, n≥4, z odd, d>1 squarefree; j=n mod2, X=2^((n+j)/2), K=Q(√(2^j d)), B=O_K. For σ=+1 the full fundamental unit calculation was already proved in the prior plus-only note. For σ=−1 the following extension is elementary.

The maximal fundamental unit greater than one (modulo sign) is

    ε = X+z√d                  (n even),
    ε = (X+z√(2d))²/2          (n odd).

Both have norm one. Here are details to fix the minus parity cases. For even n, d≡7 mod8, so B=Z[√d] and norm−1 units are impossible modulo four. If ε=δ^k with δ=a+b√d the fundamental unit, k even gives rational part 2A²−1 odd, contrary to X even. For k=2h+1 odd the trace expansion of δ^k has an overall factor a dividing X, so a is a power of2, necessarily even. The final term k a(a²−1)^h uniquely minimizes the 2-adic valuation to v_2(a), forcing X=a, contrary to positivity if k>1. Thus k=1. For odd n, d'=2d is even squarefree and X+z√d' has norm +2; its square divided by2 is a unit. If this unit were an even power, dividing X+z√d' by the corresponding half power would give √2 in K, impossible because d>1. Thus if it is δ^(2h+1), the integral element α_0=(X+z√d')δ^−h satisfies α_0²=2δ and norm +2, with positive real and irrational coefficients a,b (α_0>√2). Then a even, and the expansion of α_0^(2h+1)/2^h gives 2^h X. Its rational part is divisible by a, so a is a power of2; the last term k a(a²−2)^h uniquely minimizes valuation v_2(a)+h, again forcing X=a and k=1. A negative-norm fundamental generator is impossible because it would express this positive-norm unit as an even power. The edge d=1 cannot occur for minus n≥4: for even n it is one away from a square, for odd n it is 7 mod8.

For any f|z, ε and its inverse already belong to Z+fB, so the conductor Picard kernel is the entire projective residue-unit product. More generally, at arbitrary depths on primes dividing 2z, the exact local image of ε gives the following formulas. The standard exact sequence is Keith Conrad, *The conductor ideal of an order*, (5.7) and Theorem 5.3, https://kconrad.math.uconn.edu/blurbs/gradnumthy/conductor.pdf. Use ordinary Picard groups throughout; narrow analogues have same norm-sign contribution when full unit groups agree.

## 2. Odd prime depths and the previously omitted ramified 3 case

For any odd p|z let a=v_p(z), χ=(Δ_K/p), and e≥1 the requested conductor depth. At this prime the maximal local basis 1,√(2^j d) is valid (2 invertible). The rational coefficient of ε is a p-unit in either parity and sign: even case X power2; odd case X²+σ≡−σ mod p since 2^n+σ≡0. Its projective coordinate t=(irrational coefficient)/(rational coefficient) has v_p(t)=a. Near scalars the multiplication law is

    t ⊕ u=(t+u)/(1+Dtu),   D=2^j d.

For odd p and v_p(t)≥1, multiplication by p (raising original unit to pth power) raises the valuation exactly one; taking a prime-to-p power preserves it. This follows by expanding (1+t√D)^k; the constant coefficient is a unit, and the linear term k t has uniquely lowest valuation among odd terms when k=p or p-unit. Thus scalar-principal quotient has size p^(e−1), cyclic by taking v_p(t)=1, and unit image has order p^max(0,e−a). Its local kernel has cardinality p^(min(e,a)−1)(p−χ), as for plus sign in the prior note.

For p unramified this kernel is cyclic, with residual part of size p−χ coprime to p and cyclic principal part. For p≥5 ramified the full projective group is cyclic C_(p^e): all units are scalarly represented by 1+t√D and [p]t for any unit t has exact valuation1 by the uniquely lowest term p t (other middle odd terms have valuation≥2 and final t^p D^((p−1)/2) valuation≥2). Quotient gives C_(p^min(e,a)).

**The ramified p=3 case, omitted from the prior plus theorem, has exact alternative structure in either sign.** Here v_3(D)=1. All projective units have t∈Z/3^e, and

    [3]t=(3t+D t³)/(1+3D t²).

The principal subgroup t≡0 mod3 is cyclic C_(3^(e−1)). If D/3≡1 mod3, any unit t triples to exact valuation1, so the entire projective group is cyclic C_(3^e), with kernel C_(3^min(e,a)). If D/3≡−1 mod3, Hensel gives t0∈Z_3^× with t0²=−3/D (unit square residue1); thus [3]t0=0 exactly. Its class has order3 and is disjoint from the principal subgroup already modulo3. The full projective group is then C_3×C_(3^(e−1)). Since the fundamental unit coordinate belongs to the principal part at exact valuation a, its quotient is

    C_3 × C_(3^(min(e,a)−1)).

This is the full missing ramified-3 structure, not a claim of cyclicity in the exceptional branch.

## 3. Complete local 2-adic table

Write m=floor((n+1)/2) (so X=2^m) and e≥1. All groups below are the projective residue quotient modulo the fundamental-unit image, i.e. local Picard kernels.

* **Odd n (either sign):** K radicand D=2d, maximal local ring Z_2[√D]. A unit has odd rational coefficient, so represent projectively by arbitrary t∈Z/2^e. Doubling is 2t/(1+D t²), denominator odd, raising valuation exactly one. Hence full group C_(2^e), and ε=X²+σ+Xz√D has v_2(t)=m. Quotient C_(2^min(e,m)). This recovers known plus and extends to minus.
* **Even n, minus:** d≡7 mod8, local basis 1,√d. A unit has exactly one odd coefficient. Those with odd rational coefficient correspond to even t, forming cyclic C_(2^(e−1)) because doubling raises valuation one for even t. Those with odd radical coefficient differ by the class of √d of order2. Thus full projective group C_2×C_(2^(e−1)). The class of ε=X+z√d is the involution √d times near-scalar t'=X/(z d), v_2(t')=m. Killing ε identifies that involution with inverse t', and imposes only relation [2]t'=0 on the principal cyclic factor. As [2] raises val one, the quotient is cyclic
    C_(2^min(e−1,m)).
  This covers e=1 (trivial) and all higher depths.
* **Even n, plus:** d≡1 mod8 so B⊗Z_2 splits Z_2×Z_2. The projective group is the ratio group (Z/2^e)^×, trivial e=1 and C_2×C_(2^(e−2)) for e≥2 (principal near1 subgroup modulo4). Choose a 2-adic square root s of d; local coordinate ratio of ε is R=(X+zs)/(X−zs). Both denominators odd and v_2(R+1)=m+1. Thus R is the sign involution times near1 element −R with exact v_2(−R−1)=m+1≥3. Quotient by R identifies sign with inverse near1 element and kills its square, whose distance to1 has valuation m+2. Hence the local Picard kernel is cyclic
    C_(2^max(0,min(e−2,m))).
  This fills the previously unlisted even-plus case.

At any conductor f supported on primes dividing 2z, combine all these local kernels by CRT as a direct product: the image of the single fundamental unit has at each local factor order a power of that factor's prime (proved above, including sign involution for2). These orders are pairwise coprime, so one exponent can select any desired local powers simultaneously. Thus global unit image separates exactly. For minus this extends the entire plus depth theorem to both parities; for either sign it adds missing local cases with explicit group structure.

For primitive minus rows n=2^s r, fixed s≥0, r odd prime, assume initial 2^(2^s)−1 squarefree and r does not divide it. Every p|z has order with odd part r (otherwise LTE from initial adds no valuation because r≠p). Thus p≡1 mod r; number of distinct p is O_s(r/log r) by size and spacing gives ∑1/p=O_s(log r/r). At physical conductor z, unit index one implies h(Z+z B)/h(B)=z(1+O_s(log r/r)), the minus counterpart of the prior primitive plus layer ratio. No class-number upper bound independently forces z=1.

## 4. Quantitative upper bound on every even-minus square owner via dyadic factorization

Write n=2^s m with m odd, s≥1. The exact factors in

    2^n−1=(2^m−1) ∏_{j=0}^{s−1}(2^(2^j m)+1)

are pairwise coprime (Fermat-type identity: each later plus factor is 2 modulo each earlier factor, and every factor is odd). Hence the parity kernel D_−(n) of 2^n−1 is the product of the parity kernels of ALL these factors, with no cancellation.

Use the repository's [pointwise parity-kernel theorem] giving D_±(x)≫x²/log²(2x) at all x, including odd exponents, after harmless adjustment of constants for finitely many small x. For even plus rows the [exact maximal dyadic prime class-order theorem] gives D_+(x)≫x⁴/log²(2x) for every even x, again adjust the fixed exceptions. These cited results are unconditional and all-height. Multiply them: first two factors at odd m each use quadratic, all j≥1 plus factors use quartic. There is a fixed absolute constant C>1 with

    D_−(n) ≥ C^(−s−1) m^(4s) 2^(2s(s−1))
              / [ (log(2m))^4 ∏_{j=1}^{s−1}(log(2^(j+1)m))² ].

Equivalently, uniformly in n=2^s m,

    log D_−(n) ≥ 4s log m+2s(s−1)log2
                  −(2s+2)loglog(2n)−O(s+1).           (4)

For each fixed s≥1 this gives D_−(n)≫_s n^(4s)/(log n)^(2s+2). Even the s=1 case supplies a quartic-over-log⁴ lower kernel bound at every even-minus exponent, stronger than the general quadratic bound. For pure dyadic exponents n=2^s (m=1),

    log D_−(n) ≥ (2/log2)(log n)²−O(log n loglog n).

This quadruples the leading pure-dyadic coefficient furnished by one native odd-valuation prime per cyclotomic rank. It also handles arbitrary mixtures of a large two-adic part and unrestricted odd m, rather than fixed finite prime support. Every actual square divisor b²|2^n−1, at any owner height, satisfies

    b ≤ 2^(n/2)/sqrt(D_−(n)),

so (4) is a direct complementary upper bound at the extreme square-root end. It does not constrain an ordinary or Wieferich isolated owner well below that scale, and supplies no claim of squarefreeness.

## Prior repository links for public note

- plus-one-ring-class-square-depth.md (prior plus-only depth result; new parts here are minus and the missing local cases)
- shifted-powers-pointwise-square-kernel.md (§4 quadratic lower bound)
- dyadic-class-order-certificates.md or fermat-universal-dyadic-maximal-class-order.md (§4 even-plus quartic lower bound)
- native-odd-valuation-cyclotomic-layers.md (native layer coefficient comparison; complementary, not superseded on odd-prime-supported rays)
