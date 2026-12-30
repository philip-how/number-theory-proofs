# Fixed polynomial shifts with simultaneous recurring squares for every large integer stretch

*AI-assisted proof note; no priority claim. The result uses the named independently checked effective abc theorem, not an independent proof of it. It extends §3 of [Fixed integer shifts with recurring squares in every small progression](fixed-shifts-uniform-square-witness-progressions.md), which covered prime stretches only. This is an opposite-direction result for restricted families of fixed shifts; no assertion of squarefree infinitude for any fixed shift or of universal recurrence is made.*

All logarithms below are natural; write log_2 x, log_3 x, log_4 x for the second, third and fourth iterates of the natural logarithm (not logarithms to base two), used only for sufficiently large arguments.

## Theorem

Fix integers b>=2, d>=1, s>=1, r in Z, and a,j>=0. Let F in Z[X] satisfy F(b^m)>0 for all sufficiently large m, and suppose that
   Phi_d(b^r X^s) divides F(X)+b^a X^j over Q[X].
Here Phi_d is the d-th cyclotomic polynomial. For every sufficiently large positive integer m, put
   c=F(b^m), N=sm+r, L=dN, n0=a+jm.
Then for every fixed epsilon>0 there is a finite bank P_m of distinct ordinary primes to base b (that is, p∤b and b^(p−1) is not 1 modulo p²), with the following properties:
- Each p has exact multiplicative order D_p|L to base b, and p divides b^n0+c.
- Each p satisfies
   p > N² exp(−(2+epsilon) log_2 N log_3 N / log_4 N),
  in particular p>L for sufficiently large N.
- The total logarithmic mass sum_{p in P_m} log p is (phi(d)log b−o(1))N.

Fix any kappa with 0<kappa<phi(d)log b. For every modulus M with gcd(M,L)=1 and log M<kappa N, every exponent class modulo M contains infinitely many positive exponents n with all the primes in P_m not dividing M as actual contacts simultaneously, with arbitrarily prescribed positive exact depths at each of these primes. The surviving bank has log mass at least (phi(d)log b−kappa−o(1))N. In particular taking all depths two gives infinitely many nonsquarefree values in every such progression. No cardinality lower bound is inferred from log mass alone.

The coprimality condition can be weakened as follows. For gcd(M,d)=1, let N_* be the largest divisor of N coprime to M. If N_* is sufficiently large and log M<kappa N_*, the same conclusion holds with a bank of the stated mass and prime-size threshold at N_*, tame ranks dividing dN_*, and the original seed exponent n0. This variant is uniform whenever N_* tends to infinity, regardless of the other factors of N.

## Proof

### 1. An actual ordinary prime supply from the polynomial seed

If r>=0, the polynomial Phi_d(b^r X^s) has integral coefficients and constant coefficient ±1, so is primitive. If r<0, multiply it by b^(−r phi(d)) to obtain an integral monic polynomial, again primitive. In either case the primitive integral polynomial divides G(X)=F(X)+b^a X^j in Z[X] by Gauss's lemma. Evaluating at X=b^m shows
   Phi_d(b^N) | G(b^m) = b^n0+c.
For r<0 this follows because the value of the primitive polynomial is b^(−r phi(d)) Phi_d(b^N). Positivity makes G(b^m) nonzero; N is positive eventually.

Use the named [pinned effective abc theorem](https://github.com/openai/math/blob/0a7d702ba75d/lean/ComparatorChallenges/EffectiveABC.lean), whose result passed [independent verification](https://klein.mit.edu/~drew/abc/); see the precise statement and threshold mapping in [Effective abc and the high square-witness tail](effective-abc-high-square-witnesses.md). For any fixed tolerance eta>0 sufficiently small, its radical bound applied to the primitive positive triple 1+(b^L−1)=b^L, for all sufficiently large L, gives
   log rad(b^L−1) >= (1−eta)L log b − log rad(b).
Since eta can be arbitrarily small, log((b^L−1)/rad(b^L−1))=o(L)=o(N). For any positive integer T the repeated prime factors, those with v_p(T)>=2, have full log mass at most 2 log(T/rad T), since e<=2(e−1) for e>=2. Thus the repeated factors of b^L−1 have log mass o(N).

Now Phi_d(b^N) divides b^L−1 and log Phi_d(b^N)=phi(d)N log b+O(1), by the standard Mobius formula and the convergent error sum of |log(1−b^(−k))|. It follows that the primes dividing Phi_d(b^N) which occur exactly once in the full b^L−1 have total log mass (phi(d)log b−o(1))N. Remove p|bL at cost O(log N). Each remaining prime has D_p=ord_p(b)|L and v_p(b^D_p−1)=1 because v_p(b^L−1)=1. Since D_p divides p−1, ordinary LTE yields v_p(b^(p−1)−1)=1 as claimed. In particular p≡1 mod D_p. The divisibility by Phi_d(b^N) gives the genuine tame seed b^n0+c≡0 mod p; it is not an assumed or modeled contact.

### 2. Uniform almost-quadratic cutoff by a weighted divisor tail

Set U=log_2 L, V=log_3 L, W=log_4 L and let t=(W−2 log W)/U, positive and tending to zero for sufficiently large L. Take
   K=exp((1+epsilon/4)UV/W).
The weighted divisor tail
   sum_{e|L,e>=K} 1/e <= K^(−t) prod_{p|L}(1−p^(−1+t))^(−1)
is o(1). To verify this explicitly, log of the product is at most sum_{p|L} p^(−1+t)+O(1) for large L with t<=1/4, since the quadratic terms are uniformly summable. Let y=log L · U². For p<=y the inequality p^t−1 <=t y^t log p and the classical Mertens estimates yield
   sum_{p<=y} p^(−1+t) <= log log y+O(1)+t y^t (log y+O(1))
                       = V+O(1)+O(V/W).
In fact log y=U+2 log U, t log y=W−2 log W+o(1), hence y^t=(1+o(1))V/W², and t log y=O(W). For p>y, monotonicity gives p^(−1+t)<=y^(−1+t), and there are at most log L/log y distinct p|L in that range. Their contribution is O(V/(U³W²))=o(1). Thus log of the product is <=V+o(V). Meanwhile t log K=(1+epsilon/4)(1−2 log W/W)V. Their difference tends to minus infinity, proving the tail estimate.

The log mass of bank primes with D_p<=L/K is at most
   (log b) sum_{D|L,D<=L/K} D
   = (log b)L sum_{e|L,e>=K} 1/e = o(N),
because each such prime divides b^D−1. For the remaining ranks D>L/K,
   sum_{D|L,D>L/K} 1/D = (1/L) sum_{e|L,e<K} e <= K²/L.
Set P0=L²/(K² log² L). Since each candidate p<=P0 has p=1+kD with integer k>=1, even counting all integers gives at most P0/D such candidates for a given rank. Hence their total discarded log mass is at most
   P0 log P0 * K²/L = O(L/log L)=o(N).
All retained primes exceed P0. For fixed d, the iterated logarithms at L=dN and N are asymptotically equivalent; log L=log N+O(1). Since 2 log_2 L=o(UV/W), for sufficiently large N the cutoff satisfies
   P0 > N² exp(−(2+epsilon) log_2 N log_3 N / log_4 N).
Also P0>L eventually. Both losses cost o(N) log mass. This proves the full bank statement without a prime or smoothness assumption on m or N. The square-root shortening to a single rank is unnecessary, and the argument avoids any need for uniform Brun–Titchmarsh estimates in large varying moduli.

### 3. Simultaneous exact-depth recurrence in every compatible progression

Fix M with gcd(M,L)=1 and log M<kappa N. Removing all bank primes dividing M costs at most log M, leaving the asserted positive log mass. For any retained p, every exponent n=n0+Lz is a tame contact. Also p>L and D_p|L imply v_p(b^L−1)=1 and ord_(p^h)(b^L)=p^(h−1) for all h>=1 by ordinary LTE. Since p∤b and p|b^n0+c, the required principal-unit quotient −c/b^n0 is 1 modulo p. The powers of b^L exhaust all principal units modulo each p^h; thus there is a unique z class modulo p^(h−1) giving valuation at least h, and p−1 of its p extensions modulo p^h give exact valuation h. Choose one for each p at its prescribed h=h_p>=1. The moduli p^h_p are pairwise coprime. The target exponent congruence modulo M supplies one class of z modulo M, since gcd(M,L)=1; M is coprime to every retained p. CRT yields infinitely many z, hence arbitrarily large positive n, with all claimed depths simultaneously.

More generally, the conclusion for a target class n≡r₀ mod M holds whenever gcd(M,L) divides r₀−n0, with the same bound on log M. Indeed the congruence Lz≡r₀−n0 mod M then defines one class modulo M/gcd(M,L), still coprime to all retained bank primes. The same exact-depth CRT applies.

For the weakened coprimality hypothesis, write N=N_* k with gcd(k,d)=1 because gcd(M,d)=1 (in fact every prime divisor of k divides M). Every primitive d-th root remains primitive when raised to k, so Phi_d(X)|Phi_d(X^k) in Z[X]. Evaluating at X=b^N_* gives Phi_d(b^N_*)|Phi_d(b^N)|b^n0+c. Repeat §§1–2 with N_* and L_*=dN_*, retaining the original seed n0. The proof of simultaneous CRT works unchanged because gcd(M,L_*)=1 and p>L_*. This proves the claimed relaxation.

## Scope and examples

Taking s=1,r=0 gives the earlier prime-stretch polynomial-template criterion, now for every sufficiently large integer parameter m, even maximally composite ones. For b=2, d=2 covers polynomials whose alternating sum F(−1) is a signed power of two with sign and exponent cancelled by the appended power. The same criterion at d=3 covers suitable triples of residue-class coefficient sums. The extension s>=1,r arbitrary also admits noncyclotomic factors, for example roots b^(−r/s) times roots of unity rather than roots of unity themselves. These factors supply an exact b^(dN)−1 source, where valuation one forces ordinariness.

For each parameter m the bank is finite and the resulting integer shift c is fixed while the exponent varies. No conclusion about the harmonic contact density as the prime bound grows for an individual fixed shift follows. Nor can one replace the cyclotomic-factor hypothesis by an arbitrary binary expansion in this proof: valuation-one primes of a general polynomial value need not be ordinary to the base. Nothing here establishes squarefree infinitude for a fixed shift, rules out all/eventual squarefreeness for every positive shift, or resolves Erdős #1102.