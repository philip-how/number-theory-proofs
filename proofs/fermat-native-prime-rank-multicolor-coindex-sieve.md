# Joint small-coindex incidence of actual native prime-rank Fermat owners

This is a genuine incidence theorem for native primes, including square owners; it is not a fixed-shift squarefree result and uses only the exact order restriction, not the extra square-contact congruence.

Fix distinct nonnegative colors s_1,...,s_t, t≥1, and define A_i=2^(s_i+1). Let r run through odd primes in [X,2X]. In color i an actual native prime q_i of 2^(2^s_i r)+1 has ord_(q_i)(2)=A_i r, hence q_i=1+A_i k_i r with positive integer coindex k_i. For different colors the q_i are necessarily distinct, even if no assumptions on depths. For any integers K_i≥1, put K=max_i K_i. We prove uniformly (also for arbitrarily growing K_i)
  #{r∈[X,2X] prime: each color i admits such a native q_i with k_i≤K_i}
  ≪_(colors,t) X (∏ K_i)/(log X)^(t+1),
for arbitrary boxes K_i≥1, as proved below through a uniform singular-series moment. The same result applies if every q_i is required to be a true square owner (q_i² divides the row), since this is a subset.

In particular with K_i=K=(log X)^(1−δ), δ>0, simultaneous small native square owners in t fixed distinct colors have relative natural upper density at scale X O((log X)^(-tδ)) among prime ranks. For any fixed finite color palette of squarefree seeds, outside a proportion O((log X)^(-δ)) of ranks every actual new native square owner has coindex larger than this threshold. If nonsquarefreeness persists in all these colors, all their required owners must be larger simultaneously. A stronger box form allows differing low thresholds.

## 1. Uniform elementary sieve
For a fixed tuple k_i, set b_i=A_i k_i. We discard tuples with b_i=b_j because they cannot parameterize distinct actual colors. Then the t+1 linear forms are L_0(r)=r and L_i(r)=b_i r+1. Put u=t+1 and
  B= (∏_i b_i) (∏_(i<j)(b_i−b_j)) ≠0.
Let ν(p) count residues mod p on which some form vanishes. It is ≤u, with ν(p)=u whenever p∤B; always ν(p)≥1. If ν(p)=p for any p, then p≤u and no r≥X>u can make all forms prime, since all positive forms exceed p. We henceforth assume ν(p)<p.

A standard finite Selberg upper-bound sieve for an interval, with z=X^(1/12), gives
  S≤ X/G(z)+O(z^6),
  G(z)=Σ_(d≤z, d squarefree) ∏_(p|d) ν(p)/(p−ν(p)).
For completeness the local sequence is counted as Xν(d)/d+O(ν(d)) for squarefree d by CRT. The Selberg quadratic identity chooses weights λ_1=1 supported on squarefree d≤z and main term 1/G(z); the explicit minimizing weights have |λ_d|≤∏_(p|d)(1−ν(p)/p)^(-1)≤d. The remainder is at most (Σ_(d≤z)|λ_d|ν(d))²≤(Σd²)²=O(z^6). For r≥X>z all prime tuples survive this sieve because no form is divisible by a prime ≤z.

Here is a uniform lower bound for G with no restriction on coefficient size. Let w=z^(1/(4u)) and g(p)=ν(p)/(p−ν(p)). The distribution on products of distinct primes p≤w with weight ∏g(p), normalized by A=∏_(p≤w)(1+g(p)), has expectation log d equal to Σ_(p≤w)ν(p)log p/p ≤u(log w+O(1)) by the standard Mertens weighted prime sum. Thus at least half its mass has d≤z for large X by Markov, so G(z)≥A/2. Also
  A= [∏_(p≤w)(1−1/p)^(-u)] / [∏_(p≤w)(1−ν(p)/p)(1−1/p)^(-u)].
For p∤B the denominator factor is 1+O_u(1/p²); for p|B, p>2u, it is ≤(1−1/p)^(-u)≤1+C_u/p; finitely many smaller primes give a fixed factor. By Mertens product,
  G(z)≫_u (log X)^u / H(B),  H(B)=∏_(p|B)(1+C_u/p).
Therefore for each admissible coefficient tuple, the count is ≪_t X H(B)/(log X)^u + X^(1/2). Neither implied constant depends on coefficient sizes.

## 2. Uniform average singular weight over all boxes
We show Σ_(1≤k_i≤K_i, b_i distinct) H(B) ≪_(colors,t) ∏K_i. Write H(B)≤∏_i H(b_i) ∏_(i<j) H(|b_i−b_j|), and apply Hölder with number of factors J=t(t+1)/2. It suffices to show uniformly bounded Jth moments for each factor averaged over its own one- or two-dimensional box, defining H(0)=0 to exclude the diagonal.

For any positive n,
  H(n)^J ≤ ∏_(p|n)(1+C'/p)=Σ_(d|n, sqfree) (C')^ω(d)/d
for fixed C'=C'_(u,J), since p≥2. Constants 2 from A_i factors may be pulled out, so restrict odd d below.

For b_i=A_i k_i, the divisibility event d|b_i has frequency ≤1/d, so the average moment is bounded by the convergent sum Σ_(d sqfree)(C')^ω(d)/d².

For a pair let L=max(K_i,K_j), and condition on the variable with smaller range. For a fixed small-range variable, divisibility of the nonzero difference by odd d determines a single residue class for the other variable, since A_i and A_j are powers of two. Its frequency is ≤1/d+1/L. Moreover 0<|b_i−b_j|≤C_A L, so d≤C_A L. Averaging the divisor expansion gives at most
  Σ_(d sqfree)(C')^ω(d)/d² + (1/L) Σ_(d≤C_A L, sqfree)(C')^ω(d)/d.
The first term converges. The second is bounded uniformly in L, e.g. its numerator ≤∏_(p≤C_A L)(1+C'/p)≪_(C',A)(log(2L))^C' by Mertens. Excluding zero differences only decreases each count. Hölder now proves the claimed average for arbitrary rectangular boxes, including very unequal ones.

Summing section 1 over all tuples yields
  ≪_(colors,t) X∏K_i/(log X)^(t+1) + X^(1/2)∏K_i,
and absorbs the latter error for large X. Multiple witnesses per rank only increase the tuple count and do not invalidate the incidence upper bound.

## 3. Exact scope
The theorem concerns actual native order and uniformly bounded coindices, not artificial CRT model primes. It does not distinguish exact-once and repeated depth, and imposes no upper bound on how many large-coindex Wieferich primes can exist. Consequently it cannot exclude arbitrary singleton owners; it establishes a quantitative joint necessity for any eventual simultaneous obstruction at finitely many fixed seed colors. The elementary argument also works for any pairwise distinct prescribed positive coefficients A_i with constants depending on them, using d coprime to their finitely many prime factors in the divisor expansion.

## 4. Sparse prime ranks excluding the entire coindex corridor beyond logarithmic size

There is also a qualitatively stronger sparse-rank result, simultaneous in ALL colors, using the established prime-gap covering theorem and Linnik. Let log_j denote iterated logarithms, and put
  F(r)=log r log_2 r log_4 r / log_3 r.
For infinitely many odd primes r, every prime q≡1 mod 2r satisfies q>c r F(r) for an absolute c>0. Consequently every actual native prime (square owner or otherwise) of every 2^(2^s r)+1, s≥0, exceeds this bound, even for s growing with r. For fixed colors the actual coindex bound is k>(c/2^(s+1)) F(r) up to harmless rounding.

Proof. Let P=∏_(ℓ≤x)ℓ be the primorial. Ford–Green–Konyagin–Maynard–Tao, *Long gaps between primes*, [arXiv:1412.5029](https://arxiv.org/abs/1412.5029), Definition 1 and equation (1.2), give congruence classes modulo primes ℓ≤x covering an interval of length
  Y≳x log x log_3 x/log_2 x
for all large x. Via CRT this is a block of Y consecutive integers noncoprime to P. Let n be the last integer coprime to P strictly before this block (exists by periodicity). Then gcd(n,P)=1 and n+1,...,n+Y all noncoprime to P (possibly many more before the original block). Since n is odd, for 1≤j≤floor(Y/2), n+2j is odd and hence each is divisible by some ODD prime ℓ≤x.

Choose the reduced residue class a mod P with a≡n^(-1) mod every odd ℓ≤x and a≡1 mod2. Linnik's theorem supplies a prime r≡a mod P with r≪P^L for an absolute exponent L, hence log r≪x by the PNT. Since r is coprime to P, r>x. For every 1≤j≤floor(Y/2), if ℓ≤x is an odd prime divisor of n+2j, then
  1+2rj≡(n+2j)/n≡0 mod ℓ.
Also 1+2rj>r>x≥ℓ. Thus each of these integers is composite. The least prime q≡1 mod 2r exceeds 1+2r floor(Y/2), and since log r≪x, monotonicity of y log y log_3 y/log_2 y for large y gives q>c r F(r). Finally r>x→∞, establishing infinitely many such prime ranks. Every native actual order 2^(s+1)r makes q≡1 mod 2r automatically.

The inverse-residue construction is closely related to the fixed-residue, arbitrary-modulus lower bounds in Granville–Pomerance, *On the least prime in certain arithmetic progressions*, JLMS 41 (1990), 193–200, [author PDF](https://math.dartmouth.edu/~carlp/least.pdf), especially the passage after Theorem 1. Here using a prime rank r is essential for our actual Fermat rows, and Linnik makes it compatible with the covering construction. No priority claim for the least-prime statement; our use is the uniform all-color native-owner transfer.

### Quantitative multiplicity at every large scale
Fix any ε with 0<ε<1/L, where L is an absolute Linnik exponent. For every sufficiently large R, construct x=(ε/4) log R, P=R^(ε/4+o(1)) and a mod P as above. Choose an auxiliary prime ℓ_0 in [R^(1/L−ε/2), 2R^(1/L−ε/2)] by Bertrand, so ℓ_0>x and ℓ_0∤P. For each nonzero residue b mod ℓ_0, combine r≡a mod P and r≡b mod ℓ_0. Every resulting class is reduced modulo Pℓ_0, so Linnik gives a prime r≤C(Pℓ_0)^L=R^(1−Lε/4+o(1))<R. The selected primes for distinct b are distinct. This produces ℓ_0−1≫R^(1/L−ε/2) ranks r≤R, and removing all r<R^(1/L−ε) leaves the same order of count. Each rank lies between these polynomial scales, and each has the same composite corridor length floor(Y(x)/2)≳_ε F(R), hence its least prime q≡1 mod2r satisfies q>c_ε rF(R)≥c_ε' rF(r). This proves a polynomially large sparse exceptional family at every large scale, not merely an infinitude. The elementary CRT construction and known covering theorem are the only ingredients beyond Linnik.

The obstruction still concerns small-coindex owners only. Large native Wieferich owners remain possible, so no fixed-shift squarefree infinitude follows.

### Near-full polynomial multiplicity on every dyadic scale (stronger using prime-distribution theorem)
For every fixed η>0 and every sufficiently large R, there are ≫_η R^(1−η)/log R prime ranks r∈[R/2,R] for which ALL native prime factors in every color exceed c_η rF(r). This improves the preceding elementary-Linnik multiplicity and is unconditional, with effective constants for fixed η.

Use Thorner–Zaman, *Refinements to the prime number theorem for arithmetic progressions*, [arXiv:2108.10878](https://arxiv.org/abs/2108.10878), Theorem 1.1 and equations (1.2),(1.7). In their notation, for reduced a mod P and h=R/2, the weighted prime count in (R−h,R] is λh/φ(P) times 1 plus a relative error of size
  O_(ε_0)(exp(−c_1 log R/[log P+O((log R)^(2/5)(log_2 R)^(1/5)+1)]))
provided λh/φ(P) ≥ R^(θ+ε_0), θ≤32/37. If no exceptional zero exists λ=1; otherwise λ≥(1/8)min{1,(1−β_1)log R}, and their effective bound 1−β_1≥b_(1/2)P^(−1/2) gives λ≫P^(−1/2).

Choose ε_0=1/100 and a sufficiently small fixed α>0 such that α<min(η/4,1/40), and also small enough that the theorem's displayed relative error is ≤1/2 for large R. Construct the covering with x=α log R, so P=R^(α+o(1)). Then λh/φ(P)≫RP^(−3/2)=R^(1−3α/2+o(1)), meeting the required exponent since α<1/40. The weighted prime count is ≫RP^(−3/2), and division by log R gives ≫R^(1−η)/log R distinct primes r∈(R/2,R] in the desired residue class. Every such rank inherits the same CRT coverage corridor of length ≫_α F(R)≍F(r). All congruences and depth scopes are exactly as in section 4. This does not assert a positive relative density.

### Direct square-owner consequence for squarefree seeds
Fix any finite palette of colors s whose Fermat seeds F_s=2^(2^s)+1 are squarefree. For a prime r outside the finitely many prime factors of these seeds, each prime divisor q of 2^(2^s r)+1 has order either 2^(s+1) or 2^(s+1)r: its order divides 2^(s+1)r but not 2^s r. In the first case q|F_s and LTE gives valuation v_q(F_s)+v_q(r)=1. In the second case q is exactly native. Consequently on every rank in the large-gap family of section 4, all these rows simultaneously have no square divisor q² with q≤c_η rF(r). More strongly their entire prime factorization below this cutoff is exactly the fixed seed F_s once, for sufficiently large r. This is an actual finite-prime squarefreeness corridor, not a statement solely about candidate primes; the only remaining obstruction is a genuinely new native owner above the cutoff.
