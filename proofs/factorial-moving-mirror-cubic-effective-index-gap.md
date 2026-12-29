# Moving factorial mirror cubic: effective low-index obstruction

AI-assisted partial theorem, 29 December 2026. This extends the fixed dyadic mirror cubic obstruction to factorial rows, where the parameters and finite places vary. The sole deep input is the named effective number-field Subspace Theorem in the independently comparator-verified Sernau version of the Alpöge–Anonymous–Claude Lean results: [statement and verification](https://math.mit.edu/~drew/abc-lean/index.html), `schmidt_subspace_effective`, Theorems/Subspace.lean. The verification report checks the formal comparator; the identification of its formal height and local-norm definitions with the usual mathematical ones is a separate interpretation and has not been independently formalized here. These deductions are not themselves Lean-formalized.

## 1. Moving binary cubic

Fix a positive integer c and σ ∈ {−1,+1}. For sufficiently large n let S be the squarefree part in n! = S U², and define

    X = SU = sqrt(S n!), D = cS,
    F(Z) = Z³ + 3σD Z − 2DX.

Then X² + σD = S(n! + σc). Write 2DX = L M³ with L positive cube-free and M a positive integer. All prime divisors of L,M,D are at most n once n > 2c. Chebyshev's bound gives Σ_{ℓ≤n} log ℓ = O(n), so

    log S, log D, log L = O_c(n),
    log X = (1/2)n log n + O_c(n),
    log M = (1/3)log X + O_c(n).

For any prime ℓ ∈ (n/2,n] not dividing 2c, its factorial valuation is 1 and its valuations in S,X,D are all 1. Thus v_ℓ(2DX)=2. By Bertrand's postulate such a prime exists for all large n. Consequently L is not a rational cube, and α = L^(1/3) is irrational of degree 3. Its absolute logarithmic height is O(n). Below, factors exp(O_c(n)) are M^o(1).

For arbitrary integers A,B with B≠0 put

    G = |A³ + 3σD A B² − 2DX B³|.

For every fixed ε,γ>0, on all sufficiently large rows,

    G ≤ X^(2/3−ε)  ⇒  |B| > X^(5/9−γ).                         (1)

No owner hypothesis is needed for (1). In particular B=1 rules out integral roots of F for large n, so F is irreducible.

Proof. It suffices to consider 0<ε<2/3 and 0<γ<5/9, shrinking parameters otherwise. Set z=A/B. Since |F(z)|=G/|B|³=o(X), scaling by αM=(2DX)^(1/3) shows z/(αM)→1: the cubic dominates uniformly, with D/(αM)²=M^(−2+o(1)). The discriminant is negative for large n and the sole real root θ₀ satisfies

    θ₀ = αM − σD/(αM) + O(M^(−5+o(1))),
    |z−θ₀| ≪ M^(−2+o(1)) G/|B|³.

Indeed the cubic residual at the displayed approximation is exactly −σD³/(αM)³, and the derivative near the root is comparable to (αM)².

Use the integer vector x=(MA,M²B,B) and Λ=x₁−αx₂+(σD/α)x₃. Then

    |Λ| ≪ M^o(1) (|B| M^−4 + G/(|B|² M)).

The product of the three real forms Λ,x₂,x₃, multiplied by the product of coordinate absolute values at all rational primes ℓ≤n, is at most

    M^o(1) (|B|³ M^−5 + G M^−2).                              (2)

The other real factors have product M²|B|², and the finite product is at most M^−3 since M is supported on those primes. If (1) fails, |B|≤M^(5/3−3γ+o(1)) and G≤M^(2−3ε+o(1)); hence (2) is ≤M^−δ for fixed δ>0 depending on ε,γ.

## 2. Moving places and bounded-height hyperplanes

Take K=Q(α,ζ₃), the splitting field of Z³−L, of degree 6. The real cubic and the imaginary quadratic fields have intersection Q. The rank-six order Z[α,ζ₃] has basis α^i ζ₃^j for 0≤i≤2, 0≤j≤1. Its discriminant is the square of the cubic order discriminant times the cube of the quadratic order discriminant (the trace pairing is a tensor product). Therefore log |disc K|=O(log L+1)=O(n).

At each infinite place of K, select a root α_j=αζ₃^j whose image under that place's chosen embedding is the positive real α. This is possible because K splits the polynomial. Select the independent forms

    x₁−α_j x₂+(σD/α_j)x₃, x₂, x₃

there. At every finite place above a rational prime ℓ≤n, select coordinate forms. The union is an inventory of at most six forms: three first forms, plus three coordinates. Their absolute logarithmic heights, including an initial coordinate 1 as in the named theorem, are O_c(n). The sum of logarithms of norms of the finite places divided by [K:Q] is at most Σ_{ℓ≤n} log ℓ = O(n).

Divide the integer vector x by its positive coordinate gcd g to obtain primitive x'. Its rational projective height H₀=max_i |x_i'| satisfies

    M² ≤ H₀ ≤ M^(11/3+o(1))

under the exceptional bound on B, since g≤|B| while MA=(α+o(1))M²B up to the harmless relative error. Dividing by g multiplies the real and finite product (2) by (g_{≤n}/g)³≤1, where g_{≤n} denotes the part supported at primes ≤n. The local products for rational coordinates above a rational prime equal the rational factors raised to degree 6. The chosen infinite form values likewise replicate the real values with total degree as exponent, including the complex-place multiplicities. Normalizing by local max norms for x' now gives a product bounded by

    H₀^−18 M^(-6δ) = H_K(x')^−3 M^(-6δ),  H_K(x')=H₀^6.

The finite max norms of the primitive rational vector are all one. Fix t sufficiently large that this product is ≤H_K(x')^(−3−1/(t+1)).

Apply the named `schmidt_subspace_effective` with H=H_K(x'). Its threshold for log H divided by the field degree is a fixed constant depending only on dimension 3, degree 6, the inventory size (at most six), and t, times 1+O_c(n). But log H₀≥2log M ≍ n log n. Thus for sufficiently large n its exact hypotheses hold, and it supplies a nonzero y∈K³ with

    y · x'=0,  h(y)=O_c(n),

where h is absolute logarithmic projective height (constants may also depend on ε,γ). This bounded-hyperplane conclusion is what permits varying fields, coefficients and places. The ordinary fixed-field theorem alone would not suffice.

Normalize y by a nonzero coordinate so that this coordinate is 1. Then each coordinate has scalar logarithmic height O_c(n). The rational traces Tr_{K/Q}(y_i) are not all zero (the normalized coordinate has trace 6), and each has height O_c(n) by the height inequality for a sum of six conjugates. Taking traces of the exact relation and clearing denominators gives integers c₁,c₂,c₃, not all zero, with

    c₁ MA + c₂ M²B + c₃ B = 0,   |c_i|≤M^o(1).

If c₁=0 then c₂ M²+c₃=0 contradicts the size bound unless both vanish. Otherwise

    A/(MB) = −c₂/c₁ − c₃/(c₁M²).

The root estimates imply |α+c₂/c₁|≤M^(−min(2,1+3ε)+o(1)). But α is an irrational cube root of the integer L=M^o(1), so any rational of numerator and denominator M^o(1) differs from α by at least M^(-o(1)). Indeed cubing the rational and subtracting L gives a nonzero rational with denominator at most its denominator cubed, and the factor from the difference of cubes is of subpower size. Contradiction. This proves (1).

## 3. Actual exterior repeated primes and integral generators

Let θ be a root of F, E=Q(θ), and J=[O_E:Z[θ]]. The polynomial discriminant is

    −108D² S(n!+σc).

For any prime p>n dividing n!+σc, p is odd and coprime to 6D,X for large n. Mod p the cubic has double root σX and simple root −2σX, distinct since p∤3X. Hensel factorization yields a linear and a quadratic étale factor over Q_p. Their resultant is a unit; the polynomial and quadratic discriminants have the same valuation. At odd p the discriminant exponent of the maximal order of the quadratic étale factor is zero or one according to the parity of that valuation. Consequently

    v_p(J) = floor(v_p(n!+σc)/2).                              (3)

Write any nonrational integral ψ as (w+Aθ+Bθ²)/J with integer coefficients; J annihilates the lattice quotient. Comparing conjugate differences using the zero trace of θ gives the exact index form

    I(ψ) = [O_E:Z[ψ]] = |A³+3σDAB²−2DXB³|/J².                (4)

Indeed ψ_i−ψ_j=(θ_i−θ_j)(A−Bθ_l)/J for the remaining l, and ∏_l(A−Bθ_l) is the binary cubic.

For an actual exterior repeated prime p, if p∤I(ψ), then B≠0. For if B=0, the difference between the images of ψ at the simple and a double root is (A/J)(θ_i−θ_j). The roots differ by a p-adic unit and the two ψ-images are integral, so v_p(A)≥v_p(J). By (4), v_p(I)≥v_p(J)≥1, contradiction.

The three roots of F scaled by αM converge to the distinct cube roots of unity. Interpolation of the three conjugate values of ψ gives

    house(ψ) ≫ (|B|/J)(αM)² ≥ |B| X^(2/3−o(1))/J.

Combining with (1), for any fixed ε,γ>0, all sufficiently large n, and any integral generator ψ whose index is prime to an actual exterior repeated prime p,

    J² I(ψ) ≤ X^(2/3−ε)
       ⇒ |B|>X^(5/9−γ),   house(ψ)>X^(11/9−2γ)/J.

The last power absorbs the constant and subpower factors.

For exactly one exterior square prime p of exact valuation two, with every other exterior prime of valuation at most one, J=p exp(O_c(n)). To check the internal factors, once n is sufficiently large every prime dividing c has factorial valuation greater than its valuation in c, so the entire internal part of n!+σc is exactly c. The internal part of the polynomial discriminant is therefore at most 108c³ S³, and its logarithm is O_c(n). Since index squares divide the polynomial discriminant, the internal index bound follows from (3). After harmless loss in ε,γ the same conclusion holds with the hypothesis p²I(ψ)≤X^(2/3−ε) and house lower bound X^(11/9−3γ)/p.

This obstructs small-index, small-house generators in the actual factorial mirror cubic. It does not prove that such a generator exists for an arbitrary square owner, and does not resolve fixed-shift squarefree infinitude. Its dependence on the named effective theorem is explicit; no ordinary fixed-set Subspace Theorem is being extended without justification.
