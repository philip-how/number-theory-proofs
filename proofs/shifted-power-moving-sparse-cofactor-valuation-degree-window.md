# Moving sparse cofactors of actual exponential-height square owners: valuation-degree window

2 January 2027. AI-assisted extension of the sparse-factor torus obstruction to moving small coefficients and arbitrary fixed rational S-unit formulas. This concerns the actual cofactor after removing one prime square, with no ordinary/native order premise.

**Theorem.** Fix integers b≥2 and c≠0 for which the set of primes ℓ dividing c but not b is nonempty. Put
    g=gcd_{ℓ|c, ℓ∤b} v_ℓ(c)≥1.
Fix δ>0, C>0, a finite set S of primes, and a bound M on the number of terms in each of two sums. Suppose p is an actual square owner p²|N=b^n+c>0 and let m=N/p². Then only finitely many n can satisfy
    b^(δn) ≤ p ≤ b^((1/(2g)−δ)n)
while the actual m is a quotient of two sums of at most M rational S-unit inputs of heights ≤Cn, each multiplied by a rational coefficient of height o(n) (uniformly over the finite term menu). The denominator must evaluate nonzero. In particular this covers arbitrary bounded rational arithmetic formulas in finitely many rational S-unit inputs of heights O(n) and slow rational/integer coefficients of height o(n). The theorem applies to b=2,c=3 with g=1, throughout any fixed interior exponential owner-height window [δn,(1/2−δ)n] in base-2 logarithms. No assertion at arbitrary subexponential p or at the endpoint 1/(2g) is made.

## 1. Inputs and fast-coordinate separation

The outside-S moving gcd theorem used here is Grieve–Wang, “Greatest common divisors with moving targets and consequences for linear recurrence sequences,” arXiv:1902.09109, Theorem 3.1, https://arxiv.org/pdf/1902.09109 (precise statement checked). The moving slow/fast proof and elementary uniform fixed-degree factor-height argument are given in [the moving sparse owner note](shifted-power-exponential-squareowner-moving-sparse-escape.md). We recall their key properties to make every use explicit. The gcd theorem for coprime moving polynomials of fixed positive degrees and coefficient heights o(max coordinate height) gives either arbitrarily small relative outside-S gcd along an infinite subsequence, or a finite union of proper algebraic subgroups translated by moving points of sublinear height.

Assume infinite counterexamples and enlarge S to contain primes dividing b. Normalize all prime-valuation columns for the fixed-dimensional tuple of rational S-unit inputs (including b^n) by n, and pass to a subsequence of simultaneous limits. The integer rows annihilating every limit column form a saturated lattice, whose basis extends to a unimodular integer row basis. Absorb the corresponding slow monomial coordinates of heights o(n), and their fixed signs, into coefficients. The remaining fast coordinates z have max height Θ(n) and for every fixed nonzero integer character η,
    h(z^η)/n has a positive limit.
This excludes all small-translating proper subgroup exceptions, even along any infinite subsequence. A further fixed unimodular monomial coordinate change preserves this property. Original coefficient heights are o(n), so all resulting collected coefficient heights are o(n); supports and degrees are uniformly bounded.

The actual binomial becomes F_n=A_n z^α+c, with α fixed nonzero and A_n a rational S-unit of height o(n); real signs may be fixed by subsequence. Write α=g0 α_0 with g0≥1 and α_0 primitive, extend α_0 to a character basis, and use w=z^α_0 as one fast coordinate. Thus F_n(w)=A_n w^g0+c and at the actual tuples
    A_n w^g0=b^n.
We may take all coordinates positive by absorbing fixed signs. In particular
    log w=(n log b)/g0+o(n),
and w is a rational S-unit whose denominator has logarithm o(n). Indeed for each prime ℓ in the fixed S, g0 v_ℓ(w)=n v_ℓ(b)−v_ℓ(A_n), and v_ℓ(A_n)=o(n). If ℓ|b then v_ℓ(w)>0 eventually, while if ℓ∤b then v_ℓ(w)=o(n).

Multiply F_n by a rational scalar s_n of height o(n) clearing denominators and making it a primitive integral polynomial f_n(W). It is squarefree, with no zero root. The actual value is f_n(w)=s_n N. Likewise convert the two sparse expressions for m to ordinary primitive integral polynomials in the fast coordinates by clearing Laurent monomials and rational scalars, and cancel their primitive integer gcd over Q. Call the resulting coprime polys A'_n,B'_n. Their degrees are bounded and coefficients have heights o(n). At the fast tuples,
    A'_n(z)/B'_n(z)=t_n u_n m,
where h(t_n)=o(n), u_n is a rational S-unit. Here u_n accounts for cleared Laurent monomials, and t_n for scalar denominators/content; cancellation changes neither quotient nor actual equality. The values are nonzero and S-integral.

For completeness, all factor coefficients of these moving primitive integral polynomials have heights o(n): for a fixed maximum individual degree D, the substitution Z_i→T^((D+1)^(i−1)) injects every coefficient into a distinct monomial in bounded univariate degree. Integer factors specialize to integer factors, whose leading coefficients divide that of the product. Cauchy's root bound and expansion into roots bound each factor coefficient by a fixed power of the product coefficient norm exp(o(n)), hence exp(o(n)). This applies to all factorizations below. Positive degree sequences can be restricted to a subsequence on which each such degree is fixed, as required by the moving gcd theorem; if one polynomial is constant and integral primitive it is ±1 and its gcd has no positive outside-S valuation.

## 2. Degree and outside-S height of a binomial factor

Let H_n(W) be any primitive integral irreducible factor of f_n, normalized up to sign. Every root ρ satisfies A_n ρ^g0=−c. At any fixed prime ℓ|c, ℓ∤b, all algebraic conjugates have the same valuation v_ℓ(ρ)=(v_ℓ(c)−v_ℓ(A_n))/g0. The actual identity A_n w^g0=b^n and w rational imply v_ℓ(A_n) is divisible by g0. Taking the ℓ-adic valuation of the rational norm of ρ therefore shows g0 divides deg(H_n)·v_ℓ(c). This for all such ℓ implies
    deg(H_n)≥g0/g.
More precisely g0/gcd(g0,g) divides the degree, which is even stronger when g∤g0. This argument avoids assuming the moving rational binomial irreducible or its slow coefficient free of ℓ-adic factors.

Since H_n is integral primitive, its leading coefficient has absolute value at least 1, and all coefficients have height o(n), while w is positive exponential with log w=(n log b)/g0+o(n). The leading term dominates the sum of all lower terms by an exponential ratio, so
    log |H_n(w)| ≥ (n/g) log b−o(n).

We need the same lower bound on the *outside-S* valuation mass of the nonzero value H_n(w). For every fixed prime ℓ, the standard fixed-argument p-adic logarithm theorem gives v_ℓ(b^n+c)=O_{b,c,ℓ}(log(2n)) if ℓ∤bc: apply Yu's p-adic linear forms estimate to b^n/(-c)−1 (nonzero) for fixed rational arguments at the fixed prime, or equivalently use the fixed-prime two-logarithm estimate. This fixed-prime consequence follows e.g. from Kunrui Yu, “Linear forms in p-adic logarithms. II,” https://www.numdam.org/article/CM_1990__74_1_15_0.pdf (the unrestricted Kummer-form estimate), and the standard later refinements. In multiplicatively dependent cases write b=d^u, |c|=d^v with d≥2, integers u,v≥0 and u>0, so for large n LTE on d^(un−v)±1 gives the same logarithmic bound (and c=±1 handled by LTE). If ℓ|b, the valuation is eventually v_ℓ(c), and if ℓ|c but ℓ∤b it is zero. Thus for all fixed ℓ, v_ℓ(N)=o(n).

Write f_n=H_n J_n in Z[W]. As w has denominator of log-height o(n), evaluations of any bounded-degree integral polynomial have v_ℓ at least −o(n) at each fixed ℓ. Therefore for ℓ∈S,
    v_ℓ(H_n(w))=v_ℓ(s_n)+v_ℓ(N)−v_ℓ(J_n(w))≤o(n).
Since H_n(w) is S-integral, outside-S valuations are nonnegative, and rational factorization gives exactly
    Σ_{ℓ∉S} v_ℓ(H_n(w)) log ℓ
      = log |H_n(w)|−Σ_{ℓ∈S}v_ℓ(H_n(w)) log ℓ
      ≥ (n/g) log b−o(n).                                  (1)
The above valuation estimates are uniform along the subsequence because degrees and the finite S are fixed.

## 3. The actual removed-square dividend forces a coprime large gcd

The owner prime p≥b^(δn) is outside S eventually, and no slow rational scalar numerator or denominator is divisible by p eventually. Denote h=v_p(N)≥2. Since f_n(w)=s_n N and v_p(s_n)=0, some irreducible factor H_n of f_n has v_p(H_n(w))≥1. Its complement J_n=f_n/H_n is coprime to H_n because f_n is squarefree. They remain coprime in the full polynomial ring in the fast coordinates (w is now a coordinate). If v_p(J_n(w))>0 on infinitely many n, their outside-S gcd is ≥log p, which contradicts the moving gcd theorem: both have slow coefficient heights as in §1, the degree sequences can be fixed positive on a subsequence (constant complement is ±1), and the non-small-character property excludes its exceptional alternative. Thus on the infinite candidate subsequence we may discard finitely many n and assume
    v_p(H_n(w))=h.

Similarly if v_p(B'_n(z))>0 on infinitely many n, the quotient relation and p-unit scalar give v_p(A'_n(z))−v_p(B'_n(z))=v_p(m)=h−2≥0. Their coprime gcd is therefore ≥log p, again impossible. Hence eventually v_p(B'_n(z))=0 and v_p(A'_n(z))=h−2. In particular H_n cannot divide A'_n over Q: H_n is primitive integral and irreducible (also in the full ring in all fast coordinates), so such a polynomial division would make A'_n=H_n K_n with K_n integral by Gauss, forcing v_p(A'_n(z))≥h, contradiction. Thus H_n and A'_n are coprime.

For any rational prime ℓ outside S, all polynomial evaluations here are integral at ℓ. Because f_n=H_n J_n and f_n(w)=s_n N,
    v_ℓ(H_n(w)) ≤ v_ℓ(N)+v_ℓ(s_n).
The actual m=N/p² gives v_ℓ(m)=v_ℓ(N)−2·1_{ℓ=p}. Its quotient representation and v_ℓ(B'_n(z))≥0 give
    v_ℓ(A'_n(z)) ≥ v_ℓ(m)+v_ℓ(t_n).
Combining and allowing signs of the slow scalar valuations,
    min(v_ℓ(H_n(w)),v_ℓ(A'_n(z)))
      ≥ v_ℓ(H_n(w))−2·1_{ℓ=p}−max(0,v_ℓ(s_n))−max(0,−v_ℓ(t_n)).
The sum of the scalar error terms weighted by log ℓ is at most h(s_n)+h(t_n)=o(n). With (1) the outside-S logarithmic gcd of these coprime polynomial values is therefore
    ≥ (n/g) log b −2 log p−o(n)
    ≥ 2δ n log b−o(n).
This is linear positive mass by the assumed upper owner-height cutoff. If A'_n is constant ±1, the lower bound already contradicts its zero outside-S valuation. Otherwise fix its degree and that of H_n along a subsequence and apply the moving gcd theorem once more with ε sufficiently small. Every fast nonzero character retains linear height, so only its small-gcd alternative can hold, contradicting the displayed lower bound. Thus no infinite candidate sequence exists, proving the theorem.

## 4. Scope and uniform coefficient-cost interpretation

This result removes an actual sparse-cofactor shape for a substantial exponential owner-height window, even when the owner p itself has no compressed representation. The lower bound on p is needed for the two moving-gcd exclusions localizing the entire p-depth to one factor and eliminating a denominator p-valuation. The upper bound is needed because the cofactor removes p² from the factor of minimal possible degree. Neither bound is relaxed here. For c with a prime ℓ∤b occurring to exact exponent one, g=1 and the protected window reaches arbitrarily close to the maximum possible exponent 1/2, while keeping a fixed positive distance. If all primes of c divide b, the degree argument supplies no g and the theorem is not asserted.

As with the owner theorem, for fixed shape bounds there is an ineffective uniform ε_0>0 such that every such cofactor profile at all large n must have some coefficient of height ≥ε_0 n: otherwise diagonalize a counterexample sequence with all normalized coefficient heights tending to zero. This does not prove that every actual cofactor admits a short expression, and no generic singleton-owner or #1102 closure is claimed.
