# Rank-dependent upper bound for simultaneous Fermat pseudoprimes
1 January 2027, standalone independent result derived in Erdős 1102 pass. For k fixed multiplicatively independent rational bases (mod sign), count composite support-coprime N≤x satisfying every a_i^(N−1)≡1 modN. For each fixed c<k/(k+1), the count is O(x exp(−c log x log_3 x/log_2 x)). Rank-k joint-order averaging is proved first.

## 1. Joint exponent average for k independent fixed generators
Let a_1,...,a_k be fixed nonzero rational numbers multiplicatively independent modulo sign (no nonzero integer vector u gives ∏a_i^{u_i}=±1), k≥1. Consider positive integers m coprime to the support primes of all generators. Let
    D(m)=lcm_i ord_m(a_i)
be the exponent of their generated subgroup in (Z/mZ)^×. At a prime q this is exactly the subgroup's cardinality, since F_q^× is cyclic. Define log_j iterated logarithms and B(x)=(log x)(log_3 x)/(log_2 x). For every fixed c< k/(k+1),
    sup_n #{m≤x : D(m)=n} ≪_{a,c} x exp(−c B(x)),
    Σ_{m≤x}1/D(m) ≪_{a,c} x exp(−c B(x)).
Equivalently the asymptotic limiting coefficient is k/(k+1)−o(1). The same bound holds for subsets of those m, e.g. squarefree moduli and those with cyclic subgroup.

For k=1 this recovers the coefficient in Sungjin Kim, "Average reciprocals of the order of a modulo n", J. Number Theory (2016), DOI 10.1016/j.jnt.2016.02.009, author PDF https://www.csun.edu/~sungjin/SJK_TmImprovementModnR2.pdf, Theorems 1.1, 2.3. We adapt the Rankin step but add the rank-k global inventory, absent from the one-base argument. Proof is self-contained below.

### Global prime inventory
For H≥2, all primes q with H≤D(q)<2H divide one nonzero integer among numerators of
    ∏a_i^{u_i}−1,
where |u_i|≤M=ceil((2H)^(1/k))+1 and u≠0. Indeed the (M+1)^k products with exponents in [0,M] map into a subgroup of size <2H, hence collide modulo q. Multiplicative independence ensures every corresponding numerator is nonzero. There are O_k(M^k)=O_k(H) possible differences and each integer numerator has log height O_a(M)=O_a(H^(1/k)). The product of their nonzero absolute values has log O_a(H^(1+1/k)). Since D(q)|q−1, each such q>H. Thus
    #{q : H≤D(q)<2H} ≪_a H^(1+1/k)/log H.             (1)
All primes are understood to avoid the support of the generators, so the rational congruences are legitimate.

### Fixed exponent Rankin bound
Fix n≤x (larger n impossible since D(m)|φ(m)≤m). If D(m)=n, every q|m has D(q)|n. For σ=1−δ with 0<δ≤1/4, Rankin gives
    #{m≤x:D(m)=n} ≤ x^σ ∏_{q:D(q)|n}(1−q^(−σ))^(−1).
Log of the product is at most Σ_{q:D(q)|n} q^(−σ)+O(1), uniformly σ≥3/4, since all quadratic Euler corrections sum absolutely.

Choose a fixed θ>1+1/k. Split primes by q≤D(q)^θ or q>D(q)^θ. For the first part, fix d=D(q)≥2. The congruence q≡1 mod d gives
    Σ_{D(q)=d, q≤d^θ}q^(−1+δ)
      ≤ d^(−1+δ) Σ_{j≤d^(θ−1)} j^(−1+δ)
      ≪ δ^(−1) d^(−1+θδ).
The d=1 primes are a fixed finite set, since each divides the numerator of every a_i−1. Summing over d|n bounds the low-height contribution by O_a(1+δ^(−1) Σ_{d|n}d^(−1+θδ)).

For the high-height primes, group by dyads H≤D(q)<2H. Each such q>D(q)^θ≥H^θ; by (1), their entire contribution per dyad, even dropping D(q)|n, is
    ≪ H^(1+1/k−θ+θδ)/log H.
When δ→0 and θ>1+1/k fixed, these dyad contributions sum O_{a,θ}(1). This is the gain from rank-k global inventory: it allows the Rankin low-height cutoff θ to approach 1+1/k instead of 2.

Now choose fixed c'<1/θ and δ=c' log_3 x/log_2 x. Put L=log x and t=θδ. The divisor sum obeys
    Σ_{d|n}d^(−1+t) ≤ ∏_{ℓ|n}(1−ℓ^(−1+t))^(−1)
                       ≤ ∏_{ℓ≤K L}(1−ℓ^(−1+t))^(−1).
Here ℓ are rational primes; the decreasing-factor product is maximal for the same number of smallest primes, and the product of those primes is ≤n≤x, whence their maximum ≤K L by Chebyshev. Taking logs, the product is bounded by
    O(1+Σ_{ℓ≤KL} ℓ^(−1+t))
      ≪ 1+ (KL)^t log log(KL)
      ≪ (log_2 x)^(θc') log_3 x = o(log_2 x)
since θc'<1. (Use standard Mertens upper bound for prime reciprocals.) Thus the divisor sum is L^o(1), δ^(−1)=L^o(1), and log Rankin Euler product is L^o(1)=o(B(x)). Consequently the fixed exponent count is
    ≤ x exp(−c' B(x)+o(B(x))).
Given any c<k/(k+1), choose θ>1+1/k and c' with c<c'<1/θ. This proves the first bound with spare exponential margin. Summing with weights 1/n over n≤x costs O(log x)=exp(o(B(x))); with the margin we obtain the second bound. This completes the proof.


## 2. Prime-tail consequence
The inventory (1) also gives, with ρ=k/(k+1),
    Σ_{q>Y} 1/(q D(q)) ≪_a Y^(−ρ),  Y≥2.               (3)
For q∈[P,2P], split D(q)≤P^ρ and the rest. The former joint order dyads H≤P^ρ contain O(H^(1+1/k)/log H) primes, so Σ 1/D(q)≪P^(ρ/k) (including fixed small order). After dividing P this is O(P^(−ρ)). The latter contribute at most O(P/(P·P^ρ))=O(P^(−ρ)). Sum dyadic P. No prime-distribution input beyond the inventory is needed.


## 3. Simultaneous Fermat pseudoprimes across all composite moduli
For k independent fixed rational generators as §1, let P_a(x) count composite positive integers N≤x coprime to their support such that a_i^(N−1)≡1 modN for every i. For every fixed c<k/(k+1),
    P_a(x) ≪_{a,c} x exp(−c B(x)).
For k=1 this agrees in asymptotic coefficient with classical Pomerance bounds, e.g. Pomerance–Wagstaff, "Some thoughts on pseudoprimes" https://math.dartmouth.edu/~carlp/pspsub.pdf, and Li–Pomerance "Fermat pseudoprimes" Acta Arith. 222 (2026), https://math.dartmouth.edu/~carlp/evenpsps032725.pdf. The improvement here for any fixed k≥2 is an independent consequence of the rank-k reciprocal theorem. No claim of literature priority without a dedicated review; recent arXiv:2611.40082 treats simultaneous pseudoprimes with two prime factors, not this all-composite argument.

Proof: D(N)|N−1, so for every divisor d|N one has gcd(d,D(d))=1 and N lies in a single CRT class mod d D(d). Set ρ=k/(k+1). Choose Y=exp(K1 B(x)), Z=exp(K2 B(x)) with K1ρ>c, K2>c (strict margins). The number of N having some prime Y<q≤x/Z is
    ≪ x Σ_{q>Y}1/(qD(q)) + x/Z
    ≪ x(Y^(−ρ)+Z^(−1)) = o(x exp(−c B(x)))
by (3). If N has a prime q>x/Z, write N=q m, with 2≤m<Z since N composite. From D(q)|N−1 and q≡1 mod D(q) we get D(q)|m−1. Thus q divides numerator of a_1^(m−1)−1, nonzero (independence implies a_1≠±1). Its integer log height is O_a(m), so for each m there are O_a(m/log x) such large q, giving O(Z²)=x^o(1) composite N. Every remaining N is Y-smooth. Fix α<1 sufficiently near 1 that α ρ>c; discard N<x^α as negligible. Select divisor d by multiplying prime factors with their multiplicities until x^α≤d≤x^αY. Each d gives at most 1+x/(dD(d)) integer N by CRT. Additive term O(x^αY)=x^(α+o(1)) is negligible; main term is ≪x log x exp(−(α c1+o(1)) B(x)), taking any c1<ρ with α c1>c, using rank-k reciprocal bound over dyadic d. This proves the result. No primality test or squarefree implication for shifted powers is inferred.


## 4. Growing numbers of fixed initial bases
For any integer-valued function k(x)→∞, let N≤x be composite and pass the Fermat congruences for the first k(x) rational primes, coprime to all these bases. Then the count is
    ≤ x exp(−(1−o(1)) B(x)).
Indeed for every fixed ε>0 choose fixed k0 with k0/(k0+1)>1−ε/2, and fixed c between 1−ε and k0/(k0+1). For all sufficiently large x, k(x)≥k0; the first k0 congruences alone give the above bound with c, and the constant in O can be absorbed into spare exponent. No uniformity of constants in k(x) is needed. This applies equally if the bases contain some nested fixed independent infinite family. It is only a counting bound.

## 5. Literature check and contribution boundary
Primary references inspected:
- Pomerance, *On the Distribution of Pseudoprimes* (1981), pp. 587, 590–592, https://math.dartmouth.edu/~carlp/PDF/paper32.pdf . In particular p. 590 identifies sharper fixed-order prime reciprocal sums as a route toward the single-base conjectural coefficient 1; his Carmichael-number coefficient is already 1. The rank-k result here does not solve the single-base conjecture.
- Pomerance, Selfridge and Wagstaff, "The pseudoprimes to 25·10^9", Mathematics of Computation (1980), https://math.dartmouth.edu/~carlp/PDF/paper25.pdf . Discusses multiple-base pseudoprimality and fixed numbers of factors, not this rank-sensitive all-composite reciprocal average in the inspected material.
- Pomerance and Wagstaff, "Some thoughts on pseudoprimes", https://math.dartmouth.edu/~carlp/pspsub.pdf (2021). Page 2 contrasts the Carmichael upper coefficient 1 and odd single-base pseudoprime coefficient 1/2. No claim in that discussion that multi-rank coefficient is new/open.
- Li and Pomerance, "Fermat pseudoprimes", Acta Arith. 222 (2026), https://math.dartmouth.edu/~carlp/evenpsps032725.pdf . Uniform single-base counting (including noncoprime cases), not a fixed independent multibase rank treatment.
- Kim, 2016, author PDF cited in §1: per fixed order and reciprocal mean with coefficient 1/2; number-field version uses a single infinite-order unit lower bound even when unit rank larger.
- Pineda Montoya et al., arXiv:2611.40082, https://arxiv.org/abs/2611.40082 . Rank-sensitive simultaneous Fermat pseudoprime counts when exactly two distinct prime factors, with separate power savings; does not cover unrestricted composite moduli in its abstract/scope.
- Pappalardi, "On the Order of Finitely Generated Subgroups of Q* (mod p) and Divisors of p−1" (1996), DOI 10.1006/jnth.1996.0044: density-one prime order lower bounds, including rank exponent k/(k+1). Our global collision inventory is the elementary Matthews/Pappalardi type mechanism, not asserted novel alone.

Targeted primary-source search did not locate this precise fixed-rank all-composite statement, but this is NOT a proof of literature novelty. The method is explicitly a rank-sensitive extension of Kim's Rankin step and the classical pseudoprime divisor CRT sieve. Any priority assertion needs expert bibliographic review, including the original Pomerance 1981 proof and later works citing it. The mathematical bound here was established directly, independently of novelty. No cryptographic or primality certification claim follows.


AI-assisted research note. Independently checked internally; external mathematical review and priority checks remain welcome.
