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

## Density-one quadratic-scale strengthening

Keep the fixed template and notation of the all-integer-stretch theorem, with N=sm+r and L=dN. For every function f(N)>0 tending to infinity, one can retain only ordinary contacts with
   p > max(L,N²/f(N))
and still obtain log mass (phi(d)log b-o(1))N for m in a set of natural density one. More precisely, the additional discarded log mass divided by N tends to zero in natural density and in Cesàro mean over all positive m. This applies to every arbitrarily slowly diverging f, not merely a specified iterated-log loss. The exceptional set may depend on f. All simultaneous exact-depth CRT conclusions hold on that density-one set. The named abc input is unchanged.

Define A(L)=sum_{p|L} (log p)/(p−1). For any fixed H>0 and fixed eta>0 we prove that, uniformly on sufficiently large L with A(L)<=H, a cutoff p>lambda N², for some constant lambda=lambda(d,H,eta)>0, discards at most eta N of the valuation-one ordinary log mass in the original seed. Write S=sum_{e|L}1/e. The geometric factors give
   log S <= sum_{p|L} −log(1−1/p) <= sum_{p|L} 1/(p−1) <= H/log 2.
The weighted mean of log e under weights (1/e)/S is at most A(L): for each p the exponent distribution with weights p^(−j), 0<=j<=v_p(L), is a truncated geometric distribution whose mean is at most the full geometric mean 1/(p−1). Independence of the exponent coordinates gives the bound by summation. Consequently
   sum_{e|L,e>=K} 1/e <= exp(H/log 2) H/log K
by Markov's inequality. Choose a fixed K>1 large enough (depending on d,H,eta,b) that this bound multiplied by d log b is <eta/2. As before ranks D<=L/K contribute at most (log b)L sum_{e|L,e>=K}1/e <eta N/2.

For remaining ranks D>L/K, the estimate phi(D)>=D exp(−H/log 2) follows from the same logarithmic product bound. Also sum_{D|L,D>L/K} 1/D<=K²/L. Fix a sufficiently small positive constant mu and let x=mu L². For large L, uniformly those ranks D satisfy D<x and log(x/D)>=log(mu L)=(1+o(1))log L. Brun–Titchmarsh at modulus D and class 1 gives at most 2x/(phi(D)log(x/D)) primes p<=x in that class. Their logarithmic mass is therefore <=(4+o(1))x/phi(D) (since log x=(2+o(1))log L). Summing over the remaining ranks gives <=(4+o(1))mu exp(H/log 2)K² L. Choose fixed mu sufficiently small to make this <eta N/2 for all sufficiently large L. The claimed cutoff follows with lambda=mu d². No uniform estimates in H or eta as they grow are required.

For completeness the distribution of A(L) has bounded exponential moments on the progression L=d(sm+r). For any fixed t>0 and any integer q>=1,
   exp(t A(q)) = sum_{e|q, e squarefree} prod_{p|e}(exp(t log p/(p−1))−1).
All terms are nonnegative. Averaging over q<=X and using floor(X/e)/X<=1/e bounds the average by
   prod_p (1+(exp(t log p/(p−1))−1)/p),
which converges because its large-p terms minus 1 are O_t(log p/p²). The map m↦L=d(sm+r) for sufficiently large m is injective into 1<=L<=C X for m<=X, with fixed C, hence the averaged moments remain bounded along this progression. Markov gives an O_t(exp(−tH)) upper fraction of m with A(L)>H.

Now fix eta>0. On A(L)<=H, eventually max(L,N²/f(N))<lambda N², so the discarded mass divided by N is at most eta, from the established bound for fixed H,eta. The upper density of exceptions is at most O_t(exp(−tH)); letting H→∞ makes it zero. The quantity in question is uniformly bounded by log Phi_d(b^N)/N=O_{b,d}(1), so convergence in density also implies convergence in Cesàro mean (split the average into values <=eta and the exceptional tail, then eta→0). Standard diagonalization of convergence in density gives one set of natural density one on which the normalized loss tends to zero: choose increasing cutoffs X_j so that for all X>=X_j the fraction with loss>1/j is <=2^(−j), and also X_j grows sufficiently rapidly that X_{j−1}/X_j<=2^(−j). In each block [X_j,X_{j+1}) remove only indices with loss>1/j. For X in that block, removed indices from current block are <=2^(−j)X, from preceding block <=2^(−j+1)X_j, and all older ones <=X_{j−1}; their total is o(X). Retained indices have loss tending to zero. Combining with the uniform o(N) original repeated-factor loss proves the full log-mass claim on this density-one set, with p>L ensuring the simultaneous CRT argument. This remains a statement about a family of fixed shifts, not the harmonic density for one arbitrary fixed shift or a squarefree-infinitude result.


## Superquadratic cutoff in density via Pappalardi

There is a stronger density-one variant using the classical unconditional result of Francesco Pappalardi, [On the Order of Finitely Generated Subgroups of Q* (mod p) and Divisors of p−1](https://www.sciencedirect.com/science/article/pii/S0022314X9690044X), J. Number Theory 57 (1996), 207–222, DOI 10.1006/jnth.1996.0044. In the rank-one case Γ=<b>, the unconditioned part of the stated result gives ord_p(b)>=sqrt(p) exp((log p)^tau), for some fixed tau>0, on a set of primes of relative density one. In particular ord_p(b)/sqrt(p) tends to infinity outside a relative-density-zero set. We need no effective rate.

Keep the all-stretch theorem's fixed template and notation N=sm+r, L=dN. For any fixed C>0, the log mass of valuation-one ordinary contacts in its cyclotomic source with p<=C N² is o(N) in natural density and in Cesàro mean (after dividing by N) over m. Consequently there exists an increasing step function g(N)→∞ and a natural-density-one set of m on which the full log mass (phi(d)log b-o(1))N can be retained using only p>N² g(N). The simultaneous exact-depth conclusions continue to apply. This invokes Pappalardi in addition to the named ABC theorem already used for the initial supply.

Proof: Consider m in [T,2T], so N is comparable to T, and all ranks D=ord_p(b) of the relevant primes satisfy D|L and D<=C_1 T. The prime cutoff gives p<=C_2 T², the constants C_1,C_2 depending only on fixed data and C. Ignoring the other seed restrictions, a prime of rank D can be counted for at most O(T/D) m in the interval: the injective integers L=d(sm+r) range over an interval of length O(T), so multiples of D number O(T/D+1)=O(T/D) for D<=C_1T. Thus the total discarded log mass over these rows is bounded by
   O(T) * sum_{p<=C_2 T², ord_p(b)=D<=C_1 T} log p / D.
We show the sum is o(T). Fix 0<delta,nu<1. For D<=delta T, each rank group consists of distinct prime divisors of b^D−1, hence contributes <=log(b^D−1)/D<=log b. The sum over these ranks is O(delta T). For D>delta T and p<=nu T², the Chebyshev bound gives total <=(delta T)^−1 theta(nu T²)=O(nu T/delta). For remaining primes p>nu T² and D<=C_1 T, the ratio ord_p(b)/sqrt(p) is bounded by C_1/sqrt(nu). For fixed nu this forces the relative-density-zero exceptional primes in Pappalardi's theorem once T is large. Their count below C_2 T² is o(T²/log T), by PNT, and their log mass is o(T²). Dividing by delta T gives o(T) for this last part. First let T tend to infinity with delta,nu fixed, then let nu→0 and delta→0; the desired o(T) follows.

The interval total is therefore o(T²), and since N is comparable to T the average normalized discarded mass there is o(1). Summing dyadic intervals (using the uniform O(1) per-row normalized mass for bounded initial ranges) proves convergence in Cesàro mean over all m and then in natural density by Markov. For C=j an integer tending to infinity, choose increasing block thresholds X_j so that for all X>=X_j the fraction of indices with normalized loss at cutoff jN² exceeding 1/j is <=2^(−j), with X_{j−1}/X_j<=2^(−j). Set g(N)=j on the N values corresponding to m∈[X_j,X_{j+1}); extend monotonically between these values. Delete just the bad indices in each block. Previous/current/older block estimates as in the preceding density-one argument give natural density one of retained indices, where normalized loss at the moving g cutoff tends to zero. Since p>N²g(N)>L eventually, the simultaneous CRT proof applies. This is not a quantitative lower bound on g, not a claim about every integer stretch, and does not address generic fixed shifts or harmonic contact density.

## Quantitative superquadratic cutoff and many independent ranks

The qualitative cutoff above can be made explicit. In the same [Pappalardi paper](https://papparnta.github.io/pappa/papers/J_Num_Theory_57_1996.pdf), Corollary 2.4 (p. 213) gives, in rank one, the unconditional estimate
   sum_{p<=x, p∤b} 1/ord_p(b) <<_b sqrt(x)/(log x)^(1+0.0306/2).
Consequently, for any fixed 0<gamma<0.0306, on a natural-density-one set of integer stretches the full cyclotomic ordinary-prime log mass (phi(d)log b-o(1))N can be retained with p>N²(log N)^gamma. In fact, on one such set there are
   (loglog N)^(log 2+o(1))
distinct tame ranks D|L, all D=N/(log N)^o(1) in the sense N/(log N)^o(1)<=D<=dN. Each has a disjoint bank of actual ordinary contact primes of that exact rank, all above this explicit cutoff, with logarithmic mass at least N/(log N)^o(1), uniformly over the chosen ranks. Furthermore, for every fixed eta>0 and sufficiently large retained stretch, every exponent progression n≡r0 mod M satisfying
   gcd(M,L)|(r0−n0),  log M<=N/(log N)^eta
retains at least one prime from every rank bank and contains infinitely many exponents simultaneously attaining arbitrary prescribed positive exact depths at all their primes not dividing M. The density-one set may depend on gamma, but works for every fixed eta.

**Proof of the cutoff.** In a dyadic interval T<=m<2T, N is comparable to T. Put x=C T²(log T)^gamma with C large enough for the fixed data. Any prime p∤b with rank D|L has D<=C_1 T. For a given such D, at most O(T/D) of these m satisfy D|L, because L is an injective integer-valued affine function ranging in an interval of length O(T). Thus the total log mass of all discarded primes p<=N²(log N)^gamma, even without imposing valuation one or membership in the cyclotomic source, is bounded by
   O(T) sum_{p<=x,p∤b} log p/ord_p(b)
      <<_b T log x sqrt(x)/(log x)^(1+0.0306/2)
      << T²/(log T)^kappa,
where kappa=(0.0306−gamma)/2>0. This also works for a fixed perfect-power base: one can apply the estimate to a base whose fixed power is b and use ord_p(b)>=ord_p(base)/power. By Markov, outside O(T/(log T)^(kappa/2)) stretches the entire discarded log mass is O(N/(log N)^(kappa/2)). Summed over dyadic intervals this gives natural density one. In conjunction with §1, the full ordinary mass claim follows.

**Supply of ranks.** Take y=exp(loglog T/logloglog T). Let W count the primes q<=y, q∤sd, with q|N, and let P be their squarefree product. A single q∤s gives one residue class for m modulo q, and two distinct such primes give one class modulo their product. Averaging on the dyadic interval yields
   E W=sum_{q<=y, q∤sd} 1/q+O(y/T)
       =(1+o(1))logloglog T,
   Var W=O(logloglog T+y²/T).
The pairwise error bound follows from an O(1) residue-count error for each pair; Mertens' theorem supplies the prime reciprocal sum. Chebyshev's inequality therefore gives W=(1+o(1))logloglog T outside o(T) exceptions. Also E log P=O(log y), using the sum of (log q)/q and the O(y log y/T) interval error. Markov gives log P<=loglog T/sqrt(logloglog T) outside o(T) further exceptions. Hence P=(log N)^o(1) in the retained set. For every divisor t|P put D=dN/t. Because gcd(t,d)=1, gcd(D,N)=N/t. For every primitive D-th root z, ord(z^N)=d, so Phi_D(X)|Phi_d(X^N) in Z[X]. Consequently Phi_D(b)|b^n0+c. The 2^W ranks are distinct and all lie between dN/P and dN.

**Mass at every rank.** Use the previously established bounded exponential moments of A(L)=sum_{q|L} log q/(q−1). For a fixed H, if A(L)<=H, every D|L satisfies phi(D)/D>=exp(−H/log 2). Indeed −log(1−1/q)<=1/(q−1). Applying the same named effective abc theorem to 1+(b^D−1)=b^D gives o(D) full mass of repeated prime factors of b^D−1, uniformly as D→∞, while log Phi_D(b)=phi(D)log b+O_b(1). Removing the repeated factors and primes dividing bD leaves at least c_H D of logarithmic mass for all sufficiently large D, for some c_H>0. The residual primes have exact rank D by separability of X^D−1 mod p, and valuation one in b^D−1 implies ordinariness. Distinct ranks yield disjoint banks. They are genuine contacts by the divisibility just shown.

On successive dyadic blocks, let H tend to infinity sufficiently slowly that each fixed-H threshold is met for all D>=T^0.49, and log(1/c_H)=o(loglog T). This is possible without any quantitative rate in the abc input: for each integer H choose a block index after which both demands are met, making a staircase. The exponential moment makes A(L)>H a set of o(T) exceptions. Uniformly across all chosen D, the initial bank mass is now >=N/(log N)^o(1). The cutoff proof bounds the total loss from all ranks together by O(N/(log N)^(kappa/2)), so every individual rank retains mass >=N/(log N)^o(1). The exceptional sets in all three steps have o(T) sizes on every dyadic block, hence have natural density zero in their union.

**Compatible progressions.** For every fixed eta>0, removing primes dividing M costs log mass at most log M<=N/(log N)^eta, too little to exhaust any rank bank. All surviving primes p exceed L for large N and have D|L. Put n=n0+Lz; the compatibility condition makes Lz≡r0−n0 mod M solvable, giving a single z class modulo M/gcd(M,L). Ordinariness and p∤L imply ord_{p^h}(b^L)=p^(h−1). Since b^n0+c≡0 mod p and b,c are units at p, a unique z class mod p^(h−1) achieves depth at least h, and all but one of its extensions mod p^h give depth exactly h. The moduli for distinct surviving primes are pairwise coprime and coprime to M/gcd(M,L); CRT supplies infinitely many positive exponents attaining all chosen depths. The same retained set works for every fixed eta; only the eventual threshold changes.

For example, gamma=0.02 gives the explicit cutoff p>N²(log N)^0.02, with the aggregate normalized discarded mass O((log N)^(-0.00265)) on a density-one set. A much larger number of distinct ranks, (log N)^(log 2+o(1)), is also available with the weaker cutoffs p>=N^(2-o(1)) and mass >=N^(1-o(1)) per rank: in the rank-supply proof replace y by exp(log T/loglog T), yielding P=N^o(1), and retain the resulting D-specific banks above a small fixed-H multiple of D² by Brun–Titchmarsh as in the quadratic appendix. The slow staircase can then satisfy log(1/c_H)=o(log N). Equivalently this weaker cutoff follows by using the same aggregate disposal argument for p<=N^(2−epsilon_T) with a suitably slowly shrinking epsilon_T, picked to dominate the o(1) losses in D and c_H. In this regime compatible progressions with log M<=N^(1−epsilon) for every fixed epsilon>0 retain every rank.

All these statements concern the same restricted cyclotomic family of shifts and retain finite banks for each chosen stretch. They do not establish a universal recurring-square statement or close Erdős #1102.


## Ford's divisor-interval bounds: stronger unconditional reciprocal-order estimate

The preceding Pappalardi cutoff can be strengthened without GRH, using Kevin Ford, [The distribution of integers with a divisor in a given interval](https://www.ford126.web.illinois.edu/wwwpapers/hxyz.pdf), Annals of Mathematics 168 (2008), 367–433, Corollary 2 and Theorem 6. Write
   delta=1−(1+loglog 2)/log 2=0.08607133...
Then for each fixed b>=2,
   sum_{p<=x,p∤b} 1/ord_p(b)
     <<_b sqrt(x)/[(log x)^(1+delta/2)(loglog x)^(3/4)].
This implication from known divisor-interval theorems is included for the application, without a historical novelty claim.

More generally, if Gamma is a fixed subgroup of Q* of rank k>=1 with k multiplicatively independent generators modulo torsion, and D_p is the size of its reduction modulo p outside the fixed support, then
   sum_{p<=x} 1/D_p
     <<_Gamma x^(1/(k+1)) /
        [(log x)^(1+delta/(k+1))(loglog x)^(3/(2(k+1)))].
A finite torsion or fixed-index extension can only increase D_p, so it suffices to prove this for a free subgroup generated by k fixed independent elements.

Indeed, for D_p<=v, pigeonhole the reductions of the generator monomials in a box with side ceil(v^(1/k))+1. This gives a nonzero exponent difference of side O(v^(1/k)); clearing denominators supplies a nonzero integer marker divisible by p. There are O(v) such differences, each with logarithmic height O_Gamma(v^(1/k)), hence the product of their nonzero absolute markers has log size O_Gamma(v^(1+1/k)). The number of distinct primes dividing this product is O_Gamma(v^(1+1/k)/log(2v)) (use that the product of j distinct primes is at least j!). Partial summation gives
   sum_{D_p<=v} 1/D_p <<_Gamma v^(1/k)/log(2v),
where the sum includes all primes outside the fixed support, and the finitely many with D_p=1 are harmless.

To prove the claimed estimate, first restrict primes to x/2<p<=x. Put Q=x^(k/(k+1)) and h=(log x)^(delta/(k+1))(loglog x)^(3/(2(k+1))). For D_p<=Q/h^k the preceding small-order bound contributes O(x^(1/(k+1))/(h log x)); for D_p>Qh the same bound follows trivially from pi(x)<<x/log x. Cover the middle orders by dyadic bands (y,2y] with y starting at Q/(2h^k). Every D_p divides p−1. For bands with y<=sqrt(x), apply Ford's Corollary 2 to H(x,y,2y), the number of integers <=x having a divisor in (y,2y]. In the bands with y>sqrt(x), the complementary divisor (p−1)/D_p lies in (x/(6y),x/y] for large x, so apply the same corollary with fixed ratio 6 instead. In both cases the lower endpoint is <=sqrt(x) and its logarithm is comparable to log x, uniformly with constants depending on the fixed k; the divisor interval length exceeds the required (log(lower endpoint))^(2/3). Theorem 6 for the shifted-prime set {p−1} divides the integer count bound by log x. Thus every middle band contains
   O_k(x/[(log x)^(1+delta)(loglog x)^(3/2)])
such primes. Weight by 1/y and sum geometrically: the reciprocal lower endpoints sum to O(h^k/Q), so the middle contribution is O(x^(1/(k+1))/(h log x)) by the choice of h. Sum prime dyads down to sqrt(x) (their log factors are comparable to those at x and the leading power has geometric decay). For smaller primes the elementary small-order bound and the trivial large-order bound split at x^(k/(2(k+1))) give O_Gamma(x^(1/(2(k+1)))/log x), negligible. This proves the formula, unconditionally.

Now return to the cyclotomic stretch template. On a dyadic stretch block the aggregate log mass lost at an ordinary prime cutoff x is at most O(T) times the rank-one reciprocal sum weighted by log x, exactly as before. For any fixed beta<3/2 (including beta=1) take x comparable to T²(log T)^delta(loglog T)^beta. The normalized mean discarded logarithmic mass is therefore
   O((loglog T)^(beta/2−3/4)).
In particular the full mass (phi(d)log b−o(1))N is retained on density one at the stronger explicit prime cutoff
   p>N²(log N)^delta(loglog N)^beta,  beta<3/2.
At the simpler cutoff N²(log N)^gamma for any fixed gamma<delta (e.g. 0.08), the earlier (loglog N)^(log 2+o(1)) many-rank construction goes through unchanged, since Markov gives a positive power of log saving in the aggregate normalized loss.

At the stronger endpoint with beta<3/2, take the smaller cutoff parameter y for the denominator prime selection to be exp(logloglog T/loglogloglog T). The same CRT second moments give W=(1+o(1))loglogloglog T and Markov gives P=(loglog T)^o(1). Take the H staircase slowly enough that log(1/c_H)=o(logloglog T). There are then (logloglog N)^(log 2+o(1)) disjoint exact rank banks D>=N/(loglog N)^o(1), each mass >=N/(loglog N)^o(1). Markov applied to the aggregate estimate gives loss O(N/(loglog N)^epsilon) for some fixed epsilon>0 off o(T) rows. Every selected rank retains mass >=N/(loglog N)^o(1) at the endpoint cutoff, and the compatible exact-depth recurrence argument works for every modulus log M<=N/(loglog N)^eta for every fixed eta>0. The ordinary prime supply continues to use the named effective abc theorem; the discarded-mass bound alone does not. These conclusions concern the restricted cyclotomic stretch family, not arbitrary fixed shifts.
