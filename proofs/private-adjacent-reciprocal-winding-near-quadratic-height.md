# Private actual owners: shifted reciprocal winding divisor census up to quadratic height
*AI-assisted research note; independently checked by another AI pass. Not a completed proof of Erdős #1102.*


1 Jan 2027, 06:45 UTC. New actual private first-hit sector, all native/lifted depths; uses only elementary divisors and the exact reciprocal relation. In contrast to prime-root equidistribution it reaches owner height p≤X^(2−ε), allows growing winding menus and no bounded tame coindex or gcd. It is not unrestricted squarefree infinitude.

Let A≥2 and fixed nonzero rational T with |T|>1, multiplicatively independent of A. For prime r∈[X,2X] and odd prime p∤A and numerator/denominator of T with actual p^j|A^r−T (in the p-local sense), suppose **private tame quotient** ord_p(A)/ord_p(T)=r. Since T=A^r modp, this is equivalent to d=ord_p(A)=r f, f=ord_p(T). Then p=1+r t for a positive integer t=(p−1)/r, with f|t. For large r odd, t≥2 because p odd; so p>2r. Put h=(p−1)/d=t/f and D=ord_(p^j)(A)=p^e r f, e≥0 (no bound on e in the algebraic identity).

Now use the actual adjacent exponent n=r−1 and fixed rational target T/A, so A^n=T/A modp^j. Let g=gcd(n,D). Since p>r, r∤n and p∤n, one has g=gcd(r−1,f), hence g|f|t. Let n'=n/g, D'=D/g. If n'=1, then r−1|t and t≥r−1; this is impossible when t≤X^(1−ε) for fixed ε>0. D'>1 as r|D' always. For n'>1 take m the least positive inverse of n' modulo D' and k=(n'm−1)/D'>0. Then (T/A)^m=A^g modp^j is an actual reciprocal contact. Reduce λ=k/(h g)=a/b with positive coprime a,b. Exactly
 b(n'm−1)=a p^e(p−1),
 hence n'|a p^e(p−1)+b.
Because p=1+r t≡1+t mod n', this gives n' | a(1+t)^e t+b. Multiplication by g and then t/g yields the **exact all-depth divisor**
             r−1 | t [ a t(1+t)^e + b ].                 (1)
The bracket is strictly positive for every e≥0, t,a,b≥1; no exceptional zero polynomial. The use of r−1 (rather than r+1) removes even-depth sign degeneracy.

**Theorem.** Fix ε>0 and any fixed finite e menu, or more generally e≤E(X) with E(X) bounded. Let W_X be any finite catalogue of allowed positive reduced pairs (a,b) with max(a,b)≤X^C for fixed C, and cardinality |W_X|≤X^η. Then, on all but O(X^(1−ε+η+o(1))) prime rows r in [X,2X], no actual private contact with p≤X^(2−ε) and winding pair in W_X occurs for any allowed depth. In particular η<ε gives density-one exclusion simultaneously at all listed depths, ordinary and native. There is no bounded h or g assumption.

Proof: p≤X^(2−ε) and r≥X give t≤X^(1−ε). Each triple (t,a,b) and fixed e produces the positive integer M=t[a t(1+t)^e+b] of polynomial size in X, uniformly. Its number of positive divisors τ(M)=X^o(1), uniformly by the classical maximal divisor bound. Every actual r−1 is a divisor of M by (1). Summing over t≤X^(1−ε), |W_X|≤X^η and finitely many e proves the statement, with no need to count p candidates or verify primality of r. E.g. for any fixed ε>0, all a,b≤X^(ε/3) give η=2ε/3, so **every ordinary squareowner p≤X^(2−ε)** on relative-density-one prime rows in the actual private branch must have larger reduced winding in the adjacent inverse (at least one of a,b>X^(ε/3)). The same holds at common-W depth j with e=0, and any finite e.

**Alternative growing e bound.** If e≤E and E may grow, the log of M in (1) is O((E+C+1)log X). Instead of divisor maximal order use the elementary bound on distinct divisors d∈[X−1,2X−1] of arbitrary M via τ(M)≤exp(O(log M/log log M)), which is X^(O((E+C+1)/loglog X)). Thus E=o(loglog X) is enough for all divisor estimates to remain X^o(1), uniformly; factor E+1=X^o(1). More generally a,b catalogue may have log height ≤o(log X loglog X), even if not polynomial height, with the same conclusion when E=o(loglog X). This excludes all ordinary depths up to slowly growing true wild index (not absolute j at a long native plateau, which is e=0 and already covered); no independent target-depth assumption.

Scope: direct necessary lower bound on adjacent actual reciprocal winding for private squareowners in nearly quadratic polynomial-height range. Arbitrarily large windings and owners above this height remain. In particular this does not prove the original fixed-shift squarefree-infinitude claim.

## Private shifted reciprocal: denominator-free adaptive numerator bound, polylog loss

1 Jan 2027. Strengthens the adjacent private winding divisor theorem in Section 1. Not an unrestricted square-owner exclusion. Parameters as in that theorem: r prime in [X,2X], private true d=rf, p=1+rt and f|t, h=t/f, e≥0 fixed (or finite menu), shifted n=r−1, g=gcd(n,p^e r f)=gcd(r−1,f)|f. Reduced winding a/b=k/(hg), actual m the modular inverse and k>0. The earlier exact identity:
 r−1 | t[a t(1+t)^e+b].
Crucial additional fact: b|hg|h f=t. Thus no denominator menu is needed at all, and writing K=t(1+t)^e/b a positive integer,
 r−1 | t b (K a+1).                                     (1)

**Adaptive theorem.** Fix ε∈(0,1), δ>0, and fixed upper true wild e0. On density-one prime r∈[X,2X], simultaneously every such actual private contact p≤X^(2−ε) at any depth with 0≤e≤e0 satisfies
       a t > X/(log X)^(7+δ),
       a > X/[t(log X)^(7+δ)],
       λ=a/b > X/[t²(log X)^(7+δ)].
In particular at p≤X^(2−ε) it forces a>X^ε/(log X)^(7+δ) without any restriction on b or h, g. Near the first possible t≈√X the true adjacent winding λ cannot be polynomially small; quantitatively the last inequality gives inverse polylog scale when t≤sqrt X times polylogs. This concerns actual high private first hits of fixed independent signed shifts, not the unrelated low-rank or private squarefree theorem.

Proof. For t≤X^(1−ε), define U=X/(t(log X)^(7+δ)), ≥X^(ε/2) eventually. Count possible rows from (1) with a≤U, b|t, and finite e≤e0 by
 Σ_(t≤X^(1−ε)) Σ_(b|t) Σ_(a≤U) τ(t b) τ(K a+1).
For each fixed t,b,e, K≤X^(e0+1), integer. The standard Shiu divisor-function upper bound in reduced progressions implies uniformly
 Σ_(a≤U) τ(K a+1) ≪_(ε,e0) U log X.
For details: for a≤√U the usual uniform maximal divisor bound for polynomial-height K a+1 gives O(√U X^o(1))=O(U); for dyads V<a≤2V in [√U,U] (including endpoint truncation by enlarging), take x=2KV+1, y=KV (or a slightly enlarged full dyad), q=K, residue 1, where V≥X^(ε/4) and K≤X^(e0+1), so q≤y^(1−α) for a fixed α>0 depending ε,e0, and y>x^β0 for any fixed β0<1 eventually. Shiu bounds the sum in the interval by
 y/(φ(K) log x) × exp(Σ_(primes ℓ≤x,ℓ∤K)2/ℓ)
 ≪ V log X × [K/φ(K)] × exp(−2Σ_(ℓ|K)1/ℓ)
 ≪ V log X,
because each ℓ|K ≤x and the last combined product is at most 1 since each factor (1−1/ℓ)^−1 exp(−2/ℓ) is at most 1 for ℓ≥2; Mertens estimates supply exp(2Σ_(ℓ≤x)1/ℓ) ≪ (log x)^2. Sum dyads. K=1 handled by standard elementary divisor sum. Primary reference P. Shiu, A Brun–Titchmarsh theorem for multiplicative functions, J. reine angew. Math. 313 (1980), 161–170, https://geodesic.mathdoc.fr/item/JRAM_1980__313_152201/.

Sum actual divisor weights without overcounting b. Total possible exceptional integer r (hence prime r) is
 ≪ X/(log X)^(6+δ) Σ_(t≤X) G(t)/t
 ≪ X/(log X)^(1+δ),
where G(t)=Σ_(b|t)τ(tb) is multiplicative and G(ℓ^v)=(v+1)(1+3v/2). In particular G(ℓ)=5, so the Euler product has local factor 1+5/ℓ+O(1/ℓ²), uniformly, and is ≪(log X)^5. This is o(X/log X), as required. The cases n'=1 and D'=1 are already excluded by t<X^(1−ε) and r|D', as in prior theorem. Last λ bound follows b≤t. Strict inequality at a t=X/(log X)^(7+δ) follows from using ≤ in forbidden count.

No restriction on the number or height of possible actual primes beyond t≤X^(1−ε), no independence assumptions. The proof counts possible original r by divisor incidence, with denominator removed by actual reciprocal identity. High windings and all p>X^(2−ε) remain.

## Explicit near-quadratic private numerator screen without Shiu

Companion to backward private winding identity and denominator-free Shiu bound. Same actual parameters r prime, p=1+rt, d=rf, g=gcd(r−1,f)|t, b|hg|t, K=t(1+t)^e/b, and (r−1)/g | b(K a+1). Here allow t≤X (height p≤2X²), not just t≤X^(1−ε), and fix e0 with 0≤e≤e0. If n'=1, then r−1|t≥X−1; such rows are excluded from the restricted small-numerator conclusion below or else no positive winding defined. For n'>1 reciprocal winding is defined as before.

Let L=log X and W=exp(((e0+1)log2+δ)L/log L), δ>0. On density-one prime r∈[X,2X], all actual reciprocal parameters in the indicated private sector with n'>1 satisfy
              a t > X/W.
In particular every actual private p with t≤X/W² has n'>1 automatically and a>W, extending an explicit superpolylog numerator cutoff to p≤X²/W² (up to the r/X factor 2).

Proof: if a t≤X/W, for each t≤X choose a≤X/(Wt), g|t, b|t, e≤e0. Then r−1=g d_0 with d_0 | b(K a+1). Number of possible r for each tuple bounded by τ(b)τ(K a+1). Uniformly K a+1 ≤1+(X/W)(1+X)^e/b≤X^(e0+1+o(1)), so maximal divisor bound gives τ(K a+1)≤exp(((e0+1)log2+o(1))L/log L). Number of (t,a,g,b) with this weight τ(b) is bounded by
 (X/W) Σ_(t≤X) τ(t)(Σ_(b|t)τ(b))/t ≪ (X/W)(log X)^6,
since the multiplicative weight has local prime value 2*(1+2)=6 and polynomial growth on prime powers. Summing e finite, number of possible exceptional rows ≤ X(log X)^6 exp(−(δ+o(1))L/log L)=o(X/log X), no restriction on how close t is to X. As usual no assertion for a t above the bound or p beyond quadratic. No squarefree-infinitude claim.

## Growing offset banks in the actual private reciprocal winding screen

Companion to the adjacent reciprocal near-quadratic theorem. This is a uniform joint-phase result on the same original actual prime rows, not a squarefree theorem.

Let prime r∈[X,2X], actual private p^j0|A^r−T, d=ord_p(A)=r f with f=ord_p(T), p=1+r t, f|t, h=t/f, true p^j0 order D=p^e r f, 0≤e≤e0 fixed. Let 0<ε<1, t≤X^(1−ε), and let offsets 1≤j≤J≤ X/2. For n_j=r−j, actual A^n_j=T/A^j modp^j0. Set g_j=gcd(n_j,D)=gcd(r−j,f)|t (since n_j<r<p), n'_j=n_j/g_j>1 for large X. Define positive modular inverse m_j of n'_j modulo D/g_j and k_j=(n'_j m_j−1)/(D/g_j)>0, reduced winding a_j/b_j=k_j/(h g_j). Then b_j|t and exactly
          r−j | t b_j (K_j a_j+1),   K_j=j t(1+j t)^e/b_j.
This follows from n'_j|a_j p^e(p−1)+b_j and p≡1+j t modulo n'_j. K_j positive integral, polynomial height uniformly for j≤X/2.

Fix δ>0. For each fixed offset j in that menu and arbitrary U_t=X/[t (log X)^(7+δ)], the previous divisor-Shiu count immediately applies uniformly (K_j≤X^(2e0+2), U_t≥X^(ε/2)). Consequently the number of exceptional pairs (r,j) for which there exists ANY actual such owner with a_j t≤X/(log X)^(7+δ) is O(J X/(log X)^(1+δ)). Counting prime rows and Markov, on all but O(X/(log X)^(1+δ/2)) prime rows, at most O(J/(log X)^(δ/2)) offsets admit ANY such owner. In particular the same density-one original r simultaneously has the full numerator bound for all actual private owners at a proportion 1−o(1) of its prescribed offsets (if J small the integer count even vanishes). This holds up to J=X/2; no assumption on which actual p occurs or actual m_j primality.

For stronger simultaneous all-offset band choose J≤X^σ with fixed σ<ε, and U_t=X/[J t (log X)^(7+δ)]. Then U_t≥X^((ε−σ)/2) for large X, so Shiu uniform with margin depending ε−σ. Sum t,b,a,e and now all J cancels denominator factor J exactly. Exceptional prime rows O(X/(log X)^(1+δ)), so on density-one original r EVERY offset 1≤j≤J and EVERY actual private contact with t≤X^(1−ε), true e≤e0 satisfy a_j t > X/[J(log X)^(7+δ)] and winding a_j/b_j > X/[J t²(log X)^(7+δ)].

The divisor weight remains Σ_(b|t)τ(tb); the previous uniform Shiu progressions proof and log^5 harmonic inventory apply verbatim for polynomial K_j. No independently generated target-contact assumptions: offsets are deliberately moving targets derived from a single original actual p^j0|A^r−T. High winding at most offsets is an actual joint-phase restriction, not proof that all phases are large or that the original p cannot occur. This is a direct uniform corollary of the single-offset theorem.
