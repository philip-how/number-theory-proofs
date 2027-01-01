# Uniform all-threshold tail for split gcds via reciprocal-order means

1 January 2027. Unconditional companion to the homogeneous inherited-squarepart distribution. A greedy independent divisor and Kim's reciprocal-order estimate strengthen the inherited-factor tail from stretched-square-root logarithm to the much sharper scale log Z·log_3 Z/log_2 Z, UNIFORMLY in the observation length X. Also extends to a nondegenerate Lucas sequence and to k independent rational integer bases, using a matching rank-sensitive reciprocal mean. This is a tail for the actual gcd with the exponent, not a bound on the unrestricted native squarepart.

Write B(Z)=log Z ·log_3 Z/log_2 Z for sufficiently large Z, where log_j are iterated logs. For fixed positive integers a_1,...,a_k≥2 multiplicatively independent, define
    G(n)=gcd(n,a_1^n−1,...,a_k^n−1).
For every fixed c<k/(k+1) and all X≥1,Z sufficiently large, we prove
    # {n≤X:G(n)>Z} ≪_(a,c) X exp(−c B(Z)).                    (1)
In particular for a single fixed base a, k=1 gives the coefficient 1/2. In the homogeneous signed dyadic inherited-squarepart theorem, J(n)=∏_(p contact in either sign) p^v_p(n) equals gcd(n,a^(2n)−1) for even a, since LTE gives valuation at least v_p(n) on any tame contact, and the union of both signs is a^(2n)=1. Thus (1) applies to J, and simultaneously all inherited factors at every depth and both signs are bounded by J as before. Across k independent even bases, the gcd of their respective J(n) has the stronger k/(k+1) coefficient by applying (1) to the independent squared bases. No assumption on any Wieferich population, GRH, or fixed-shift contact distribution.

## 1. Greedy arithmetic reduction and uniform counting

For support-coprime squarefree b put D(b)=lcm_i ord_b(a_i), the joint multiplicative exponent, with D(1)=1. For squarefree b it is the lcm of D_p=D(p) over p|b, and D_p|p−1. Suppose G(n)>Z. Choose small fixed η∈(0,1/4). Except at most O(X Z^(-η/2)) integers n≤X, we have n/rad n≤Z^η. Indeed n/rad n divides the powerful part of n (product of p^v for v≥2), and every powerful integer t is u²v³ with v squarefree, so the number t≤x is O(sqrt x) by summing over v. The reciprocal tail of powerful t>Y is O(Y^−1/2) by dyadic summation, and a multiple of any such t contributes at most X/t, with no rounding loss. This proves the asserted uniform exceptional bound. It implies b=rad G(n)>Z^(1−η).

We have b|n and D(b)|n, since p|G(n) implies every a_i^n≡1 mod p, and all p|b are coprime to the bases. Construct d|b by descending-prime greed: take the largest remaining prime p unless it divides the lcm of the D_q for already selected (larger) q. Each omitted prime divides D(d). No selected prime divides D(d): it did not divide any earlier order at its selection, and the orders of later smaller primes have all prime factors smaller than that selected prime. Hence gcd(d,D(d))=1 and b/d|D(d), since b squarefree. This is the familiar greedy independence idea (for Lucas ranks see Jha–Nath–Tron Lemma 7.2, arXiv:2408.05820v2, primary https://arxiv.org/pdf/2408.05820v2). Thus the actual n is a multiple of
    dD(d)≥b>Z^(1−η).                                        (2)
We require both facts (coprime and modulus ≥b), not merely d≥sqrt b.

For d≤Z^(1−2η), existence of (2) costs at most Z^(1−2η)·X/Z^(1−η)=X Z^−η rows by summing over such d and using floor(X/[dD(d)])≤X/[dD(d)]. For larger d we drop any remaining restrictions on d except support-coprimality and use the reciprocal-order sum
    Σ_(d≤t) 1/D(d) ≪_(a,c0) t exp(−c0 B(t)),
    any fixed c0<k/(k+1).                                   (3)
For k=1, this is the published Kim Theorem 1.1, "Average reciprocals of the order of a modulo n", J. Number Theory (2016), primary author PDF https://www.csun.edu/~sungjin/SJK_TmImprovementModnR2.pdf (Theorem 1.1 explicitly coefficient 1/2+o(1)). For k independent generators, the rank-sensitive extension is proved in proofs/rank-sensitive-joint-order-reciprocal-average.md; a self-contained Rankin recap appears in §3 below, including the Lucas case.

Dyadic summation using (3) gives
    Σ_(d>A) 1/[dD(d)] ≪_(a,c1) exp(−c1 B(A))
for every fixed c1<c0. To be explicit, on dyad 2^j≤d<2^(j+1) apply (3) to 2^(j+1) and divide by 2^j. For all dyads with j≥floor(log_2 A), the increasing function B(2^j) permits factoring out exp(−c1 B(A)) up to a constant (B changes by o(1) across a factor 2 at large A). The remaining sum exp(−(c0−c1) B(2^j)) converges absolutely, since B(2^j)≥sqrt j for large j. For each large d, count n with (2) at most X/[dD(d)]. Thus the remaining rows ≤X exp(−c1 B(Z^(1−2η))). Since B(Z^(1−2η))=(1−2η+o(1))B(Z), and c1,c0 can be taken arbitrarily close to k/(k+1) while η arbitrarily small, the claimed (1) follows for any strict c. The polynomial exceptional terms are smaller, as B(Z)=o(log Z).

In particular our uniform tail implies all fixed positive real moments λ>0 have the upper bound
    Σ_(n≤X) G(n)^λ ≪_(a,c,λ) X^(λ+1) exp(−c B(X)),            (4)
for any c<k/(k+1). This follows by integrating the tail up to X (G≤n≤X), or simpler split G≤X^(1−η) contributing X^(λ+1−ηλ), and otherwise use (1) at X^(1−η), with c0>c chosen beforehand and η sufficiently small. For k=1 the coefficient 1/2 upper moment matches the known upper bound for Lucas gcds (Jha–Nath–Tron Theorem 1.4 (in the authors' constant-coefficient ±1 setting, with positive integer moment exponent)); do not claim novelty of that upper moment coefficient. The new uniform threshold dependence in Z is stronger than their moment-derived Corollary 1.6 which bounds the count by X² exp(−(1/2+o(1))B(X))/Z, only useful near the X-scale. We use a simple direct arithmetic reduction tailored to exact multiplicative orders. Prior log-gcd moment and distribution theorems are acknowledged.

## 2. Same uniform tail for any fixed nondegenerate Lucas sequence

Let U_0=0,U_1=1,U_n=P U_(n−1)+Q U_(n−2) with coprime nonzero integers P,Q, nonzero discriminant Δ=P²+4Q, nondegenerate (ratio of characteristic roots is not a root of unity). For G_U(n)=gcd(n,|U_n|), the same uniform bound holds for any c<1/2. No condition Q=±1. We only require standard rank facts, stated for such Lucas sequences in Jha–Nath–Tron Lemma 2.1, primary PDF cited above. Exclude the fixed primes dividing 2QΔ. For each remaining p, the rank z(p) of appearance divides p−(Δ/p)∈{p−1,p+1}, so every prime factor of z(p) is <p (p odd, both p±1 even). Moreover z(p^j)|p^(j−1)z(p), z(m)=lcm_{p^j||m} z(p^j), and m|U_n iff z(m)|n for m coprime to the excluded primes. (The lcm identity follows directly from the divisibility criterion.) The nondegenerate hypothesis gives U_n≠0 for every n≥1, and log|U_n|=O_U(n).

Take b=rad G_U(n) with the finitely many excluded primes removed. After the same powerful-part pruning, b≥Z^(1−η)/C_U (constant). The greedy selection using z(p) in place of D_p works identically because the prime factors of z(p) are smaller than p. It gives gcd(d,z(d))=1, b/d|z(d), and actual n is a multiple of d z(d)≥b. The small d sector contributes O_U(X Z^−η) as before. The large sector uses the Lucas reciprocal rank bound
    Σ_(m≤t, gcd(m,2QΔ)=1) 1/z(m) ≪_(U,c0) t exp(−c0 B(t)),
    every c0<1/2,                                           (5)
proved in §3. Then the identical dyadic argument yields (1) with G_U and c<1/2. This is an unconditional bound uniformly in every threshold Z and observation X, including Z much smaller than X. It may be read as a refinement in threshold dependence of the existing unconditional split-gcd upper moment/large-gcd distribution results, not a new moment lower bound or classification of self-dividing indices.

## 3. Reciprocal rank mean (self-contained common Rankin proof)

For the rank-k generators in §1, the number of primes p with H≤D_p<2H is O_a(H^(1+1/k)/log(2H)): among (1+ceil((2H)^(1/k)))^k monomials in the generators two collide in F_p× subgroup of size <2H; every such p divides a nonzero integer monomial difference (after clearing negative exponents) with signed exponents of size O(H^(1/k)). There are O(H) possible differences, each logarithmic height O_a(H^(1/k)), and p≥H. Multiplicative independence ensures each numerator nonzero. Thus the stated log product count. For the Lucas rank in §2, similarly the product of all nonzero U_d over H≤d<2H has logheight O_U(H²), and each prime of a rank in this range divides it and is ≥H−1, giving O_U(H²/log(2H)) prime inventory; this is the k=1 exponent (no independence needed). All bounds omit fixed excluded/support primes.

In either case write z(p) for the local rank, z(m) for the global lcm order/rank. Then z(p) divides p−1 or p+1 (one sign for group, possibly both over primes for Lucas), z(p)|z(m) when p|m, and z(m)≤m²: in the group case z(m)|φ(m)≤m, while in the Lucas case the prime-power bound gives z(m)≤∏_{p^j||m}p^(j−1)(p+1)≤m². All primes with z(p)=1 in the group case lie in a fixed finite set (divide a fixed generator minus1), and the Lucas case has none since U_1=1. Let ρ=1+1/k for joint rank and ρ=2 for Lucas. For fixed exponent N=z(m)≤x², Rankin at σ=1−δ (0<δ≤1/4) gives
    #{m≤x:z(m)=N} ≤ x^(1−δ) ∏_{p:z(p)|N}(1−p^(−1+δ))^−1.
The Euler product logarithm is ≤Σ_{p:z(p)|N}p^(-1+δ)+O(1), since higher log terms sum absolutely. Choose fixed θ>ρ. For primes p≤z(p)^θ with fixed d=z(p)≥2, the congruences p≡±1 modd give
    Σ_{z(p)=d, p≤d^θ} p^(-1+δ) ≪ δ^-1 d^(-1+θδ).
Indeed p is of form jd±1, j≥1 (and p≥d−1≥d/2), sum j≤O(d^(θ−1)) by elementary integration. Sum over d|N, adding fixed z=1 cases. For the other primes p>z(p)^θ, use the global prime inventory in dyads H≤z(p)<2H; their contribution per dyad is ≪H^(ρ−θ+θδ)/log(2H), summable uniformly as δ→0. Hence large-height part O(1), and the low-height part ≤O(δ^-1 Σ_{d|N}d^(-1+θδ)).

Choose fixed c'<1/θ and δ=c' log_3 x/log_2 x. For t=θδ small, the divisor sum ≤∏_{l|N}(1−l^(-1+t))^-1, maximal for the same number of smallest primes. Since N≤x², those primes have product ≤x², so their maximum O(log x) by Chebyshev. Log of that upper product is ≪1+(log x)^t log_3 x=(log_2 x)^(θ c') log_3 x+O(1)=o(log_2 x). Thus the divisor sum and δ^-1 are (log x)^o(1); the log Euler product is o(B(x)), yielding
    #{m≤x:z(m)=N} ≤ x exp(−c' B(x)+o(B(x)))
uniform in N. Sum with weight 1/N over N≤x²; costs O(log x), absorbed in a strict margin. Let θ↓ρ and c'↑1/θ via fixed choices: this proves (3) and (5) in their full strict coefficient ranges. This is exactly the rank-sensitive Kim-style mean in the group case; the Lucas variant uses only the displayed elementary prime inventory and rank properties. No conditional pseudoprime estimate or smooth shifted-prime hypothesis is used.

## Exact scope

The theorem controls actual inherited exponent factors, whose total contribution is already separated at every depth in the preceding homogeneous squarepart theorem. The very strong uniform inherited tail still says nothing about native baseline square divisors p² with p∤n. Those can have arbitrary height and are the unresolved component in the dyadic fixed-shift squarefree-infinitude problem. No novelty claim for prior split-gcd upper moment coefficient or greedy selection lemma; the substantive new combination is the uniform threshold tail via actual modulus lower bound d z(d)≥rad gcd, the reciprocal-rank sum, and the joint independent-base version.
