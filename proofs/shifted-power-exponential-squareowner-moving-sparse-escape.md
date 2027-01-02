# Moving sparse signed-digit escape of exponential-height actual square owners

2 January 2027. AI-assisted partial result. Allows arbitrary subexponential moving coefficients using an outside-S moving gcd theorem.

**Theorem.** Fix integers b≥2, c≠0, an integer M≥1, constants δ,C>0 and a function ω(n)→0 with ω(n)≥0. There are only finitely many n for which an actual prime-square owner p obeys

    p² | b^n+c,    b^n+c≠0,    p≥b^(δn),
    p=Σ_{i=1}^m a_i(n)b^{e_i(n)},   m≤M,
    a_i(n)∈Z, |a_i(n)|≤exp(ω(n)n),    0≤e_i(n)≤Cn.

The entire tuple of coefficients and exponents may vary arbitrarily; in particular this permits coefficients polynomial in n and arbitrary spacings. For every fixed M, an exponential-height actual owner cannot be compressed into at most M blocks each of sublinear binary (or fixed-base) length. This is not an unrestricted high-owner exclusion.

## 1. Input: moving outside-S gcd theorem

Use Nathan Grieve and Julie Tzu-Yueh Wang, “Greatest common divisors with moving targets and consequences for linear recurrence sequences,” Trans. Amer. Math. Soc., DOI 10.1090/tran/8220, arXiv:1902.09109, Theorem 3.1, https://arxiv.org/pdf/1902.09109 . See p. 11 of the arXiv version. For sequences of rational S-unit tuples u(n), two coprime moving polynomials f_n,g_n of fixed positive degrees whose projective coefficient heights are o(max_i h(u_i(n))), and any ε>0, either:

(i) the outside-S logarithmic gcd of their values is less than ε max_i h(u_i(n)) along an infinite subsequence; or

(ii) the tuples lie in a finite union of proper algebraic subgroups translated by moving points of height o(max_i h(u_i(n))).

Part (i) denotes −Σ_{v∉S}log^- max(|f_n(u)|_v, |g_n(u)|_v), and needs no nonvanishing-at-origin condition. The theorem is the moving analogue of the usual Levin bound. The group alternative in (ii) implies that along an infinite subsequence a *fixed* nonzero integer character m has h(u(n)^m)=o(max_i h(u_i(n))); take a character vanishing on one of the finitely many proper subgroups (or on its identity component, then take a power to remove finite components), and evaluate on the small translating point. This consequence is all we use. Values over Q suffice.

## 2. Separate slow and fast monomial coordinates by an integer lattice basis

Suppose infinitely many n violate the claimed theorem, select one owner expression for each n, and pass to a subsequence with fixed number m of terms. Put E(n)=(n,e_1(n),…,e_m(n))∈Z^(m+1). By the height bound, pass to a further subsequence on which E(n)/n converges to v∈R^(m+1), v_0=1. Define the saturated relation lattice

    L={ℓ∈Z^(m+1): ℓ·v=0}.

Saturation follows immediately from torsion-freeness of R. A basis of any saturated sublattice of Z^(m+1) extends to a unimodular integer basis (Smith normal form). Use the basis rows as U∈GL_(m+1)(Z), with first rank L rows describing L. Write E'(n)=U E(n). The first coordinates have E'_j(n)=o(n); call them slow. The remaining d≥1 normalized limits β_j=lim E'_j(n)/n are linearly independent over Q: a nonzero integer relation among them would mean a nonzero combination of the complementary basis rows lies in L, contrary to the lattice basis. In particular every β_j is nonzero, and any fixed nonzero integer vector k∈Z^d has k·β≠0.

Using U^(-1) express all original b-power coordinates as Laurent monomials in the transformed ones. Absorb the slow coordinates b^{E'_j(n)} into rational coefficients; their logarithmic heights are o(n). Let z(n)=(b^{E'_j(n)}) over the fast coordinates. These are rational S-units for the fixed set S of infinity and primes dividing b. We have max_i h(z_i(n))=Θ(n), and for every fixed nonzero integer vector k,
    h(z(n)^k)/n → |k·β| log b>0.                    (1)
Thus the moving gcd theorem's alternative (ii) is impossible for the fast tuple, even on any infinite subsequence, by §1.

The two original expressions become moving rational Laurent polynomials
    F_n(z)=A_n z^α+c=b^n+c,
    P_n(z)=Σ_i a_i(n)·(slow monomial)_i · z^{γ_i}=p.
Here α,γ_i are fixed integer vectors and h(A_n)=o(n), A_n≠0. Also α≠0: if b^n involved only slow coordinates its exponent n would be o(n). Every coefficient of P_n after collecting equal monomials has logarithmic height o(n), because the number of terms is bounded and all individual coefficient heights are o(n). By further subsequence fix the monomial support of P_n (there are finitely many subsets); P_n does not vanish identically since its evaluated value p is positive.

For every n, F_n is squarefree in Q[Z_1^±1,…,Z_d^±1]. Indeed choose α_j≠0; its logarithmic derivative Z_j ∂F_n/∂Z_j=A_n α_j Z^α is a Laurent unit, so no repeated factor can divide F_n. This is true irrespective of whether the binomial splits rationally.

## 3. Uniform slow-height factorization and the depth-two gcd

To obtain ordinary integer polynomials, multiply each Laurent polynomial by a fixed monomial making the minimum exponent in each variable zero; this removes coordinate factors and its evaluation multiplies by an S-unit. The supports and degree bounds are fixed by §2. Clear rational denominators and divide by integer content to obtain primitive integer polynomials f_n,g_n. All scalar multipliers have rational height o(n): a common denominator is bounded by the product of the finitely many denominators, and content is at most the maximum absolute resulting coefficient. Their evaluations at z(n) have exactly the original p-adic valuations for the large prime p (eventually p is outside S and larger than every such numerator and denominator). Consequently
    v_p(f_n(z(n)))≥2,    v_p(g_n(z(n)))=1.
The polynomial f_n is squarefree, because it has no coordinate factors and the original Laurent polynomial is squarefree.

Let d_n be the primitive integer polynomial gcd of f_n,g_n over Q, with a fixed normalization of sign, and write f_n=d_n f_{1,n}, g_n=d_n g_{1,n} in Z[Z] by Gauss' lemma. Then f_{1,n},g_n are coprime, because f_n is squarefree. The resulting coefficient heights are still o(n). Here is an elementary justification avoiding any uniform hidden factor-height assumption: all total degrees are bounded by a fixed D; substitute Z_i=T^{(D+1)^{i−1}} for every polynomial and factor. This maps each coefficient injectively into a distinct univariate monomial (individual degrees ≤D); the univariate products remain exact and degrees bounded by a constant depending on D,d only. The primitive integer original polynomials have coefficient norms exp(o(n)) and hence the univariate ones do too. Any integer factor has leading coefficient dividing the nonzero leading coefficient of the product. Cauchy's elementary root bound bounds all roots of the product in modulus by 1+its coefficient norm. Expanding a factor in its roots therefore bounds all its coefficients by the product height times a fixed power of 1+that height and a fixed binomial constant, still exp(o(n)). Injectivity of the substitution gives the same bound for the original factors. This applies even when degrees drop, by using the same fixed maximum D. Thus all required moving factor coefficient heights are o(n).

At the prime p, evaluations of integer polynomials at rational S-unit tuples are p-integral since p∉S. Exact polynomial factorizations then give
    v_p(d_n(z(n)))≤v_p(g_n(z(n)))=1,
    v_p(f_{1,n}(z(n)))=v_p(f_n(z(n)))−v_p(d_n(z(n)))≥1.
All evaluations are nonzero by the original assumptions. Consequently the outside-S logarithmic gcd of f_{1,n}(z(n)),g_n(z(n)) is at least log p≥δ n log b. If one of f_{1,n},g_n is constant, then it is an integer of coefficient size exp(o(n)), so cannot have positive p-adic valuation at such a prime; this immediately contradicts the displayed inequalities. We may therefore pass to an infinite subsequence on which both degrees are fixed and positive (uniformly bounded). Their projective coefficient heights are o(n)=o(max_i h(z_i(n))), and they are coprime for every n, as required by Theorem 3.1.

Choose ε>0 so ε max_i h(z_i(n))<δ n log b for all sufficiently large n, possible by the uniform O(n) bound. Theorem 3.1(i) contradicts the actual gcd lower bound on any infinite subsequence. Its other alternative contradicts (1), as above. No infinite counterexample sequence exists. This proves the theorem for all fixed δ,C,M,b,c and ω(n) as stated.

## 4. Scope

For ordinary or signed binary digit compression with exponent support ≤Cn, the result says that an actual square owner p≥2^(δn) cannot have bounded many separated sublinear-length blocks. In particular a native coindex expression p=1+nΣ_{i≤M}A_i(n)2^{e_i(n)} with coefficients exp(o(n)) and exponent bounds O(n) is excluded whenever p is exponential in n; the polynomial prefactor n is absorbed into moving coefficients. This permits arbitrary unrelated moving exponents, unlike fixed-block residue arguments.

The theorem applies to the single actual owner, both native and ordinary, at every depth ≥2. It gives ineffective finiteness; no claim about arbitrary p with many dense blocks, or subexponential owner height, is inferred. It does not resolve #1102.
