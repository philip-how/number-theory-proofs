# Conway–Jones torsion budget doubles the absolute native sparse range at all ranks

This is a replacement for the quantitative torsion step in the earlier [absolute cyclotomic native profile proof](native-absolute-cyclotomic-capitulation-rigidity.md), the [fixed CM core proof](native-fixed-CM-core-cyclotomic-rigidity.md), and the associated norm-lifting results. Their factorization and valuation arguments are unchanged. The improved range holds for arbitrary primitive ranks N, not merely prime-power rays. It is not an exclusion of actual native square owners.

## 1. A smaller common torsion exponent for a list of relations

Consider finitely many rational-coefficient lists of root-of-unity terms, each of value zero. Let L be their combined term count (repetitions permitted). Partition every list into minimal nonempty zero-sum sublists. For each such sublist let m_j be the least common order of all its ratios of roots to one reference root, the reduced exponent. We claim the integer

R=lcm_j m_j

is squarefree and satisfies

Σ_{p|R}(p−2)≤L,   log R≪sqrt(L log(2+L)).     (1)

The first assertions follow from the primary [Conway–Jones theorem](https://matwbn.icm.edu.pl/ksiazki/aa/aa30/aa3033.pdf), *Trigonometric diophantine equations (On vanishing sums of roots of unity)*, Acta Arithmetica 30 (1976), 229–240. Their §3 defines formal sums with rational coefficients, length as the number of distinct roots with nonzero coefficient, and reduced exponent as the least exponent after root rotation. Their Theorem 1 gives the squarefree ratio property for minimal vanishing sums; Theorem 5 gives length ℓ≥2+Σ_{p|m}(p−2).

To apply this to lists allowing repeated roots, first discard zero individual coefficients. Inside a minimal sublist, if all coefficients on one repeated root sum to zero, that subset itself vanishes and therefore must be the entire sublist; in this case all roots agree, m_j=1 and the desired bound is immediate. Otherwise combine coefficients on equal roots. The resulting formal sum has nonzero coefficients and remains minimal: any proper vanishing subset of the grouped roots would correspond to a proper vanishing subset of the original list. Its reduced exponent is the same and its distinct-root length is at most the original sublist length. Thus for each j,

Σ_{p|m_j}(p−2)≤(original length of sublist j)−2.

Summing over sublists and counting each union prime at most its number of appearances proves the first inequality in (1). For the second, the prime 2 contributes at most log 2. Put x=max(4,sqrt(L log(2+L))). For p≤x the sum of log p is O(x) by Chebyshev. For p>x, the function log p/(p−2) is decreasing, so

Σ_{p|R, p>x} log p ≤ [log x/(x−2)] Σ_{p|R, p>x}(p−2) ≪ L log x/x.

Combining gives the second inequality in (1). This is uniform in the ambient orders of the roots, and uses only the list lengths, not the sizes of rational coefficients.

## 2. Improved lattice bound

In the norm lifting argument retain the same free lattice generators and the same minimal sublists. Replace the old common multiplier ∏_{p≤L}p by the integer R in (1), and impose R(v−v_0)=0 for every exponent difference within each sublist. They are true under actual root-of-unity evaluation by definition of R. In the fixed-core argument keep the extra relation R J w=0 for its coefficient root generator of fixed order J. (The generator w is still torsion and its actual evaluation is unchanged; J need not divide R.) Torsion specialization still annihilates every sublist exactly, since all exponent differences lie in the torsion group. Nothing else in the algebraic lift changes.

If there are n_0 free generators initially and the unscaled integer relation rows have norms at most A≥1, the same Smith-normal-form and Hadamard argument gives

exp(T)≤R A^{n_0}.

By (1),

log exp(T)≪sqrt(L log(2+L))+ n_0 log A.          (2)

In addition, since R is squarefree, if an anchor of exact actual order N is torsion its order divides exp(T)=R d_max (where d_max is the largest nonzero Smith invariant of the unscaled matrix, or 1 in rank zero). Hence N/rad(N) divides d_max, leading to the alternative necessary inequality

log(N/rad(N))≤n_0 log A.                       (3)

Either (2) with right side o(log N) or a strict contradiction to (3) proves the anchor has nonzero free image. The latter criterion is useful for very powerful ranks when coefficient-field overhead is large; (2) gives the improvement at all ranks.

## 3. Consequences for fixed cores and arbitrary native ranks

For the original absolute abelian norm lift, with k=Σk_σ and Loxton length S≪_η 9^{(1+η)k}, n_0≤S+k and A≤4+2k, L≤S²+3^k. For any fixed CM core F, the earlier trace-coordinate lift gives the same S bound with F-dependent constants, n_0≤S+k+1, A≪_F k+1 and L≪_F S²+3^k. Therefore (2) gives

log exp(T)≪_{F,η} (S+3^{k/2}) sqrt(log(2+S+3^k))+(S+k+1)log(2+k).

Fix ε>0 and assume

1≤k≤(1−ε) log log N/log 9.                    (4)

Choose η>0 such that (1+η)(1−ε)<1. The displayed bound is o(log N), as k=O(log log N), S=O((log N)^{(1+η)(1−ε)}) and 3^{k/2} grows still more slowly. Thus every active anchor remains nontorsion. This is twice the range obtained with the old primorial bound, which was (1−ε)log log N/(2 log 9). There is no assumption on the factorization of N.

All the remaining factorization and signed valuation comparisons in the cited proofs apply as before with range (4). In particular, for every actual native rational prime p of exact order N, its owning ideal P of depth h≥1 has the following stronger necessary class-profile conditions in every finite abelian E/Q containing K=Q(ζ_N), and in every finite E⊂F Q^ab containing K for each fixed CM core F and sufficiently large N depending on F. If a signed relation principalizes and positive normalized width k is within (4), each normalized difference δ/h must be an integer constant across the actual owners of a fixed K-limb. For a mixed-support P this strengthens the absolute class order lower bound to

ord([P O_E])/h ≥(1−o(1)) log log N/log 9,

uniformly in E (the same for the direct limit). The pure-support small-power integer-divisibility constraint is also valid throughout the doubled range. The [native support-profile packing](native-absolute-support-alphabet.md) uses only the profile theorem and hence also works with doubled width T by replacing its old threshold; its sparse code counts remain exactly the stated combinatorial expressions, now with larger admissible sparsity.

The same quantitative criterion applies to arbitrary fixed cores under a bounded mean-square norm identity: if H=√M(q) with M(q) the Cassels mean square, the trace representation has S≪_{F,η} H^{2(1+η)}. The norm relation q bar q=β bar β implies k=O(log H) and 3^k≤H^{2log3/log2} by geometric means. Using (2) we may assume

H≤(log N)^{1/2−ε}

for each fixed 0<ε<1/2: sqrt(L log L) is O_{F,η}((H^{2(1+η)}+H^{log3/log2})sqrt(log(2+H))), and the row contribution is also o(log N) after choosing η small. The separate bounded-house/non-CM factorization and descent argument uses higher radical limbs, and the companion proof records this stronger RMS threshold and its archimedean distortion consequence.

## 4. Scope and citations

The improvement is entirely in the common torsion multiplier chosen from minimal rational relations. It is independent of the later Laurent factorization and therefore simultaneously improves all preceding lifts that used the old primorial L bound. It relies on the published Conway–Jones bound for rational-coefficient minimal vanishing sums, not on any new classification or on a conjecture about short vanishing sums. The application is a stronger structural native class obstruction, not a proof of fixed-shift squarefree infinitude. No priority claim.


## 5. Algebraic coefficient refinement (optional direct lift over a moving core)

There is a counterpart that eliminates rational-coordinate expansion entirely. Let F be a finite number field, d=[F∩Q^ab:Q], and suppose the lists have nonzero coefficients in F, combined length L. Define R again as the lcm of the reduced exponents of the minimal sublists. Then

R/rad(R) divides 2d,
log R≪d+sqrt(d L log(2+dL)).                    (5)

The needed algebraic-coefficient root-of-unity theorem is due to Dvornicich and Zannier, [*On sums of roots of unity*](https://doi.org/10.1007/S006050050009), Monatsh. Math.; see U. Zannier's coauthor [1995 survey](https://seminariomatematico.polito.it/rendiconti/cartaceo/53-4/487.pdf), Theorem 1, p. 490, and the full modern statement in [Bilu et al., *Twisted rational zeros of linear recurrence sequences*](https://pure.mpg.de/rest/items/item_3590812_2/component/file_3644882/content#page=14), Theorem 4.3. For a minimal sublist of length ℓ and reduced exponent m (divide the relation by one of its terms to put it in the form sum = 1), the theorem gives p^{a+1}|m ⇒ p^a|2d and

Σ_{p||m} ((p−1)/gcd(d,p−1)−1)≤ℓ−2.

The last inequality follows from its rank lower bound and the upper bound ℓ−1 from the nontrivial linear relation. Using only primes p||m is conservative and suffices. The power bound can also be seen directly: when p^a||m, a≥2, the last cyclotomic layer Q(ζ_m)/Q(ζ_{m/p}) has order-p Galois subgroup whose fixing F∩Q(ζ_m) would split the relation by exponent residues modulo p by character averaging, contradicting minimality and the reduced exponent. For odd p the cyclic p^{a−1}-subgroup of Gal(Q(ζ_{p^a})/Q) therefore intersects Gal(Q(ζ_m)/(F∩Q(ζ_m))) trivially, since every nontrivial subgroup contains its last order-p layer. It injects into the abelian intersection Galois group, so p^{a−1}|d. For p=2 the same argument with the cyclic factor of order 2^{a−2} for a≥3 gives 2^{a−1}|2d (a=2 is immediate).

Taking lcms gives the first statement in (5). For every prime p>2d+1 in the union, p||m whenever it occurs, and the weighted prime cost above is at least p/(2d), because gcd(d,p−1)≤d. Consequently the sum of such large primes in the union is at most 2dL. The logarithmic contribution of the remaining primes is O(d) by Chebyshev, and that of higher prime powers is at most log(2d). Split the large-prime sum at x=max(2d+2,sqrt(dL log(2+dL))); the primes up to x contribute O(x) and the others O(dL log x/x). If the maximum is 2d+2, that tail is also O(d) because then dL log(2+dL)≤(2d+2)². This proves (5).

To apply (5) in the trace-coefficient lift over a fixed or moving F, use the expression q=Σ c_i ξ_i with c_i∈F and D c_i integral. Form the norm difference directly with these F-coefficients and rational target coefficients, partition the evaluated term list into minimal F-coefficient vanishing sublists, and use R as in (5) for the relation multiplier. No expansion into a fixed cyclotomic coordinate basis or fixed-order generator w is required. The list length is now L≤S²+3^k, there are at most S+k generators, and unscaled relation rows have norm ≤4+2k, independently of a conductor of F∩Q^ab. After specializing the torsion with its actual root-of-unity character, the coefficient field is F composed with a finite cyclotomic field and each minimal sublist again vanishes identically. The resulting bound is

log exp(T)≪d+sqrt(d(S²+3^k) log(2+d(S²+3^k)))+(S+k)log(4+2k).       (6)

All later norm comparisons and scalar denominator conclusions are unaffected. The direct algebraic-coefficient method is thus another route to the all-rank doubled threshold for fixed F, and avoids the conductor factor J in the variable-core analysis. Its powerful-part alternative is similarly N/rad(N) | 2d·d_max if an anchor is torsion, so log(N/rad(N))≤log(2d)+(S+k)log(4+2k).

