# Actual joint-owner multiplicative systole via root inventory and sunflower supports

1 January 2027. AI-assisted partial proof. This extends the elementary reverse-Wieferich product inventory from individual prime bases to arbitrary small signed monomials in many actual exterior owner primes, and transfers the exceptional families to original factorial rows. A near-full order lower bound holds uniformly over each such nontrivial monomial, including true cofactor combinations under the exact residue identity. It differs from ordinary radix Hankel/linear recurrence constraints. It remains a necessary arithmetic restriction and does not exclude any unstructured isolated owner.

## Theorem

Fix C>1, D≥0, any ε>0, and a finite menu of fixed nonzero signed integer shifts c. Put

    K=floor((log X)^(1/3)), B=max(1,floor((log X)^D)), P=(2X)^C.

For all sufficiently large X, remove at most O_(C,D,c,ε)(X^(2/3+ε)) physical rows n∈[X,2X]. The remaining rows have the following simultaneous property.

At any retained row n, choose any k≤K distinct actual exterior owner primes p_i, each n<p_i≤n^C and each dividing n!+c_i for some shift of the fixed menu; the prime divisibility may in particular be at any repeated depth. For any integers u_i with 0<|u_i|≤B, define the positive rational a=∏ p_i^(u_i). It is nontrivial by unique factorization. For F=n!/L_0 with L_0=lcm of the menu members' absolute values, a is a unit modulo F and

    log ord_F(a) ≥ log F − O_(C,D,ε)(n loglog n).             (1)

The order of a rational q-unit is defined as the order of its numerator times inverse denominator. Formula (1) also holds with an arbitrary sign multiplier ±1, after absorbing log2.

In particular let Q_i=(n!+c_i)/(|c_i| p_i^r_i) be actual normalized quotients at any true depths r_i≥1. For any monomial ∏ p_i^(x_i) Q_i^(y_i) with integer signed exponents for which the nonzero net coefficients u_i=x_i−r_i y_i have total support ≤K and |u_i|≤B, provided not all net coefficients vanish, its order modulo F satisfies (1). For fixed square removals r_i=2 this includes arbitrary signed products/ratios of growing polylogarithmic word exponents in the actual cofactors. The absolute bound on the net coefficients, not on the individual exponents, is essential when r_i can grow. No assertion is made for balanced monomials, for which the exact residue is ±1.

A cross-row version is also valid: take actual p_i, Q_i from different retained rows n_i∈[X,2X] of the same shift menu, and distinct p_i after grouping repeated ones. Put n=min_i n_i and F=n!/L_0. Any nontrivial bounded signed net monomial in those owners has (1) over this common modulus. Thus a single removed row set supports all such joint relations across all retained rows in the dyad. All results apply to actual primes dividing the specified expressions, not merely to artificial residue profiles.

## 1. Candidate rational bases and elementary sunflower root inventory

Let A be the finite set of distinct positive rationals a=∏ p_i^(u_i) with ≤K distinct primes p_i∈[X,P], 0<|u_i|≤B, and nonempty support. Every such a≠1 and its reduced numerator/denominator individually have size ≤P^(KB). Its support determines the prime set exactly; there are at most (2B)^k sign/exponent patterns at each support of size k.

Fix a small constant η>0, let M=ceil(K/η)≥2, choose α=1/3, Y=X^α, and choose the integer

    J=ceil((4 K B M log P+log 2)/(α log X))+1.

In particular J grows at most a fixed polylogarithmic power in X. For an odd prime q with Y<q≤2X, let A_q be the set of candidate rationals with q-unit numerator/denominator and

    a^(q−1)≡1 mod q^J.                                      (2)

We prove uniformly in q

    #A_q ≤ X^(η+o(1)),                                       (3)

with o(1) depending only on the fixed parameters.

Recall the elementary sunflower lemma: if a finite family of distinct k-element sets has more than k!(r−1)^k members, then some r of its sets are a sunflower (pairwise intersections equal to one common core). For completeness, a maximal disjoint subfamily of size ≥r already suffices. Otherwise its union has ≤k(r−1) elements and meets every set. Some element occurs in more than (k−1)!(r−1)^(k−1) sets. Removing that element from each chosen set gives distinct (k−1)-sets, apply induction, then add the element back to the common core. The k=1 case is immediate.

For each support of size k of a member of A_q, choose one representative signed exponent assignment of a bad rational. Put

    R0=ceil(2 M q^(1/M)+4),     r=(2B)^K R0.

If a sunflower of r such supports exists, pigeonhole among core exponent patterns (at most (2B)^K choices) to obtain at least R0 members having identical signed exponent labels on the entire common core. Since each selected support has size k, their petals are nonempty (otherwise the distinct supports would all coincide), and petals are pairwise disjoint.

Pair these members into ≥floor(R0/2)>M q^(1/M) disjoint pairs. For each pair form the ratio of its chosen bad rationals. This cancels all common core prime powers exactly. The resulting ratios each have a nonempty prime support; these supports are pairwise disjoint across the pairs. Each ratio remains a q-unit root of (2) because (2) defines a multiplicative subgroup, and its reduced numerator and denominator have size at most P^(2KB). Products of any M DISTINCT ratios are distinct rational numbers: disjoint supports and nonzero exponents let one identify the selected ratios from prime factorization. Each product has numerator and denominator ≤P^(2KBM).

These products furthermore have DISTINCT residues modulo q^J. For two distinct reduced fractions U/V,U'/V' the difference cross-numerator UV'−U'V is a nonzero integer of absolute value ≤2 P^(4KBM), strictly less than q^J by the definition of J and q>Y. Their denominators are q-units, so a congruence would force it divisible by q^J, impossible. Yet all residues are roots of x^(q−1)=1 mod q^J, of which there are exactly q−1 by simple-root Hensel from F_q^*. This bounds the number of products by q−1. The binomial lower bound (R/M)^M for R≥M would then imply R≤M q^(1/M), contradicting the number of paired ratios. Thus the sunflower of r cannot exist.

The elementary sunflower bound now limits the distinct supports of size k by k!(r−1)^k, and allowing all exponent patterns on each support multiplies by at most (2B)^k. Summing over k≤K gives

    log #A_q ≤ (K/M)log q + O(K² log(2B)+K log(KM)+1).

Here use r=(2B)^K O(M q^(1/M)), and K!≤K^K. With K=(log X)^(1/3), B≤max(1,(log X)^D), M=ceil(K/η), the error is O_(D,η)((log X)^(2/3)loglog X)=o(log X), and K/M≤η. Since q≤2X, this proves (3). No equidistribution, large sieve, or unproved independence of owner phases is used. Overlaps and cancellation among different monomials are handled by the common core and disjoint petals, rather than falsely treating arbitrary monomial products as distinct.

## 2. Aggregate local-order defect and genuine original-row pruning

For any actual physical row n∈[X,2X] let F=n!/L_0 (all menu constants fixed) and e_q=v_q(F). If a has all support primes >n, then it is a unit modulo F. Write w_q(a)=v_q(a^(q−1)−1)≥1 for odd q≤n. This is finite because a is a positive rational unequal to one. LTE shows

    v_q(ord_(q^e_q)(a))=max(0,e_q−w_q(a)).

Relative to the product of the baseline primary powers q^(e_q−1), its excess loss at q is min(e_q−1,w_q(a)−1). For q≤Y, if a=A1/B1 in reduced form, |A1^(q−1)−B1^(q−1)| is a nonzero integer of log height ≤log2+KB(q−1)log P, and B1 is a q-unit. Thus the total low-q loss log weight is at most

    O(KB log P Σ_(q≤Y) q)=X^(2/3+o(1))=o(X),

using even the trivial ≤Y² count. At q=2 the rational numerator/denominator are odd and a² belongs to 1+8 Z_2; the order of a modulo 2^e is at least that of a², losing at most v_2(a²−1)≤O(KB log P)=X^o(1) in log weight. All estimates apply pointwise to physical units.

For the remaining odd q>Y, use the cap J−2, with any excess requiring w_q(a)≥J, i.e. a∈A_q. The owner-free high excess weight on each candidate a is dominated by

    W(a)=4X Σ_(Y<q≤2X, q odd prime) (log q)/q · 1_(a∈A_q).

For every physical n with all support primes >n, this bounds the high extra loss above the cap, because e_q≤n/(q−1)≤4X/q. The definition makes sense for every candidate rational, including those not physical on any row; q-nonunits were simply excluded from A_q. By (3), Chebyshev/Mertens,

    Σ_(a∈A) W(a) ≪ X^(1+η+o(1)) Σ_(q≤2X)(log q)/q
                         = X^(1+η+o(1)).

Markov at X^(1−δ), for a small fixed δ>0, gives at most X^(η+δ+o(1)) BAD candidate monomials above this excess threshold. Remove the union of ALL their constituent prime supports; since each has at most K=X^o(1) primes, this is a set E of at most X^(η+δ+o(1)) individual candidate primes. This removal is deliberately stronger than removing only a realized full bad support. It is what allows a simple actual-owner transfer to original rows, and also the cross-row version.

Fix p∈E and a fixed menu shift c. Among physical rows X≤n≤2X with n<p, hits of n!≡−c modp have O(X^(2/3)) count by elementary gap charging: successive gap h requires ∏_(j=1)^h(n+j)=1 modp; for each fixed h at most h distinct physical starts by monic polynomial degree. Gaps greater than H number ≤X/H; sum small gaps ≤O(H²). Choose H≈X^(1/3). Thus remove at most O_(menu)(X^(2/3+η+δ+o(1))) original rows having any p∈E as actual contact, not merely square owner. Choose η,δ sufficiently small with η+δ<ε. This proves the claimed original-row exception count.

Every actual owner on every retained row now avoids E. Hence no candidate rational with support built from those owners can be one of the high-excess monomials W(a)>X^(1−δ), by definition of E. This argument is uniform for monomials chosen after the row and owner values, and even for owners drawn from different retained rows in the dyad.

## 3. Near-full primary order, cap cost and actual cofactor relation

For a retained row and physical monomial from these actual owners, the low-prime and high-excess costs are o(X). The remaining capped loss is at most

    Σ_(q≤n, e_q≥1) min(e_q−1,J−2) log q
       ≤ Σ_{j=2}^{J−1} theta(1+n/j),

because e_q≤n/(q−1). Here J=O_(C,D,η)((log X)^(D+2/3)+1), so J is polylogarithmic and n/J→∞. Uniform PNT upper bound on all arguments ≥ n/J permits an upper bound O(n log J)=O_(C,D,η)(n loglog n); Chebyshev alone also suffices for this big-oh. The baseline log rad F=theta(n)=O(n). For the CRT group the distinct q-primary order factors from each modulus q^e_q multiply into a divisor of the global order, since their bases are distinct primes. Therefore

    log ord_F(a) ≥ log(F/rad F) − [low losses + high extras + capped losses + 2-correction]
                  ≥ log F − O_(C,D,η)(n loglog n).

This proves (1). Since log F∼n log n, it rules out ALL nontrivial signed bounded-height relations of low multiplicative order on the actual joint owner primes, even for K and B growing. In particular no such monomial has order ≤F^γ for any fixed γ<1 once n sufficiently large. This is a systole statement on signed exponent combinations, not a claim of injectivity of arbitrary unbounded exponent vectors or of maximal independent rank in the finite group.

For each genuine normalized cofactor Q_i at a fixed shift c_i and actual p_i^r_i dividing n!+c_i, exact arithmetic gives

    p_i^r_i Q_i ≡ s_i = sgn(c_i) mod F,

since F=n!/L_0 divides n!/|c_i|. Thus Q_i≡s_i p_i^(−r_i) and any monomial in Q_i,p_i reorganizes as the sign times ∏p_i^(x_i−r_i y_i), after combining repeated p_i. A sign costs at most factor2 in order, so the theorem applies exactly when the net nontrivial signed exponents fit the stated bounds. For different retained rows n_i, choose F=(min n_i)!/L_0; it divides every corresponding n_i!/|c_i|, and all chosen actual primes exceed the common n. Each avoids the same E, so the very same proof applies to their arbitrary mixed monomial. No statistical independence is required.

The theorem applies also to actual ordinary primes (depth one) in the fixed shifts, since the pruning uses first contact. It supplies a genuine global joint cofactor-order obstruction, but high orders are still possible for generic monomials and do not prohibit an arbitrary prime-square owner. No fixed-shift squarefree-infinitude or priority claim is made.

## 4. Self-adaptive joint height and prefix theorem (no polynomial height assumption)

The sunflower argument admits an arbitrary height bound on prime bases simply by setting the local q-lift threshold to match their log heights. Combine it with the adaptive individual-height prefix argument in factorial-actual-cofactor-high-tail-adaptive-prefix-order.md (peer-checked). This gives a genuinely joint result covering highly superpolynomial actual owner heights as well as mesoscopic factorial prefixes. It also recovers the polynomial-height full-scale theorem above.

Fix D≥0, ε>0 and the fixed shift menu; keep K=floor((log X)^(1/3)) and B=max(1,floor((log X)^D)). Outside O_(D,c,ε)(X^(2/3+ε)) original rows in [X,2X], take ANY collection of k≤K distinct actual owner primes p_i drawn from any retained rows n_i of the shift menu, with p_i>n_i, without a polynomial height bound. Take 0<|u_i|≤B, set positive rational a=∏p_i^(u_i) and define the actual complexity parameters

    b=Σ_i |u_i|,    L=max_i log p_i,    G_*=b k L.

Choose any integer prefix j≤min n_i with j≥C_ε G_* (for some sufficiently large fixed constant C_ε). Put F_j=j!/L_0, L_0=lcm of the absolute menu shifts. Then simultaneously at every such prefix,

    log ord_(F_j)(a) ≥ j log[(j/G_*) log(j/G_*)] − O_(D,c,ε)(j).     (5)

This includes a sign factor at cost O(1). For every divisor D_0|F_j it also gives

    log ord_(D_0)(a) ≥ Σ_(q≤Y prime) v_q(D_0)log q − O_(D,c,ε)(j), (6)

where Y is an explicit cutoff comparable, with ε-dependent absolute constants, to (j/G_*)log(j/G_*). As before each actual normalized cofactor Q_i from its own physical n_i satisfies Q_i≡s_i p_i^(−r_i) mod F_j, so (5)–(6) apply to all true signed cofactor monomials whose reorganized nonzero net exponents have the stated support and size. Here the support and b,k,L can be evaluated from those NET exponents, not from all canceled inputs. No order inference is made for zero net exponents.

For polynomial heights L≤C log X, G_*≪ K² B log X ≪(log X)^(D+5/3), so at j≈X the bound recovers (1), with defect O(X loglog X), and for prefixes whose log j≫loglog X the exponent is again 1−o(1) relative to j! uniformly. If k,b are fixed and L is sublinear in j, (5) is the joint analogue of the individual adaptive high-tail theorem. If G_* is comparable to or larger than j, this result has no useful content and we make no assertion; this is not a theorem for all unrestricted joint heights.

### Uniform scale construction and inventory

Choose a small fixed η<ε/3. Cover support sizes by dyadic upper bounds k_0≤2K, exponent total weights by dyadic upper bounds b_0≤2KB, log heights by L_i=2^i log(2X) ending at the first L_i≥2X, and prefixes by ordinary dyadic T. These give at most O(log^4 X) scale choices, and any actual tuple in the stated region is covered by choices k≤k_0<2k (allow k=1 exactly), b≤b_0<2b, L≤L_i≤2L, and T≤j≤2T. Indeed the prefix condition implies L≤j/C_ε≤2X/C_ε, so the log-height scales suffice, although there is no need to enumerate primes in their enormous exponential ranges.

For each scale, consider all distinct candidate rationals with nonempty support of size≤k_0, total exponent weight≤b_0, and constituent primes in [X,exp(L_i)]. Their heights are at most exp(b_0 L_i). Put M=ceil(k_0/η)≥2 and G=4 b_0 M L_i+log 2. For each odd prime q≤2T take

    J_q=max(2,ceil(G/log q)+1).

Count bad candidate rationals that are q-units and satisfy a^(q−1)≡1 mod q^J_q. Repeat §1's elementary sunflower argument verbatim: there are at most (2b_0)^k_0 possible exponent labels on a common core. Pair disjoint petals with matching core exponents; the ratio of two candidates has numerator and denominator ≤exp(2 b_0 L_i), and any product of M distinct paired ratios has height ≤exp(2 b_0 M L_i). Distinct products are distinct rationals by disjoint supports. Their cross-numerator difference is a nonzero integer of absolute value ≤2exp(4b_0 M L_i)<q^J_q. Thus residues inject modulo q^J_q, and the simple-root Hensel count q−1 gives at most O(M q^(1/M)) paired ratios in any sunflower. The same elementary support-family bound yields

    #bad candidate rationals at q ≤ exp(O(k_0² log(2b_0)+k_0 log(k_0 M)+1)) q^(k_0/M)
                                 ≤ X^(η+o(1))

uniformly over ALL scales, even when L_i is of order X. The smaller support/weight choices do not worsen the o(1); K²log(KB)=o(log X). No assumption on distinctness of arbitrary overlapping signed products is used.

### Shared original-row exceptional set

For each scale set W(a)=4T Σ_(q≤2T odd) (log q)/q ·1_(a bad at q). The sum over that candidate family is ≤T X^(η+o(1)) by Mertens, since the bad inventory is uniform and the extra log factors are absorbable. Markov discards at most X^(η+o(1)) rationals with W(a)>T. Remove the union of their constituent primes over all scale choices. Its size is still X^(η+o(1)) (each rational's support has ≤2K=X^o(1) members, and the number of scales is polylogarithmic). As in §2, remove all original rows n∈[X,2X], n<p, with actual n!≡−c modp at any removed prime of any shift in the fixed menu. The elementary ratio-gap count O(X^(2/3)) per prime proves the asserted O(X^(2/3+ε)) original-row exceptional set after choosing η with slack. It is immaterial which later cofactor, cross-row combination, depth, or common prefix is selected.

For any retained tuple, its candidate rational cannot have W(a)>T on the selected scale, since then all its support primes would be removed. Also all these primes exceed j, so this rational is a q-unit at every q≤j. Write e_q=v_q(F_j) and w_q=v_q(a^(q−1)−1) at odd q. The exact q-primary order exponent is max(0,e_q−w_q) by ordinary LTE on the rational numerator/denominator. If w_q<J_q, loss from e_q is ≤J_q; if w_q≥J_q, full e_q≤4T/q is counted in W(a). The same holds for any divisor D_0 of F_j. Their distinct primary powers multiply into divisors of the respective global orders.

Since M=ceil(k_0/η), our chosen scales satisfy G≪_η b k L=G_*, and also G≥G_* up to an absolute constant. Choose C_ε large enough that V=j/G≥5. Take Y=floor(V log V), which lies between 2 and j because log V≤log(2X) and G≥log(2X). Then log Y=log[(j/G_*)log(j/G_*)]+O_ε(1), and J_q log q≤G+2logq. Chebyshev gives

    Σ_(q≤Y) J_q log q ≪ G π(Y)+theta(Y) ≪ j.

The retained bad-weight cost W(a)≤T≤j is also O(j). We may omit q=2 altogether at cost ≤v_2(j!)log2=O(j). Therefore

    log ord_(D_0)(a) ≥ Σ_(q≤Y) v_q(D_0)log q−O_(D,c,ε)(j)

for every divisor D_0 of F_j, proving (6). For D_0=F_j the elementary Legendre and log-factorial Mertens estimates give Σ_(q≤Y)v_q(F_j)logq=j logY+O_c(j): v_q(j!)=j/(q−1)+O(log j/log q), sum error O(π(Y)log j)≤O(j), and Σ_(q≤Y)log q/(q−1)=logY+O(1) by applying the same estimate to log(floor(Y)!). This proves (5). A sign costs factor at most 2 of order, and the exact full-row cofactor congruences transport to the common prefix as in §3. This is a joint adaptive order constraint, not a proof of any unrestricted exterior squareowner exclusion.
