# Arbitrary-degree compensated algebraic-height screens, at tame and true owner depth

December 30, 2026. This is the class-compensated counterpart of [the uncompensated tame polynomial census](actual-companion-source-algebraic-height.md) and [its true-depth logarithmic-form bound](actual-companion-true-depth-algebraic-height.md). The finite ideal-class cycle allows the whole owner power to be compensated at any depth without an exponent growing in the field degree. Unlike the [full-depth quadratic theorem](compensated-full-depth-quadratic-height.md), the degree is arbitrary and the counting bound uses the necessary tame congruence; it does not supersede that theorem's sharper quadratic norm counts or effective finite menus. There is no generic singleton exclusion.

## 1. A fixed class cycle

Fix positive odd c=s²c₀ with c₀ squarefree. In parity a=2^ε use E=Q(√−d), d=ac₀, η=a·2^m+s√−d, n=2m+ε. Its norm is a(2^n+c). At every actual odd owner p∤2c of depth h≥2, denote its unique oriented prime by 𝔭. Fix one finite menu of integral ideals J_C, one for each ideal class of E, with J_trivial=O_E. Let J_1 represent the inverse class of 𝔭 and choose ρ with (ρ)=𝔭 J_1, norm b₁p, b₁=N J_1. Exclude the finitely many p dividing the fixed class menu norms or fixed denominators below.

Let m_0 be the order of [J_1] in the class group. For 0≤r<m_0 choose the fixed menu representative J_r of [J_1]^r and a fixed generator β_r of the principal fractional ideal J_1^r/J_r, with β_0=1. Choose θ generating J_1^(m_0). For h=m_0 k+r, 0≤r<m_0, put
    β_h=θ^k β_r,       γ=ρ^(m_0)/θ,
    δ_r=ρ^r/β_r,       δ_h=ρ^h/β_h=γ^k δ_r .
Then (γ)=𝔭^(m_0), (δ_r)=𝔭^r J_r, and (δ_h)=𝔭^h J_r. The latter is precisely a compensated generator of the whole owner power as in the earlier compensated source theorems. Every β_h has a common fixed integral denominator from the finite β_r menu, since θ is integral. If b_r=N J_r, its complex magnitude is b₁^(h/2)/√b_r, and h_Weil(β_h)=O_c(h).

The compensated source S_h is the class of barη/barδ_h in local units modulo global units at 𝔭^h (this is the [s/V] congruence in the preceding compensated notes). It is well-defined even when η/δ_h has a fixed class denominator at primes outside the owner. At full owner depth it has the representative
    z₀=(-2s√−d)/barδ_h  mod 𝔭^h,                    (1)
because η≡0 mod 𝔭^h and barη=η−2s√−d. All factors are units at 𝔭 in (1). At tame depth put T=Tr(ρ)∈Z, with 0≠T and p∤T, |T|≤2√(b₁p). Indeed ρ vanishes at 𝔭 while barρ is a unit. Reducing (1) modulo 𝔭 gives
    z₁=(-2s√−d) barβ_h / T^h.                        (2)
A raw representative of the compensated source quotient differs by one of the fixed finite global units ζ.

## 2. Uniform count for arbitrary fixed polynomial degree

Fix D≥1. Suppose some raw representative of S_h modulo p (or at any larger modulus up to p^h) is a root of a nonzero integer polynomial F of degree ≤D, all coefficients of magnitude ≤K. For
    2≤K<X≤p≤Y<X²,     2≤h≤L,
the number of distinct such actual candidate primes p, across both parities and all depths in this range, is
    O_(c,D)( √Y K^(D+1) L² ).                           (3)
The fixed menus are absorbed in the constant. In particular the bound applies to true-depth profiles at h=2 and arbitrary fixed degree, even though its proof uses the necessary tame relation.

To prove (3), write F=Σ_(j=0)^D f_j U^j (zero leading coefficients allowed). If F(ζ z₁)≡0, clearing denominators in (2) gives a nonzero fixed-in-h polynomial marker in T,
    G_h(T)=M^D Σ_(j=0)^D f_j (ζ(-2s√−d)barβ_h)^j T^(h(D−j)).
Here choose one fixed positive integer M clearing the β_r denominator menu; the marker coefficients are algebraic integers and p∤M after excluding finitely many fixed primes. The distinct exponents h(D−j) show the polynomial is nonzero. If its value at the actual trace is nonzero, its rational absolute norm is a nonzero integer divisible by p. Both complex embeddings have absolute value at most exp(O_(c,D)(h logX)), since |T|≤C_c√Y, K<X, Y<X² and the powers β_h have logarithmic height O_c(h). Thus per fixed F,T,h,ζ and menu the norm has only O_(c,D)(h) different rational prime divisors ≥X. The number of traces is O_c(√Y), the coefficient menu O_D(K^(D+1)), and the depth sum O(L²), proving the nonzero-marker part.

If the marker vanishes exactly, the nonzero algebraic number ζ z₁ is an exact complex root of F, hence |z₁|≥(1+K)^(-1) by the reversed Cauchy root bound after removing zero roots. But
    |z₁|=(2s√d/√b_r) (√b₁/|T|)^h.
Since h≥2 this forces |T|=O_c(√K), uniformly over all h,F and menus. For each trace T, the imaginary-coordinate multiplier of ρ has fixed possible denominator two in the quadratic field and size O_c(√Y) by Nρ=b₁p. Each choice determines p uniquely through the norm. Therefore all zero markers together contribute only O_c(√Y √K), absorbed by (3). There is no discarded vanishing case.

For an ordinary actual p>X (ord_(p²)(2)=p ord_p(2)), at most one integer row in [X,2X] is hit. Thus taking Y=X^B with 1<B<2, K=X^κ and L=X^δ with
    B/2+(D+1)κ+2δ<1
gives density-one integer and prime exponent rows on which every such owner has compensated algebraic height >X^κ, in particular at its true modulus p^h. A fixed depth ceiling corresponds to δ=0 with a harmless constant ceiling factor. There is also a rank interpretation: for prime r∈[X,2X] and actual p≤(2X)^B with r|p−1, each candidate p can correspond to at most one r once X large, since p<X²; hence the same relative-density-one conclusion for these prime ranks. No upper bound on arbitrary large owner p is inferred.

## 3. True-depth high-height growth

At the entire owner modulus p^h, a p-primitive integer polynomial of degree ≤D and coefficient height ≤K annihilating the raw compensated source satisfies
    h ≤ C_(c,D) p log(2pK) log(2h).                    (4)
Here K≥2 and no auxiliary prime-height bound is imposed.

Indeed use (1) with δ_h=γ^k δ_r from the finite class cycle, so the actual raw representative at p^h is
    z=ζ(-2s√−d) barδ_r^(-1) barγ^(-k).
It is a unit at 𝔭, whose completion is Q_p. By the p-primitive Gauss-norm root argument and conjugate separation in the [true-depth uncompensated proof](actual-companion-true-depth-algebraic-height.md), there is a nearby algebraic root α of the given polynomial with v_p(z−α)≥h/D and h_Weil(α)=O_D(log(2K)). Either h≪_D log(2K)/log p (already sufficient), or the discriminant separation of its primitive minimal polynomial forces α∈Q_p by the same strict Krasner argument. There is no change to that argument, since it uses only the degree, coefficient height and the p-adic unit input. In the latter case α is also a p-unit. If z=α exactly as algebraic numbers, its complex absolute value is 2s√d/(p^(h/2)√b_r); the nonzero-root Cauchy bound forces log(1+K)≥(h/2)log p−O_c(1), sufficient for (4).

Otherwise apply the classical theorem of Kunrui Yu, *p-adic logarithmic forms and group varieties II*, Acta Arith. 89 (1999), Theorem 1 and its first-page consequence, https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf, to the nonzero multiplicative form
    ζ(-2s√−d) barδ_r^(-1) · barγ^(-k) · α^(-1) −1.
There are three algebraic unit factors at the selected place with exponent bounds O_c(h). The degree of E(α) is at most 2D, its selected completion Q_p. When p≡1 mod4 adjoin i (already in this completion), so degree at most 4D and local ramification/residue degrees still one. The absolute logarithmic heights of the first and second factors are O_c(log p), since r<m_0 is bounded independently of h, Nδ_r=b_r p^r, Nγ=p^(m_0), and the only denominators in the first factor come from inversion of an algebraic integer and fixed constants. The third factor has height O_D(log(2K)). Consequently Yu's p/(log p)^2 factor cancels the first two height factors up to constants and gives
    h/D ≤ v_p(z/α−1) ≪_(c,D) p log(2pK) log(2h).
This proves (4) including the preceding elementary alternatives. If p and h grow, the bound implies log K≫_(c,D) h/(p log(2h)) whenever h/(p log(2p)log(2h))→∞; for fixed actual p it gives the same exponential-in-h/log h lower bound as the uncompensated result, now for the whole compensated owner-power source independently of a chosen class annihilator.

These compensated statements use the genuine local cofactor source for a fixed finite ideal-class menu; outside the class-number-one natural cases they are not statements about an uncompensated product of the individual ideal generators. Neither the arbitrary-degree count nor the high-depth lower bound implies a generic isolated square-owner exclusion.

## 4. Several independent full-depth profiles force a low-degree common factor

This is a capacity consequence of the arbitrary-degree census, not a claim that actual sources have many short polynomial relations. Fix one raw representative z of the compensated source at the true modulus p^h (the following rank is about a *single* representative, not a union across different global units). Let r independent integer polynomials F_i of degree at most D and coefficient height ≤K all satisfy F_i(z)≡0 mod p^h. Take their primitive integer common gcd f of degree g, so g≤D+1−r. Each F_i=f Q_i with Q_i integral by Gauss's lemma, and the Q_i have gcd one over Q. The coefficients of f and every Q_i are O_D(K): the Mahler measure of a nonzero integer polynomial is at least one and multiplicative, bounded above here by √(D+1) K, and its coefficients are bounded by 2^D times Mahler measure. The constants do not depend on p,h.

If one Q_i is a nonzero constant, it is a p-unit whenever p>C_D K, so f(z) has depth at least h. Otherwise choose any nonzero Q_0 and a linear combination Q' of the Q_i with bounded integer coefficients, coprime to Q_0. Such a combination exists because each distinct irreducible factor of Q_0 fails to divide some Q_i; their divisibility conditions are at most D proper rational linear subspaces in the coefficient-combination space. In the grid {0,...,D}^r each such subspace removes at most (D+1)^(r−1) points, so there is a point outside their union. The resultant R=Res(Q_0,Q') is nonzero and
    |R| ≤ C_D K^(2(D−g))
by the Sylvester determinant, with constant or degree-zero cases included. If f(z) has valuation v<h, both Q_0(z) and Q'(z) are divisible by p^(h−v), hence so is R by the integral resultant Bézout identity. In particular whenever p>C_DK,
    v_p(f(z)) ≥ h−[2(D−g)log K+O_D(1)]/log p,          (5)
where f(z)=0 is interpreted as infinite depth. Use any p-adic lift of the residue z; the full-depth conclusion is independent of that lift. If p^h>C_DK^(2D), (5) forces g≥1 and v_p(f(z))≥1. If p>C_DK^(2(D−g)), it instead forces v_p(f(z))≥h. The gcd is primitive, including at p, and coefficient height O_D(K).

For degree-capacity applications fix 1≤d≤D. If r≥D+1−d and p^h>C_D K^(2D), the source has a nonconstant tame polynomial root profile of degree at most d and height O_D(K). By (3), for ordinary p on integer or prime exponent dyads [X,2X], X<p≤X^B, h≤X^δ, K=X^κ, outside o(X/logX) rows the dimension of the short full-depth relation space for any fixed raw representative is at most D−d, provided
    1<B<2,      κ<1/D,      B/2+(d+1)κ+2δ<1.
As earlier a fixed depth bound corresponds to δ=0 (with a fixed factor in the ceiling). The finite choice of raw representatives is already absorbed in the tame census; no independence across different representatives is assumed. This improves the coefficient budget when many independent degree-D profiles are postulated rather than just one.

There is a useful extra full-depth case for the largest possible rank. Suppose D≥2, r=D and p^h>C_DK^(2D). Then g=1. The independent quotient polynomials Q_i have degree ≤D−1 and span the full D-dimensional vector space. Their D×D integer coefficient matrix has nonzero determinant Δ with |Δ|≤C_D K^D. By its adjugate, the constant polynomial Δ is an integer combination of the Q_i. Thus p>C_D K^D forces f(z) to vanish at the full owner modulus (rather than only tame depth), and f is a bounded-height linear profile. Combining this with the earlier [upper-half rational-height count](compensated-tame-source-rational-height.md) gives the following all-even-depth large-height version: for ordinary p>X in [X,2X] exponent rows with h=2j≤2X^δ, p≤exp(X^θ), 0<θ<1, K=X^κ, outside o(X/logX) integer and prime rows there cannot be D independent degree-D full-depth profiles of height K whenever κ<1/D and κ+δ+θ<1. The linear profile has rational representative of height O_D(K), since it has a unit root and p exceeds its coefficients; the full modulus implies the upper-half condition. The same conclusion with arbitrary fixed polynomial p height follows from κ+δ<1, as that count allows any fixed polynomial height. In the square-compensator norm branch the linear count has no prime-height/depth penalty, as in the prior rational note. These are actual multi-profile capacity restrictions, not an assertion of a low-degree relation for an arbitrary owner.

The resultant argument by itself is elementary and applies to any p-adic unit input. Its genuine arithmetic content here is the transfer to the small-trace compensated census and, when the low-degree relation survives at full depth, to the actual owner norm screen.
