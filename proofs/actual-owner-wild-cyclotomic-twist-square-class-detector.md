# Square-sensitive wild cyclotomic twist and exact ordinary-class ambiguity

1 January 2027. Unlike the tame genus constructions, this uses the MARKED rational source U≡1 mod p, and distinguishes actual depth one from depth at least two by exact local wild ramification. It gives an exact structural square detector through a cyclotomic p-class subextension, not a generic owner frequency or nonexistence theorem.

## 1. Setup and global field

Let p be odd and U a nonzero rational p-unit with h=v_p(U−1)>=1 finite. Assume some rational prime q≠p has valuation v_q(U) not divisible by p. For an actual exterior p of F+c take U=−F/c, so h=v_p(F+c) if p∤Fc. In particular fixed c, factorial F=n!, p>n large has a prime q in (n/2,n] not dividing c with v_q(U)=1; dyadic F=2^n, p>n large and fixed c has 0<v_2(U)=n−v_2(c)<p. Thus this global condition holds for these actual owners.

Write K=Q(zeta_p), C=Q(zeta_(p²)), B=K(U^(1/p)), L=K((U zeta_p)^(1/p)). The Kummer classes of U and zeta_p in K×/(K×)^p are independent: U has a nonzero mod-p valuation at a prime above q (K unramified at q), whereas zeta_p is a unit and is not a pth power in K (would introduce primitive p² root). Hence [L:K]=[B:K]=[C:K]=p and LC=LB=BC has degree p² over K. In particular LC/L cyclic degree p, abelian over K. Away from p, C/K is unramified, so LC/L is unramified by base change. The fields totally imaginary.

## 2. Exact local square-vs-ordinary criterion

At the unique p-place of K, K_p=Q_p(zeta_p), with p odd. If h>=2 then U is a pth power in Q_p: log U has exact valuation h, log U/p belongs to p Z_p and its exponential gives the root. Thus B splits locally, L_p=C_p, and LC/L is split at every prime above p. Together with preceding global result LC/L is an everywhere unramified cyclic degree-p extension. Hence the ordinary class group Cl(L) surjects onto C_p, with quotient Gal(LC/L). This is an actual wild square-sensitive class transfer.

If h=1, U=1+p u with u a p-unit, its class in K_p×/(K_p×)^p is nonzero: over Q_p it is not a pth power by log, and prime-to-p extension K_p/Q_p cannot make it one (norm or Bezout). Under Delta=Gal(K_p/Q_p) this class is fixed; zeta_p has nontrivial cyclotomic character omega and is nonzero. Thus their two independent local generators give BC/K_p degree p². We now compute exact relative conductor.

Let R=Q_p(U^(1/p)). The polynomial for U^(1/p)−1 is (1+X)^p−U, Eisenstein because h=1. Thus R/Q_p is totally ramified degree p and its discriminant exponent is p, from derivative p(1+X)^(p−1) (Eisenstein root uniformizer gives integral power basis). B_p=K_p R is totally ramified degree p(p−1) over Q_p: distinct coprime degrees and each ramified, e divisible by both. B_p/R tame totally ramified p−1, different exponent p−2. K_p/Q_p also tame totally ramified with exponent p−2. Discriminant transitivity (all residue degrees one) gives
    d(B_p/K_p)=(p−1)p+(p−2)−p(p−2)=2(p−1).
The cyclic degree-p extension has unique upper break1 (different=(p−1)(break+1)), hence every nontrivial character conductor exponent2.

The cyclotomic C_p/K_p has upper break p−1: uniformizer zeta_(p²)−1, nontrivial automorphism sends zeta_(p²) to zeta_(p²) zeta_p^a, and normalized difference valuation p for a≠0. Thus its nontrivial characters have conductor exponent p. In the elementary abelian composite B_p C_p/K_p, every nontrivial character is either a B_p-character (conductor2, p−1 such) or has nontrivial C_p component (conductor p, p(p−1) such): differing strict conductors cannot cancel on the highest ramification subgroup. All nontrivial characters ramified, so composite totally ramified. Its discriminant exponent, by conductor–discriminant, is 2(p−1)+p²(p−1). The mixed L_p/K_p radical U zeta_p corresponds to a character with both components nonzero (duality via Kummer; either identification differs only by nonzero scalar), hence conductor p and discriminant p(p−1). Subtract p d(L_p/K_p) in tower to get
    d(L_p C_p/L_p)=2(p−1).
Therefore LC/L is ramified at p, with exact relative conductor exponent2 and break1; not an ordinary class extension. This applies at each local place (here L total at p gives unique one).

We have proved EXACT equivalence of the marked depth condition: LC/L everywhere unramified (and split at p) iff h>=2, whereas h=1 gives exact conductor p-prime squared. No mere tame mth-power rescaling of rational valuations preserves this marked U≡1 criterion. It does not assert that an unrelated unramified p-extension of L cannot exist at h=1.

## 3. Actual small source ideal images in square branch

Suppose h>=2. At rational q≠p with p∤v_q(U), each q-place of K has residue degree f=ord_p(q), and L/K is tame totally ramified degree p there (reduced valuation denominator p). Hence every actual q-prime of L has absolute residue degree f. In the unramified quotient Cl(L)→Gal(LC/L)≅Gal(C/K), its Frobenius equals the cyclotomic class of q^f mod p². Its order is exactly p iff q^{p−1} not≡1 mod p², since p∤(p−1)/f. This is the actual source image, not a synthetic ideal. Thus any such source base q non-Wieferich modulo the actual owner p generates the quotient.

## 4. Exact ambiguous class formula and primitive-root rational source

Chevalley ambiguous class formula for cyclic L/K degree p (K totally imaginary) gives
    |Cl(L)^G| = h_K p^(T−1) / [O_K^× : O_K^× ∩ N_(L/K)(L^×)],
where G=Gal(L/K), T counts ramified finite primes of K. Here T=1+sum_{q≠p,p∤v_q(U)} (p−1)/ord_p(q); p ramified in L/K in both depth branches from §2. At other q with valuations divisible p, radical unit unramified, since residue characteristic≠p. The ordinary class-group invariant quotient LC/L (square branch) is abelian over K, so factors through coinvariants; their cardinality equals invariants for finite G-module. In particular p∤h_K would force global unit norm index <=p^(T−2). This is only a necessary bound.

Now assume U=±q^a, with rational prime q≠p, nonzero integer a, p∤a, and ord_p(q)=p−1. This includes primitive-root dyadic actual exterior p for fixed shifts ±1. There is only one prime of K above q, so T=2. Under h>=1, by LTE h=v_p(q^(p−1)−1) (use U^(p−1)=q^(a(p−1)), p∤a and p∤(p−1); rational negative a equally). At the tame totally ramified q-place of L/K, a global unit is local norm exactly when its residue in F_(q^(p−1)) is a pth power. The real subfield K^+ reduces into F_(q^((p−1)/2)), because complex conjugation is q-Frobenius halfway through the full decomposition orbit. Since q primitive, q^((p−1)/2)≡−1 modp, and this real residue multiplicative group has order prime to p. Thus every REAL global unit is local norm at q. The root ζ_p is local norm there iff h>=2, since its order p residue is a pth power exactly when p² divides q^(p−1)−1.

At p, if h>=2, L_p=C_p is cyclotomic. All global units of K are local norms in C_p/K_p: local reciprocity for cyclotomic extension is restriction of rational reciprocity on the norm to Q_p, and a global unit's local norm at the unique p-place equals its rational global norm ±1 (indeed +1 for complex K), whose p-primary cyclotomic character is trivial. If h=1, still every real global unit is local norm in L_p/K_p. To see this, its Hilbert-symbol pairing with the mixed radical U zeta_p is the product of pairings with U and zeta_p. For U rational and real unit epsilon fixed by conjugation, equivariance gives (U,epsilon)_p=(U,epsilon)_p^(−1), hence 1 since p odd. Pairing with zeta_p is 1 by the same norm argument for C_p just stated. Thus real units local norms at p regardless of h. All other finite places unramified, so every unit norm locally there.

For any global unit epsilon in CM field K, epsilon/bar(epsilon) is a root of unity (algebraic unit all conjugates modulus1), hence epsilon² is product of a real unit and root of unity. Since p odd, classes of units modulo norm units are generated by real units and the p-part of roots of unity (generated by zeta_p); signs/prime-to-p powers are norms. Local checks above and Hasse norm theorem for cyclic extension imply the global unit norm index EXACTLY 1 when h>=2, and EXACTLY p when h=1 (zeta_p obstruction already at q). Chevalley then gives
    |Cl(L)^G| = p h_K if h>=2,
                h_K if h=1.
In particular if p∤h_K, ordinary h=1 forces Cl(L)_(p)=0 (any nonzero finite p-group with cyclic p-action has nonzero fixed subgroup), whereas h>=2 gives p-divisibility and exact ambiguous p-part size p. Thus for primitive-root rational source and p-class-free cyclotomic base, the square contact is equivalent to nontrivial ordinary p-class group of this explicitly marked wild twist. This is a sharp positive structural distinction, not a contradiction: in the square branch the actual class quotient accounts for the extra p factor. If p divides h_K we still have exact ambiguous sizes and their ratio p.

Standard background: Eisenstein local discriminant and tame different, conductor–discriminant, local reciprocity norms, norm theorem and Chevalley ambiguous class formula, e.g. Neukirch Algebraic Number Theory or Sharifi Algebraic Number Theory Chapter 9 local CFT (https://www.math.ucla.edu/~sharifi/notes/algnum-ch09.html). No analytic or unproved input. The theorem is not an exclusion of arbitrary actual owners.


## 5. Elementary broad actual factorial class-source bank

Fix C_0 with 0<C_0<e/2 (e here Euler's number), and fixed c. For every sufficiently large n and every prime p with n<p<=exp(C_0 sqrt(n)), a positive proportion (depending only on C_0) of all rational primes q≤n, q not dividing c, obey q^(p−1) not≡1 modulo p². This is a simple smooth-product counting argument, not a Wieferich prime density assertion.

Indeed set H={u∈(Z/p²)^× : u^(p−1)=1}, which has exactly p−1 elements by unique ordinary Hensel lifting of every nonzero class modulo p. Suppose at least M≥θ n/log n primes q≤n, q∤c, lie in H, where fixed 2C_0/e<θ<1. Put L=log p and k=floor(2L/log n)≥2. The k-fold products of distinct such primes (all positive, all <p) are distinct by unique factorization, at most n^k≤p², and cannot equal p² because they contain no factor p. They therefore have distinct residues modulo p² all in H. Thus binomial(M,k)≤p−1.

This is impossible for all large n in the stated range, uniformly p. We have k≤2C_0 sqrt(n)/log n=o(M). If k≤n^(1/5), then log(M/k)≥(.8−o(1))logn, and binomial(M,k)≥(M/k)^k. For all k≥2 we have .79 k>(k+1)/2, so log binomial >(k+1)log n/2>L. If k>n^(1/5), Stirling (or direct log product) yields uniformly
    log binomial(M,k) >= k[log(M/k)+1−O(k/M+log(k)/k)]
                          >= k[.5 log n + 1 + log(θ/(2C_0)) + o(1)].
The constant 1+log(θ/(2C_0)) is strictly positive, so this exceeds L<(k+1)log n/2 because k≫log n. This contradicts the subgroup count. By PNT π(n)~n/log n and excluding fixed c-support costs O_c(1), at least (1−θ−o(1))n/logn primes in the required range are non-Wieferich as bases modulo p.

For an actual factorial square owner p (h=v_p(n!+c)≥2), take U=−n!/c. Each such q≤n not dividing c satisfies 1≤v_q(U)=v_q(n!)<p, so participates as tame ramified source in §3. Thus every prime above every one of these ≫_(C_0,c) n/logn actual rational sources has nontrivial Artin image of exact order p in the square-sensitive unramified cyclic quotient Cl(L)→C_p. In particular it is easy to identify actual source classes generating this quotient for every exterior p of any polynomial height, and even all the way to exp(C_0 sqrt(n)). No companion splitting or GRH input. Their images are not asserted independent (quotient cyclic); no actual owner exclusion follows. For very large p beyond this range, the existence of such a source generator is left open.
