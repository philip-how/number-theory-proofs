# The minimal Wieferich-rank cover and the density of eligible primes

*AI-assisted proof note, December 2026. No priority claim.*

These statements concern the fixed shift +1. They quantify what a vanishing squarefree density would require, and give prime densities for the tame rank conditions. No estimate for the Wieferich condition within those prime sets is claimed.

## 1. Minimal ranks and a quantitative finite-witness criterion

Fix an integer a≥1 for which the seed 2^(2^(a−1))+1 is squarefree. For an odd prime p let its base-two order be 2^a d, with d odd, whenever its two-adic order exponent is a. Call p Wieferich if 2^(p−1)=1 modulo p². A Wieferich prime with that order contributes a square to 2^(2^(a−1)m)+1 exactly when d|m, for odd m. If p is not Wieferich it contributes a square exactly when pd|m. Indeed divisibility by p is the half-order condition, and the valuation for d|m is v_p(2^(2^(a−1)d)+1)+v_p(m/d) by lifting the exponent. The first summand is at least two exactly for Wieferich p, since p does not divide p−1 or the order.

Let B be the set of divisibility-minimal odd ranks d belonging to genuine Wieferich providers in the color. The seed assumption ensures 1 is not in B. Every omitted Wieferich rank is divisible by a rank in B, by finite descent. The event of having no Wieferich square is therefore that no b in B divides m.

Use independent random valuations V_q, for odd primes q, with P(V_q≥j)=q^(−j). Write b|M for the coordinatewise divisibility event. Any finite family of such events has exactly the same frequencies on odd integers as in this model, by CRT. Davenport–Erdős gives the relative logarithmic density of the infinite avoidance event as the decreasing limit of the finite CRT densities; it is also the relative upper natural density. Put δ=P(no b in B divides M). See [Davenport–Erdős](https://www.renyi.hu/~p_erdos/1936-04.pdf).

**Quantitative test.** For k≥0, suppose the set of odd m divisible by at most k distinct ranks from B has relative upper natural density at least η. Then
\[
 \delta \ge \left(\frac{2\eta}{3(k+1)}\right)^{k+1}.
\]
The same bound holds if η is the probability of at most k divisors in the valuation model.

To prove this, take x>(3/2)δ^(1/(k+1)); if no such x is below one, the corresponding upper bound η≤(k+1)x is already trivial. Build k+1 disjoint finite blocks of B, each with avoidance probability between 2x/3 and x. Any added rank is avoided with probability at least 2/3, since b≥3. Harris' inequality for decreasing events therefore prevents one addition from decreasing avoidance by more than the factor 2/3. After j blocks have been constructed, their joint avoidance has probability at least (2x/3)^j; applying Harris to that event and tail avoidance shows tail avoidance is at most δ/(2x/3)^j<x for j≤k. Finite approximations to tail avoidance thus permit another block, stopping upon the first crossing of x. To have at most k divisors, m must miss at least one of the k+1 blocks. The union bound gives η≤(k+1)x either in the valuation model or by the finite periodic frequencies on actual odd integers. Decrease x to (3/2)δ^(1/(k+1)). The qualitative implication when δ=0 is the familiar Behrend unbounded-divisor condition; see [Hall–Tenenbaum, §1](https://tenenb.perso.math.cnrs.fr/PPP/Behrend.pdf).

**Pilot-divisor version.** Pick one genuine Wieferich prime p_b for each b in B. Different ranks have distinct p_b, by exact order. Let f(m) tend to infinity with no prescribed rate. If a set of relative upper natural density η has at most k distinct squared Wieferich primes p≤f(m) in the actual shifted value, the same quantitative bound holds. Indeed each fixed finite blocking family uses finitely many actual p_b, all below f(m) for sufficiently large m. By the arithmetic characterization above, hitting all blocks then forces k+1 distinct squared primes below f(m). In particular, a positive upper density of rows with *no* squared Wieferich prime even through an arbitrarily slowly divergent cutoff implies positive true logarithmic density of W-clean rows. This is not a claim that such a uniform positive-density small-prime sieve has been proved. For δ=0, the number of actual pilot squares tends to infinity in natural density, even after any fixed roughness condition on m.

By the [ordinary-square theorem for all colors](dyadic-all-level-ordinary-squarefree-density.md), ordinary squares can reduce a positive W-clean logarithmic density by at most a positive multiplicative factor (Harris). Thus this criterion also gives a positive logarithmic density of wholly squarefree rows whenever its hypothesis is verified. No currently available estimate verifies it.

One can delete many ranks without changing positivity. Let C be any set of odd integers c>1 with ∑_{c in C}1/c<∞. Keep only ranks b not divisible by any c in C. Avoiding C has probability at least ∏_{c in C}(1−1/c)>0. If δ' is the avoidance probability for the retained ranks, Harris gives
\[
 \delta'\prod_{c\in C}(1-1/c)\le\delta\le\delta'.
\]
Taking C={q²:q odd prime} proves that it suffices to study squarefree actual ranks, with a retained density of at least 8/π² times the stripped density. Finite primes can also be inserted into C to retain only rough ranks. This does not automatically discard all ranks with many distinct prime factors.

There is also a grouped sufficient condition that can be better than summing reciprocal ranks individually. After restricting to squarefree ranks, group them by their least prime \(q\). If \(c_q\) is the probability that at least one \(b/q\) in group \(q\) divides the random integer in the valuation model, the probability of any hit in that group is exactly \(c_q/q\), by independence of the \(q\)-coordinate. If \(\sum_q c_q/q<\infty\), Harris applied across the group-avoidance events gives positive avoidance. A sufficient and sometimes easier bound is
\[
 \sum_q\min\left(\frac1q,\;\sum_{b:P^-(b)=q}\frac1b\right)<\infty.
\]
In particular this takes account of many ranks sharing a least prime. No arithmetic control of these group probabilities at the required scale is assumed.

## 2. Exact tame prime densities

Write v_q(t) for the q-adic valuation. For fixed y≥2 and a≥0, the set of actual primes p for which v_2(ord_p 2)=a and the odd part of ord_p 2 is squarefree and has no prime factor ≤y has natural prime density
\[
 \delta_a
 \prod_{\substack{3\le q\le y\\q\ {\rm prime}}}\left(1-\frac{q}{q^2-1}\right)
 \prod_{\substack{q>y\\q\ {\rm odd\ prime}}}\left(1-\frac1{q^2-1}\right),
\]
where δ_0=δ_1=7/24, δ_2=1/3 and δ_a=1/(3·2^a) for a≥3. Here natural prime density means a limit relative to π(X), not density among all integers.

For odd q put e=v_q(p−1). For t≤e the field K_{q,e,t}=Q(ζ_{q^e},2^(1/q^t)) has degree φ(q^e)q^t: X^(q^t)−2 is Eisenstein at a prime over 2 in Q(ζ_{q^e}), which is unramified at 2. Its translation kernel C_{q^t} is in the commutator since conjugation by a lift of any cyclotomic unit u not congruent to 1 modulo q acts by multiplication by u, and u−1 is invertible modulo q^t. Thus its maximal abelian subfield is the cyclotomic base, and adjoining ζ_{q^(e+1)} costs q. Among primes with v_q(p−1)=e≥1, of density q^(−e), the proportion with v_q(ord_p 2)≤j (0≤j≤e) is q^(−(e−j)): this is exactly the q^(e−j)-th-power residue condition, counted by splitting in K_{q,e,e−j} and subtracting the primes that also split in Q(ζ_{q^(e+1)}). Sum over e. For valuation zero the e≥1 contribution is ∑ q^(−2e), added to density 1−1/(q−1) from e=0. This gives 1−q/(q²−1). For valuation at most one, the e≥2 contribution is ∑ q^(1−2e), added to 1−1/[q(q−1)], giving 1−1/(q²−1).

The q-fields for distinct odd q are linearly disjoint, and disjoint from the dyadic fields, in their finite composita. Each q-field ramifies only at q and 2, and inertia at q surjects onto its cyclotomic quotient, since that base is totally ramified at q. Conjugating a lift of a unit u not 1 modulo q by translations puts the whole translation kernel in the normal closure of inertia. Thus every nontrivial Galois subfield ramifies at q, while the other fields' compositum is unramified there. This proves disjointness inductively. For fields imposing the next cyclotomic level, use the same reasoning with e+1 in place of e. First truncate finite-q valuation conditions at finite e and then let e grow, using p=1 modulo q^e to bound the tails.

For the dyadic factor, consider e=v_2(p−1)≥3. The field F=Q(ζ_{2^e}) contains √2 but not the real fourth root of 2, whose field over Q is not Galois. For 1≤t≤e, the extension F(2^(1/2^t))/F is cyclic of degree 2^(t−1): the translation kernel has at most this size because it fixes √2, and any smaller group when t≥2 would fix the fourth root. Its maximal abelian subfield over Q is F, since any nontrivial enlargement of F inside this cyclic extension contains F(2^(1/4)), impossible in an abelian extension. Hence adjoining ζ_{2^(e+1)} independently costs two. Conditional on e, the proportion with v_2(ord_p 2)≤j is 2^(1−e+j) for 0≤j≤e−1. The e=1 cases p=3,7 modulo eight have exact order valuation one and zero respectively, and the e=2 class p=5 modulo eight has valuation two by quadratic reciprocity. Sum the dyadic geometric series as e grows to obtain the stated δ_a.

Finally the infinite squarefree-order restrictions can be passed to a limit: a missing condition at q>Z implies q²|p−1. For Z<q≤X^1/4, Brun–Titchmarsh bounds the total by O(X/(Z log X)); for X^1/4<q≤sqrt X, plain counts in the relevant progressions sum to O(X^3/4+sqrt X). This makes the relative error tend to zero as Z→∞. Ordinary Chebotarev suffices for all fixed-field statements above; the formula is about tame orders only.

## 3. A uniform necessary roughness bound

For completeness, the first q-level condition gives an effective upper bound when y grows. For p unramified in Q(ζ_q,2^(1/q)), if q does not divide ord_p(2), then either p is not 1 modulo q or p splits completely in that field. In the Galois group these classes consist of the complement of a normal subgroup, together with the identity. Their total fraction is exactly 1−1/q, and their product over q is conjugacy invariant in the composite Galois group by the disjointness above.

Take y=(loglog X)/100 and the compositum L of these fields over odd primes q≤y. The degree n_L is at most ∏q². Each field has root discriminant at most 2q² by the cyclotomic discriminant and the discriminant of X^q−2. These are linearly disjoint composita; tensor integral bases give the usual upper bound of a product for root discriminants. For example the effective elementary bound θ(y)≤4y yields n_L≤exp(8y) and log rd(L)≤12y. Consequently log(D_L n_L^n_L)≤20y exp(8y), well inside the valid range X≥(D_L n_L^n_L)^{c2} in [Thorner–Zaman, Theorem 1.1](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) for all sufficiently large X, with effective constants. Both of their relative errors tend to zero uniformly over classes. The possible exceptional term for any class has magnitude at most its Chebotarev fraction times Li(X), so retaining it costs at most an absolute factor two on the upper bound. Summing the weighted class bounds and adding O(y) ramified primes proves
\[
 \#\{p\le X:P^-(\operatorname{ord}_p(2)_{\rm odd})>y\}
 \ll \frac{X}{\log X\,\log\log\log X}
\]
with an effective implied constant and P^−(1)=∞. This upper bound only uses first-level necessary tests.

The unconditional tame density and the uniform rough upper bound are far too large to dominate the number of actual Wieferich providers needed to cover the odd ranks. Neither Chebotarev calculation evaluates the wild principal-unit condition 2^(p−1)=1 modulo p² at the candidate prime itself. Accordingly no fixed-shift squarefree-infinitude conclusion is obtained.