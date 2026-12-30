# Full actual factorial-cofactor specialization via EffectiveSubspace

AI-assisted deduction, 30 December 2026. This note uses the named EffectiveSubspace statement independently kernel-checked by Andrew Sutherland, not a newly established or locally replayed proof of that result. It proves constraints on specialization fields at actual factorial cofactors, not fixed-shift squarefree recurrence.

## 1. Statement

Let K be a fixed number field and let E_i/K(X_i) be a fixed finite list of regular Galois covers with groups G_i and geometric infinity inertia indices e_i. Fix nonzero integer shifts c_i. Let N→infinity and N≤n_i≤CN, F_i=n_i!, D_i positive integer divisors of F_i+c_i, R_i=(F_i+c_i)/D_i. Assume log D_i=o(N log N). Let B_N contain K, with uniformly bounded degree and log|disc B_N|=o(N log N).

The following sufficient geometric conditions are imposed on every subsequence with normalized index limits, in the exponent-limit torus defined in §2: (i) c_i/D_i is not a finite branch value eventually for each i; (ii) no finite branch divisor of one pullback shares an irreducible component on the torus with a finite branch divisor of another pullback. More generally one may replace (i),(ii) by the assertion that these generic moving torus pullbacks have regular full product group. Then the joint specialization image over B_N is the full product of the G_i for all sufficiently large rows.

In particular, for a single fixed geometrically integral finite cover of degree ≥2, the integer cofactor R=(n!+c)/D with D→infinity and log D=o(log(n!)) eventually has no rational preimage over any bounded-degree varying field of logarithmic discriminant o(log(n!)) containing the fixed field of definition. Here and below cofactor size tends to infinity; fixed exceptions at branch points are excluded. For Galois covers this is full specialization, not merely irreducibility of one equation.

## 2. Factorial exponent-limit tori with small heights

Set M=N log N. Pass to a subsequence with n_i/N→λ_i in [1,C]. Set E=lcm(e_i), T_i=(F_i)^(1/E) using the positive real root. Choose a saturated lattice L={m in Z^s : m·λ=0}, extend a basis of L to a unimodular integer basis, and let m_j be its complementary basis vectors. Put U_j=T^m_j; the other basis-coordinate values V_j=T^l_j.

The key arithmetic input here is that every short log-growth relation among factorials is also a small *absolute height* relation, not just a small real logarithm. For a fixed h in Z^s, Legendre gives, uniformly for p≤CN,

v_p(∏F_i^h_i)=(∑h_i n_i)/(p−1)+O_h(log N/log p).

Outside p≤CN the valuation vanishes. For a nonzero rational q, h(q)≤∑_p |v_p(q)| log p. Mertens' weighted prime estimate ∑_{p≤CN}log p/(p−1)=O(log N) and the Chebyshev prime-count bound π(CN)=O(N/log N) show

h(∏F_i^h_i) ≤ O_h(|∑h_i n_i| log N + N).

Thus h(V_j)=h(V_j^E)/E=o(M) for l_j in L. Expressing the old coordinates in the unimodular basis yields

T_i=ν_i U^{A_i},   ν_i a Laurent monomial in V_j,   ρ_i=ν_i^E,   F_i=ρ_i U^{EA_i},

where h(ν_i),h(ρ_i)=o(M) and A_i are fixed nonzero integer row characters. By Stirling, the limits θ_j=lim log U_j/M=m_j·λ/E are Q-linearly independent, since a relation among the complementary basis vectors would lie in L. Also A_i·θ=λ_i/E>0. At the chosen real embedding, any Laurent polynomial with fixed bounded support and coefficients of height o(M) in a bounded-degree varying number field vanishes at U(N) only if identically zero for large rows: the unique largest θ-weight term dominates, because the coefficient and its inverse have size exp(o(M)) in every embedding.

We work over the bounded-degree varying field

L_N=B_N K' ( T_i, D_i^(1/e_i) : all i),

where K' is fixed and contains coefficients of the Puiseux expansions of the given covers and the needed roots of unity. Its log discriminant is o(M). To see the factorial-root contribution, write F_i=K_i Z_i^E with K_i E-power-free and Z_i positive integer. Then log K_i≤(E−1)∑_{p≤CN}log p=O_E(N)=o(M), and Q(T_i)=Q(K_i^(1/E)). Integer primitive generators of the radical compositum over K' can be found as bounded integer linear combinations of the fixed integral generator of K', K_i^(1/E), and D_i^(1/e_i): a bounded grid separates the finitely many embeddings by avoiding the pairwise equality hyperplanes. Their heights are o(M); the discriminant of the monic minimal polynomial, hence also the field discriminant, has logarithm o(M) from the bounded degree and differences of bounded-height conjugates. Combining with B_N preserves this bound by the standard compositum discriminant inequality |disc(AB)|≤|disc(A)|^[B:Q]|disc(B)|^[A:Q].

Let S_N contain all finite places of L_N above p≤CN, plus a fixed finite set for denominators. Then ∑_{v∈S_N}log Nv=O(N) because the field degree is bounded. Every U_j is an S_N-unit, since U_j^E is a rational product of factorials, and h(U_j)=O(M) by the height inequality. Every archimedean embedding of T_i has modulus F_i^(1/E), so every U_j has the same modulus at all embeddings; real logarithmic weights and absolute heights used above are compatible.

## 3. Full generic group and bounded resolvents

For independent torus variables U, set X_i=(ρ_i U^{EA_i}+c_i)/D_i. Over an algebraic closure of L_N each map factors through the primitive character of A_i and a cyclic monomial map branched only at c_i/D_i and infinity. Under (i), this cyclic cover intersects the original regular Galois cover trivially: their intersection is unramified at every finite point, so is trivial by Riemann–Hurwitz. The finite branch inertia groups of the pullback on the torus normally generate G_i, because the maps are étale over the finite branch values, and a quotient of the original cover unramified away from infinity is trivial. Under (ii), inductively intersect each pullback with the compositum of previous factors. At all its finite branch divisors the other factors are unramified, hence the quotient represented by the intersection kills every finite inertia group and is trivial. This proves full generic product. Cases already assuming generic full product need no branch argument.

For a contradiction assume infinitely many proper specialization images; after choosing the labeling of conjugates and a subsequence, fix a proper subgroup H of G=∏G_i containing the specialization image. As in [the earlier torus proof, §5](shifted-power-comparable-torus-joint-galois.md), choose fixed integral primitive generators Y_i of the original covers and their conjugates. They satisfy fixed monic equations over K[X_i]. Choose an H-invariant polynomial W of bounded degree and bounded integer coefficients in these conjugates whose generic stabilizer is exactly H, from a fixed finite menu. Such a menu exists by two bounded grids: first separate all group translates of the full conjugate vector by a linear form, then separate the H-orbit-polynomial coefficient vectors by another linear form. Fix the expression on a subsequence.

Let F_N(U,Y)=∏_{gH}(Y−gW), the monic, geometrically irreducible minimal polynomial of W. It has degree [G:H]>1, coefficients in the Laurent polynomial ring over L_N by integrality and invariance, exponent support bounded independently of N (pole orders of fixed monic equations at U_j=0,infinity), and coefficients of absolute height o(M). For the latter bound, evaluate on a fixed nonzero rational grid sufficient for interpolation in that support box. Each X_i value has height o(M) by §2, so all conjugate generator values have height o(M) by fixed monic root bounds; this also holds at branch points by lying-over for the integral extension. The symmetric expressions at grid values likewise have height o(M); invert the fixed tensor interpolation matrix. At the actual integer R_i tending to infinity, all generator discriminants are nonzero eventually. The H-invariant specialization w_N belongs to B_N, satisfies F_N(U(N),w_N)=0, h(w_N)=O(M), and is S_N-integral (only the fixed original coefficient denominators can affect this integrality).

## 4. EffectiveSubspace extraction

At every archimedean embedding, the conjugate generators have convergent Puiseux expansions at infinity with coefficients in fixed K'. They can be approximated to any prescribed accuracy exp(−A M) by Laurent polynomials in T_i, with coefficients of height o(M) in L_N, using

R_i^(−j/e_i)=D_i^(j/e_i) T_i^(−Ej/e_i) (1+c_i T_i^(−E))^(−j/e_i).

The branch-dependent root of unity is absorbed into the Puiseux coefficient; these roots and the radical D_i^(1/e_i) are in L_N. The branch expansions are fixed and log R_i~λ_i M; all principal parts have size exp(O(M)). Hence sufficiently high *fixed* truncations of the Puiseux and binomial expansions give that accuracy. Multiplication in the fixed W retains the accuracy if individual truncations are chosen sufficiently deep. Substitution of T_i=ν_i U^{A_i} gives the same approximation to the H-invariant w_N by a Laurent polynomial P_{N,v}(U(N)) of bounded support and coefficient heights o(M) for each infinite place v.

Use the exact [EffectiveSubspace theorem](https://math.mit.edu/~drew/alpoge-anon-claude/release/project-11/logs/EffectiveSubspace.lean), independently verified in [Sutherland's comparator and kernel report](https://math.mit.edu/~drew/alpoge-anon-claude/release/project-11/index.html); see [the companion dyadic full specialization proof](shifted-power-effective-subspace-full-specialization.md) for exact normalization and proof audit. For completeness, its input is a finite list of forms in dimension r and field degree d, with independent selected frames at all archimedean and the selected finite places. A normalized product ≤exp(−(r+1/(t+1))d h(x)) and strict height threshold

h(x)>B(r,R,d,t)(1+max h(forms)+log|disc L_N|+∑_{v∈S_N}log Nv)

imply a nonzero linear relation of projective coefficient height ≤4^r(r+1)^2(1+max h(forms)). B is the fixed explicit constant from that statement, depending only on dimension, number of forms R, degree and integer t.

Apply it to x=(w_N,1,U(N)^k for the nonconstant monomials in all the approximations), adding a nonconstant U_j when necessary. The height is Θ(M): every coordinate O(M), and a nonzero θ_j forces the height relative to coordinate 1 to be ≫M. At all finite places use coordinate forms and at each infinite place replace the first coordinate by the approximation error w_N−P_{N,v}; all frames are independent. The monomial values including 1 cancel in the product formula since they are S_N-units. The finite factors for w_N have combined log≤d h(w_N); the archimedean errors have combined log≤−A d M. Choose first A greater than the coefficient of M in the bound for h(w_N) to give a surplus η d M>0, then choose fixed t large enough that h(x)/(t+1)≤η M, after the support and dimension are fixed. The denominators in the normalized product are exactly H_{L_N}(x)^r, since outside S_N the coordinate 1 and integrality give local sup norm 1. Thus the product inequality holds. The number of forms, field degree, dimension, and t are bounded; form heights, log discriminant, and finite-place norm sum are o(M), so the strict threshold holds for large N. If w_N or any error vanishes exactly, the corresponding relation is already available; otherwise apply the theorem.

The resulting nonzero relation has projective height o(M). It cannot omit the w_N coordinate by the dominance argument of §2. Normalize its coefficient of w_N to 1: w_N=Q_N(U(N)), with Laurent polynomial Q_N of bounded support and coefficient heights o(M). Substituting into F_N yields a Laurent polynomial vanishing at U(N) with bounded support and small coefficient heights. Again dominance forces F_N(U,Q_N(U))=0 identically, contradicting geometric irreducibility and deg_Y F_N>1. This proves §1.

For a single fixed cover not Galois, extend K once so that the Galois closure becomes regular; use the full Galois group there. The full specialization group acts transitively on the sheets of the original cover, and therefore no preimage of degree 1 over the extended B_N (hence none over B_N) is possible.

## 5. Concrete noncollision for separated factorial indices with smaller removed divisors

Here assume fixed nonzero c_i, D_i→infinity, and log D_i=o(N), and initially n_i/N→λ_i. A collision between a finite branch α of i and β of j forces proportionality A_i=d_i A_0,A_j=d_j A_0 for a common primitive character A_0 and positive d_i,d_j; put u=d_i/gcd(d_i,d_j), v=d_j/gcd(d_i,d_j). The common divisor gives

((D_i α−c_i)/ρ_i)^v=((D_j β−c_j)/ρ_j)^u,

and evaluating at the actual torus implies

F_i^v/F_j^u=(D_i α−c_i)^v/(D_j β−c_j)^u.    (†)

The right side has absolute height O(log D_i+log D_j+1)=o(N).

If λ_i≠λ_j, say λ_i>λ_j, the rational quotient F_i^v/F_j^u has valuation v at every prime in (max(n_j,n_i/2),n_i]. This interval has length ≫N because the limiting ratios are distinct. The prime number theorem gives sum of log p over this interval ≫N; hence the numerator of the rational quotient has log≳N, contradicting (†). If λ_i=λ_j, then d_i=d_j and u=v=1. For distinct n_i,n_j the left side has height |log F_i−log F_j| ≍ |n_i−n_j| log N. Thus collision is impossible whenever log D_i+log D_j+1=o(|n_i−n_j| log N). In particular for pairwise |n_i−n_j|≥N^δ and log D_i=o(N^δ log N) as well as o(N), finite branch collision is impossible. Algebraic branch values are allowed; the height estimate is absolute and fixed-degree.

If n_i=n_j, both shifts equal one fixed c and D_i=p_i^h,D_j=p_j^h with distinct primes tending to infinity, branch collision implies p_i^h α=p_j^h β. For two nonzero fixed algebraic branch values the equality is impossible eventually: their ratio must be a rational number, and positive rational ratios of distinct growing primes to fixed powers cannot equal one fixed rational number. If exactly one value is zero, equality is already impossible. If both are zero, collision is possible, so at most one of the respective covers may have zero as a branch point. This also permits repeated rows with sufficiently separated distinct-index pairs under the preceding height condition. The single-pullback condition c_i/D_i not a branch point is automatic eventually since c_i≠0 fixed and D_i→infinity.

## 6. Individually subexponential removed divisors at different factorial scales

For a fixed finite number of rows with all n_i→infinity and log D_i=o(log(n_i!)) individually, pass to a subsequence on which every ratio n_i/n_j converges in [0,infinity]. Partition into comparable classes in increasing scale. Assume the geometric full-product condition within each class (e.g. the concrete sufficient tests in §5). The joint splitting field of earlier comparable blocks over K has bounded degree and logarithmic discriminant O(1+max earlier log(n_i!))=o(M) at the next block: the fixed integral-generator monic equations at integer R_i bound heights by O(log(n_i!)); their roots have only fixed bounded denominators (multiply by a fixed integer to make integral); then a bounded-grid primitive generator as in §2 has that height and bounds the field discriminant. Use this field as B_N for the next block and multiply degrees, giving full joint product over K across scales.

The same arguments allow moving integer shifts c_i with log(1+|c_i|)=o(log(n_i!)), provided each actual cofactor integer and the generic product hypothesis holds. The only changes are small heights of c_i and the still exponentially small binomial parameter c_i/F_i. The concrete §5 fixed-shift noncollision tests are not asserted for such moving shifts without corresponding height and equality hypotheses.

These are restrictions on actual factorial cofactors, including small actual prime-power removed divisors. They do not show that repeated primes have small height or force the cofactor into any fixed cover's thin image, and thus do not settle Erdős #1102.

## 7. Two consequences: all actual power divisors (named ABC) and discriminant growth

The height hypothesis on D is automatic for every actual fixed h-th-power divisor D=z^h with h≥2 if one also imports the named rational ABC theorem. This is a separate Diophantine input, [AbcInequalityRationals.lean](https://math.mit.edu/~drew/alpoge-anon-claude/release/project-11/logs/AbcInequalityRationals.lean), exact statements at lines 14–17 and 38, using ε=1/(t+1) and an explicit tower constant for each integer t≥0, independently checked in the [project-11 report](https://math.mit.edu/~drew/alpoge-anon-claude/release/project-11/index.html). This is an application of that verified statement, not an independent proof of ABC.

Indeed let W=F+c>0, c≠0, log(1+|c|)=o(log F). Divide F+c=W by gcd(F,c); for negative c write W+|c|=F. All entries of the resulting positive coprime triple are integers, its largest has log asymptotic to log F, and its radical is bounded by rad(F)·|c|·rad(W). For F=n!, log rad(F)=O(n)=o(log F). Taking logs of the named ABC inequality for each fixed ε>0 from the stated sequence and letting ε→0 gives

log W−log rad(W)=o(log F).

Writing prime exponents explicitly, for any D=z^h dividing W, each nonzero valuation v_p(D) is at least h, so (v_p(W)−1)≥(1−1/h)v_p(D); consequently

log D≤h/(h−1)(log W−log rad(W))=o(log F).

Thus the single-cover thin escape and full specialization conclusions under the generic-product hypothesis apply to every actual h-power removed divisor tending to infinity, not merely to a separately imposed small-height subset, when both named verified statements are used. This does not automatically imply the stronger concrete log D=o(N) or gap comparison in §5, and does not remove the geometric-product condition for joint specialization. For bounded D, the original generic condition still applies.

There is also an intrinsic discriminant-growth consequence using only the EffectiveSubspace import and the hypotheses of §1. Let L_N^* be the full joint specialized splitting field over K. Every nontrivial intermediate field K⊊B⊆L_N^* has log|disc B|≳M along the comparable sequence, with a common positive constant for all such intermediate fields for sufficiently large rows. Otherwise select a subsequence and intermediate fields with log|disc B|=o(M); their degrees are uniformly bounded by the product group size. Section 1 applied over those fields gives [L_N^*:B]=∏|G_i|, contradicting [L_N^*:K]=∏|G_i| and [B:K]>1. This conclusion extends to all actual fixed-power divisors using the preceding separate ABC input. It concerns field discriminants, not polynomial discriminants or merely discriminants of a chosen monogenic order.

At distinct scales, let the block scales increase as M_1≪M_2≪⋯ in the sense of successive ratios tending to zero, and E_{<j} be the compositum of earlier specialized blocks. Any intermediate field B of the total joint field with log|disc B|=o(M_j) along a subsequence must lie inside E_{<j} eventually: compose B with E_{<j}, whose log discriminant is still o(M_j), apply full specialization from block j onward as in §6, and compare degrees over B E_{<j} and E_{<j}. Thus smaller-discriminant subfields cannot encode any new information from a later-scale block. In particular all nontrivial intermediate fields have log discriminant bounded below by a positive multiple of the smallest scale.

## 8. Noncollision independent of removed-divisor height for nonsquare branch ratios

Suppose D_i=z_i^h with a fixed even h≥2, z_i positive integers. Retain fixed nonzero integer shifts c_i and D_i→infinity. Assume every nonzero finite branch value α of cover i is rational and c_i/α is not a rational square. Assume that distinct factorial indices among the fixed finite list are polynomially separated, |n_i−n_j|≥N^δ for a fixed δ>0 whenever they are unequal in a comparable block. For repeated identical indices, assume the same fixed shift and D_i=p_i^h with distinct unbounded primes between such repeated rows, and at most one cover for each identical index has zero as a finite branch value. Then the generic finite-branch noncollision hypothesis of §1 holds without the stronger height hypotheses of §5.

Indeed, for a collision (†), orient i,j so n_i>n_j when they differ. If their limit ratios differ, the same interval (max(n_j,n_i/2),n_i] has positive relative length and every prime there has positive valuation in the left side of (†). If the branch α of i is zero, then Z_i=D_i α−c_i=−c_i is fixed, and the right side cannot have positive valuation at any large prime outside the fixed denominators of β. Otherwise c_i/α is a fixed nonzero rational nonsquare. By quadratic reciprocity there is a fixed reduced residue class modulo the absolute fundamental discriminant of its quadratic field at which c_i/α is a quadratic nonresidue, for all primes not dividing the fixed numerator and denominator. The prime number theorem in this reduced residue class gives a prime in the indicated interval for large N. At that prime Z_i must have positive valuation, since Z_j is integral outside the fixed denominators. But p|z_i^h α−c_i is impossible at a prime of quadratic nonresidue, as z_i^h is a square modulo p.

If the limits coincide then u=v=1, and F_i/F_j is an integer. For α≠0, use the joint valuation residue theorem in a prescribed fixed reduced residue class from [Joint factorial valuation residue laws, §8](https://github.com/philip-how/number-theory-proofs/blob/d6e9f3338cf23c9366abcd5be1d283dae9f9a9d3/proofs/factorial-joint-valuation-residue-laws.md): polynomially separated comparable indices have many primes in that class with parity pattern (1,0) at (n_i!,n_j!). (The proof of that variant inserts a fixed Dirichlet character in the reciprocal exponential-sum argument, preserving its power savings.) Since v_p(F_i)≥v_p(F_j) for every prime, this pattern forces positive valuation in F_i/F_j. Take the quadratic nonresidue class as above to contradict (†). If α=0 use any fixed reduced residue class and the fixed numerator −c_i, again contradicting (†). Repeated identical indices are handled exactly by the fixed-shift distinct-prime argument in §5.

Under these concrete hypotheses the theorem of §1 therefore holds for arbitrary removed even powers of subexponential height. Using the independently checked named rational ABC theorem as in §7 supplies this height condition for every actual even-power divisor, thus giving the full joint product and intrinsic field-discriminant growth for this class of rational branch covers, including comparable factorial indices with equal limiting ratios. Distinct scales are handled by §6 block induction. No claim is made for arbitrary branch ratios or arbitrarily close distinct factorial indices.

## 9. Concrete bounded-order Kummer dissociation for arbitrary distinct factorial labels

An especially simple case needs no gap hypothesis at all. Fix k≥2, take K containing the k-th roots of unity, and use the cyclic Kummer cover Y^k=X at each of finitely many distinct labels (n_i,c_i), where the c_i belong to a fixed finite set of nonzero integers. Assume n_i→infinity and D_i positive divisors with log D_i=o(log(n_i!)), including D_i=1 and repeated factorial indices with distinct shifts. The sole finite branch of each cover is zero. It never coincides with c_i/D_i. Within any comparable block a branch collision would imply (†) with right side (−c_i)^v/(−c_j)^u of bounded height. For distinct limiting index ratios the earlier prime interval contradicts this bounded height; for equal limiting ratios u=v=1 and distinct indices give factorial ratio height at least log(min n_i+1)→infinity. For equal indices and distinct shifts the right side cannot equal 1. Thus the full generic product is automatic. Theorem §1 and the scale induction §6 show that the Kummer classes of these actual cofactors R_i are independent in K^×/K^{×k}, in the sense that adjoining the indicated k-th roots gives degree k^s and Galois group (Z/kZ)^s.

For D_i=1 this says, using the named EffectiveSubspace theorem alone, that every fixed-order family of sufficiently large distinct shifted-factorial labels has full Kummer product, with no polynomial index-separation condition, and even across distinct scales. For actual h-power D_i the height premise is automatic using the additional named ABC theorem (§7). If k divides h, removing D_i does not change the Kummer class, so this additional input is unnecessary for class independence.

Each nontrivial subfield associated with a comparable block of such Kummer classes has absolute logarithmic discriminant ≳N log N by §7. This is an unconditional deduction from the explicitly named, independently kernel-verified mathematical inputs, not an independent proof of those inputs or a proof that the individual values are squarefree infinitely often.
