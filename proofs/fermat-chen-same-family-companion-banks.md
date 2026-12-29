# All-even-order actual same-family companion banks from Chen reflection

AI-assisted proof note, 29 December 2026. This removes the density-one exception of the earlier [Goldbach companion theorem](fermat-goldbach-prime-rank-companions.md), treats both plus and minus factors, and yields actual many-rank companions (not new square owners) for arbitrary even native rank. It does not settle fixed-shift squarefree infinitude.

Fix an even integer B≥2. Let p be any actual prime with ord_p B=N, where N is even, tending to infinity. Set h=v_p(B^N−1)=v_p(B^(N/2)+1)≥1, η=B mod p, c=log_p(B)/p^h mod p, and L(x)=log_p(x/p^{v_p(x)})/p. Thus p>N, p∤N and c is nonzero. For a fixed B, constants below can be made absolute after an initial B-dependent cutoff. For dyadic B=2^P with P a fixed power of two, an actual p with ord_p B=2r for prime r has ord_p 2=2Pr. The conclusion will give actual lower-index plus companions within this same dyadic family, even at every unbounded p and any square depth h≥2.

## 1. Both reflection defects, and a uniform small exceptional set

For 1≤z<N with z≠N/2, write

    Δ_±(z)=L(B^(N−z)±1)−L(B^z±1) mod p^h.

All arguments are p-units. Exact factorization
    B^(N−z)+1=B^(−z)(B^z+1)[1+(B^N−1)/(B^z+1)],
    B^(N−z)−1=−B^(−z)(B^z−1)[1−(B^N−1)/(B^z−1)]
and B^N−1≡Nc p^h mod p^(h+1) give

    Δ_+(z) = p^(h−1)c[−z+N/(η^z+1)] mod p^h,
    Δ_−(z) = p^(h−1)c[−z−N/(η^z−1)] mod p^h.

A zero defect for plus corresponds to η^z=−(1−N/z), and for minus to η^z=1−N/z. For either fixed sign, if z and z+k both lie in its zero set (1≤k<N), division gives

    η^k(z+k)(z−N)=z(z+k−N).

The degree-two polynomial has leading coefficient η^k−1≠0, so there are at most two such z for each k. Consequently each zero set has size O(√N) by counting ordered increasing pairs. This is uniform in p, h. Outside their union and z=N/2 both actual top-digit differences are nonzero.

## 2. A pointwise many-pair Chen input, with roughness

There are ≫ 𝔖(N)N/log²N distinct primes z<N such that gcd(z,N)=1, the integer w=N−z is squarefree with Ω(w)≤2 and w>1, and every prime factor of w is ≥Z=N^(1/8). Here 𝔖(N)=2 C₂ ∏_(ℓ|N,ℓ>2)(ℓ−1)/(ℓ−2), where C₂=∏_(ℓ>2)(1−1/(ℓ−1)²)>0.

For an explicit primary-source route, see Bordignon, Johnston and Starichkova, [An explicit version of Chen's theorem and the linear sieve](https://arxiv.org/html/2207.09452v6), (74) and (104) for Z, Lemma 37, and §9. The paper takes A={N−z : z prime <N, z∤N} and lower bounds the rough prime-plus-semiprime count via

    S(A,P(Z))−(1/2)Σ_(Z≤q<Y, q∤N) S(A_q,P(Z))−(1/2)S(B_sieve,P(Y))−2 N^(7/8)−N^(1/3),

with Y=N^(1/3), P(Z)=product of primes below Z not dividing N. The explicit estimates in §9 show this very lower expression is ≫ U_N N/log²N for every sufficiently large even N; U_N is a fixed positive constant times 𝔖(N) (their (2)). To check the roughness directly rather than relying on wording of the main theorem, the first two terms give weight 1−k/2 to each m in A free of primes below Z, where k counts its distinct prime divisors in [Z,Y). Since gcd(m,N)=1, the omitted divisors of N do not affect roughness. For squarefree m with ≥3 factors, at least two in [Z,Y) make the weight nonpositive. With exactly one such factor, m must have exactly three factors, the other two ≥Y, and the B_sieve term subtracts the remaining 1/2 (the original B_sieve is the set of corresponding reflected products, so its inclusion suffices for reflected prime z≥Y; the at most Y choices z<Y are covered by the source's −N^(1/3) term or may be subtracted separately). With none, three factors ≥Y imply m≥N, impossible. Non-squarefree m with a prime square q², q≥Z, number O(N/Z)=O(N^(7/8)), bounded by Σ_(q≥Z)N/q²; the source error safely subtracts these (or separately subtract another O(N^(7/8))). Size-one remainder contributes at most one. Thus the same proved positive lower expression applies to the stated squarefree rough pair count. No new prime-distribution theorem is assumed.

Discard z<Z (≤Z), z=N/2, and the O(√N) zero positions from §1. The surviving set ℭ still has size ≫𝔖(N)N/log²N because 𝔖(N) is bounded below. Both z and w are odd, exceed the cutoff, are coprime to N, and every prime divisor of either is ≥Z. For fixed B and large N, all these prime divisors exceed every prime divisor of B−1 and B+1.

## 3. From signature differences to actual rank-companion labels

For (z,w)∈ℭ let D(z,w) be the set of positive divisors d>1 of either z or w. It has at most four labels: z, and if w=ab with distinct prime a,b, then a,b,ab (or w alone if prime). Each label is ≥Z and <N, has Ω(d)≤2, and is coprime to N.

For odd z,w, factor B^j−1=∏_(d|j)Φ_d(B), B^j+1=∏_(d|j)Φ_(2d)(B) for j=z,w. In subtracting their logs the common seed factors B−1 and B+1 (d=1) cancel; for B=2 the plus seed is exactly 3. Since both defects are nonzero, for each sign some d∈D(z,w) has L(Φ_d(B)) or L(Φ_(2d)(B)), respectively, nonzero mod p^h. Consequently some actual prime q dividing the corresponding factor has L(q) nonzero mod p^h (indeed its multiplicity-weighted log is nonzero). This q is not p, since the ranks of the relevant factors are never N: for plus 2d=N would force d=N/2, impossible by coprimality to N; minus d<N. 

For completeness, any odd prime q∤B dividing Φ_m(B) has m=ord_q B·q^a with integer a≥0. This follows from LTE v_q(B^j−1)=v_q(B^(ord_q B)−1)+v_q(j/ord_q B) when ord_q B|j, together with Möbius inversion. In our factors m=d or 2d and d is squarefree odd with Ω(d)≤2; if a>0, q|d and a=1. Rank 1 or 2 is excluded because q≥Z exceeds every prime divisor of B−1,B+1. Thus for minus the actual order is d' and for plus 2d', for some d'∈D(z,w), either d'=d or d'=d/q a prime divisor of d. Since B even, q cannot be 2. This covers the nonnative semiprime-factor exception without assigning it the wrong order.

Call d an active minus label if d belongs to the allowed label universe and some actual prime q with ord_q B=d has L(q) nonzero mod p^h; active plus analogously uses ord_q B=2d. Every surviving Chen pair contains at least one active label of each sign. Any distinct active labels within a sign give distinct actual q, and labels across signs give distinct q because d is odd.

## 4. Quantitative count and harmonic prime-rank alternative

A fixed semiprime label d can occur only as w=d and so in at most one edge D(z,w). A prime label a can occur as z=a or w=a (one possibility each), or as a factor of w=ab for another prime b≥Z. The latter forces a≤N/Z and gcd(a,N)=1. A uniform upper bound for the two linear forms b and N−ab, 1≤b<N/a, gives

    #{b prime : N−ab prime, b≥Z} ≪ 𝔖(N) N/(a log²N).

To spell out the uniformity: on the b interval of length X=N/a≥Z, for any odd prime ℓ neither dividing N nor a there are exactly two forbidden residues modulo ℓ; if ℓ|Na there is one, and at 2 there is one. Counting squarefree modulus classes gives remainder ≤2^ω(d). The standard upper-bound sieve (dimension at most two) to a fixed small power X^κ, with level X^(1/2), gives upper bound O(X∏_(ℓ<X^κ)(1−ν(ℓ)/ℓ)+X^(1/2)log^O(1)X). The dimension hypothesis is uniform because ν(ℓ)≤2 and ν(2)=1; the finite product is O(𝔖(N)(a−1)/(a−2)/log²X) by Mertens and the absolutely convergent twin-prime product. Primes equal to a sieving prime may be added back at cost O(X^κ); this is absorbed. Since a≥Z, the extra factor (a−1)/(a−2) is bounded, and log X≥(log N)/8. This proves the displayed count with absolute constants.

Thus an edge intersects at most O(𝔖(N)N/(Z log²N)+1) other edges through its ≤4 labels. Greedily choose vertex-disjoint edges; the positive lower bound |ℭ|≫𝔖(N)N/log²N gives ≫Z disjoint edges (the +1 is negligible, since N/(Z log²N)→∞). Choosing one active label of each sign in each retained edge proves:

**For every sufficiently large even native order N and every actual owner p of arbitrary height h, there are ≫N^(1/8) distinct actual minus companions of ranks d and ≫N^(1/8) distinct actual plus companions of ranks 2d, where d<N is an odd squarefree prime or semiprime with all factors ≥N^(1/8), and each actual prime q has L(q) nonzero modulo p^h.** Both collections can be taken simultaneously without duplicate actual primes. For B=2^P, ord_q B=2d implies ord_q2=2Pd, i.e. the same fixed dyadic plus family.

More strongly, for either sign let S be the full set of actual active labels in the edges. Every edge is covered by at least one label from S. Summing the above degrees gives

    𝔖(N)N/log²N ≪ |S| + (𝔖(N)N/log²N)·Σ_(a∈S prime) 1/a.

Consequently either that sign has ≫𝔖(N)N/log²N distinct active labels, or its actual prime-rank companions alone have total reciprocal rank mass ≫1 on [N^(1/8),N). The dichotomy is pointwise at every sufficiently large even N and every owner, not averaged over prime r. It forces actual rank structure irrespective of the factorization of the owner row.

For N=2r with r prime and B=2, if the preceding level h−1 is the zero branch of the full-order theorem, the exact all-rank zero law there applies to every aggregate factor here, since none of their indices is divisible by N. Each selected nonzero aggregate has exact L-valuation h−1. Individual q in its factorization need not share that valuation; the claim about individual q is nonzero modulo p^h only.

The actual q need not be square owners at their native ranks. In particular the plus companions may consist of ordinary factors rather than other Wieferich primes; they cannot by themselves exclude a single native square owner.
