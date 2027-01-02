# Actual exponential-height square owner cannot be a fixed radical of sparse S-unit expressions

2 January 2027, AI-assisted partial result. This is an algebraic-radical extension of the fixed-alphabet sparse-digit obstruction, for genuine isolated actual square owners. It is not a moving-coefficient radical theorem.

**Theorem.** Fix integers b≥2, c≠0, K≥1, M≥1, a finite integer coefficient alphabet A, and δ,C>0. Only finitely many n admit a prime p with
    p²|b^n+c,     b^n+c≠0,     p≥b^(δn),
    p^K=Σ_{i=1}^m a_i b^{e_i},  m≤M, a_i∈A, 0≤e_i≤Cn.
The same holds for p^K multiplied by any rational S-unit of height O(n), on the right or left, and for a fixed Laurent polynomial in any bounded-dimensional tuple of rational S-units of heights O(n), for fixed S containing primes dividing b and any coefficient denominators. Thus even a fixed perfect-power radical of a bounded-term fixed sparse formula cannot produce an exponential-height actual square owner. A bounded set of K values may also vary by finite subsequence. The theorem does not allow subexponentially moving scalar denominators outside S or arbitrary algebraic root formulas.

## 1. Reduction to a fixed torus coset and squarefree binomial

Assume infinitely many n violate the statement. Pass to an infinite subsequence with fixed coefficient tuple and term count; for the general S-unit Laurent-expression variant the polynomial is fixed from the outset. Include b^n as a separate S-unit coordinate, and include a varying S-unit multiplier if present. The tuples have coordinate heights O(n). Choose a connected algebraic subtorus translate W of minimal dimension containing infinitely many of them, as in the fixed-alphabet sparse-digit argument. Translate by a rational tuple x_* in this subsequence and use a fixed monomial isomorphism from a split torus of dimension d≥1 onto the connected subtorus. The resulting rational S-unit coordinates v have max_i h(v_i)≤C_1 n. Every proper connected subtorus translate in this torus intersects the selected infinite sequence in only finitely many indices, by minimality. Disconnected subgroups are split into finitely many connected cosets.

The original expressions restrict to fixed Laurent polynomials over Q:
    F(v)=x_{*,0} v^α+c=b^n+c,
    P(v)=p^K
or, in the S-unit multiplier variant, P(v)=p^K times a rational S-unit. Here α≠0 since b^n is unbounded. The Laurent binomial F is squarefree: choose α_j≠0, and its logarithmic derivative α_j x_{*,0}U^α is a Laurent unit. This fact is independent of rational irreducibility.

## 2. An irreducible factor carrying the actual owner valuation

Factor the nonzero Laurent polynomial P over Q as a Laurent unit times a product of irreducibles with positive integer multiplicities:
    P(U)=C U^γ Π_{j=1}^t H_j(U)^{m_j}.
Enlarge S (still fixed and finite) to include numerator and denominator primes of C and all coefficient denominators of these factors. All evaluated factors are nonzero and S-integral; the Laurent unit has zero valuation outside S. For sufficiently large n the owner p is outside S. Then
    K = Σ_j m_j v_p(H_j(v)).
The right hand side is a sum of nonnegative integers, since in the multiplier variant its S-unit factor has no p-adic valuation. By passing to an infinite subsequence, choose a single fixed factor H=H_j and a fixed integer e=v_p(H(v))≥1. Necessarily 1≤e≤K (indeed e≤K/m_j). At every prime ℓ outside S distinct from p, all these H_j evaluations have valuation zero, because P(v) has valuation zero there and the summands are nonnegative. Therefore on the chosen subsequence
    H(v)=s(v) p^e,
where s(v)∈Q^× is a rational S-unit. This exact S-unit factorization is why fixed coefficients and the absence of arbitrary moving non-S-unit multipliers matter.

Use the outside-S gcd theorem of Corvaja–Zannier–Levin, stated as Theorem 1.13(a) in Levin and Wang, “Greatest common divisors of analytic functions and Nevanlinna theory on algebraic tori,” https://www.degruyterbrill.com/document/doi/10.1515/crelle-2019-0033/html . For coprime fixed Laurent polynomials, its upper bound is ε max h(v) outside a finite union of proper algebraic subgroup translates; clear Laurent monomials and use the ordinary polynomial statement as in the fixed-alphabet argument. The minimal coset construction makes each such exceptional translate intersect the subsequence only finitely. A Laurent unit can be treated directly since it cannot have positive valuation outside S.

Since p divides both H(v) and F(v), if H and F were coprime their outside-S gcd would have logarithm ≥log p≥δn log b, contrary to the theorem with ε C_1<δ log b. Thus H divides F in the Laurent ring, by irreducibility. If e=1, the exact evaluated factorization F=H·(F/H), together with actual p²|F(v), implies that p also divides (F/H)(v). The two fixed Laurent polynomials H and F/H are coprime because F is squarefree. Enlarge S for their fixed coefficient denominators and use the same gcd theorem and minimal coset avoidance; this gives the same contradiction. Hence e≥2.

## 3. Univariate binomial factor and Siegel finiteness

Write α=g α_0 with g≥1 and α_0 a primitive integer character. Extend α_0 to an integer character basis of the torus, so w=U^α_0 is one coordinate. In these coordinates F=x_{*,0}w^g+c is a fixed univariate polynomial. Its irreducible factors in Q[w] have nonzero constants and are squarefree. They remain irreducible in the multivariate Laurent polynomial ring over Q: adjoining independent transcendental variables preserves irreducibility by Gauss' lemma, and inverting coordinate monomials introduces no new nonunit factors of any factor having nonzero constant in w. Therefore the chosen irreducible H, which divides F, is associated to a fixed nonconstant univariate polynomial h(w)∈Q[w], with h(0)≠0 and simple roots. The association is a fixed Laurent unit (a rational constant times a character monomial), whose evaluations are S-units after a finite enlargement of S. Thus
    h(w(v))=p^e s_n,      s_n∈O_{Q,S}^×,
with w(v) itself a rational S-unit.

The quotient of the rational S-unit group by its e-th powers is finite (the group is finitely generated, including ±1). Pass to a subsequence with s_n=s_0 t_n^e for one fixed S-unit class representative s_0 and t_n rational S-units. We obtain rational points
    y^e = h(w)/s_0,       y=p t_n∈O_{Q,S},   w,w^(-1)∈O_{Q,S}.
The affine curve with w invertible is smooth: simultaneous vanishing of the derivatives of Y^e−h(W)/s_0 would require Y=0 and a repeated root of h, impossible. It is geometrically irreducible, for instance at any simple nonzero complex root ρ of h the defining binomial Y^e−h(W)/s_0 is Eisenstein over the DVR C[W]_(W−ρ). Its smooth projective model has e distinct geometric points above w=0 (since h(0)/s_0≠0, characteristic zero, and the equation is smooth there), and at least one point above w=∞. These points are removed by requiring w,1/w regular on the affine curve. Thus the open curve has at least e+1≥3 geometric points at infinity. Siegel's theorem on integral points implies finitely many such rational S-integral points. In particular the w coordinates take finitely many values. For each finite w value, h(w) is a fixed nonzero rational number and its primes outside S form a finite set; the identity h(w)=p^e s_n would force p among them. This contradicts p≥b^(δn)→∞.

This contradiction proves the theorem. All uses of Siegel and gcd bounds are ineffective finiteness statements. The actual depth-two condition is used precisely to rule out e=1, while e≥2 is eliminated through the radical S-unit curve with three or more geometric punctures.

## 4. Scope

The fixed Laurent polynomial and rational S-unit scalar assumptions ensure the exact identity h(w)=p^e times an S-unit, rather than a small arbitrary integer factor. For moving coefficients of subexponential height, a factor could instead contain moving primes in the coefficient contents; this proof does not remove them in the e≥2 branch. Nor does it handle p^K as an arbitrary ratio of two sparse expressions with a denominator carrying non-S-unit primes: the exact no-other-primes implication may fail. Those remain open extensions. No general arbitrary large owner rarity or fixed-shift squarefree-infinitude theorem is claimed.
