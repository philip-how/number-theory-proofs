# Actual owner sources cannot globally reconstruct in a twisted proper subfield

Pointwise, unconditional and independent of a reconstruction coefficient-height bound. Uses the exact rank determinant mechanism of the preceding generic source-complexity theorem, now with a classical Fermat fourth-power impossibility rather than an exceptional-prime count.

## Theorem

Fix D=2^t≥8, d=D/2, K=Q(ζ_D), ζ=ζ_D. Let h≥2 be EVEN and 1≤j≤h. Fix a proper subfield L⊊K with m=[L:Q]≤d/2. Fix any γ∈K^× whose absolute rational norm is a square in Q^× (in particular any root of unity); its finite rational prime denominator and numerator support is omitted. One may multiply by a fixed rational integer q to make γ integral without affecting the twist subspace γL or its square norm, because d even. Choose an integral basis b_1,…,b_m of O_L, and hence regard γ b_i as fixed integral elements of K.

Let p split completely in K, sufficiently large to avoid the fixed twist support. Let a∈Z be an ACTUAL base value with p^h|a^d+1, and mathfrak p the unique split owner where a−ζ vanishes to depth ≥h. Suppose W is an actual balanced integral generator with
[
 (W)=\mathfrak p^h I,\quad (I,p)=1,\quad B=NI\text{ a rational integer square},
]
all arch conjugate absolute values comparable to (Bp^h)^{1/d}, with fixed balance constants. At each of the d−1 nonowner places mathfrak q, the p-adic source (a−ζ)/W is a unit.

If
[
 (B p^h)^{m/d}<c p^j
]
for a sufficiently small fixed constant depending on K,L,γ and the balance, these nonowner sources cannot share a common reconstruction in the twist γL at precision p^j. Explicitly there do not exist arbitrary coefficients s_i∈Z/p^j such that
[
 (a-\zeta)/W\equiv \gamma\sum_{i=1}^m s_i b_i
      \pmod{\mathfrak q^j}
\]
at every nonowner mathfrak q simultaneously. No bound on the arch heights of the residue coefficients is imposed.

For fixed bounded banks and j>h/2 this smallness holds for every fixed proper subfield, at sufficiently large actual p. More generally for B≤p^ρ it holds whenever (h+ρ)m<dj. In particular at full contact precision j=h, for even depth h any fixed square norm compensating bank is covered, and even polynomially growing square banks with ρ<h when m=d/2. For the common monomial basis presentation, a reconstruction with all monomials of the same parity (all exponents even, or all odd) is a special case, since Q(ζ²) is proper and odd powers are its ζ twist. This rules out these entire sparse-source support classes pointwise, rather than merely for almost all candidate primes.

## Proof

Lift the residue s_i to integers. The reconstruction identity multiplied by W holds modulo mathfrak q^j at every nonowner. At mathfrak p it holds automatically since both W and a−ζ vanish to depth h≥j and the twisted basis elements are integral. Thus by splitting it is one identity in O_K/p^j:
[
 W\gamma\sum_i s_i b_i\equiv a-\zeta\pmod{p^j O_K}.
]
Form the d×(m+2) integral power-basis column matrix
[
 M=[W\gamma b_1,\ldots,W\gamma b_m,1,\zeta].
]
All maximal minors are divisible by p^j because the ζ column is a fixed residue linear combination of the others (coefficient −1 a unit). Each such minor has absolute size O((Bp^h)^{m/d}), since the first m columns have fixed-basis coefficients bounded by the balanced house times fixed constants, and the last two columns are fixed. Under the stated smallness every minor is zero exactly over Z. (There exist maximal minors because m+2≤d, d≥4.)

Since multiplication by Wγ is injective in K, the first m columns are linearly independent over Q, and 1,ζ are independent. The rank defect gives a nontrivial exact relation
[
 W\gamma T=r_0+r_1\zeta,\qquad T\in O_L\setminus\{0\},\quad
 r_0,r_1\in\mathbb Z,
]
after clearing rational denominators. Choose it primitive in the integer coefficient vector consisting of the coefficients of T in basis b_i and r_0,r_1. The pair r_0,r_1 is not both zero because WγT≠0.

Both r_0,r_1 are p-units. Indeed reduce the relation at the owner mathfrak p: r_0+r_1 ζ≡0 mod mathfrak p, and ζ is a unit at that place. If one rational coefficient is divisible by p then so is the other. Suppose both divisible. At EVERY nonowner mathfrak q above p, W and γ are units, so the relation forces T to vanish mod mathfrak q. As T∈L, its reduction is the same at all primes of K above any fixed prime of L over p, under the natural split residue identifications. Every such fiber has size [K:L]≥2 and therefore contains at least one nonowner (there is only one owner altogether). It follows that T vanishes at every prime of L above p. Since p splits unramified also in L, T∈p O_L, so all its integral-basis coefficients divisible by p. This contradicts the primitive relation. Thus neither r_0 nor r_1 divisible by p, in particular both are nonzero integers.

Now take absolute field norms. Since K is CM, norms of nonzero elements are positive. The actual norm N_K W=Bp^h is a square in Q; N_K γ is a rational square by hypothesis; and N_K T=N_L(T)^[K:L] is a rational integer square because every proper subfield index in the 2-power degree extension K/Q is even. Hence
[
 r_0^d+r_1^d=N_K(r_0+r_1\zeta)
            =N_K(W)N_K(\gamma)N_K(T)
]
is a square in Q. Since it is a positive rational integer, it is a square integer. But d is divisible by 4, and r_0,r_1 nonzero, so this is the sum of two nonzero integer fourth powers (r_0^(d/4))^4+(r_1^(d/4))^4. Fermat's classical infinite-descent theorem says no such sum is a square. Contradiction.

The norm identity uses X^d+1 as the minimal polynomial of ζ; d even makes the resultant of r_0+r_1 X with it exactly r_0^d+r_1^d. No assumption on signs or primitivity of the two r coefficients alone is needed in the fourth-power theorem.

## Scope

This is a genuine owner-source pointwise exclusion at sufficiently deep synchronized nonowner precision. Unlike the earlier mirrored separation, it does not require choosing a canonical full-power generator W: only balanced actual unique-owner ideal and square total norm (even h and square rational bank). Unlike the generic sparsity count, it yields no exceptional large primes for this restricted subspace class. It requires simultaneous reconstruction in the same fixed twisted proper subfield at ALL nonowners; arbitrary local reconstructions and generic full-field sources remain possible. Therefore no arbitrary singleton owner prohibition or fixed-shift squarefree infinitude follows.


## Stronger precision bound from the relative integral power basis

The preceding theorem has a substantially stronger threshold for larger proper subfields: replace m=[L:Q] in its determinant size condition by min(2,m). Specifically it suffices that
\[
 (Bp^h)^{\min(2,m)/d}<c p^j.
\]
Thus for any fixed proper subfield of dimension≥2, and bank B≤p^ρ, the pointwise exclusion holds when 2(h+ρ)<dj, irrespective of [L:Q]. In particular at actual depth two in degree d≥8 with a fixed square-norm bank, simultaneous proper-subfield-twisted source reconstruction is impossible already modulo p (not only modulo p²).

Here is the proof. The absolute integral power basis O_K=Z[ζ] implies the relative equality O_K=O_L[ζ]: the right side contains Z[ζ] and lies in O_K. The monic minimal polynomial of ζ over L of degree e=[K:L] has coefficients in O_L, so reduction by that polynomial gives an O_L-module basis 1,ζ,…,ζ^{e−1}; independence follows over L itself. In particular e≥2. After making the fixed square-norm twist γ integral as before, write
\[
 W\gamma=\sum_{i=0}^{e-1} A_i\zeta^i,\qquad A_i\in O_L.
\]
All conjugate magnitudes of the A_i, and all their coefficients in a fixed integral basis of O_L, are O((Bp^h)^{1/d}), by the fixed relative coefficient-extraction linear maps on arch embeddings.

Let T be an integral lift in O_L of the supposed synchronized twisted reconstruction. The same all-place congruence Wγ T≡a−ζ mod p^j O_K, expressed in this relative basis, gives
\[
 A_0 T\equiv a,\quad A_1 T\equiv-1,\quad A_i T\equiv0\ (i\ge2)
 \pmod{p^j O_L}.
\]
The middle identity makes both A_1 and T units in the finite ring O_L/p^j O_L. Thus A_i≡0 for i≥2 and A_0+aA_1≡0 mod p^j O_L. Since the integer basis coefficients of each A_i for i≥2 have magnitude O((Bp^h)^{1/d})<p^j by the proposed condition, they all vanish exactly. For A_0,A_1, their integer coefficient vectors are proportional mod p^j, so every 2×2 minor of their two columns is divisible by p^j and has magnitude O((Bp^h)^{2/d}). If m≥2 this is <p^j by the proposed condition; hence all such minors vanish exactly over Z and A_0,A_1 are Q-proportional. If m=1 the proportionality is automatic, and only the first-power magnitude condition to remove A_i for i≥2 is needed.

The element A_1 is nonzero and a p-adic unit at every prime of L above p by its inverse modulo p^j. Write λ=A_0/A_1∈Q. Then the exact field identity is
\[
 W\gamma=A_1(\lambda+\zeta).
\]
At the actual owner Wγ vanishes to depth ≥h because γ avoids p, while A_1 is a unit there, so λ+ζ vanishes to positive depth. In particular λ≠0 since ζ is a unit. It follows that
\[
 \lambda^d+1=N_K(W\gamma)/N_K(A_1)
\]
is a square in Q: N W and N γ are squares by hypotheses, and N_K(A_1)=N_L(A_1)^e is a nonzero square since every proper subfield index e is even. For nonzero λ∈Q and d divisible by four, clearing its rational denominator makes this the sum of two nonzero integer fourth powers equal to a rational square integer, hence an integer square. Fermat's classical descent contradicts it. No primitive coefficient argument needed for this stronger proof, since A_1 is itself p-unit by the exact relative congruence.

This strengthens the original threshold and also shows why the proper-subfield case differs fundamentally from arbitrary sparse support: in a relative basis the synchronized source multiplier is scalar, so exact proportionality only needs two columns, not the full subfield dimension. The same unique-owner, square-total-norm, fixed twist and balance hypotheses remain.


## Arbitrary fixed norm banks in degree ≥8 via fixed superelliptic curves

The square norm assumptions on the bank I and twist γ can be removed altogether for FIXED finite bank menus in higher degree, or whenever the corresponding superelliptic curve has genus >1. This uses Faltings rather than the elementary Fermat descent and is ineffective in its finite excluded prime set.

Keep the stronger relative-basis smallness condition (Bp^h)^[min(2,m)/d]<c p^j, with γ any fixed nonzero element of K (not necessarily square norm, again scale to integral and omit its fixed p-support), and I in an arbitrary fixed finite menu of p-coprime integral ideals. Let e=[K:L] and g=gcd(h,e). Assume (g−1)(d−2)>2, in particular d≥8 and h even, or d=4 with 4|h and L=Q. The exact relative-basis proof is purely linear and remains unchanged: simultaneous reconstruction forces
\[
 W\gamma=A_1(\lambda+\zeta),\quad \lambda\in\mathbb Q,\quad
 A_1\in O_L\setminus\{0\}\text{ a p-unit at every place over p}.
\]
Taking norms now gives
\[
 \lambda^d+1= B N_K(\gamma)\,p^h/N_L(A_1)^e
                = C Y^g,
\]
where C=B N_K(γ)>0 ranges over a fixed finite set of positive rational constants (CM norm), and Y=p^(h/g)/N_L(A_1)^(e/g) is a nonzero rational number.

For every such C, the curve X^d+1=C Y^g has a smooth projective model of genus (g−1)(d−2)/2. Indeed g divides e and hence d, the polynomial X^d+1 has d simple roots, the degree-g Kummer cover of the X-line is totally ramified above these roots and unramified above infinity (since g|d), and Riemann–Hurwitz gives the stated genus. It is geometrically irreducible because the polynomial has simple roots. Under the hypothesis this genus is greater than one. Faltings' theorem says its rational points form a finite set. Therefore λ ranges over finitely many rational values across the constant menu; the affine equation ensures λ^d+1 nonzero. At the actual owner λ+ζ vanishes to depth ≥h by the exact relation and the p-unit properties of A_1 and γ. In particular λ is p-integral and p divides the numerator of the fixed nonzero rational λ^d+1. Only finitely many p can therefore occur.

Consequently for sufficiently large actual p (not effective in the Faltings branch) there is no synchronized proper-subfield-twisted reconstruction at the stronger precision threshold, even for arbitrary fixed bank norms and twist norms. In d≥8 this covers every fixed even h. In the minimal degree d=4 with g=2, the curve has genus one and this argument alone does not give finiteness; the preceding elementary fourth-power-square exclusion for square bank/twist norms is still valid there. For growing nonsquare bank menus the set of twists need not be fixed, so no such uniformity is asserted.
