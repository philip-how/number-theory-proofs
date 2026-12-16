# Balanced reflected cofactors of factorial prime-square witnesses

*AI-assisted proof note.* The cofactor restrictions apply to a single actual witness of a shifted factorial. The other cofactors need not be witnesses. The unconditional results and the arguments using checked effective abc are separate; neither solves fixed-shift squarefree infinitude.

## Setup

Fix c≠0, and let p>n be an actual prime factor of n!+c (in particular it may be an actual square factor). Put k=p−1−n. Wilson gives p|c k!+σ_k, σ_k=(-1)^(k+1). For sufficiently large k write the absolute marker as F=g k!+σ with g=|c|, σ∈{−1,1}. A factorization F=b p q with arbitrary positive integers b,q is permitted; q need not be prime or itself be a witness. Every prime dividing b exceeds k, because F≡σ at every prime ≤k. In particular b,p,q are odd for k≥2. Let w=(p+q)/2 and t=(p−q)/2. The exact identity is
  g k! + A = b w²,   A=b t²+σ.
The case A=0 is impossible for large k: it would give gk!=b w² and some prime ℓ∈(k/2,k] avoiding g and b has valuation one on the left and even valuation on the right.

## Pointwise checked-abc repulsion of a balanced factor packet

More generally suppose F=b∏_(i=1)^m a_i for fixed m≥2, every a_i≍N, at least one a_i=p, diameter D=max a_i−min a_i. No primality of the remaining a_i is needed. Put S=Σa_i and A=m^mσ+b(S^m−m^m∏a_i). Then
  m^m g k! + A = b S^m,   |A|≪_m b N^(m−2)(1+D²).
For the bound write a_i=S/m+δ_i. The first-order term of the product vanishes because Σδ_i=0; the finitely many terms of degree at least two give the bound since D=O(N). A is nonzero: otherwise a prime ℓ∈(k/2,k] avoiding mg (automatically also avoiding b) has valuation one in m^m g k!, contradicting its multiplicity on the right.

Let G be the common divisor of the reduced abc triple and H its pre-division height, H≍bN^m. The radical of the reduced triple is bounded by
  exp(O_(c,m)(k)) (|A|/G) rad(b) S.
This follows from the separate bounds for the factorial-side radical, the divided shift and the perfect-power side. It holds also if A<0 by moving |A| to the opposite side. Classical checked abc in the form log radical≥(1−τ)log(H/G)−O_τ(1) gives, discarding −τ log G,
  log(rad(b)(1+D²)) ≥ log N−τ(log b+m log N)−O_(c,m)(k)−O_τ(1).
For b≤N^B fixed B, Stirling gives k=O_B(log N/loglog N). Letting τ>0 be arbitrarily small proves rad(b)(1+D²)≥N^(1−o(1)), uniformly for fixed B. Thus a single actual p or p² witness with such a reflected factor packet and rad(b)≤N^β, β<1, requires D≥N^((1−β)/2−o(1)). For m=2,b=1, the whole reflected quotient q cannot lie within p^(1/2−ε) of p once p is large. For two actual primes p,q sharing the same reflected k, this gives a power-scale gap whenever k!≤N^(3−ε), and can go further when rad(b) is small. It does not impose a balance hypothesis on actual witnesses generally.

The explicit checked-abc rate in [effective abc deficit note](factorial-radical-deficit-checked-abc.md) also permits log b=o(log N·log_3 N): log H~between log N and O(log N log_3 N), k=o(log N), and choose τ=O(1/log_3 N) by the checked threshold (with constants absorbed in the height choice). Alternatively the polynomial-b version above only uses classical checked abc. [Independent verification of the abc input](https://math.mit.edu/~drew/abc/).

## Unconditional pointwise restriction at m=2

Fix ε>0. If t≠0 and factorization F=b p q holds, then for sufficiently large k
  |t| sqrt(b·sf(b)) > k^(2 sqrt(e)−ε),
where sf(b) is the signed parity kernel (positive here). Suppose otherwise. Then b and |A|=|b t²+σ| are polynomially bounded in k and sf(b)|A|≪k^(4 sqrt(e)−2ε). For each prime ℓ≤η k with η small depending on this polynomial height, v_ℓ(gk!)>v_ℓ(A), with a margin of three at 2. For ℓ≤√k use the enormously larger factorial valuation; for ℓ>√k use v_ℓ(A)=O(1) and the lower bound floor(k/ℓ). The identity gk!+A=b w², and ℓ∤b, then give v_ℓ(A)=2v_ℓ(w). After division, the signed parity kernel D0=sf(bA) is a square unit modulo each odd ℓ≤η k, and D0≡1 mod 8. Thus its primitive real character is identically one up to η k, and its odd squarefree conductor if nontrivial is |D0|≤sf(b)|A|. By the Burgess–Vinogradov least-nonresidue bound for cubefree conductor, this is impossible unless D0=1; see [Lau–Wu, Theorem 1](https://www.math.hku.hk/imrwww/IMRPreprintSeries/2007/IMR2007-4.pdf). But gcd(b,A)=1, so D0=1 and A≠0 force b and A to be squares. Since A=(sqrt(b)·t)²±1, this is impossible for nonzero integer t except the already excluded zero case. For b=1 this gives an unconditional |p−q|>2 k^(2 sqrt(e)−ε) gap, even if q is composite. This is a separate unconditional result, weaker than checked-abc in the fixed-b range.

## Unconditional counts for any fixed polynomial gap and balanced cofactor

For any fixed B,E and every δ>0, there are O_(B,E,δ)((log X)^δ) true candidate tuples with p≤X, q≍p, 1≤|t|≤k^E and b≤k^B. Indeed write b=D v² with D squarefree and Y=v w. Then gk!+A=D Y² with A nonzero polynomial size. The arbitrary-polynomial near-factorial kernel bound in [near-factorial square-kernel proof](factorial-squares-polylogarithmic-count.md) applies with fixed leading coefficient g: after multiplying by D and setting X_i=D_i Y_i, use X_i²=gD_i i!+S m_i². The same cancellation in the two-row quadratic-field norms has g common, the factorial valuation lower bounds stay true, and fixed g affects only O(log K) losses on a dyadic k-window. In the nonvanishing comparison the factorial term dominates even after a fixed coefficient. Thus the cited proof counts O_(B,E,δ)(K^δ) triples (k,A,D) for K≤k≤2K. For each fixed A, bt²=A−σ≠0 allows K^o(1) decompositions, and w (hence p,q) is then determined up to the sign of t. With p,q comparable and b polynomial in k, Stirling gives k=O(log X/loglog X). Sum dyadic k-windows with a slightly smaller δ to obtain the claimed subpolylogarithmic count. This controls real witnesses only in the specified reflected-factor pattern.

## Exact square digit and limits

If both p,q are actually squared witnesses at their original rows p−1−k,q−1−k for the same c, the true marker before absolute value is c k!+σ_k=ε_c b p q, ε_c=sign(c) for k large. Wilson reflection at depth two imposes W_p−H_k≡σ_k ε_c b q mod p and W_q−H_k≡σ_k ε_c b p mod q; equivalently opposite signed b(p−q) phases after reducing q or p at the other prime. These are congruences at two distinct primes, not an equality between the true Wilson quotients. No distribution theorem or exclusion of all singleton witnesses follows. Fixed shift squarefree infinitude remains open.

## Rational-ray repulsion for one actual reflected cofactor

Keep F=gk!+σ=b p q with p,q≍N, b≤N^B, and permit q composite. For coprime positive a,d with a≍d, let H0=max(a,d), E=ap−dq, S=ap+dq, and Δ=|q−(a/d)p|. Then
 4ad gk!+A=b S²,   A=b E²+4adσ,   |A|≪ b H0²(1+Δ²).
If A=0, then bE²=4ad and dividing bS²=4ad gk! by that equality gives gk!=(S/E)², an impossible rational square for large k by Bertrand. No support restriction on a,d is needed for this step.

Let R=rad_(>k)(ad). If H0≤N^C fixed C, the same reduced abc estimate with rad(4ad gk!)≪_g R exp(O(k)) and S≍H0N yields
 log(rad(b)(1+Δ²)) ≥ log N−log H0−log R−τ(log b+2log N+2log H0)−O_(c,B,C)(k)−O_τ(1).
Thus with fixed B,C, rad(b)(1+Δ²)≥N^(1−o(1))/(H0 R), uniformly. When H0=N^o(1), R≤ad=N^o(1), this is the same power-scale gap as the diagonal a=d=1, simultaneously over all such rational target slopes. For coefficients supported on primes ≤k, R=1 even if H0 is large. This is a restriction on one actual p² witness's ordinary reflected cofactor whenever it does admit a suitable factorization b p q.

For a fixed ray a/d, the same unconditional local character proof applies to bA when b and E are in the previous effective polynomial-small range (the additive constants depend on a,d), as b is coprime to 4ad for all sufficiently large k. Burgess forces bA a square, hence b and A squares. Writing b=u² gives the integer square difference A−(uE)²=4adσ. The fixed nonzero difference has finitely many factorizations, so when E≠0 only a finite list of constant (b,E) remains. At E=0 the fixed equation A=4adσ requires σ=+1 and ad square (since b must be square), but in this special case q=(a/d)p and p≫a,d forces d=1, so q=a p and a must be a square. None of these remaining cases evade the checked-abc gap above for large k; without abc they are not claimed individually impossible (they reduce to near-factorial perfect-power equations).

## Unconditional subpolylog count with moving rational rays

One may count across all a,d≤k^C, b≤k^B, and |ap−dq|≤k^E (fixed exponents), while retaining p,q comparable. The point is that the polynomial kernel argument from [near-factorial square-kernel proof](factorial-squares-polylogarithmic-count.md) remains valid with moving positive leading coefficient g_i≤K^G on K≤i≤2K, when counting only distinct rows i, not labels. More explicitly the number of i with g_i i!+A_i=D_i Y_i², where nonzero |A_i| and squarefree positive D_i have fixed polynomial bounds, is O_ε(K^ε).

To check the extension, choose one witnessing label per row. For each label X_i=D_iY_i and D_i A_i=S m_i² with signed squarefree S. The same small-prime character test and quadratic large sieve as in the existing proof give K^o(1) possible S: g_i can only increase vℓ(i!), so all local valuation margins remain valid. For one S and a short row window compare
 g_iD_i(X_j−b' m_j√S)^2−g_jD_j(j!/i!)(X_i−a' m_i√S)^2.
The factorial terms cancel. The additional g's only cost O(log K) in each coefficient size; valuation lower bounds remain those of the factorial baseline. Thus the split-prime conjugate norm argument gives the same quadrant and Gram estimates. If the comparison vanishes, set Q=g_jD_j(j!/i!)/(g_iD_i). Its square root lies in Q(√S); in the rational case comparison of both components forces g_j j!/A_j=g_i i!/A_i. In the nonrational case Q>0 forces S>0 and sqrt Q is a rational multiple of √S, making X_j equal to sqrt Q times |m_i√S|, too small since log Q=O(K) in the short window. In the rational-field case S=1, the same small-difference argument as in the existing proof applies with a polynomial denominator for sqrt Q. Each equality class of g_i i!/A_i has O(1) distinct rows, because for i<j equality would give j!/i! bounded by a fixed power of K, so j−i=O(1). Since exactly one label per row was initially retained, no multiplicity cost remains. This justifies the claimed distinct-row extension.

Apply this with leading coefficient 4adg and shift A=bE²+4adσ (nonzero as proved above). Writing b=Dv² gives square factor Y=vS. All polynomial-width ray parameters are now covered simultaneously in O_ε(K^ε) distinct mirror rows k. For each k there are at most two eligible original prime witnesses p in this factorization family: b≤k^B and p≍q imply p≫sqrt(F/k^B), and a product of three distinct eligible p would exceed F for large k. For p≤X, Stirling gives k=O(log X/loglog X). Thus the number of original contacts (n,p) in these specified factorization patterns is O_ε((log X)^ε), even though there may be many labels a,d, or choices of a composite q.

## Superpolynomial budgets and ideal multi-factor packets

The preceding distinct-row extension also works with the existing note's zero-density superpolynomial budgets: for each η>0 take g,|A|,D at most exp(h_η(log K)²/loglog K) with h_η sufficiently small. The same zero-density argument counts possible S because factorial valuations still dominate through √K; the coefficient log losses are o(K) in the Gram bound. Equal normalized classes now span O(log K/loglog K) indexed rows, which is absorbed by choosing the underlying η smaller. Accordingly b,a,d,|E| may each be up to exp(c_η(log k)²/loglog k) for sufficiently small c_η, with O_η((log X)^η) original contacts up to p≤X in these actual reflected-factor patterns.

There is a larger packets version of the unconditional count whenever the relevant polynomial shifts cancel. Suppose F=gk!+σ=b U(w)V(w), with w≍N, U=∏_(i=1)^m(w+u_i), V=∏_(i=1)^m(w+v_i) both positive, all factors comparable to w, and p one of the factors. If the two offset multisets agree in the first r power sums, Newton identities cancel the first r coefficients after the monic term. With |u_i|,|v_i|≤D=O(N), this gives |U−V|≪_m N^(m−r−1)(1+D)^(r+1). Now
 4gk!+A=b(U+V)²,   A=b(U−V)²+4σ.
A is nonzero for large k: if zero, a prime in (k/2,k] avoiding g and 2 and not dividing the k-rough b would have incompatible odd and even valuations. Checked abc, with height ≍bN^(2m), implies for fixed B and b≤N^B
 rad(b)(1+D)^(2(r+1)) ≥ N^(2(r+1)−m−o(1)).
The derivation is exactly the previous radical comparison with |A| bounded by bN^(2(m−r−1))(1+D)^(2(r+1)); U+V≍N^m and k=O(log N/loglog N). For r=m−1 this is diameter repulsion (using D measured from the chosen center) D≥N^(1/2−o(1))/rad(b)^(1/(2m)), stronger in its rad(b) dependence than the generic packet argument.

More importantly, r=m−1 makes U−V independent of w. The unconditional near-factorial shifted-square count now applies for arbitrary polynomial bounds on b,D, or the above small superpolynomial bounds, with no factor N in A. The original p is of size ≍(F/b)^(1/(2m)); for a fixed k there can be at most 2m such prime divisors when b is subpower in F, by the size of a product of 2m+1 distinct eligible primes. Thus the same O_η((log X)^η) count holds for fixed packet size m. Examples of the ideal offset condition are two symmetric pairs; m=3, use doubled {0,4,5} and doubled {1,2,6}; and m=4, use doubled {−8,−1,1,8} and doubled {−7,−4,4,7}. Choose odd w so all factors are odd. If the ideal constant U−V is nonzero, one can apply the same unconditional Burgess pair restriction to U,V themselves (both odd but not necessarily prime): |U−V| sqrt(b·sf(b)) > k^(2 sqrt(e)−ε), after an immaterial factor from halving the gap. Therefore every fixed nonidentical ideal offset shape with b=1 is excluded outright for large k, not merely on a sparse exception set. No other prime need be a witness.


## Sharper count in the polynomial-width cases

The Burgess packing section of the [near-factorial square-kernel proof](factorial-squares-polylogarithmic-count.md#an-explicit-exponent-from-burgess-packing) gives O(1) possible classes for polynomial parameter bounds. Moving the leading coefficient does not change the local quadratic-character test. Thus the same Gram and normalized-class arguments above give O((log K)²) distinct mirror rows in a dyadic interval k∼K for polynomial-width rational rays or fixed-length ideal packets. Each such row has at most a bounded number of eligible original prime factors. Summing the dyadic counts over k=O(log X/loglog X) bounds the number of original contacts with p≤X by O((loglog X)³). The small superpolynomial-width version retains the weaker subpolylogarithmic estimate above.
