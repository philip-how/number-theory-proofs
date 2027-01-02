# Exact-square discriminant weights are literal neutral divisors; large-kernel diversity away from resonance

2 January 2027, 10:00 pass. Direct actual arithmetic bridge between the independently checked 09:30 arbitrary-height discriminant/gcd + multiweight repulsion and the exact literal neutral-factor absorption theorem. It finds MANY exact square discriminator weights when actual neutral banks are available, but identifies precisely why these weights invariably lie outside the factor-gap exclusion. Includes a sharp exact-square-weight count, a genuine conditional high-modulus constraint, and a growing set of DISTINCT squareclasses away from resonance. No generic isolated squareowner exclusion.

## 1. Normalized actual factorial and discriminant

Fix c!=0, write C=|c|, sigma=sgn(c), F=n!/C a positive integer for large n. The normalized original value is F+sigma=(n!+c)/C, positive and rough: every prime factor exceeds n for all sufficiently large n because v_q(n!)>v_q(C) for the finitely many low primes dividing C, and every other q<=n divides F. Fix ANY literal factorization
   F+sigma=K² u v,
where K>n is a true square-erased divisor (in particular any actual exterior squareowner, also composite square erasures and absorbed square factors), and u,v positive. Thus K,u,v are odd and rough. Put A=K v, B=K u, so AB=F+sigma and A,B>1 odd. For each integer b>=1 consider the exact normalized weighted discriminant
   Δ_b=(A b−B)²+4 sigma b
       =(A b+B)²−4bF.                               (1)
This is the earlier weighted formula with a=1 and no residual W, after harmless fixed normalization of the shift. The binary quadratic form Δ(a,b)=(A b−B a)²+4sigma ab has discriminant −16 sigma F, independent of the actual squareowner and the chosen factors.

## 2. Bijection between exact-square weights and neutral factorial divisors

Complete the square:
   (A y)²−(A² b−AB+2sigma)² = 4 sigma F             (2)
when y²=Δ_b. Since A B=F+sigma, this is an exact integer identity.

**Positive shift sigma=+1.** There is a bijection between positive integral b with Δ_b an integral square, and the nontrivial divisors e>1 of F with e≡1 mod A. For each such e put t=F/e, and write
   e=1+A k,  t=−1+A l,   k,l≥1.
The second congruence follows from F≡−1 modA. Both k,l are positive since A>1, e,t>0 and e>1. Their product identity gives
   AB=F+1=A²kl+A(l−k),  B=Akl+l−k.
Then b=kl and Δ_b=(k+l)², by (1). Conversely, if Δ_b=y² choose y>0 (Δ_b>0) and factor (2) with
   e=(Ay+A²b−AB+2)/2,
   t=(Ay−A²b+AB−2)/2.
Both integers by parity (their expressions have same parity since the difference of the squares is divisible by4); since Ay>absolute value of the center they are positive. Their product is F. Mod A (A odd), e+t≡0 and e−t≡2 imply e≡1, t≡−1. The same algebra then gives b=kl. Since b>0 forces k>0, e>1. The e divisor is uniquely determined by b, or directly b=(F−1+e−F/e)/A² is strictly increasing for positive e. Thus the bijection is exact. The divisor e=F does not qualify since F≡−1 modA and A>2.

**Negative shift sigma=−1.** The positive integral weights b with Δ_b a nonnegative integer square correspond to unordered nontrivial factor pairs e,t of F that are BOTH congruent to 1 modulo A, or BOTH congruent to −1 modulo A. Here 'nontrivial' excludes a factor 1. More precisely write e=A k+ε, t=A l+ε, ε∈{1,−1}, k,l≥1. Then AB=F−1=A²kl+ε A(k+l), so B=Akl+ε(k+l). Set b=kl and y=|k−l|; equation (1) gives Δ_b=y². Conversely for Δ_b=y² with y>=0, the center W=A²b−AB−2 satisfies W²−(Ay)²=4F and |W|>Ay. Thus e=(|W|+Ay)/2, t=(|W|−Ay)/2 are positive integral divisors with et=F. Since e+t≡−2 sign(W) modA, e−t≡0 modA, and A odd, both e,t≡ε=−sign(W). Recover k,l; b=kl, so both ≥1. The sign ε is fixed by the sign of B−Ab=ε(k+l), hence the two sign sectors do not duplicate weights. Each unordered pair yields one b, and for a given sign and b its sum k+l and product kl are fixed, so the unordered pair is unique. For actual F=n!/C nonsquare for large n (e.g. any prime in (n/2,n] outside C has valuation1), e≠t, k≠l, so all these squares are positive. In particular any proper neutral divisor e≡1 modA with e>1 gives a square weight via its complement t=F/e≡1 modA.

## 3. Exact resonance band; actual high-modulus constraint if many neutral divisors exist

The parametrization has a severe numerical restriction. In the positive case |B−Ab|=|l−k|<=kl=b. In the negative case |B−Ab|=k+l<=2kl=2b. Consequently EVERY exact-square weight lies inside
   B/(A+s_sigma) <= b <= B/(A−s_sigma),             (3)
where s_sigma=1 for sigma=+1, s_sigma=2 for sigma=−1. The interval is centered at u/v=B/A in relative scale O(1/A); its length is 2 s_sigma B/(A²−s_sigma²)=O(F/A³). Thus in either sign the number of distinct square weights is at most 1+O(F/A³) with absolute constants (A>2). This uses no estimate on the number of divisors of F or the height of the owner.

Consequently in the positive case there are at most 1+O(F/A³) proper nontrivial neutral divisors e|F with e≡1 mod A. In the negative case the same bound times2 applies to their number, by pairing e with its complementary divisor t. If there are m nontrivial pairwise literal-disjoint neutral divisors of F modulo A (so every subset product is a distinct divisor, e.g. blocks with exact-once private primes), and their full product is a proper divisor of F, then their 2^m−1 nonempty subset products all qualify. Therefore
   2^m−1 <= O(1+F/A³).                             (4)
In particular once m>=3, A³ is O(F 2^(−m)), i.e. K v <= O(F^(1/3) 2^(−m/3)), with absolute constants. This is a genuine pointwise necessary height constraint on an actual owner/factor system whenever such a bank exists, even at arbitrary modulus heights. It is not a proof that high owners have neutral banks: the prior Fourier construction of abundant literal neutral banks applies only when the ACTUAL A fits its polynomial/adaptive height caps, far below F^(1/3).

There is an exact nonsquare-kernel divisor gap as well. If u v is not a square and sigma=+1, then u/v cannot equal k² for rational k=l, so l−k nonzero. Since B=K u and A=K v, the integer l−k=B−Ab is divisible by K, hence |e−t−2|=A|k−l|>=A K=K²v. Thus a proper neutral divisor cannot lie in the corresponding additive narrow square-root corridor. In either sign the gap of every square weight is at most 2b, so all square weights NECESSARILY FAIL the earlier gap condition |K(u−bv)|>4b (the condition used to force positive nonsquare Δ in the exact7500-byte gcd dichotomy). This is not a loose estimate: equation (2) explicitly explains how neutral divisors generate squares solely in that forbidden resonance. In particular the exact complete absorption theorem can give exponentially many exact-square discriminator weights at retained actual polynomial-height moduli A, but cannot produce one in the repulsion sector. For an actual A=Kv coprime to C, the top neutral factors of the original n! are also literal divisors of F=n!/C because their primes exceed n/2 and avoid C; their full product is proper if we retain the carrier/private/nonbank part. Thus the bridge to actual neutral banks is exact.

## 4. Growing diversity of large discriminant squareclasses off resonance

Let H=floor(n^(1−theta)) for any fixed 0<theta<1, and restrict to b=1,...,H. For sufficiently large n, K>n ensures K|u−bv|>4b for every nonzero integral gap. We first note that the previous gcd dichotomy and multiweight bound transfer unchanged to the normalized F=n!/C, sigma=±1: local depth at a prime q not dividing C is identical to n!, and at the finitely many q|C the reduction v_q(C) is fixed, so v_q F=(1+o(1))v_q(n!) there. In particular v_q F>=n/(3q) for every q<=n and all sufficiently large n; the same bad-prime harmonic estimate with constant3 in place of2, and the same deep 2-adic condition, give the pointwise Burgess exponent 4sqrt(e)−epsilon with a possibly smaller fixed eta. The aggregate gcd proof is even simpler since ALL K,u,v are q-units for q<=n. It gives at most O_epsilon,C(log n) weights with sfΔ_b<=n^(4sqrt(e)−epsilon), plus at most one zero gap.

Choose a subset I of at least H/4−O(1) consecutive weights on ONE side of u/v, with all |u−bv| comparable by a uniform factor4. Namely if u/v>=H/2 choose b in [1,H/4]; then u/2<=u−bv<=u. If u/v<H/2 choose b in [3H/4,H]; then Hv/4<=bv−u<=Hv. All gaps on I nonzero and share the same sign. Remove the O(log n) exceptional weights of the preceding paragraph. For any remaining two distinct b,b′ in I, their squarefree kernels are DISTINCT, provided choose fixed epsilon with 0<epsilon<4sqrt(e)−2.

Proof of this last assertion. Suppose sfΔ_b=sfΔ_b′=d, and Δ_b=d y², Δ_b′=d y′² with positive integers y,y′. Let g_b=K(u−bv), g_b′=K(u−b′v). By (1),
   |sqrt(Δ_b)−|g_b|| <= 4b/|g_b|,
and the analogous bound for b′. The integer
   I_det = y |g_b′| − y′ |g_b|
therefore has absolute value at most
   (4/sqrt d)( b |g_b′|/|g_b| + b′ |g_b|/|g_b′| )
      <= 32 H/sqrt d.
But d>n^(4sqrt(e)−epsilon) and H<=n, so this is <1 for large n. The determinant is zero. Squaring and using (1) now gives b g_b′² = b′ g_b², or
   (b−b′)(u²−bb′v²)=0.
Since b≠b′ and both are strictly on the same side of u/v, the second factor cannot vanish. This is a contradiction.

Thus every such actual owner/factorization gives at least H/4−O(log n) PAIRWISE DISTINCT squarefree kernels of its genuine weighted discriminants, each >n^(4sqrt(e)−epsilon), for H=n^(1−theta). No bound on K,u,v or on the discriminant total heights. This is squareclass diversity, not linear independence of the squareclasses. A small list of admissible kernel classes cannot cover all these off-resonance weights. It supplies no mechanism forcing a small kernel within this sector; the exact neutral-divisor parametrization above generates squares only within the disjoint thin resonance. This delineates the remaining gap towards excluding arbitrary actual singleton squareowners.
