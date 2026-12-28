# All-exponent nonreduced rank screen for actual fixed rational targets

AI-assisted partial lemma, 28 December 2026. This is an actual fixed-rational arithmetic restriction and uses no profinite model, ABC, Artin or smoothness hypothesis. It does NOT establish squarefree infinitude or exclude all square owners of any fixed-shift family.

Fix nonzero rationals g,b with b≠±1 (so b is not a rational root of unity). Let S contain the finite prime supports of g,b. At any positive integer exponent t and q∉S prime for which g^t≡b mod q, write
  d=ord_q(g), h=gcd(d,t), m=ord_q(b)=d/h, k=(q−1)/h.
Then m|k, h|t and q=1+h k. If g=a^L,b=−c/a^{n0}, this is exactly a tame prime contact in a fixed integer shift a^{n0+Lt}+c. The sole target restriction is −c/a^{n0}≠±1. No multiplicative independence of g,b is needed.

**Theorem.** Let f(x)>0 satisfy f(x)→∞, and H0(T)→∞ be arbitrary. Among positive integers t≤T, all but o(T) have the following simultaneous property: for EVERY actual prime contact q (at any height) whose h=gcd(ord_q(g),t) satisfies h≥H0(T), one has
  q > h^(3/2) sqrt(log h) / f(h).
In particular for every fixed ε>0, for a density-one of t there is no such contact with h≥H0(T) and q≤h^(3/2−ε) (take f(h)=h^ε sqrt(log h)). Strongest convenient form takes f arbitrarily slowly tending to infinity, e.g. log log log(h+large). For q² or any higher-power contact the same property follows, with additional period saving for ordinary primes below.

## 1. Exact target integer inventory

Write b=B/C in lowest terms, signed integer B≠0 and positive integer C. For j≥1 define W_j=B^j−C^j. Since b≠±1, W_j≠0 for every j, including even j; log max(2,|W_j|)≤O_b(j). If q∉S and b^m=1 mod q, then q|W_m. Thus in any lower band q≥H≥2, the number of possible primes with this property is O_b(m/log H), uniformly in m≥1. This holds for arbitrary prime heights, with no upper bound imposed.

From g^t=b mod q, the equality m=d/gcd(d,t)=d/h is exact. As d|q−1 and h|d, k=(q−1)/h is a positive integer and m|k. In particular b^k=1 mod q too. These are actual numerator divisibilities of one fixed rational target W_m,W_k, not separate abstract rank budgets.

## 2. Dyadic block estimate, weighted by exact target order

Fix dyadic H≥2 and integer K≥1. Count exponents t≤T possessing at least one actual contact q with H≤h<2H, k≤K. For each k≤K and divisor m|k, all candidates q divide the nonzero integer W_m, have q=1+h k>H, and therefore number O_b(m/log H). A pair (q,k) determines h uniquely; m=ord_q(b) is also unique. For an actual contact with these parameters, d=h m, and its tame contact phases consist of exactly one residue class t≡r modulo d (because the powers of g modulo q are cyclic); if none exists, discard the pair. Requiring gcd(d,t)=h only decreases the count. Such a class has ≤T/(h m)+1≤T/(H m)+1 integers t≤T.

Summing and allowing overcounting gives
  E(H,K;T) ≪_b (T/(H log H)) Σ_{k≤K} τ(k) + (1/log H) Σ_{k≤K} σ(k)
            ≪_b T K log(2K)/(H log H) + K²/log H.
Here Στ(k)=Σ_{m≤K} floor(K/m)≤K(1+log K), and Σσ(k)=Σ_{m≤K} m floor(K/m)≤K². The first term's divisor weighting is important: using only m≫log q gives a weaker non-summable bound near the threshold. The estimate also holds for K real by flooring; if K<1 there are no candidates.

For square contacts at an odd q with v_q(g^d−1)=1, the actual period modulo q² is D=q d by LTE. A square contact, if present, consists of one residue class mod D, so T/(h m)+1 may be replaced by T/(q h m)+1≤T/(H² m)+1. Therefore the sharper ordinary-square block bound is
  E_ord,square(H,K;T) ≪_b T K log(2K)/(H² log H) + K²/log H.
For native q with v_q(g^d−1)≥2 the square period stays d; the main tame estimate applies. If such native q is actually a square contact, then q²|W_m, but this only improves the elementary inventory by a constant. Higher fixed depths similarly have period ≥d, so the theorem remains valid. No inference from tame to square lifting is required.

## 3. Density-one all-divisors consequence

Put F(H)=inf_{x≥H} f(x) (or the infimum over integers x), which tends to infinity. For large H, F(H)≥1. The failure inequality q≤h^(3/2) sqrt(log h)/f(h), with H≤h<2H, forces
  k=(q−1)/h ≪ sqrt(H log H)/F(H).
Use K=floor(C sqrt(H log H)/F(H)), with C an absolute constant large enough for the band. If K<1 there are no contacts. Otherwise log(2K)≪log H for large H. Substituting into the weighted block bound gives
  E(H;T) ≪_b T sqrt(log H/H)/F(H) + H/F(H)^2.
For h≥H0(T), h≤t≤T, the relevant dyadic H range from H0(T)/2 to T. Summation of the first term uses
  Σ_{dyadic H≥H0/2} sqrt(log H/H) ≪ sqrt(log(2H0)/H0),
since the geometric decay dominates the square-root logarithm. Summation of the second uses Σ_{dyadic H≤T} H≤2T and F(H)≥F(H0/2). Consequently the total exceptional t count is
  ≪_b T [sqrt(log(2H0)/H0)/F(H0/2) + 1/F(H0/2)^2] = o(T).
This is uniform for every H0(T)→∞ and f→∞, with no smoothness restriction on h,m,k and no upper bound on q. The same proof using the ordinary-square block bound gives first contribution T·O(sqrt(log H0)/H0^(3/2)/F(H0/2)), with the same private-phase +1 term. Thus ordinary and native square owners both meet the same strongest asymptotic threshold; the ordinary saving only improves the convergent part of the estimate.

As a more quantitative fixed-parameter version, if f≡A≥1 constant, then the upper density of t with any contact violating q>h^(3/2) sqrt(log h)/A at arbitrarily large h is at most O_b(A^(−2)), in the precise iterated bound lim_{H0→∞} limsup_{T→∞} E(T,H0)/T≤C_b/A². This is not a claim of a pointwise bound for every t.

## 4. Additional uniform prime-layer comparison

Earlier reciprocal shifted-power results already give the r^(3/2) cutoff for prime exponents with r|d in special reciprocal settings, via the same log inventory. A slight generalization useful for comparison: take r prime in [R/2,R], j≥1, and any actual contact with r^j|gcd(d,t). Then r^j|q−1 and q divides W_k where k=(q−1)/r^j. For fixed k and q, (q−1)/k determines a unique prime power r^j. Thus the count of prime r with any such pair and k≤K, uniformly all j, is O_b(K²/log R). More generally restrict k≤K sqrt(j)/(log(2j))^(1/2+ε); dyadic j≈2^ℓ gives q≥r^j and hence log q≥c j log R, and the same inventory yields O_b,ε(K²/[log R·(1+ℓ)^(1+2ε)]) pairs in that block. Summing over all ℓ proves the same bound. Consequently for any K=o(sqrt R), all but o(R/log R) prime r satisfy the corresponding cutoff simultaneously for ALL j and ALL exponent multiples t carrying r^j in their order gcd. This uses no prime condition on t itself. It is an incremental uniform extension of known prime-row inventory, not the main novelty of this note.

## 5. Overlap and limitations

The prior [reciprocal prime-row cutoff](cross-base-reciprocal-prime-row-cutoff.md), §35, already treats all ordinary reciprocal prime factors with r|d_b and the R^(3/2) count; no novelty claim for a j=1 prime-row restatement. The prior [prime-exponent reduced-square banks](prime-exponent-reduced-square-banks.md) give fixed recurring reduced phases and ordinary/native matching, not the all-integer nonreduced rank density screen. The present theorem uses arbitrary integer exponents, exact target-order divisor weighting, and dyadic summation to give a simultaneous density-one exclusion over all large h with rough or smooth components and arbitrary owner prime heights. No novelty is asserted for the underlying prime inventory or elementary divisor sums.

The residual reduced contact case h small (especially h=1) is entirely untouched. Also larger q exceeding the threshold survive. In particular eventual nonsquarefreeness could still be maintained by one reduced full-phase ordinary or native square prime per row. No fixed shift is shown squarefree infinitely often.


## 6. Uniform weak-L² bound (stronger, and directly implies density theorem)

For each actual contact (t,q) with h≥2 define R(t,q)=h^(3/2) sqrt(log h)/(q−1), and set R=0 when h=1. Then for every real A≥1 and T≥1,
  #{(t,q):1≤t≤T, actual tame contact, h≥2, R(t,q)≥A} ≪_b T/A².
This counts actual exponent-prime PAIRS, including multiplicities across a row, not just exceptional exponents. The bound holds also restricted to any prime-power depth.

Proof: R≥A implies k≤sqrt(h log h)/A. Since m|k and q|W_m, the fixed-target numerator bound gives m≥c_b log q≥c_b log h (q>h). Hence h/log h≥c_b² A², which in particular gives h≥c′_b A² log(2A) (first h≳A², then log h≳log(2A), absorbing bounded A). On a dyadic band h~H, take K≪sqrt(H log H)/A, so §2 gives O_b(T sqrt(log H/H)/A+H/A²) pairs. Only bands with H≳_b A² log(2A) can occur. The dyadic tail Σ sqrt(log H/H) over this range is O_b(1/A), from its geometric decay and the value at the lower limit; Σ_{H≤T} H≤2T. Summing proves the uniform bound. If no H falls in range, the count is zero. This proof applies for all A≥1 without any asymptotic dependence of constants on A,T.

Define M_t=max over actual primes q of R(t,q), with max empty=0. This is well-defined for the shifted integer family (for any rational t-row not identically equal to b; if g^t=b as an exact rational equality at a fixed exceptional t, there are infinitely many tame contacts but only finitely many satisfy R≥A because h≤t and q−1≤t^(3/2)sqrt(log t)/A, and R→0 as q→∞; therefore the maximum is well-defined). Then uniformly T,
  (1/T) Σ_{1≤t≤T} M_t^p ≪_{b,p} 1   for every 0<p<2,
by integrating the tail using min(1,C_b/A²) for the fraction M_t≥A. For each p<2 the corresponding sum over all actual (t,q) with R≥1 is also O_{b,p}(T), including multiplicity. No moment statement for the sum over contacts with arbitrarily small R is asserted.

Taking A=inf_{h≥H0(T)} f(h)→∞ proves a particularly simple quantitative version of §3: exceptional exponent-prime pairs ≤O_b(T/A²), for the original inequality using q rather than q−1 since q≤h^(3/2)sqrt(log h)/f(h) implies R>f(h). This improves the prior bound by using feasibility at the smallest dyadic bands. The additional statement is the uniform weak-L² bound for nonreduced rank versus actual prime height, not any new claim for the reduced h=1 branch.


## 7. Uniformity in moving progression bases

All estimates above have constants depending only on the fixed rational target b, through the height of W_m, and not on the rational base g. In particular they are uniform for a base g=g_T varying arbitrarily with the screening horizon T. For a fixed or moving positive progression multiplier L, apply the theorem with G=g^L and u≤T. The controlled gcd is then h′=gcd(ord_q(G),u), not gcd(ord_q(g),Lu). The uniformity comes with no dependence on L, provided the target b is unchanged and q is outside the prime supports of G,b.
