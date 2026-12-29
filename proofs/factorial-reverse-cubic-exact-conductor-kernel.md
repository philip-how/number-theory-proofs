# Exact conductor Picard kernel of the reverse factorial cubic

AI-assisted partial theorem, 29 December 2026. We use the [exact reverse cubic fundamental unit theorem](factorial-reverse-cubic-exact-fundamental-unit.md): the only nonclassical input in that theorem is the separately named effective Ridout statement, with the interpretation qualification given there. Conditional on that unit conclusion, the present computation is elementary local and global ideal theory; no Diophantine approximation is used below.

Fix a positive integer c, take n sufficiently large, and write n! = R U³ with R positive cube-free. Let θ be a root of the irreducible cubic

    F(Z)=Z³+3c R U Z+2c²R,  disc F=−108 c³R²(n!+c).

Put K=Q(θ), A=Z[θ], O=O_K. The exact unit theorem identifies a fundamental unit ε=1+3Uθ/(2c) belonging to A, and hence

    A^×=O^×.

We compute the full conductor kernel up to a bounded group at the finitely many primes dividing 6c. In what follows C_m denotes a cyclic group of order m (C_1 is trivial).

## 1. Good internal primes

Let ℓ≤n with ℓ∤6c. Set r=v_ℓ(n!) mod 3 in {0,1,2} and u=floor(v_ℓ(n!)/3). Since n!+c is an ℓ-unit, the polynomial discriminant has valuation 2r. If r=0, the discriminant is a unit and A_ℓ=O_ℓ.

If r=1, the polynomial is Eisenstein at ℓ, yielding a totally ramified cubic field. As ℓ≠3, ramification is tame, so the maximal local discriminant has valuation 2. The polynomial discriminant also has valuation 2; hence A_ℓ=O_ℓ.

If r=2, the Newton polygon of F has a single slope −2/3: its constant has valuation 2, its linear term has valuation r+u≥2, and it is monic. Every root has valuation 2/3 in the normalized rational ℓ-adic valuation. The denominator 3 forces every irreducible factor over Q_ℓ to have degree divisible by 3, so F is irreducible over Q_ℓ, and its field is totally and tamely ramified of degree three. The maximal discriminant has valuation 2 while the polynomial discriminant has valuation 4. Thus the local index is exactly ℓ.

Write P for the unique local maximal ideal, with residue field F_ℓ. The integral θ has P-valuation 2. Since ℓO_ℓ=P³, the subring Z_ℓ+P² has index ℓ: modulo P² its image is precisely the prime residue field of order ℓ, whereas O_ℓ/P² has order ℓ². The inclusion A_ℓ⊂Z_ℓ+P² and equality of indices give the exact local order

    A_ℓ=Z_ℓ+P².

Its conductor is P², because this ideal lies in A_ℓ, whereas P is not contained in A_ℓ. Reduction of units modulo P is surjective from both rings, and Z_ℓ supplies every residue unit. After removing a rational unit, the quotient is

    O_ℓ^× / A_ℓ^× = (1+P)/(1+P²) ≅ P/P² ≅ C_ℓ.

The middle equality is the induced group isomorphism, since A_ℓ^×∩(1+P)=1+P². Thus good internal primes contribute a nontrivial conductor kernel exactly when r=2, and in that case the contribution is cyclic of order ℓ.

## 2. Good exterior primes

Let p>n divide n!+c to depth h≥1. Then p∤6cRU. The local computation in the [reverse cubic index note](factorial-reverse-cubic-elementary-index-gap.md) gives a double root r_0=−c/U mod p and the distinct simple root −2r_0. The coprime linear and quadratic factors lift by Hensel. Since their resultant is a unit, the corresponding local algebra is Q_p × L with L quadratic étale, and the polynomial order decomposes into its maximal first factor Z_p and a quadratic order.

Put j=floor(h/2). For odd p, the maximal quadratic étale discriminant has valuation 0 for even h and 1 for odd h (the quadratic defining discriminant has valuation h); hence the index of the quadratic order in O_L is exactly p^j. Every rank-two Z_p-order containing 1 in L has the form Z_p+p^j O_L for a unique j≥0: choose a Z_p-basis 1,ω of O_L and project onto its rank-one quotient by Z_p. Thus

    A_p=Z_p × (Z_p+p^j O_L).

For j=0 it is maximal. For j≥1 the quadratic conductor is p^j O_L, and the local unit quotient is

    C_p^loc = O_L^× / (Z_p+p^jO_L)^×
            = O_L^× / [Z_p^× (1+p^j O_L)].

The second equality follows by reducing an order unit modulo p^jO_L. We give the exact cyclic structure:

* If h is even and L split, C_p^loc ≅ (Z/p^j Z)^× ≅ C_{p^(j−1)(p−1)}, by the ratio of the two coordinates modulo p^j.
* If h is even and L unramified quadratic, its residue factor is F_{p²}^×/F_p^× ≅ C_{p+1}. The pro-p factor, by the p-adic logarithm on 1+pO_L, is pO_L/(pZ_p+p^jO_L) ≅ C_{p^(j−1)}. The two orders are coprime, so C_p^loc ≅ C_{p^(j−1)(p+1)}.
* If h is odd, L is ramified quadratic and its residue field is F_p. Write O_L=Z_p⊕Z_pπ with π²=p times a unit of Z_p. The logarithm on 1+πO_L is an isomorphism to πO_L for p>3, since the ramification index is 2<p−1. The unit quotient has trivial residue factor and equals πO_L/(pZ_p+p^jO_L) ≅ C_{p^j}.

For even h write χ_p=1 for split L and χ_p=−1 for the unramified quadratic field. The factor is C_{p^(j−1)(p−χ_p)}. All formulas include arbitrary depths, and even h=2 yields exactly C_{p−χ_p}.

For completeness, at fixed bad primes ℓ|6c the local polynomial discriminant exponent stays bounded as n→∞: v_ℓ(R)≤2 and v_ℓ(n!+c)=v_ℓ(c) eventually. The index is therefore bounded; if it is ℓ^a then ℓ^aO_ℓ⊂A_ℓ, so the local unit quotient has order at most |O_ℓ/ℓ^aO_ℓ|=ℓ^(3a), also bounded. At all other exterior primes not dividing the row the polynomial discriminant is a unit.

## 3. Global exact sequence and asymptotic size

For the conductor f of A in O, the usual order class group exact sequence identifies the kernel of the surjection Pic(A)→Cl(O) with the quotient

    [(O/f)^× / (A/f)^×] / image(O^×).

Here the global unit image is trivial since A^×=O^×. Chinese remainder decomposition over rational primes in the conductor therefore gives a canonical isomorphism

    ker(Pic(A)→Cl(O))
      ≅ B_n × ∏_{ℓ≤n, ℓ∤6c, v_ℓ(n!)≡2 mod3} C_ℓ
            × ∏_{p>n, h_p≥2} C_p^loc,                       (1)

where B_n is the product of the fixed bad-prime factors, of bounded order depending only on c. Each p factor is as in Section 2; no prime-to-3 or squarefree assumption is imposed.

The logarithmic size of the good internal product has the explicit asymptotic

    Σ_{ℓ≤n, ℓ∤6c, v_ℓ(n!)≡2 mod3} log ℓ
      = (κ+o(1)) n,
    κ = Σ_{k≥1, k≡2 mod3} (1/k−1/(k+1))
      = (1/2)log 3 − π/(6 sqrt 3).

Indeed fix K0 first. For each integer k≤K0, sufficiently large n has n/(k+1)>sqrt n. Thus primes in (n/(k+1),n/k] have factorial valuation k. The prime number theorem supplies the term (1/k−1/(k+1))n in each such interval; excluding the fixed primes has bounded cost. All remaining primes ℓ≤n/(K0+1) contribute at most O(n/K0) by Chebyshev, and the tail of the numerical series is O(1/K0). Let K0→∞ after n→∞. The identity for κ follows by expanding the convergent integral ∫_0^1 x/(1+x+x²) dx = Σ_{j≥0}(1/(3j+2)−1/(3j+3)), then evaluating it.

In particular for an actual *singleton* exterior repeated prime p of depth exactly two and every other exterior prime of depth at most one,

    h(A)/h(O)
      = |B_n| (p−χ_p) exp((κ+o(1))n),

with the exact factorization in (1). If there is no exterior repeated prime, the external factor is absent. The entire internal contribution and the exterior p−χ_p contribution survive separately as actual subgroups of Pic(A); no quotient by a global unit can remove them.

This is an exact class-group structural consequence of the fundamental-unit result. It does not yield an upper bound contradicting (1); arbitrary exterior repeated primes remain possible, and fixed-shift squarefree infinitude remains open.