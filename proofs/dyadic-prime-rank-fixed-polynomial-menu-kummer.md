# Simultaneous exclusion of every fixed polynomial-shaped dyadic square-owner menu

22 December 2026. AI-assisted proof note. No human review or priority claim. The unrestricted fixed-shift problem remains open. This is an unconditional positive-density simultaneous exclusion of any fixed finite polynomial-shaped owner menu, not an unrestricted squarefree-infinitude theorem.

## Theorem
Fix any finite set of polynomials F_i ∈ Z[T], and a finite set of nonnegative colors s. There is a set of positive lower relative density among primes r such that, for every sufficiently large prime r in the set, every color s in the menu, and every positive integer k, no odd prime p=F_i(2^k) with ord_p(2)=2^(s+1)r satisfies p² | 2^(2^s r)+1. In fact the proof clears arbitrary primitive square depth ≥2. The result requires no GRH or abc. It uses the established polynomial-shape Padé note as a dependency, plus Pappalardi and standard Kummer theory/Chebotarev. In fact the same positive-density set works simultaneously for all colors with 2^s ≤ exp((2−ε)(log r)^τ), with fixed ε>0 and the constant τ>0 in Pappalardi's order theorem below.

### Reductions and small exponent
Discard constant polynomials or bounded k: each gives finitely many p, whose orders are fixed. If a polynomial is reducible into two nonconstant integer factors, both factor magnitudes tend to infinity, impossible for prime value, so such polynomial shapes are irrelevant at large k. A nonprimitive polynomial gives composite value for large k. We retain primitive irreducible polynomials with positive leading coefficient and nonzero constant term (the only irreducible zero-constant case is a signed monomial T; it is irrelevant). 

If F=Φ_m is cyclotomic, p=Φ_m(2^k)≫mk, p∤m. The factorization of 2^(mk)−1 into cyclotomic values has exactly one p-divisible factor: modulo p, X^m−1 is separable because p∤m. This factor equals p, so its valuation is one. Since the order D of 2 modulo p divides mk, v_p(2^D−1)=1 by divisibility (or LTE); at a primitive plus rank D=2^(s+1)r, the value 2^(D/2)+1 also has valuation one. Hence no such square owner.

For each remaining F, the prior [polynomial-shape norm–Padé note](dyadic-squareowner-polynomial-shape-norm-pade.md) gives k=O_F(√N) whenever p=F(2^k) and p²|2^N+1. For monic irreducible noncyclotomic F with root max radius R>1, 2k²log2≤(1+o(1))N logR. For nonmonic positive leading A, use its nonmonic version with constant log A+log(max(1,max|Aα|)). Thus uniformly over finite menus of F and s, k=O(√r) for N=2^s r. Primitive rank implies r divides p−1 and hence F(2^k)−1.

### Split root classification
Take a fixed finite Galois extension K/Q splitting all F(T)−1 in the remaining menu. Let R_set be the finite collection of their nonzero roots in K (ignore roots zero, which never reduce to 2^k at an odd r away from leading coefficients). Remove finitely many rational primes at bad reductions, ramification, and denominators.

Separate roots α which are multiplicatively dependent with 2 modulo roots of unity. For each such α there are fixed integers m>0,a (possibly zero or negative) such that α^m=2^a, by raising the relation to remove torsion. If α reduces to 2^k in F_r, ord_r(2) divides mk−a. With k=O(√r), the absolute value is O(√r). If mk−a=0, k is fixed and therefore gives no large primitive rank; discard this case. Pappalardi, 'On the Order of Finitely Generated Subgroups of Q*(mod p) and Divisors of p−1', J. Number Theory 57 (1996), 207–222, DOI https://doi.org/10.1006/jnth.1996.0044, rank one, supplies a density-one set of primes r on which ord_r(2)>√r exp((log r)^τ) for some fixed τ>0. This excludes every dependent root after discarding at most density zero. The argument also works uniformly for 2^s ≤ exp((2−ε)(log r)^τ), since the actual height bound is k=O(√(2^s r)), with fixed polynomial-menu constants.

For all remaining roots α, the classes of α and 2 in K*/μ(K) are Z-linearly independent. Choose a finite set S of prime ideals containing all nonzero valuations of these elements. They lie in the finitely generated S-unit group, whose torsion-free quotient is Z^d by the S-unit theorem. Any ℓth root in K of an S-unit is itself an S-unit, by the valuations outside S. The two independent lattice vectors for (2,α) have a nonzero fixed 2x2 minor. Choose one rational prime ℓ larger than the number of independent roots, and not dividing any chosen nonzero minor or the number of roots of unity of K. Then in K*/K*^ℓ the class of each independent α is not in the span of 2, and class of 2 is nonzero (the same minor certificate). If independent-root set is empty, skip Kummer step and take all prime ranks in density-one order set.

Put M=K(ζ_ℓ), degree [M:K]|ℓ−1 coprime ℓ. A class in K*/K*^ℓ becoming trivial in M is already trivial in K because the norm of an ℓth root gives x^[M:K] an ℓth power, and Bézout gives x an ℓth power. Hence the above independence properties remain in M*/M*^ℓ.

Let V be the F_ℓ-vector space spanned by 2 and the independent roots in M*/M*^ℓ. In the dual of V/<2>, each demand χ(α)≠0 excludes a proper hyperplane. Fewer than ℓ hyperplanes cannot exhaust a finite vector space (union bound). Thus there is χ∈V* with χ(2)=0 and χ(α)≠0 for every independent root. By Kummer theory, in E=M(2^(1/ℓ), α^(1/ℓ) for all independent α) the character corresponds, after identifying ζ_ℓ with F_ℓ, to h∈Gal(E/M). E/Q is Galois because K is a splitting field, root independence is invariant under every Galois automorphism, and ζ_ℓ and all conjugate radical roots are adjoined.

Chebotarev for the conjugacy class of h in Gal(E/Q) gives a fixed positive density of rational primes r. They split completely in M because h restricts to identity there and M/Q is Galois. At any prime of M over r, the Frobenius in E/M is conjugate to h. Conjugation permutes the independent roots and raises ζ_ℓ to a unit power, so it still fixes all ℓth roots of 2 and fixes no ℓth root of any independent α. Remove finitely many bad-reduction primes. Since ζ_ℓ reduces to F_r and ℓth power polynomials are separable there, 2 is an ℓth power in F_r, while no independent α reduces to an ℓth power in F_r. Thus 2^k cannot be congruent to any independent root, for ANY integer k. The dependent roots are blocked by the density-one order screen above. Intersection with Chebotarev's positive-density set still has the same positive density. But r|F(2^k)−1 requires some root to reduce to 2^k (the splitting field is fully split at r and leading coefficient a unit). Contradiction. This proves the theorem.

The density depends on finite menu. Diagonal consequence: along some increasing sequence of prime ranks, the complexity (degree or coefficient height) of any integer polynomial representation p=F(2^k) of a primitive square owner must tend to infinity if such owners exist. This does not rule out arbitrary p, and does not prove squarefree infinitude.

## Quantitative upper-density bound for a fixed monic shape
Write F(T)−1 as T^v times products of roots of unity and dependent roots (with multiplicities) and remaining G∈Q[T] chosen primitive integral after clearing denominators. The dependent factors collectively are Galois-invariant. Above density-one order screen removes them. Let g=deg G; for each large eligible prime r with square owner, r|G(2^k). Let R=max root radius of F and M(F)=Mahler measure. For fixed color s and rank bound Y, the prior Padé and Mahler-height arguments give k² ≤ (1+o(1)) Y 2^s/log2 × min(logR/2, log M(F)/degF) (apply fixed E=2 regardless true depth).
For any admissible k periodic classes of density δ, sum log |G(2^k)| through K is (δ g log2/2)K²+O_F(K). Each eligible r divides this product, except density-zero order set and finitely many primes; ignore r≤Y/(log Y)^2. Distinct eligible primes then each contribute log Y(1−o(1)) to product. By PNT, upper relative density ≤δ g 2^s min(logR/4,log M(F)/(2degF)). Take minimum with 1. For finite menus use union bound. F(T)−1 zeros at 2^k occur only for bounded k, where F(2^k)=1; omit. Can also apply to nonmonic via J0 Padé constant alone. The zero nondependent-root case g=0 gives density-zero exceptional ranks unconditionally.


## Necessary rank-parameter depth at higher powers of the rank

The same Kummer class, intersected with the density-one large-order set, supplies a genuine restriction at ranks D=2^(s+1) r^j for fixed color s and fixed j≥2. The actual Padé bound now yields k=O(r^(j/2)).

Since r^j divides p−1=F(2^k)−1, a reduction root is still required. Independent roots remain excluded by the fixed Kummer class regardless of k. Let the dependent root α reducing to 2^k have multiplicity b in F−1 and relation α^m=2^a, m>0. Outside finitely many bad primes, distinct roots have distinct reductions and all local embeddings are degree-one unramified. Thus at that embedding,

    v_r(2^k−α)≥h=ceil(j/b),
    r^h divides 2^(mk−a)−1.

For the latter implication use the difference of m-th powers and clear any fixed negative power of 2, a local unit. Again mk−a=0 is irrelevant at large primitive rank.

Write w_r=v_r(2^ord_r(2)−1). LTE gives ord_(r^h)(2)=ord_r(2) r^max(0,h−w_r). Pappalardi's lower bound together with |mk−a|=O(r^(j/2)) forces

    max(0,h−w_r)<(j−1)/2.

For a simple dependent root (b=1) this becomes w_r>(j+1)/2. Thus for rank 2^(s+1)r² a polynomial-shaped repeated owner forces the prime rank parameter r to be Wieferich; for j=3 it forces intrinsic depth at least three. This is a necessary condition on the selected prime parameters, not a claim that the positive-density Kummer class is guaranteed to contain ordinary primes. No non-Wieferich distribution in that class is assumed.
