# Rank-k reciprocal joint-order average; actual fixed +C nonprivate mass constant 2/3
1 January 2027, 10:00 pass. New rank-sensitive version of the reciprocal-order average via a global collision-prime inventory. This is a genuinely different input from the one-base Kim bound. Application is to the actual full nonprivate part, including when it consists entirely of simple factors in a true ordinary private singleton row. Not a general squareowner rarity theorem.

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

## 2. Actual nonprivate part of shifted prime rows
Let fixed odd C>1, A=−2, B=C+2 and N_r=2^r+C for odd prime r. Modulo any actual prime q|N_r, A^r=C. Relative quotient order Q_q=ord(A mod <C>) equals 1 or r. Let M_r be the full nonprivate part, i.e. product of q^v_q(N_r) with Q_q=1. For each such actual q, ord_q(A)=ord_q(C): since A∈<C> and C=A^r, their cyclic subgroups agree. For any squarefree d|M_r, therefore the joint exponent D(d)=ord_d(A)=ord_d(C). A and C are multiplicatively independent modulo sign because C odd >1. Thus the rank-two theorem just proved supplies the stronger reciprocal sum over actual potential d,
    Σ_{d≤T, ord_d(A)=ord_d(C)=joint exponent} 1/ord_d(A)
      ≪ T exp(−c B(T)),  any c<2/3.                     (2)
In fact the sum over all d of reciprocal joint exponent obeys the same, and every such actual d belongs to this larger catalogue.

### Application to prior actual mass theorem
On the fixed reduced mismatch prime AP from prior proofs/fixed-shift-nonprivate-mass-totient-overlap.md, we already have M_r≡B mod r, M_r≠B, hence M_r=j r+B, j≥1. We show that for every fixed c_*<2/3, relative density-one prime rows on the same AP satisfy
    M_r> r exp(c_* B(r)).
This improves the earlier coefficient1/2 with exactly the same actual sieve framework and no additional conditional assumption.

Details of the reduction are recalled to make the scope exact. Put X<r≤2X, J=ceil(exp(c0 B(X))) for c_*<c0<2/3. Prior validated complementary-factor cutoff in proofs/fixed-shift-nonprivate-mass-smoothed-order-refined.md applies for every J=X^o(1): among hypothetical M_r≤XJ, discard o(X/log X) rows so every prime factor is ≤y=J^(3/2)log^4X. As in the existing totient-overlap proof, r→M_r is injective for (bounded j) M_r−B<X²; the only possible collision would give r s|M−B. Let x=XJ. The number of candidate integers X<M≤x with rad M<X^(1−η) is O(x X^(−η/2)) by summing over their large powerful part. Also by Erdős–Luca–Pomerance Theorem11, https://math.dartmouth.edu/~carlp/PDF/gcdnphin14.pdf, Σ_{m≤x}gcd(m,φ(m))=x^(1+o(1)), so all but o(X/log X) candidate M have G=gcd(rad M,φ(rad M))≤X^δ0 for any fixed δ0>0. This uses injection as before. Remove G; the remaining R=rad M/G has size ≥X^(1−η−δ0), and for every d|R, gcd(d,ord_d(A))=1 because no prime of R divides q−1 for q|rad M.

Choose fixed α<1−η−δ0 sufficiently near 1 so c0<α·(2/3), then c1<2/3 with c0<α c1. Multiply primes of R until actual d|R satisfies X^α≤d≤X^α y. For each d and j≤2J (fixed constant harmless), d|jr+B gives one r class modulo d/gcd(d,j), with gcd(d,j)|B if solvable. The congruence A^r=C mod d gives one r class modulo ord_d(A)=D(d). These moduli coprime, so there are at most 1+|B|X/(d D(d)) integer rows per d,j. Additive count O(J X^α y)=X^(α+o(1))=o(X/logX). Main count sum on dyadic d bands is bounded using (2) by
    O(XJ log X exp(−(α c1+o(1))B(X)))=o(X/log X).
This excludes small M_r density-one after adjustment from X to r in dyadic interval (c0>c_* absorbs constants). Full true valuations retained in M_r; if unique repeated owner is private, this M_r is squarefree and belongs entirely to its actual simple cofactor. No statement about the unrestricted individual p² owner follows.

## Scope
The rank-sensitive order average is independent of the owner application and applies to any fixed independent rational generators. It is an unconditional analytic catalogue result, not a proof of Artin's conjecture, individual large order, or fixed-shift squarefree infinitude. The actual nonprivate mass application uses the previously validated mismatch AP and smoothness reduction, not a new argument for arbitrary APs. The improvement does not force its simple factors to supply the fresh Fermat digits from the earlier symmetric-source theorem.


## 3. Prime-tail consequence and self-contained complementary-factor cutoff
The inventory (1) also gives, with ρ=k/(k+1),
    Σ_{q>Y} 1/(q D(q)) ≪_a Y^(−ρ),  Y≥2.               (3)
For q∈[P,2P], split D(q)≤P^ρ and the rest. The former joint order dyads H≤P^ρ contain O(H^(1+1/k)/log H) primes, so Σ 1/D(q)≪P^(ρ/k) (including fixed small order). After dividing P this is O(P^(−ρ)). The latter contribute at most O(P/(P·P^ρ))=O(P^(−ρ)). Sum dyadic P. No prime-distribution input beyond the inventory is needed.

For the +C application in §2, this supplies the used smoothness reduction directly, avoiding dependence on its earlier proof. With j≤2J, choose K>2 fixed and y=J^(3/2+ε) for any fixed ε>0. If a nonprivate q|M_r lies in y<q≤X/J^K, then q>j and q∤B for large X. The congruence jr+B≡0 modq fixes r modq; A^r=C modq fixes r modulo D(q)=ord_q(A); those moduli are coprime. Thus aggregate row count is
    O(J · X/J^K + JX Σ_{q>y}1/(q D(q)))
      = O(X J^(1−K)+X J y^(−2/3))=o(X/logX).
If q>X/J^K, put m=M_r/q≤O(J^(K+1)), a positive integer. From M_r=jr+B and actual A^r=C modq,
    A^(q m−B)=C^j modq,
    A^(m−B)=C^j modq
(the latter by Fermat), as a rational congruence if m−B<0. Its numerator is nonzero by independence and j≥1, with log height O_C(m+j+1). Thus for each m,j there are O_C((m+j+1)/log X) such large q; each determines r=(qm−B)/j uniquely. Summing gives O_C(J^(2K+3))=X^o(1)=o(X/logX). Consequently apart from o(X/logX) rows every prime factor of hypothetical small M is ≤y=X^o(1). The rest of §2 applies unchanged using this y in place of the previously cited J^(3/2)log^4X.

This also makes the rank-two actual mass application independent of the previous complementary-factor sieve; the mismatch AP and classical totient-overlap input remain.

## 4. Independent corollaries

The rank-sensitive bound yields a [simultaneous Fermat pseudoprime count across all composite moduli](rank-dependent-simultaneous-fermat-pseudoprime-upper-bound.md) and an [actual arbitrary rational-residue divisor density-zero theorem](actual-rational-index-residue-divisor-density-zero.md). Those notes include standalone proofs and scope statements.

## 5. Number-field rank extension (including Kim unit-group average)
Let K be a fixed number field and u_1,...,u_k∈K^× multiplicatively independent modulo roots of unity, with k≥1. For nonzero integral ideals I coprime to the numerator/denominator support, define D(I) as exponent of generated finite subgroup in (O_K/I)^×. For each fixed c<k/(k+1),
    sup_n #{I: NI≤x, D(I)=n} ≪_{K,u,c} x exp(−c B(x)),
    Σ_{NI≤x} 1/D(I) ≪_{K,u,c} x exp(−c B(x)).
Prime ideal support and conventions as above. If U=O_K^× has rank k≥1 and U(I)={u∈U:u≡1 modI}, then
    Σ_{NI≤x} 1/[U:U(I)] ≪_{K,c} x exp(−c B(x)).
Indeed choose a fixed independent unit basis modulo torsion; D(I) divides the order of its image, which in turn divides [U:U(I)]. For an imaginary quadratic field (unit rank0), this theorem makes no claim.

Proof: the §1 argument applies with these explicit replacements. At a prime ideal 𝔭, the reduction is in a finite cyclic field group of size N𝔭−1; D(𝔭) is subgroup order. Choose fixed denominator ideals for u_i. For H≤D(𝔭)<2H, grid collision gives one nonzero algebraic difference ∏u_i^{v_i}−1 with |v_i|≤M=O(H^(1/k)); multiplicative independence ensures nonzero. Clear denominators by a fixed integer to power O(M), so each collision numerator has log absolute norm O_{K,u}(M) by bounding its embeddings. Every relevant 𝔭 divides one numerator. Product ideal norm log O(H^(1+1/k)); N𝔭≥D(𝔭)+1>H gives the same O(H^(1+1/k)/log H) prime ideal inventory. For Rankin on ideals, N I factors into prime-ideal norms, and the condition D(I)=n implies D(𝔭)|n for every 𝔭|I. Also D(I)≤|(O_K/I)^×|≤NI. At most [K:Q] prime ideals have a given integer norm: a prime ideal norm is a rational prime power, and above that rational prime there are at most [K:Q] primes. Thus for exact d=D(𝔭) the low-norm sum N𝔭≤d^θ is bounded by [K:Q] times the same sum over 1+jd. High norms use the inventory. The Euler product correction Σ𝔭(N𝔭)^(−2σ) is O_K(1) for σ≥3/4, by the same bounded multiplicity and convergence. The remaining divisor-sigma bound depends on the integer n≤x exactly as in §1, so the fixed exponent and harmonic sum results follow. All finite denominator-support exclusions merely remove terms.

Primary comparison: Kim 2016 author PDF cited §1, Theorems 1.1 and 2.4, gives coefficient 1/2 for the unit congruence index reciprocal sum in any number field with infinite unit group, through a single infinite-order unit. The present proof exploits the full unit rank and yields every c<k/(k+1). No priority assertion without further literature review.


AI-assisted research note. The rank extension and its applications were independently checked internally. No claim of literature priority.
