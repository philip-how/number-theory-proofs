# Uniform index-supported squareowner profiles on arbitrary fixed affine index lines

1 January 2027. AI-assisted proof note; internal mathematical audit, not independent external review. Extension of actual exponent-sharing owner distribution to primes that need not divide the exponent itself, but divide a fixed nonzero affine index form. Fix a≥2 and c≠0 with |c|>1 and gcd(a,c)=1. Fix integers u≥1,v with gcd(u,v)=1 (v may be zero or negative). For positive n with u n+v≠0 put
    J_{u,v}(n)=∏_{p|u n+v, p²|a^n+c} p^{v_p(u n+v)},
    U_{u,v,e}(n)=∏_{p|u n+v} p^{floor(v_p(a^n+c)/e)}, e≥2.
On the at most one exceptional n with un+v=0 define all factors as 1, i.e. omit that row. Then:

1. For any fixed κ<2/3, uniformly X≥1 and sufficiently large Z,
    X^−1 #{n≤X:J_{u,v}(n)>Z} ≪_{a,c,u,v,κ} exp(−κ B(Z)),
    B(Z)=log Z log_3 Z/log_2 Z.
2. The entire sequence (U_{u,v,e}(n))_{e≥2} has a profinite limiting law μ_{u,v}, and its empirical law μ_X converges in total variation at rate O((log X)^−2/3). Its Haar-supported full size tail is
    μ_{u,v}{max_e U_{u,v,e}>Z} ≪ (1+log_3 Z)/log Z,
with empirical bound plus the TV error.
3. Each actual odd squareowner sharing this affine line is a mixed Wieferich prime for a^v(−c)^u, and if p∤uv it lies outside the exponent-sharing p|n sector. For fixed u,v, on density-one integer and relative-density-one prime center rows n∈(X,2X], there are no actual affine-sharing prime divisors p>X^γ for any fixed γ>1/2 (by the [companion rational corridor theorem](actual-independent-fixed-shift-short-rational-index-corridor.md), whose direct large-marker bound applies whenever p>X^γ after setting θ=γ if γ≤1). This statement is for prime contacts, not merely squareowners. For γ>1 the bound is trivial from p|un+v and finite u,v.

The laws and tails apply only to these actual affine-supported squareowners. No generic unpaired high-prime exclusion follows.

## 1. Uniform support tail, actual tame and lifted contact

Because gcd(u,v)=1, every prime dividing un+v is coprime to u. Because gcd(a,c)=1, any prime dividing a^n+c is coprime to ac. For an odd supporting prime p let d_p=ord_p a, w_p=v_p(a^{d_p}−1). At a square contact the admissible exponents form at most one residue class mod ord_{p²}a, which equals d_p p if w_p=1 and d_p otherwise. Intersecting with un+v≡0 mod p gives a single residue class mod p d_p if it is nonempty. For the Haar exponent U (renamed ξ here to avoid confusion with the fixed u), the support probability is at most 1/(p d_p). As a and −c are multiplicatively independent, the rank-two prime inventory (see [exponent-sharing owner distribution](fixed-shift-exponent-sharing-owner-distribution.md)) gives
    Σ_{p>Y, supporting} 1/(p d_p) ≪Y^−2/3.

The empirical support probability is uniformly
    X^−1 #{n≤X: ∃p>Y, p|un+v, p²|a^n+c} ≪ Y^−2/3 + X^−1/3.        (1)
For p≤X^{2/3}, count the single residue class as X/(p d_p)+1. For p>X^{2/3}, except for the finitely many n≤|v|+1, write un+v=p k>0, k=O_u(X^{1/3}), and a^{k-v}≡(−c)^u mod p from the actual contact. The nonzero rational marker after clearing denominator has log height O_{a,c,u,v}(1+k), hence at most O((1+k)/log X) primes above X^{2/3}. Each p,k determines at most one n. Summing gives O(X^{2/3}/log X) pairs; the finitely many n with nonzero affine form and small n contribute only O(1) fixed prime factors, absorbed uniformly. This proves (1).

The same arithmetic identity at square depth is a^{pk}≡(−c)^u a^v mod p², which gives [a^v(−c)^u]^{p−1}≡1 mod p². Under the actual tame contact and p∤u it is equivalent to the square contact via the principal p-adic logarithm. In particular it forces a mixed-base Wieferich condition, rather than individual Wieferich for c if v≠0.

## 2. Strong uniform index-factor tail (affine prefix)

Let L(n)=|un+v|≥1. It is at most C_{u,v} X for n≤X, so the tail is empty for Z>C X. Fix η>0 sufficiently small. Using (1), remove the event of any supported p>Z^η at polynomially small relative cost. Also remove L(n)/rad L(n)>Z^η, with polynomially small cost from its finite 1/2 moment: the injective affine map n↦un+v takes values of size ≤C X, and absolute values have multiplicity ≤2, so the ordinary positive-integer average bound for (m/rad m)^{1/2} applies up to constant. That average is bounded uniformly by the nonnegative multiplicative divisor expansion and convergent Euler product (nontrivial local terms start at exponent2). Thus outside exceptions, if J>Z then b=rad odd J≥.5 Z^{1−η}, all its primes ≤Z^η.

Choose d|b by the descending independent divisor rule: include p unless p divides the lcm of previous selected tame orders. Then gcd(d,D(d))=1, omitted b/d|D(d), and dD(d)≥b where D(d)=lcm_{p|d}d_p. Every prefix divisor of d is independent. Since d is coprime to u, any eligible divisor d' fixes n modulo d' by un+v≡0 and at most one tame phase modulo D(d') by a^n≡−c; these are compatible for actual rows and CRT gives one class mod d'D(d').

If d≤Z^{1−2η}, sum the bound 1+2X/Z^{1−η} over all such d; relative cost O(Z^{-η}+Z^{-2η}) using Z≤C X. If d>Z^{1−2η}, select a prefix d' crossing Z^{1−3η}, so Z^{1−3η}≤d'≤Z^{1−2η}; possible because every prime ≤Z^η. The affine CRT +1 contribution is O(Z^{-2η}) after normalization. The remaining sum over d' is at most
    Σ_{d'≥Z^{1−3η}, supported squarefree} 1/(d'D(d'))
    ≪ exp(−(σ−o(1)) B(Z^{1−3η}))
for any σ<2/3 by the rank-two joint reciprocal-order estimate and partial summation, since D(d') equals the actual joint order of a,−c on supported primes. Choose η and σ with (1−3η)σ>κ. The discarded and rounding tails are polynomial and negligible; this proves part 1 uniformly. The key point is that the affine index n need not be divisible by p, yet the bounded-prefix method absorbs the same CRT rounding.

## 3. Quantitative all-depth and full-size profile

The same finite-cutoff proof as in the [companion exponent-sharing quantitative TV theorem](actual-exponent-sharing-quantitative-TV.md) applies, with the predicate un+v≡0 mod p in place of p|n. Explicitly truncate p≤Y and cap depths at H_p=w_p+ceil(A logY/log p), A≥4 fixed. For each odd p∤a, the exact order at this depth is d_p p^{ceil(A logY/log p)}, so the probability a depth reaches the cap is at most Y^−A+1/X, Haar at most Y^−A. The fixed prime2 uses its eventual lifted order. Large actual owner support costs (1) plus the corresponding Haar rank-two tail. The entire truncated depth profile is determined by n modulo lcm of p and these exact orders over p≤Y, whose log is O_A(Y) (the possibly enormous w_p drops out). Take Y=ε_A log X so the lcm≤X^{1/2}. Total variation on the finite residue space is O(X^−1/2) and truncation errors together O((log X)^−2/3). The Haar law is on eventually-one sequences because the sum of square-support probabilities converges and each p has almost surely finite valuation. The convention at the single affine zero changes empirical TV by at most 1/X. This proves the asserted full-depth rate.

For its full-size tail, write W=v_p(a^ξ+c), I=indicator of square contact and affine index support. The Haar expectation of I W log p is ≤w_p log p/(p d_p)+log p Σ_{j≥1}1/(d_p p^j)≤C/p+O(log p/(p d_p)). The baseline uses w_p log p≤d_p log a; the extra depth uses the exact modular order at w_p+j. The extra term is summable on the rank-two inventory. The finite p2 contribution is also finite. Thus E log U_{u,v,2,≤Y}≪1+loglog Y. The Haar event of any supported prime>Y costs O(Y^−2/3); on its complement the full factor equals its ≤Y part. Markov with Y=(log Z)^3 gives O((1+log_3 Z)/log Z), and empirical TV supplies the claimed error. All e≥2 are bounded by the e=2 factor.

For finite menus of affine forms, the joint full-depth TV statement follows by union bounding the separate large-prime and depth cutoffs and using the common finite lcm, with constants depending on the menu. For two distinct primitive affine slopes (u,v),(u',v') with uv'−u'v≠0, any common sharing prime divides that fixed determinant, so the two supported sets intersect only in a fixed finite prime set. In particular different fixed affine profiles are not asserted independent, but their high support is disjoint. This isolates a genuine thin class of unpaired owners without implying anything about owners avoiding every fixed affine line.