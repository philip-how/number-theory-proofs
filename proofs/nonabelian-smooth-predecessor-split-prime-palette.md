# Smooth predecessor palettes inside every fixed splitting field

This removes the restriction to abelian splitting fields in the algebraic dominant recurrence kernel argument, at a weaker but strictly greater than linear polynomial cutoff. The proof is unconditional. No squarefree-infinitude assertion.

## 1. Fixed-field palette

Let K/Q be a finite Galois extension, of degree D; for mth-power characters enlarge it by adjoining zeta_m. In particular primes splitting completely are q≡1 (mod m). Fix any finite set of primes to omit (denominators and bad reductions). There exists theta=theta_K<1, which may be chosen greater than 3/4, such that for every sufficiently large Q the palette

    P(Q)={q prime: Q<q<=2Q, q splits completely in K,
                          P^+(q-1)<=Q^theta}

has t=|P(Q)| ≫_K Q/log Q.

Proof: Chebotarev for a fixed Galois field gives (1/D+o(1))Q/log Q split primes in this dyad. We remove all primes, split or not, with a prime ell>Q^theta dividing q−1. Write q=m ell+1; then m even (since ell odd and q>2), 1<=m<=2Q^(1−theta). Apply the uniform two-prime upper sieve from Banks, Harcharras and Shparlinski, "Smooth values of shifted primes in arithmetic progressions", Michigan Math J 52 (2004), 603–618, Lemma 6, https://projecteuclid.org/journals/michigan-mathematical-journal/volume-52/issue-3/Smooth-values-of-shifted-primes-in-arithmetic-progressions/10.1307/mmj/1100623415.pdf . The lemma allows arbitrary nonzero m,h with gcd(m,h)=1 and 2|mh, fixed A>0, progression modulus <=(log Y)^A, and is uniform in m,h and progression. Take h=1 and trivial progression modulus 1, Y=2Q/m>=Q^theta. Its upper bound is

    O( Y/(log Y)^2 * product_{p|m,p>2}(p−1)/(p−2)).

The singular factor is O(m/phi(m)) with absolute constant because
(p−1)/(p−2) divided by p/(p−1) equals 1+1/[p(p−2)], whose product converges. Since theta>=3/4, log Y>=3 log Q/4, the loss for each m is O(Q/(phi(m) log^2 Q)) uniformly in theta.

Also sum_{m<=B} 1/phi(m) ≪ log(2B). Indeed m/phi(m)=sum_{d|m} mu²(d)/phi(d), and sum_d mu²(d)/(d phi(d)) converges, so summing over m=dk and using the harmonic bound yields this estimate with absolute constant. Thus all removed primes number at most

    C [(1−theta)+1/log Q] Q/log Q

for a fixed absolute C independent of K and theta>=3/4. Choose 1−theta<1/(4CD), then for large Q the survivors number at least Q/(2D log Q), after reducing the constant to accommodate the asymptotic and finitely omitted primes.

Set M=lcm(m0, all q−1 for q in P(Q)), where m0 is any fixed torsion/power-depth period. Each q−1 divides the integer

    W=product_{ell<=Q^theta prime} ell^{floor(log(2Q)/log ell)}.

Indeed each prime power in q−1 is at most 2Q and its prime at most Q^theta. The prime number theorem bound pi(y)≪y/log y gives log W≪ Q^theta. Hence log M=O_K,m0(Q^theta). Choose any fixed 1<alpha<1/theta and Q=(log X)^alpha; then M=X^{o(1)}, t≥Q^{1−o(1)}, and t≫log X/log Q. This is exactly the palette entropy required by the arithmetic, quadratic, and cubic character sieve arguments.

## 2. Applications

In a fixed algebraic splitting field reduced modulo a completely split q outside the finite bad set, every nonzero algebraic characteristic root is a nonzero element of F_q. Freezing n modulo M freezes each root power, hence each recurrence value modulo q. The fact that the recurrence has rational integer values makes the chosen reduction consistent with those integers. If the original recurrence is restricted to a finite residue subsequence, use fixed m0 in M or work directly with its fixed characteristic roots and coefficients; bad denominators and zero collapsed terms are removed once for all. This argument has no abelianity assumption on K.

All earlier sieve deductions transfer with this alpha, in place of alpha<1/beta0 (Lichtman or AP smooth predecessor exponent). For parity kernel T<=X^gamma, a good residue class fixes the Legendre signs on >=t/4 nonzero palette primes. For each product d<=X^gamma of k=floor(gamma log X/log(2Q)) distinct such primes, the sum over possible odd squarefree T (or T/2 when T even) of the character (T/d) has absolute value equal to the count of T. Thus the quadratic large sieve denominator is >=binomial(t/4,k)=X^{gamma(1−1/alpha)−o(1)}, giving <=X^{gamma/alpha+o(1)+epsilon} possible kernels per class. Same argument for prime owner p² and complement cofactor <=X^gamma uses O(log X/log Q)=o(t) zero palette primes because p≫Q and every zero prime divides the cofactor.

Using the audited determinant uniform cofactor multiplicity on nonstructural residue classes of algebraic integer recurrences with unique dominant modulus, and M=X^o(1), obtains the density-one kernel bound T_n>n^gamma for any fixed gamma<1/theta, and power-saving prime-root complement exclusion in the same range. Zero-rich rows for arbitrary roots are removed by the already established shared-palette Vandermonde counting; this uses no abelianity in the original proof and only the palette size t>=Q^{1−o(1)}. Cubefree analogue uses the exact rational primitive cubic large sieve and obtains gamma<5/(2+3theta)>1; general fixed power depths via the arithmetic large sieve yield gamma<2/(1+theta)>1. These are stated for the same nonstructural recurrences and hypotheses as the determinant note, and do not purport to exclude structural exact-power subsequences. For this weaker coefficient depending on K the palette has positive proportion of all primes, not just a lower bound of logarithmic order.

The abelian AP smooth-palette stronger constants remain available when the splitting field is abelian. This result supplies a universal split palette at a weaker, strictly superlinear exponent. It does not assert Lichtman's exponent in arbitrary nonabelian splitting fields.
