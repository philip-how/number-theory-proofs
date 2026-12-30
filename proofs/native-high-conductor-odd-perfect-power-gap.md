# Uniform no odd perfect powers in high-conductor primitive cyclotomic norms

30 December 2026. Elementary 2-adic formal root and coefficient dominance. This is an actual norm restriction in a growing high-conductor sector, not a generic odd-depth owner exclusion. It complements the native odd-depth/class-order work; no ABC, Vojta or Subspace Theorem input.

## 1. Polynomial lemma

Let f(X)∈Z[X] have degree d>=2, constant coefficient1, and all roots simple. Assume coefficients f_j satisfy |f_j|<=64·4^j. For each odd integer h>=3, let g_h(X)=f(X)^(1/h)=Σ_j>=0 a_j X^j denote formal branch with constant1 in Q[[X]]. Assume these series satisfy, uniformly in h,j:
 h^(2j) a_j∈Z,   |a_j|<=64·4^j.     (1)
Then whenever X=2^L is an integral power of2 with
 log X >= 100 d log(2d)      (2)
there is no integer Y>1 such that f(X)=Y^h with h odd>=3. All logarithms natural except notation 2^L.

Proof. For X even, f(X) odd and ≡1 modX. The map z→z^h is bijective on odd residue classes modulo any power of2 because h odd and the finite unit group a 2-group. Thus Y≡1 mod X, and Y>1 implies Y>=X+1. Coefficient bound gives |f(X)|<=128(4X)^d (geometric sum for X>=2). Therefore
 h log X < log f(X)<=log128+d(log4+log X).
Condition (2) implies h<d+1, hence h<=d (integer). In particular k=floor(d/h)>=1, H=h^(2k) is odd integer. Put P(X)=Σ_(j=0)^k a_j X^j. By (1) H P has integral coefficients. The series converges 2-adically at X since all denominators odd. Its value g_h(X) is odd and satisfies g_h(X)^h=f(X); reducing modulo X^(k+1) and using uniqueness of odd h-root gives
 H[Y−P(X)] ≡0 mod X^(k+1)
as an integer congruence. Indeed g_h(X)−P(X)∈X^(k+1) Z_2.

On archimedean side, |Y|<=128^(1/h) (4X)^(d/h) and |P(X)|<=128(4X)^k, so
 |H(Y−P(X))|<=256 h^(2k) 4^(d/h) X^(d/h).
The gap k+1−d/h is at least 1/h. By (2),
 log X > h log256+2kh log h+d log4
 (right-hand side <=d[log256+2log d+log4]).
Hence the previous bound < X^(k+1), and congruence forces Y=P(X) exactly.

Now Q(T)=H^h[f(T)−P(T)^h] is an integer polynomial. It is not identically zero, since f has simple roots and cannot be an h-th power polynomial. The coefficient l1-norm estimates ||f||_1<=128·4^d and ||HP||_1<=128 H·4^k give
 ||Q||_1<=H^h·128·4^d+(128 H·4^k)^h<=2·H^h·128^h·4^d
because kh<=d. Thus
 log ||Q||_1 <= log2 +2d log d+d log128+d log4.
Every root has modulus <=1+||Q||_1 by elementary Cauchy bound and nonzero integral leading coefficient. Condition (2) makes X strictly larger. Contradiction to Q(X)=0. This proves lemma.

## 2. Cyclotomic families meet (1) uniformly

For any squarefree R>1, let f(T)=Φ_R(T). It is monic integer with constant1 and all roots simple. Euler product
 f(T)=Π_(e|R)(1−T^e)^(μ(R/e)),
 g_h(T)=Π_(e|R)(1−T^e)^(μ(R/e)/h)
holds in the formal constant1 branches. For binomial coefficients binom(±1/h,j), the denominator divides h^(2j). Indeed for a prime ℓ∤h, numerator Π_(a=0)^(j−1)(±1−a h) has valuation at least v_ℓ(j!) (count each ℓ^v among an invertible progression; at least floor(j/ℓ^v) multiples). For ℓ|h, numerator coprime ℓ and denominator valuation j v_ℓ(h)+v_ℓ(j!)<=2j v_ℓ(h), since v_ℓ(j!)<=j/(ℓ−1). Products of coefficients at T^j have sum of underlying binomial indices<=j, so their denominators all divide h^(2j). This proves integrality part of (1).

For |T|=1/2, each factor 1−T^e has log absolute value bounded in modulus by −log(1−2^−e). Sum over all positive e is <=2 (use −log(1−u)<=u/(1−u), then geometric series). Hence |f(T)|<=e², |g_h(T)|<=e^(2/h) on that circle; constant1 analytic branches exist in |T|<1. Cauchy coefficient bound gives |f_j|<=e² 2^j, |a_j|<=e^(2/h) 2^j. These are stronger than lemma hypotheses.

For odd squarefree R>1 and c∈{1+i,1−i,−1+i,−1−i}, let
 f(T)=Φ_R(cT) Φ_R(bar c T) ∈ Z[T].
Coefficients integral because conjugate polynomial product in Z[i][T] is rational. Constant1 and all roots simple: each factor simple; a cross-root would make c/bar c=±i equal ratio of odd-order R-th roots, impossible. Degree d=2φ(R). Apply same Euler product separately to cT and bar c T. Formal h-root coefficients have denominators dividing h^(2j) in Gaussian integer ring by previous binomial argument; constant1 series fixed by conjugation, so h^(2j) a_j∈Z. On |T|=1/4, |cT|=√2/4<1/2 and likewise bar c, so total log absolute bounds <=4. Thus |f_j|<=e^4 4^j<64·4^j and |a_j|<=e^(4/h)4^j<64·4^j. All lemma hypotheses hold uniformly over R,c.

## 3. Actual native applications

For odd m>=1, dyadic C>=2, N=Cm, R=rad(N)=2 rad(m), D=N/R. Norm of the primitive cyclotomic element α=2−ζ_N is Φ_N(2)=Φ_R(2^D). If C!=4 and m>1, d=φ(R)>=2, X=2^D; thus whenever
 D log 2 >=100 φ(R) log(2φ(R)),
norm α is not an odd perfect power with exponent>=3. It is also nonsquare by Granville's primitive odd-valuation theorem unless N=6, which is outside this high conductor sector. Therefore it is not a perfect power at all in this sector. For m=1 pure Fermat seeds, Φ_N(2)=2^D+1; odd powers impossible directly since Y odd and Y^h−1=(Y−1)(1+Y+...+Y^(h−1))=2^D would have odd second factor>1. Squares impossible because consecutive even factors Y−1,Y+1 powers2 force Y=3,2^D=8, but here D power2 and cannot equal3. This handles m=1 with no size restriction.

For C=2,m=3^a ramified correction, the native factor α0=α/(ξ−1) has norm Φ_(2·3^a)(2)/3 rather than Φ_N(2); the uniform lemma constant1 does NOT apply directly to /3. This fixed prime-power ray is already handled by Schinzel–Tijdeman/Siegel in existing proof, no new uniform bound claimed there.

For C=4 let R0=rad(m) odd>1, D0=m/R0 odd, b=1+i. Irreducible Aurifeuillian factors have rational norms N Φ_m(±b) (main factorization proof, up to primitive root choice and conjugation). By cyclotomic identity Φ_m(Z)=Φ_R0(Z^D0), and (±b)^D0=cT where c one of ±1±i and T=2^((D0−1)/2), each norm is f(T)=Φ_R0(cT)Φ_R0(bar c T) in §2. Whenever
 ((D0−1)/2) log 2 >=100 [2φ(R0)] log(4φ(R0)),
each norm not odd perfect power; and Gaussian native odd-valuation theorem excludes squares for m>5. Thus each is not a perfect power at all in this high conductor sector.

These explicit inequalities permit moving radicals, large dyadic C (first case), and large repeated odd prime powers. They go beyond applying named fixed-polynomial Schinzel–Tijdeman when R varies, and do not rely on a bound for p's height. For sufficiently large rank admitting earlier bounded-power divisor classification, if p is native repeated owner depth h>=2 and relevant irreducible factor norm is not a perfect power, then it cannot be a pure P-power and owner class order lower bound >J h applies at **all depths**, odd or even. In arbitrary low-D sectors this proof does not remove odd pure-power exceptions. It also does not rule a factor whose primitive support is a pure P-power but which has a distinct imprimitive factor (full factor is then not pure, so individual P class order still constrained; localization questions differ). No fixed-shift closure.
