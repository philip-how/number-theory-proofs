# Uniform quadratic odd kernels for moving Lucas sequences with bounded prime support

28 December 2026. Let b,c be coprime integers with b>0, Δ=b²+4c>0 and c≡2 mod4, and write α,β for the two roots of X²−bX−c. Let x_n=(α^n−β^n)/(α−β) be the corresponding Lucas sequence, x_0=0,x_1=1. The parameters b,c may vary. For every index n≥3 with at most m distinct odd prime divisors, the odd-valuation kernel of Φ_n(α,β) is ≫_m n², effectively and uniformly in the parameters. Sections 1–4 prove the even-index case; §5 completes odd indices. For each fixed m≥0, there is an effectively computable positive κ_m, independent of b,c, such that, whenever A is a positive integer with at most m distinct odd prime factors, the odd-valuation kernel D of the even-index homogeneous cyclotomic factor

    M=Φ_(2A)(α,β)

satisfies D≥κ_m A². Every actual p|M of even exact depth h≥2 therefore obeys p^h≤κ_m^(-1) M/A². This generalizes the [uniform bounded-support base-2 result](fermat-uniform-bounded-support-polyhedral-jacobi.md) to arbitrary moving Lucas sequences in the stated class, including nonsplit prime factors. It is a genuine high-owner restriction only, not a general squarefree-infinitude theorem.

## 1. Local factors are split or nonsplit tori

Since b>0 and Δ>0, α>0 and |β|<α; αβ=−c is a nonzero even integer and b is odd. Put A=2^s∏r_i^{j_i}, P=∏r_i, with k≤m distinct odd primes. From the homogeneous cyclotomic identity,

    M= ∏_{d|P} (α^(A/d)+β^(A/d))^μ(d).

All factors α^L+β^L are positive integers, by symmetry and |β|<α, and odd: their recurrence has initial values 2,b and c even. At any odd q|c, the roots reduce to 0 and b mod q, and the plus factor is nonzero. At any odd q|Δ, the roots reduce to the same nonzero b/2, so α^L+β^L reduces to 2(b/2)^L≠0. Thus no q dividing 2cΔ divides M.

For q∤2cΔ the roots are distinct units in the split algebra or the unramified quadratic extension of Q_q, and in the residue field let u=α/β. If split then u∈F_q^×, if nonsplit then u^q=u^(-1) and u lies in the cyclic norm-one torus T_q(F_q) of order q+1. Let e=ord(u). A contact q|α^L+β^L occurs precisely when e|2L but e∤L. The 2-part of e in any of the factors is therefore 2^(s+1), and all odd exponents at most those in A. The ordinary lifting relation in the split or unramified quadratic local field is

    v_q(α^(Lr)+β^(Lr)) = v_q(α^L+β^L) + v_q(r)

when r is odd and e|2L,e∤L. It follows directly from LTE on the unit ratio (the local valuation is normalized by v_q(q)=1). Apply the differences indexed by the odd primes r_i in the Möbius quotient. If at least two odd primary exponents of e are deficient, the double difference of these additive lifting increments is zero. If exactly one exponent is deficient, the remaining difference is v_q(r_i), which can be nonzero only for q=r_i and then has value one. If that prime q is not the largest r_i, e would contain a larger odd prime r_l>q and could not divide q−1 or q+1 (an odd r_l>q is at least q+2). So the only possible nonnative prime is the largest odd support prime, to exact depth one. All native primes have e=2A and q≥2A−1.

Granville, [Primitive prime factors in second-order linear recurrence sequences](https://arxiv.org/abs/1212.6306), Theorem 3, applies under exactly the stated hypotheses and ensures an odd-valuation primitive factor of x_(2A) when 2A>6. It has order 2A and its valuation in M equals the valuation in x_(2A), since no smaller-index factor contains it. Therefore the product torus element u=(u_q) over odd-valuation primes q|D has order 2A. If D<A², at most one native plus at most one nonnative prime occurs, i.e. ω(D)≤2, because (2A−1)²>A² for A>1. Small A may be covered by D≥1.

## 2. The same exact inverse-signature correlation

The Jacobi reciprocity formula in Granville, Corollary 6.2 (final, even-index case), for gcd(n,2A)=1, expresses (M/x_n) purely in terms of 2A and its inverse-exponent residue v with nv≡1 mod2A. In particular it is independent of b,c and equals the formula for b=3,c=−2 (α=2,β=1). For every odd n≥3, x_n≡3 mod4: the recurrence gives x_2≡b, x_3≡1+2≡3, and inductively x_(2j)≡b, x_(2j+1)≡3 for j≥1. Thus quadratic reciprocity changes the preceding symbol to (x_n/M) by a factor (−1)^((M−1)/2) independent of the odd n≥3. The same holds in base 2. As gcd(x_n,M)=1 for n prime to 2A (the rank of every divisor of M has 2-part≥2), replacing M by D in the denominator leaves symbols unchanged. We may always choose a large positive odd representative n≥3 of an exponent class.

Consequently the exact correlation product of symbols at tn and n equals the base-2 signature correlation, with both constant reciprocity signs cancelling, for every integer t>1 with t≡1 mod4 and gcd(t,2A)=1. All notations G_L and the sum S(A,t) are precisely those in §1 of the [bounded-support proof](fermat-uniform-bounded-support-polyhedral-jacobi.md): it is the sum of the sign products at v and tv over v coprime to 2A (possibly permuting v by t). Those signs depend only on A and t, not b,c.

For t≡1 mod4 let k_t=(t−1)/2, an even integer, and define the inversion-invariant Laurent polynomial
    T_t(z) = z^(-k_t)(1+z+...+z^(t−1)) = ∑_{j=−k_t}^{k_t} z^j.

At every local prime q, the quotient of actual recurrence values satisfies
    x_(tn)/x_n = (αβ)^(k_t n) T_t(u_q^n) mod q.
The prefactor is a nonzero square in F_q because k_t is even. In the nonsplit case T_t(u_q^n) is F_q-valued by inversion symmetry. Thus the correlation is exactly the sum of the function z↦∏_{q|D}χ_q(T_t(z_q)) along the primitive odd exponents of the product-torus element u, where χ_q is the quadratic character on F_q extended by zero. There is no dependence on scalar multipliers or the odd representative n. The base-2 sign lower estimates apply unchanged.

## 3. Complete local Weil estimates, including the nonsplit case

Assume t>1, t≡1 mod4, q∤t. For a split torus F_q^× and an arbitrary group character ψ, the sum
    ∑_{z∈F_q^×} ψ(z) χ_q(T_t(z))
has magnitude at most (t+1)√q by the usual multiplicative Weil bound, since the numerator 1+...+z^(t−1) has t−1 simple nonzero roots and the Laurent monomial at 0 can be absorbed in ψ. The possible trivial ψ term at zero is harmless. No nonprincipal requirement on ψ is needed.

For a nonsplit torus let η∈F_(q²) with η²=δ a nonsquare in F_q. The map
    z=(x+η)/(x−η)
is a bijection from P¹(F_q) onto the norm-one torus (finite x maps to z≠1, infinity to z=1). For finite x put
    R_t(X)=∑_{j=−k_t}^{k_t} (X+η)^(k_t+j)(X−η)^(k_t−j).
Conjugation η↦−η exchanges j with −j, hence R_t∈F_q[X]. It has degree t−1 with leading coefficient t. Each root is the unique preimage of a nontrivial t-th root of unity under the indicated Möbius transformation over an algebraic closure. These t−1 preimages are distinct, finite and avoid ±η (at each of ±η exactly one nonzero term survives). Thus R_t is squarefree and coprime to X²−δ. The identity
    T_t((x+η)/(x−η))=R_t(x)/(x²−δ)^(k_t)
is exact.

For any character ψ of the norm-one torus, ψ((x+η)/(x−η)) equals ψ((x−η)^(q−1)), the value at x−η of a multiplicative character of F_(q²)^×. The denominator character χ_q((x²−δ)^(-k_t)) is likewise a character of x−η via the norm F_(q²)→F_q. Write R_t=t∏f_j with distinct monic irreducible f_j, choose a root ρ_j of each in F_(q^deg f_j). The numerator χ_q(R_t(x)) is the constant χ_q(t) times a product χ_q(Norm(x−ρ_j)); each factor is a nonprincipal multiplicative character of the corresponding residue field because its norm map is surjective. (Fixed signs when evaluating the monic linear polynomial X−x do not affect absolute sums.)

By the polynomial-ring Chinese remainder theorem, their product with the character in the quadratic factor X²−δ is, up to a constant of modulus one, the value on the degree-one monic polynomial X−x of a single Dirichlet character modulo
    (X²−δ) · ∏ f_j,
of total degree t+1. This Dirichlet character is nonprincipal since at least one f_j exists and all the numerator factors are nonprincipal; the quadratic factor is independent of them. Nonunit evaluations, including any zero of R_t, have character value zero as required. The standard Weil bound for a nontrivial polynomial-ring Dirichlet L-function, also when imprimitive, gives magnitude at most t√q for the coefficient of the first-degree term, which is the sum over all finite x. See Roditty-Gershon, [Square-full polynomials in short intervals and in arithmetic progressions](https://d-nb.info/1125075147/34), §3.2, equations (3.11)–(3.12). Adding the single infinity contribution costs at most 1. Therefore
    |∑_{z∈T_q(F_q)} ψ(z) χ_q(T_t(z))|≤(t+1)√q.
This argument uses the degree-one coefficient bound over F_q itself, not an incorrectly identified character sum over F_(q²).

Complete the primitive odd-exponent subset in the finite product of split and nonsplit tori by exactly the same inclusion-exclusion and subgroup character orthogonality as in the base-2 proof: it is a signed sum of the 2^k cosets u^d<u^(2d)>, d|P. Each full-product sum separates over the factors; the local result above bounds every group character term. Hence
    |S(A,t)| ≤ 2^k (t+1)^ω(D) √D.

## 4. Uniform effective conclusion

Use §§2–5 of the base-2 polyhedral proof with an extra condition 4|J in the chosen progression t≡1 mod J (allowed because any multiple of a polytope vertex denominator is valid). That argument depends only on the exponent grids and yields a finitely branching effective relation-refinement tree. At a terminal estimate state there is a fixed t>1 with t≡1 mod4 giving |S(A,t)|≥a A, a>0 depending only on the state, not on b,c. As before exclude small support primes by adding them to the fixed subset if t might divide them; all other support primes exceed t. If A is bounded by t+1 then use D≥1 for a uniform trivial positive ratio bound. Otherwise every native q≥2A−1 exceeds t, and a nonnative q is a support prime coprime to t. Thus the hypotheses of §3 hold. With D<A² we have ω(D)≤2, and
    D/A² ≥ a²/[4^k (t+1)^4].
Take the finite effective state minimum over k≤m, covering also the trivial branches D≥A² and 2A≤6. The resulting κ_m is positive and independent of b,c as asserted.

Even though the torus signature bound now covers moving Lucas parameters and either local residue type, the theorem excludes only repeated owners near the extreme high-factor tail. It neither excludes an arbitrary squared prime nor resolves the squarefree-infinitude cases.

## 5. Odd indices and the complete bounded-support Lucas statement

In fact the same conclusion holds at odd indices, so for the entire indicated Lucas class, the odd-valuation kernel D_n of Φ_n(α,β) satisfies D_n≫_m n² whenever n has at most m distinct odd prime factors (n≥3). The effectively computable constant is uniform in b,c and n. The even case above accounts for a factor four in n²; all bounded indices may be treated by D_n≥1.

Write n=A odd and P=∏_{q|A}q. The homogeneous cyclotomic factor is now
    M=∏_{d|P} (α^(A/d)−β^(A/d))^μ(d)
     =∏_{d|P} x_(A/d)^μ(d),
provided A>1 (the α−β factors cancel). All x_j are odd and primes q|c never divide them. At q∤2cΔ the unit-ratio rank e divides q±1 as before, and the same LTE/difference argument, now using minus in place of plus, shows that any nonnative q must equal the largest support prime and has exact depth one. For q|Δ (q odd), x_j≡j(b/2)^(j−1) mod q, so the ordinary rank is q. In the local splitting field the roots are units and the ratio u≡1 has valuation v_q(u−1)≥1/2. For q≥5 this exceeds 1/(q−1), so binomial lifting gives v_q(x_j)=v_q(j) for every j. For q=3 the first tripling could be exceptional at equality 1/2, but u^3−1 has valuation strictly greater than 1/2 (all binomial terms have valuation >1/2). Subsequent triplings lift by exactly one, giving v_q(x_j)=v_q(x_q)+v_q(j/q) for j divisible by q, and zero otherwise. These statements also hold when the local root field is split; valuations are normalized v_q(q)=1. Thus the cyclotomic Möbius difference at q|Δ vanishes unless A is a power of q, and when A=q^a with a≥2 it equals one. The case A=q≥5 has valuation one, and A=3 is a bounded exception. In particular q|Δ can contribute at most one nonnative prime, already the largest support prime. Granville's Theorem 3 ensures an odd native factor away from Δ when A>6. Native q satisfy A|q±1, q odd, so q>A for odd A>1 (q=A−1 is even and q=A cannot satisfy the divisibility). Thus D<A² implies at most one native and one nonnative prime.

For odd index A, Granville Corollary 6.2 with an odd representative j≥3 of the invertible exponent class gives (x_j/M)=(-1)^{N(A,v)} with v=j^(-1) mod A, because all additional exponents involving j−1 are even, including the Jacobi factor in the prime-power case. As explained immediately below that corollary in the source, N(A,v) modulo two is the sum ∑_{L|A,L≥3} μ(A/L) floor(2v/L). Hence the exact sign product is over d|P of sign sin(2π d v/A), with the factor identically 1 when A/d=1. No cosine or L=2 modification is needed. For any t≡1 mod4 coprime to A, the correlation has exactly this product at v and tv, summed over v units modulo A. Its polyhedral lower bound and effective constants follow from the same proofs as §§2–5 of the base-2 note, with the following elementary replacements:
- uniform v ranges over 0,...,A−1 rather than odd positions mod2A, fixed residue classes are a mod P_0 with gcd(a,P_0)=1, and we use torus coordinates z_I=d_I v/A;
- the Fourier coefficient is exp(2πi a U(l)/A) times 1_{A/P_0|U(l)}; its nonzero phase is a P_0-th root of unity, so the rational coset and exact relation-refinement constructions are identical;
- sign sin(2π z) has rational boundaries at 0 and 1/2, and no mass there on a fixed coprime rank L≥3 odd; if L diverges its marginal is uniform. The same convolution and rational polyhedral argument works and J may again be chosen divisible by 4P_0.

In the upper estimate, at primes q∤2cΔ we again use the split or norm-one torus with u of order dividing A, and t≡1 mod4 makes the scalar (αβ)^{k_t j} a square. If q|Δ contributes, then necessarily A is a power of q and q divides none of j,t. On these units x_(tj)/x_j≡t(b/2)^{(t−1)j} mod q, whose quadratic character is simply the constant χ_q(t), independent of the exponent, because t is odd. Remove this factor from the completed product (it has modulus one), leaving exactly the native primes in this case. Otherwise retain all q as in §3. The product-torus element has order A from the native factor. Inclusion-exclusion over units modulo A now uses the 2^k subgroups <u^d>, d|P, since there is no odd-position restriction. The same character orthogonality and §3 complete bounds apply, giving the upper bound 2^k(t+1)^2√D when D<A². Choose t as in the finite refinement states, exclude the bounded A≤t+1 and small support cases as before; all relevant q∤t. Comparing upper and lower yields D≫_m A² with effective constants. This proves the stated complete bounded-support Lucas odd-kernel bound.
