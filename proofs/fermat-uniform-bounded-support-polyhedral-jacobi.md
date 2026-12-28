# Uniform quadratic primitive odd kernels for every bounded number of prime ranks

28 December 2026. For each fixed integer m≥0 there exists c_m>0 such that for every positive integer A with at most m distinct odd prime factors, the odd-valuation kernel D of Φ_(2A)(2) satisfies

    D ≥ c_m A².

Consequently, for every actual prime p with even exact depth h=v_p(Φ_(2A)(2))≥2,

    p^h ≤ Φ_(2A)(2)/D ≤ c_m^(-1) Φ_(2A)(2)/A².

There is NO lacunarity, comparable-prime separation, fixed-support assumption, or constraint on powers of two and prime exponents. This extends the [mixed-support argument](fermat-mixed-prime-primitive-jacobi-kernel.md) and [uniform two-prime argument](fermat-uniform-two-prime-jacobi-kernel.md). The compactness proof in §§2–4 gives existence, and the finite relation-refinement algorithm in §5 proves effectivity, although no numerical c_m or useful complexity bound is claimed. The result is an upper-tail restriction on genuine owners, not arbitrary square-owner exclusion or fixed-shift squarefree infinitude.

## 1. Exact signature and the completion statement

Write A=2^s∏_{i=1}^k r_i^{j_i} with r_1<...<r_k distinct odd primes, k≤m, s≥0 and j_i≥1. Let P=∏r_i. For each subset I⊆{1,...,k}, set d_I=∏_{i∈I} r_i. An empty product is 1. The Möbius product is

    M=Φ_(2A)(2)=∏_{d|P} (2^(A/d)+1)^μ(d).

As proved in the preceding mixed-support note (§§1,6), LTE shows that each nonnative prime factor of M must be the largest odd support prime, and occurs to exact depth one. Indeed all but its own primary rank exponent must attain the full exponent; two deficient rank primes cancel in the double Möbius difference, and a smaller nonnative prime cannot have an order divisible by a larger support prime. Every native q has ord_q(2)=2A, so q≥2A+1. Granville, [Primitive prime factors in second-order linear recurrence sequences](https://arxiv.org/abs/1212.6306), Theorem 3, applied to x_n=2^n−1 (b=3,c=−2), gives a native odd-valuation prime for 2A>6. Thus ord_D(2)=2A and, if D<A², D has at most one native prime and at most one nonnative prime, so ω(D)≤2. The case k=0 has no nonnative odd prime; finitely many small A cause no issue.

For integers v odd and gcd(v,P)=1, define G_L(v) for L≥3 as sign cos(πv/L); for L=1 take G_1=1; for L=2 take G_2=+1 on v≡1 mod4 and −1 on v≡3 mod4. These are exactly the interval-sign products in the Lenstra–Granville Jacobi identity used in §1 of the [mixed-support note](fermat-mixed-prime-primitive-jacobi-kernel.md). Thus the Jacobi signature for x_n=2^n−1, n inverse to v modulo 2A, is the product over d|P of G_(A/d)(v). Values are ±1 on the permitted positions.

For a fixed odd integer t>1 coprime to 2A, the polynomial P_t(X)=1+X+...+X^(t−1) and the ratio x_(tn)/x_n give the exact correlation
    S(A,t)=∑_{v mod 2A, gcd(v,2A)=1} ∏_{d|P} G_(A/d)(v)G_(A/d)(tv).

Replacing v by an inverse exponent or tv only permutes the permitted positions. When q∤t for every q|D, the CRT/Weil completion from §§5–6 of the mixed-support note gives

    |S(A,t)|≤2^k (t−1)^ω(D) √D.

Inclusion-exclusion uses the 2^k cosets 2^d<2^(2d)> of exponent positions divisible by d|P within the odd exponents. Complete each coset using the orthogonal characters trivial on its subgroup in (Z/DZ)^×. The CRT separates the full-group character sums; over each prime q, P_t has distinct nonzero roots because q∤t, and product with any multiplicative character of X cannot be a perfect power of the required order (a simple nonzero root of P_t remains). The Weil bound (t−1)√q therefore applies. This is exactly the earlier completion, including possible nonnative q.

## 2. Rational polyhedral autocorrelation lemma

Let F be a real function on the standard torus T^h=(R/Z)^h, piecewise constant on finitely many rational polytopes, F²=1 almost everywhere. There is a positive integer J such that the autocorrelation

    C_F(t)=∫_{T^h} F(x) F(t x) dx

is a polynomial in 1/t of degree≤h on the positive integer progression t≡1 mod J (including t=1). Thus it cannot vanish for every t>1 in that progression; among ANY h+1 distinct t>1 therein at least one has nonzero autocorrelation. J may be replaced by any multiple.

Proof: subdivide a fundamental unit cube into finitely many rational full-dimensional polytopes on which F is constant, ignoring boundaries of measure zero. Take J a common denominator of all vertices of these polytopes (including faces). For an integer Fourier vector l and a face R of dimension e, consider I_R(t,l)=∫_R exp(−2πi t l·x) dvol_e(x). We prove it is a polynomial in 1/t of degree≤e along t≡1 mod J, by induction on e.

If l is perpendicular to the tangent space of R (including e=0), the integral is the e-volume times exp(−2πi t l·a) at a rational vertex a. This equals the same phase at t=1 because J a is integral, hence a constant. If not, choose a constant vector w tangent to R with l·w≠0. In its affine Euclidean volume, apply the divergence theorem to the tangent field w exp(−2πi t l·x). It gives

    I_R(t,l) = (−2πi t l·w)^(-1) ∑_{Q facet of R} (w·n_Q) I_Q(t,l),

where n_Q is the outward unit normal within the affine span of R. The induction gives the claim. This also handles frequencies lying on any number of exceptional normal hyperplanes; no generic-frequency hypothesis is used.

It follows by summing over full-dimensional cells that Fhat(tl) is a polynomial in 1/t of degree≤h for each fixed l. Fourier Parseval yields

    C_F(t)=∑_{l∈Z^h} Fhat(tl) Fhat(−l).

For each positive integer t, the series is absolutely convergent by Cauchy–Schwarz, since l↦tl is injective and F∈L². To avoid exchanging an uncontrolled infinite sum of coefficients, choose h+1 distinct t_j in the prescribed progression. Polynomial interpolation expresses Fhat(tl) as a finite linear combination of Fhat(t_j l), with Lagrange weights depending only on 1/t, not l. Sum these h+1 absolutely convergent Parseval series. This proves that C_F itself is a polynomial in 1/t of degree≤h, including t=1. Because C_F(1)=1, it is not the zero polynomial. At most h distinct real roots, proving the result. For h=0 the function on a point has constant C_F=1.

More generally let F be the restriction of a rational-polyhedral sign function on a finite-dimensional standard torus to a finite union of rational translates of connected subtori. Give those components arbitrary fixed nonnegative weights summing to one, using normalized Haar measure on each. Assume F²=1 almost everywhere on each component and its restricted function is rational-polyhedral in torus coordinates. Take J also divisible by the denominators of the translating points. Then t≡1 mod J acts on each component x_0+H_0 as x_0+y↦x_0+ty. Parameterize H_0 by a torus using an integral basis matrix; pulling back rational polytopes yields finitely many rational polytopes in the parameter cube. The preceding argument applies to each component, with one common J, and the weighted average of the correlation polynomials has degree at most the ambient dimension and value 1 at t=1. Hence the same nonvanishing conclusion holds.

## 3. Limit of the actual exponent measures

Suppose the asserted lower bound does not hold for some m. There is a sequence A_j, D_j with D_j/A_j²→0. Necessarily A_j→∞ along a subsequence, since D_j≥1 and bounded A gives finitely many values. Pass to a subsequence with a fixed k≤m, and label support primes in increasing order. By a further diagonal extraction, each support prime sequence either is a fixed prime or tends to infinity. Define P_0 as the product of the fixed support primes (P_0=1 if there are none); it is fixed. For each of the 2^k subset labels I, also pass to a subsequence on which the integer rank L_I=A_j/d_I either is a fixed positive integer or tends to infinity. This uses only finitely many labels.

The exact sum S(A_j,t), divided by A_j, differs by o(1) from the sum over v odd prime to P_0, with the same normalization and sign product, for each fixed admissible t. Indeed at most A_j/r odd positions are multiples of a particular unbounded prime r, and the sum of their proportions tends to zero. In a term removed from the exact sum cosine signs at a zero may be assigned any value of modulus≤1. This change affects only those removed positions. In what follows cosine sign at a boundary may always be assigned ±1.

For a fixed residue class a modulo 2P_0 with gcd(a,2P_0)=1, consider uniform v≡a mod 2P_0 in 0≤v<2A_j. There are A_j/P_0 such positions. In the torus T^N of dimension N=2^k indexed by subset labels, put

    z_j(v)_I=d_I v/(2A_j) mod1.

For any l∈Z^N let U_j(l)=∑_I l_I d_I. Finite geometric sum gives the exact Fourier coefficient (using positive sign convention)

    E exp(2πi l·z_j)=exp(2πi a U_j(l)/(2A_j)) 
                       × 1_{A_j/P_0 | U_j(l)}.

For each l the possible values are 0 or one of finitely many 2P_0-th roots of unity. Simultaneously for all l, by countable diagonal extraction fix whether divisibility holds eventually and, when true, fix the residue U_j(l)/(A_j/P_0) mod 2P_0. The resulting subgroup Λ of Z^N on which divisibility holds eventually is closed under addition and subtraction. On Λ the stabilized phase is a homomorphism into the 2P_0-torsion subgroup of R/Z. Extend it to a character l↦l·z_a on Z^N using Smith normal form (in particular z_a may be chosen rational, since the specified phases are rational). Let H⊆T^N be the annihilator of Λ. Haar measure on z_a+H has precisely the stabilized Fourier coefficients. Trigonometric polynomials are uniformly dense in continuous functions on T^N, so the actual exponent measures converge weakly to this Haar coset measure. This works simultaneously for the finitely many a. Since Λ is an integer lattice of finite rank, Smith normal form decomposes H into finitely many components, each a rational translate of its connected subtorus. Thus every measure obtained is a finite mixture of rational connected coset Haar measures.

## 4. Sign continuity, including small finite ranks

The signature product on these tori is a single common sign function F. In each coordinate I, use sign cos(2π z_I), except if the fixed rank L_I=1 use the constant 1, and if L_I=2 use sign sin(2π z_I). The latter is exactly G_2(v) for z=v/4 at odd v. Set arbitrary ±1 values at boundaries. Hence the correlation sum over the relaxed set gcd(v,2P_0)=1 is exactly the evaluation of F(z_j(v))F(t z_j(v)) up to the already bounded deleted positions.

If L_I→∞, its coordinate marginal converges to uniform Haar on the circle: the geometric progression of z_I at v≡a mod 2P_0 has order L_I/gcd(L_I,P_0)→∞. In particular neither any sign boundary nor its preimage by fixed multiplication t has positive limiting measure. If L_I is a fixed rank, then all its odd prime factors belong to P_0 eventually, so these v are automatically coprime to L_I. If L_I≥3, the cosine cannot vanish there: cos(π v/L_I)=0 implies 2v≡L_I mod 2L_I and thus L_I=2 for coprime v. For L_I=1 the sign is constant; L_I=2 the sine is nonzero at odd v. The same applies to t v if gcd(t,2A_j)=1 eventually. Thus in every case the correlation function F(z)F(tz) is bounded and its discontinuity set has zero limiting measure, for any fixed t eventually admissible. Weak convergence implies convergence of its integral. On a connected component any coordinate constant in the support is either away from its sign boundary or is one of the explicitly modified small-rank coordinates, so F restricts to a rational-polyhedral sign function of the connected torus parameters. In particular F²=1 there. No generic-position assumption is needed.

Choose now J an even positive integer divisible by P_0, the denominators of all rational component translations, and the finitely many pulled-back rational polytope vertex denominators for F on all components. For every fixed t≡1 mod J, we have gcd(t,2A_j)=1 for all sufficiently large j: fixed primes divide J and all unbounded primes eventually exceed t. Likewise q∤t for every q|D_j eventually since a native q≥2A_j+1 and a nonnative q is a support prime. For all such t we have the exact limit

    lim_j S(A_j,t)/A_j =
      (1/P_0) ∑_{a mod 2P_0, gcd(a,2P_0)=1} ∫ F(z) F(tz) dμ_a(z).

The right-hand side is φ(P_0)/P_0 times the normalized mixture autocorrelation in §2. Therefore it is a polynomial in 1/t along this progression of degree≤N, and its value at t=1 is φ(P_0)/P_0>0. There is some fixed t>1 in the progression with nonzero limiting value.

But D_j<A_j² eventually, and the exact completion bound in §1 gives for this fixed t

    |S(A_j,t)|/A_j ≤ 2^k(t−1)² √(D_j/A_j²) → 0.

Contradiction. There can be no sequence with D/A²→0. The infimum over all A with at most m distinct odd prime factors is therefore positive, proving the theorem. Every actual even-depth prime p is absent from D, and p^h D divides M, giving the consequence.


## 5. Effectivity via a finite relation-refinement tree

The compactness proof in §§2–4 establishes the result without explicit constants. In fact an effective (potentially extremely inefficient) positive c_m follows by the following finite-search replacement for that diagonal argument. No complexity bound is claimed.

Fix k≤m and choose one of the finitely many possible label patterns indicating which L_I have value 1, which have value 2, and which have value ≥3. This fixes the rational-polyhedral sign function F on T^N exactly as in §4, independently of the input A. Treat the value at every boundary as a specified sign, e.g. +1 for cosine zero; these assignments never affect an exact permitted row. The algorithm constructs a rooted tree of states, beginning with no fixed support primes and no Fourier relations. A state records:
- a subset of labels of support primes fixed to concrete prime values, hence a specified P_0;
- a subgroup Λ⊆Z^N given by finitely many generators, with a specified homomorphism h:Λ→Z/(2P_0), representing U(l)/(A/P_0) modulo 2P_0 whenever l∈Λ.

All actual inputs A represented by a state satisfy these asserted primes and relations. No assumption is made that other relations fail. Inconsistent homomorphism data are rejected using integer linear algebra. Each state determines the rational Haar coset models μ_a of §3 (phase a h(l) modulo 2P_0). The actual uniform residue-class exponent measure is supported on the corresponding model coset for each a, since its phase is exact for every asserted relation. In particular the projection onto a coordinate that is finite in the model is supported on that same finite set for the actual measure too. All model components and their rational translating points can be computed by Smith normal form.

For each state choose a common positive even J as in §4, divisible by P_0, fixing all rational component translations and divisible by the vertex denominators of the sign-cell polytopes in their torus parameters. Boundary coordinates that are constant on a component use the specified sign on that component, which is a rational-polyhedral function; therefore §2 applies even if a model includes components that are not realized by any actual input. Among N+1 distinct t>1 in the progression t≡1 mod J, at least one model mixture autocorrelation is nonzero. Compute these correlations exactly: the integrand takes values ±1 on rational polytopes on a rational component-parameter cube, whose volumes are rational and computable by triangulation. Choose such t, and write

    c = |(1/P_0)∑_a ∫ F(z)F(tz) dμ_a(z)| > 0.

Choose a bound R>max(t, 8m/c). For any input having an as yet unfixed support prime ≤R, create a child state specifying one such prime and its label, with P_0 enlarged. There are finitely many choices. Reset the relation subgroup to zero in that child (this is safe because forgetting asserted relations only enlarges the represented input set). For the remaining inputs all unfixed primes exceed R, so deleting the extra non-coprime positions costs ≤m/R<c/8 in S(A,t)/A. The chosen t is coprime to 2A because t≡1 mod2P_0. If 2A+1≤t then A is bounded by the state constant t and gives a positive trivial bound D/A²≥1/t². Otherwise every native q|D is >t, and the potential nonnative q divides P and is coprime to t.

Next find finitely many Fourier frequencies sufficient to approximate the model correlation to c/8 on every one of these residue classes whenever its exact moments match the model at those frequencies. Here are details that avoid any uniform-discontinuity assumption. For a coordinate with finite projection in the model, replace its sign function (constant, cosine sign, or sine sign) by a continuous periodic piecewise-linear function of modulus≤1 taking the exact prescribed sign on all the finite projected points. The finite set of possible projections is rational and effective; t fixes each projected point since it fixes rational component translations and the connected projection is trivial. Both the model and the actual exponent measure, being supported on its coset, are exact for this replacement. For a coordinate with continuous projection in the model, that projection is uniform Haar on the circle, because it is a nontrivial homomorphism image of the connected torus. Replace its sign by a continuous periodic piecewise-linear function equal to the original except within bands of rational width ε around its rational jump points. Choose also a continuous rational piecewise-linear majorant (between 0 and 1, equal to 1 on the bands, supported in slightly larger bands) for the indicator of the replacement region. For the t-dilated coordinate use the same replacements composed with multiplication by t; the model marginal is again uniform. Modulus of the product error is bounded pointwise by twice the sum of these majorants, denoted W, on both actual and model cosets. The model integral of W is O(Nε), so choose ε rational small enough to make its contribution <c/100 (or smaller after accounting for the finite mixture). The product Q of the continuous replacement functions at z and tz is itself continuous periodic. Treat the finitely many residue-class models separately if desired.

Uniformly approximate Q and W by multivariate trigonometric polynomials using a product Fejér convolution. The replacement functions are explicitly Lipschitz, so the usual elementary uniform Fejér estimate from the modulus of continuity gives an effective degree bound for error <c/100. For example split the convolution into a box of sufficiently small radius (use the Lipschitz bound there), and its complement (use the explicit Fejér-kernel tail bound). This gives a finite Fourier frequency cube. If real and model measures match on that cube, their integrals of these approximating polynomials match exactly, and their integrals of Q and W differ by at most twice the uniform approximation errors. Combining these bounds with the model integral of W and the pointwise error bound shows that the normalized mixture of actual correlations differs from the model mixture by <c/4. Constants c/100 can be decreased beforehand to guarantee this for all finite mixtures; the mixture weight is at most 1. Thus after the <c/8 coprimality deletion we have |S(A,t)|/A≥c/2.

If any frequency l in the chosen cube fails to match the model, it must be outside Λ and satisfy the additional exact relation A/P_0 | U(l). For a frequency already in Λ its phase matches identically; for one outside Λ the model moment is zero, and the actual nonzero moment reveals just this relation, with phase residue h(l) mod2P_0 taking one of finitely many values. Create children enlarging Λ to Λ+Z l and recording all consistent phase choices. For any input with such a mismatch it is covered by at least one child state. For inputs with no such mismatch and no small unfixed prime, the above estimate is established at this state. Combining with §1 gives, whenever D<A² and 2A+1>t,
    D/A² ≥ c²/[4·4^k (t−1)^4].
Use also the trivial bound if A≤3, 2A+1≤t or D≥A².

This defines a finitely branching constructive tree even if some states represent no inputs: the rational sign function, rational Haar model, polynomial autocorrelation and approximations are defined in every consistent state, so its steps always terminate. There is no infinite path. Along a path the fixed prime subset can enlarge at most k times. Once fixed, every remaining child step strictly increases the subgroup Λ of Z^N. Such an infinite ascending chain is impossible: its union is a subgroup of finitely generated free abelian group Z^N and is finitely generated; all of its generators lie in some finite stage, forcing stabilization. Therefore by König's lemma the full finitely branching tree is finite, and its recursive enumeration terminates. Take the minimum of all the positive rational state bounds (including 1/t² and small-A bounds) over all finitely many pattern trees and k≤m. This is an algorithmically obtainable positive c_m, though the tree may be too large for practical calculation. This proof of effectivity uses no uniform estimate on the coefficients of the limit rational subtori and no need to pre-specify an enormous universal t.

## Scope

The proof uses a rational-polyhedral Fourier autocorrelation lemma and compactness of finite-dimensional exponent measures, so it handles arbitrary simultaneous growth or near relations between an arbitrary fixed number of odd prime ranks. It does not assert uniformity as the number of odd prime ranks grows without bound or a practical numerical constant, an actual exclusion for moderate isolated square factors, or a proof of squarefree infinitude.
