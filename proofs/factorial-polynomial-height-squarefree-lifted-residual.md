# Polynomial-height squarefree actual-label residuals at fixed depth two

*AI-assisted proof note, 28 December 2026. Independently checked algebraically; no priority claim.* This improves the superpolynomial bound of the earlier tiny-squarefree lifted residual theorem in the fixed-depth-two range. It concerns exact factorization of actual factorials, but represents every unit target, so does not exclude actual singleton square owners.

Fix K with 1<K<2 and any α with K/2<α<1. Fix L>1 and let y=(log p)^L. Uniformly over large n and primes n<p≤n^K:

**Theorem.** There is a fixed integer d=d(K,α,L) such that every unit v modp² has a squarefree representative R|n!, product of at most d original labels ≤n^α, with prime support y<q≤n^α. Moreover one can avoid any additional set of O(log p/loglog p) forbidden primes (any fixed implied constant; the sufficiently-large threshold may depend on it). There are two squarefree representatives each of polynomial height ≤n^(4αd), with the same support bounds/forbidden avoidance, representing v modp² but distinct modulo p³.

Consequently for every actual p²|n!+c in n<p≤n^K, one may write exact n!=A R with A≡1 modp², R squarefree of polynomial height and support y<q≤n^α, and A retains every prime in n! with all valuations above n^α unchanged. Choose R with v_p(R+c)=2, even if actual depth is higher. More generally the plain representative transfer is valid for actual n! residues whether or not square contact. No exclusion of target −c at the actual factorial follows.

## 1. Power-saving characters on polylog-rough squarefree labels

Put M=floor n^α, so M≫p^β, β=α/K>1/2. Form set P of primes ≤y and any additional forbidden primes in (y,M] of cardinality O(log p/loglog p). Primes outside this interval are already forbidden by the range or rough condition. Let U be squarefree integers 1≤a≤M coprime to all primes in P. Write W=|U|. Since the extra prime reciprocal mass is O(log p/(y loglog p))=o(1) for L>1, the product ∏_(q∈P)(1−1/q) is comparable to 1/log y. For the rough count use elementary Bonferroni sieve truncated at odd/even order O(loglog p): each squarefree combination of j primes in P imposes one divisibility progression with count M/d+O(1); |P|≤polylog p, endpoint error exp(O((loglog p)^2))=p^o(1). Total reciprocal mass of P is O(logloglog p); tail of elementary symmetric terms above C loglog p is o((log p)^−3) by (∑1/q)^j/j!. This gives rough count asymptotic M∏(1−1/q). Non-squarefree rough integers cost at most ∑_(q>y) M/q²=O(M/y)=o(M/log y). Thus W≍ M/log y uniformly (including forbidden sets).

Let χ be any nonprincipal character modp². Its primitive conductor is p or p² (for imprimitive χ, values on our positive integers below p agree with inducing character). Use the classical Burgess estimate for cube-free conductor, any fixed integer r≥2:
 |∑_(1≤u≤X) χ(u)| ≪_(r,ε) X^(1−1/r) p^((r+1)/(2r²)+ε).
Primary reference D.A. Burgess, *Character sums and L-series II*, Proc. London Math. Soc. 13 (1963), 524–536, DOI https://doi.org/10.1112/plms/s3-13.1.524. The same cube-free bound is stated by Burgess in *On the average of character sums for a group of characters*, Acta Arith. 79 (1997), p.330, [primary PDF](https://matwbn.icm.edu.pl/ksiazki/aa/aa79/aa7942.pdf). Only primitive-conductor bound is needed; p² is cube-free.

Take r>L and sufficiently large that σ=(β−(r+1)/(2r))/r>0. The sum over squarefree labels expands μ²(a)=∑_(t²|a) μ(t). Truncate at t≤p^δ with any fixed small δ>0, costing O(M/p^δ) by ∑ M/t². In the remaining terms restrict t coprime to P and expand the rough indicator exactly over all products d of primes in P. Then, for nonzero-length terms, inner character sums are χ(t² d) times ordinary initial intervals of length ≤M/(t² d). By Burgess their total absolute value is
 ≪_(r,ε) M^(1−1/r) p^((r+1)/(2r²)+ε)
                · (∑_(t≤p^δ) t^(−2+2/r)) · ∏_(q∈P)(1+q^(−1+1/r))
 + O(M/p^δ).
The t sum is O(log p) for r≥2. The product is p^o(1): small-prime log mass ≤∑_(j≤y) j^(−1+1/r)=O_r(y^(1/r))=o(log p) because r>L. Additional forbidden contribution ≤|P_extra| y^(−1+1/r)=o(log p), uniformly. Terms with d>M/t² vanish and no error is introduced by exact expansion. Choose ε small compared with σ and δ=σ/2. Thus
  max_(χ nonprincipal)|∑_(a∈U) χ(a)| ≤ M p^(−σ/2)
for sufficiently large p, with harmless adjustment to the saving. In particular relative to W this is ≤p^(−σ/3). No prime-character estimate on a sparse prime set is used; only Burgess over initial integer intervals, the exact squarefree/Rough expansions and elementary divisor sums.

## 2. Uniform short product representations and coprimality

Let T_j(v) count ordered j-tuples from U with product v modp². Orthogonality over all characters modulo p² gives principal term W^j/φ(p²). Parseval ∑|Sχ|²=φ(p²)W exactly, because labels are distinct residues <p. Thus error ≤W (max_nonprincipal|Sχ|)^(j−2). Relative error to principal is ≤φ(p²)/W · p^(−(j−2)σ/3). Choose fixed d sufficiently large in terms of σ that for j=d and j=d−2 the relative error tends to zero (e.g. d>12/σ+4). Uniformly every unit target therefore has ≫W^d/φ(p²) ordered reps and at most 2W^(d−2)/φ(p²) reps of length d−2.

All individual labels are squarefree and y-rough. To select a representation whose product is squarefree, remove tuples sharing a prime q>y between any two labels. For fixed two indices and labels carrying q, their product modp² prescribes a unit target for the remaining d−2, so number of bad tuples is
 ≪_d W^(d−2)/φ(p²) · ∑_(q>y)(M/q)^2
 ≪_d W^(d−2) M²/(φ(p²)y).
Its ratio to the main count is O_d((M/W)^2/y)=O_d((log y)^2/y)=o(1). Thus at least one representation has pairwise coprime labels and squarefree product R. Each label≤M≤n and distinct (if two labels equal >1 they share a prime; label 1 may repeat harmlessly), so R divides n! directly; alternatively each prime of R≤M≤n with exponent one. Its height ≤M^d≤n^(α d). All primes of R≤n^α have factorial valuation ≥floor(n^(1−α))>1 for large n. Hence n!/R retains the entire factorial support and all valuations at primes >n^α unchanged.

Forbidden primes may depend on earlier representations: a product of O_d(1) such labels has at most O_d(log p/loglog p) prime factors because each prime factor exceeds y. Thus the representation can be made pairwise coprime to any fixed bounded family of earlier representatives without changing d, by adding their prime supports to exclusions. Constants can be chosen uniformly for the particular finite number of families needed below.

## 3. Two third-digit lifts by adaptive coprimality (no character bound modp³)

Include the empty product 1 among squarefree products of ≤d labels. First prove existence of a squarefree neutral product U0 of at most 3d labels with U0≡1 modp² but U0≠1 modp³, obeying all support/forbidden conditions. Suppose no such product. For a lower unit residue v, any two representatives R,R' of ≤d labels must have the same lift modp³: find a common representative S of v^(−1) avoiding the support of both R,R'. Then RS and R'S are squarefree products of ≤2d labels and neutral modp², so each equals1 modp³ by hypothesis. Hence R and R' have identical lift. This defines a map s from lower units modp² to upper units modp³, a section of reduction.

It is multiplicative: for units v,w choose R,T representing them with disjoint support (choose T after R). Choose an arbitrary representative U for vw. Find S representing (vw)^(−1) avoiding all prime factors of R,T,U. Both RTS and US are squarefree, length≤3d and neutral modp², so by hypothesis each is1 modp³. Thus RT=U modp³, and s(v)s(w)=s(vw). This is impossible, since a nonzero principal unit 1+p modp² has order p, whereas every lift modp³ has p-th power 1+p²≠1 modp³ (binomial theorem for odd p), hence order p². Therefore the neutral U0 exists. All coprime choices here use the representation theorem with only O_d(log p/loglog p) further forbidden primes.

For any lower target v choose R of length≤d avoiding the support of U0. The products R and R U0 are squarefree, both v modp², and have distinct lifts modp³. Their heights≤M^(4d). If actual v=n! modp²=−c modp², at least one has R+c not zero modp³, hence exactly depth2. This does not require matching the actual third digit when it is known. It gives two possible polynomial-height residuals each dividing the actual factorial, with full-support exact complementary quotient neutral modp².

## Scope and novelty limits

This is an actual exact factorization/transfer of generic intermediate square owners throughout n<p≤n^K for K<2, sharper height than prior superpolylog residual for fixed depth. The proof relies on standard cube-free Burgess and elementary Fourier/product and squarefree sieves, not original character sum technology. Unlike growing-depth previous theorem, this uses fixed modulus p² and obtains constant #labels. It represents every target, so the transformed shifted smooth witness R+c is possible even for primes that do not own the actual factorial row; the exact complement A identifies the actual transfer but does not exclude it. No fixed-shift squarefree infinitude conclusion. 

## 4. Exact top-prime-layer peeling into polynomial-height neutral blocks

This is an exact actual factorial partition in the linear-to-quadratic prime range, not a singleton exclusion.

Fix K<2, K>1. There exists α<1, α>K/2, and a constant d depending only on K such that for every sufficiently large n and every prime n<p≤n^K, the actual integer N=n! has a factorization
 N=R ∏_{j=1}^T B_j,
 where each B_j is a positive integer ≡1 mod p², contains exactly one labelled occurrence of a prime ℓ>n^α (to exponent one), and its remaining factors are a product of d labels in [1,M], M=floor n^α. Each B_j≤n^{1+αd}. Every factorial occurrence of every prime >n^α is consumed; R is n^α-smooth and log R≤(α+o(1))n log n. If an actual p² owner exists at N+c, the residual satisfies p²|R+c with no carry correction. Full prime-support factorization is exact and no prime exceptions.

Proof. Fix α1∈(K/2,1), choose Burgess order r sufficiently large and saving σ>0 so that for every α∈[α1,1), with M=floor n^α and p as above, nonprincipal multiplicative characters modulo p² satisfy |∑_{a≤M}χ(a)|≤M p^(−σ), uniformly for large n. This follows from standard cube-free Burgess as in §1: M≫p^(α1/K)>p^1/2 by fixed slack; imprimitive χ supported by conductor p only improve. Character orthogonality and Parseval imply that for a sufficiently large fixed d (depending only on K and provisional α1), ordered product representation counts T_j(v) of j labels from [1,M], modulus p², are (1+o(1))M^j/φ(p²) uniformly for j=d,d−1. Here relative error ≤φ(p²)/M·p^(−σ(j−2)); choose j large. These are unrestricted tuples, no squarefree condition needed.

Now choose α∈(α1,1) sufficiently close to 1 that 2d log(1/α)<1/16. Let the labelled target occurrences consist of v_ℓ(N) copies of each prime ℓ>n^α. Their total T satisfies
 T=(log(1/α)+o(1))n.
Indeed v_ℓ(N)=floor(n/ℓ) for ℓ>sqrt n, the floor error O(π(n)) is o(n), and Mertens' prime reciprocal estimate gives the formula. For each target ℓ independently choose a uniform ordered d-tuple representing v=ℓ^(−1) modp², and let B_j be ℓ times its product. Then B_j≡1 modp², all partner primes≤M, and each target occurrence used exactly once. For any prime q≤M, conditional on one tuple coordinate prescribed to be a∈[1,M], its probability is T_(d−1)(v/a)/T_d(v)≤2/M for large n. Hence expected q-usage in that tuple is at most (2d/M)∑_{a≤M}v_q(a)≤2d/(q−1). Summing over T target occurrences, mean μ_q≤2d T/(q−1)≤v_q(N)/4 for sufficiently large n (use v_q(N)≥floor(n/q)≥n/(2q) and q/(q−1)≤2; the strict α choice leaves room).

Each independent tuple's total q-usage is between 0 and L_q=d log M/log q≤d log M. Normalize by L_q and apply Chernoff bound for independent variables in [0,1] (mgf E e^(tX)≤1+(e^t−1)EX by convexity). Since μ_q≤capacity/4, the chance of exceeding v_q(N) is ≤exp(−c v_q(N)/L_q). Uniform v_q(N)≥n/(2M) and L_q≤d log M, so exponent ≫ n^(1−α)/log n. Union over primes q≤M tends to zero. Thus there exists deterministic selection respecting every partner factorial valuation budget. There is no overlap of target and partner prime supports. The product of all B_j divides N exactly, with every prime>n^α exhausted. R is M-smooth and
 log R≤∑_{q≤n^α} v_q(N) log q≤ n∑_{q≤n^α} log q/(q−1)
       =(α+o(1))n log n
by Mertens. Also B_j≤n M^d and residue exactly1 modp². This proves theorem.

### Relation to prior results

Previous neutral-layer peeling theorem works at much larger p heights on a density-one prime set, uses blocks 1+p t_i and bounds aggregate positive carry to transform actual squares into exact-once residuals. The present range n<p≤n^K,K<2 allows cube-free Burgess and exact neutrality modp² with constant #labels, no exceptional p, and all high occurrences peeled. It does not cover the prior large-B range and does not create an exact-once rather than square residual. The polynomial-height squarefree residual above already factors off a single huge neutral complement; this theorem gives a structured partition into polynomial-height neutral blocks consuming the entire high layer. No contradiction to a singleton actual owner: the remaining R can have factorial-scale log height. Full neutral decomposition down to an actually impossible residual remains unresolved.
Also every positive block B_j≡1 modp² contains a prime, hence B_j≥1+p². With z=log p/log n and T=(log(1/α)+o(1))n, this gives the sharper residual mass bound log R≤[1−2z log(1/α)+o(1)] n log n. It still leaves a factorial-scale residual.


## 5. Iterated neutral partition of all factorial valuation layers

Structural transfer, not singleton exclusion.

**Theorem.** Fix 1<K<2 and 0<epsilon<1-K/2. There exists a fixed C=C(K,epsilon) such that for every sufficiently large integer n and every prime n<p<=n^K one can factor the actual integer n! exactly as
n!=R product_j B_j,
where each B_j>1 is congruent to 1 modulo p² and B_j<=n^C. The residual R is n^alpha-smooth for some fixed K/2<alpha<K/2+epsilon and has log R=O(n^{K/2+epsilon} log n). More precisely its prime exponents satisfy v_q(R)<=n^{K/2+epsilon}/q for all primes q<=n^alpha (and zero otherwise). There are no prime exceptions. Every actual p² owner of n!+c transfers exactly to p²|R+c, but the residual is still enormous; no owner is rejected.

### Uniform partner tuple counts
Choose K/2<alpha<K/2+epsilon and M=floor n^alpha. For beta=alpha/K>1/2, choose the Burgess moment r sufficiently large that beta/r-(r+1)/(2r²)>0. The usual Burgess bound for cube-free conductor p² (and p for imprimitive nonprincipal characters) gives max_{chi nonprincipal}|sum_{a<=M}chi(a)|<=M p^{-sigma} for some fixed sigma>0, absorbing logarithmic factors. Orthogonality and Parseval imply, uniformly in unit v modp², that the number T_d(v) of ordered d-tuples in [1,M] with product v satisfies T_j(v)=(1+o(1))M^j/phi(p²), j=d,d-1, when d is a sufficiently large fixed integer. Indeed the relative error is at most phi(p²)M^{-1}p^{-sigma(j-2)}. Consequently each coordinate of a uniformly chosen tuple with product v has pointwise probability <=2/M for large n. For each prime q<=M, mean q-adic usage per tuple is at most 2d/(q-1).

### Exact valuation induction
Write N=n!, residual N_0=N. Define t_i=n/2^i, and stop at i=s such that t_s is in (n^{K/2+epsilon}/2,n^{K/2+epsilon}]. The reserve after stage i is C_{i,q}=floor(t_i/q) for q<=M, and zero otherwise. At stage i=1 we have v_q(N_0)>=C_{1,q} by Legendre; at each subsequent stage i the previous residual N_{i-1} has v_q(N_{i-1})>=C_{i,q} and <=C_{i-1,q} for q<=M, and zero for q>M.

Take all prime occurrences in N_{i-1} beyond the reserve C_{i,q} as target occurrences. Greedily group them into chunks A_j<=n^B for a fixed B sufficiently large (B>200d suffices below), multiplying consecutive occurrences until the next one would exceed the cap. Every nonfinal chunk exceeds n^{B-1}, since all primes <=n. Hence J_i<=1+log N_{i-1}/((B-1)log n). At i=1, log N_0<=n log n=t_0 log n; later log N_{i-1}<=t_{i-1} sum_{q<=M} (log q)/q <=(alpha+o(1))t_{i-1}log n. Thus J_i<=2t_{i-1}/(B-1) uniformly for large n.

Independently for each A_j choose a uniform d-tuple of partner labels in [1,M] with product A_j^{-1} modp², and define B_j=A_j times its partner product. All chunks are >1 (no empty chunk) and all primes <p, so B_j>1 is a positive unit, <=n^{B+alpha d} and congruent to 1 modp². For each q<=M its expected total partner usage is <=2d J_i/(q-1)<=8d t_{i-1}/((B-1)q). The reserve permits usage up to C_{i,q}-C_{i+1,q}>=t_{i-1}/(4q)-1; uniformly this is (1/4-o(1))t_{i-1}/q since t_s/M is a positive power of n. Taking B>200d makes expected usage strictly less than a quarter of the allowed budget (indeed 8/200<1/16). Individual q-usage per tuple <=L_q=d log M/log q. Normalize usage by L_q; independent variables in [0,1] with summed expectation below one quarter of normalized cap. The elementary exponential Chernoff bound (e.g. E exp X<=1+(e-1)EX for 0<=X<=1) gives overflow probability <=exp(-c t_{i-1}/(q L_q)). Uniformly q<=M and i<=s, exponent >>n^{K/2+epsilon-alpha}/logn, hence union over all such q gives positive probability that none overflow.

Fix a good choice. Exact target chunks plus partners divide N_{i-1} by construction, and their quotient N_i has each small q exponent between C_{i+1,q} and C_{i,q}, no larger prime support. Repeat through i=s. The final R=N_s is bounded by C_{s,q}<=n^{K/2+epsilon}/q for every q<=M, giving log R<=n^{K/2+epsilon} sum_{q<=M}logq/q=O(n^{K/2+epsilon}logn). The total factorization is exact. All B_j are <=n^C for C=B+alpha d. Empty target layer means simply skip its chunk construction; the residual still obeys induction. 

### Scope and comparison
This extends the prior single top-layer peeling into all valuation layers and absorbs n!-scale log height into individually polynomial-height modp²-neutral blocks; the remainder has sublinear log height. The previous squarefree polynomial-height residual theorem did not control exact decomposition of the complementary neutral part into bounded-height blocks. The present theorem does not improve that polynomial residual's size, and does not prove any nonowner. In particular every p in the range admits the partition regardless of the true residue of n!. What remains uncontrolled is the exact residual residue -c in the true owner case.


## Exact combined residual and neutral complement certificate
Use the polynomial-height squarefree residual theorem above to choose R0 | n! with R0≡n! modp² and all prime divisors between (log p)^L and M=n^alpha; d fixed, log R0=O(log n). If n!+c has depth at least two, choose R0 with exact v_p(R0+c)=2 via the two distinct lifts result. In every case R0 is squarefree and consumes at most one occurrence of every prime <=M. Apply the reserve induction above with starting N0=n!/R0 in place of n!. The initial lower reserve bound remains valid, because v_q(N0)>=floor(n/q)-1>=floor(n/(2q)) for q<=M and all large n; the initial upper log bound is unchanged. It gives
n! = R0 E product_j B_j,
where R0 is polynomial-height squarefree, each B_j polynomial-height positive neutral modp², and E is M-smooth with v_q(E)<=n^{K/2+epsilon}/q and log E=O(n^{K/2+epsilon}log n). Since N0≡1 modp² and every B_j≡1, also E≡1 modp². Thus all except one neutral factor can be made polynomial-height, covering all large primes exactly and all but a sublinear fraction of the total log mass; the single exceptional neutral block is subexponential log height. The exceptional block might be 1. This simultaneous certificate retains the exact small squarefree residual and its selected p³ lift. It is still a universal representation, not a singleton rejection.

If one wishes, all exponents can be stated intrinsically in p instead of n: choose 0<delta<epsilon' so 1/2+epsilon'<1/K, M=floor p^{1/2+delta}, and stop when t_s is between p^{1/2+epsilon'}/2 and p^{1/2+epsilon'}. The identical proof gives v_q(E)<=p^{1/2+epsilon'}/q and log E=O(p^{1/2+epsilon'}log p), uniform n<p<=n^K. This removes unnecessary use of the worst-case exponent K/2 at smaller p.


## Necessary partner mass in singleton top-prime neutral peeling

This is a lower bound for exact positive neutral-block partitions of the actual factorial; no owner exclusion.

Fix 0<alpha<1, n<p<=n^K with fixed K. Suppose n!=R product B_j exactly, each B_j>1 congruent 1 modp², containing exactly one occurrence of a prime ell>n^alpha to exponent one, and all prime occurrences above n^alpha fully consumed. Write B_j=ell U_j where U_j has all support <=n^alpha; no upper bound on B_j needed. Then, uniformly as n→∞,
log R <= [alpha - 2z log(1/alpha) + o(1)] n log n,  z=log p/log n.
In particular such a singleton-occurrence partition cannot exist unless alpha >= 2z log(1/alpha) asymptotically, a necessary budget constraint.

Proof: for any fixed eta>0, call a block short-partner if U_j < p² n^{-eta}. Split possible ell into O_eta(1) intervals [n^beta,n^{beta+delta}) with 0<delta<eta/2 and alpha<=beta<=1. A short-partner block in this stratum satisfies B_j < p² n^{beta+delta-eta}. Since B_j=1+k p² with k>=1, there are at most O(n^{beta+delta-eta}) distinct such positive block values (zero if exponent negative). Each fixed block value contains exactly one large ell, and each occurrence of that block uses one ell in n!, whose capacity is at most n/(ell-1) << n^{1-beta}. Therefore the number of short-partner blocks in that stratum is O(n^{1+delta-eta})=o(n). Summing the finitely many strata, short-partner blocks number o(n), uniformly in p. All other blocks have log U_j >= 2 log p - eta log n.

The number of high-prime occurrences T=sum_{ell>n^alpha}v_ell(n!)=(log(1/alpha)+o(1))n. This follows from Legendre: the first-power terms floor(n/ell) give n sum_{ell>n^alpha}1/ell+O(pi(n)), while higher powers contribute O(n^{1-alpha}) (bound the sum over ell>n^alpha of 1/(ell(ell-1))). The aggregate log mass of their primes is sum_{ell>n^alpha}v_ell(n!)log ell=(1-alpha+o(1))n log n, using the standard weighted Mertens estimate and the same higher-power remainder; floors cost O(theta(n))=O(n). Thus
sum_j log B_j = sum_j log ell + sum_j log U_j
>= (1-alpha+o(1)) n log n + (T-o(n))(2 log p-eta log n).
Subtract from log n!=(1+o(1))n log n to get log R <= [alpha-(2z-eta)log(1/alpha)+o(1)]n log n. As eta is arbitrary, the asserted uniform o(1) version follows (all K fixed). The residual log is nonnegative, giving necessary constraint.

This is strictly stronger than the earlier upper bound 1-2z log(1/alpha), which charged only p² per block irrespective of its required ell. The improvement charges p² essentially in additional partner height for almost all high-prime occurrences. It is a capacity obstruction for exact singleton peeling, not a true factorial square-owner rejection; permitting multiple high primes in each block avoids this specific budget bound.
