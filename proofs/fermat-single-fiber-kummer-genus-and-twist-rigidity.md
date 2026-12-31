# Single-fiber native source: full Kummer genus and two-twist rigidity

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.* Two complementary fixed/subpower-profile results after the exact relative coefficient collapse. The first removes the parity restriction of the older relative norm Faltings argument using the actual full-power owner generator; the second constrains the critical low-genus case by forbidding two distinct small twist classes. Unconditional (classical Faltings only in the first); no abc/ERH.

## Common setup and exact collapse

Fix D=2^t≥8, d=D/2, K=Qζ_D, ζ=ζ_D, proper subfield L⊊K of index e≥2. Fix h≥2, 1≤j≤h. Let p split completely and p^h|a^d+1 for an actual integer a, with unique owner mathfrak p of a−ζ. Let W be actual balanced integral generator of mathfrak p^h I (I p-coprime), B=NI, all conjugates comparable to (Bp^h)^(1/d). At any one entire e-place fiber over a prime mathfrak l|p of L, consider the nonowner residues of twisted source (a−ζ)/(Wγ), with fixed or indicated small nonzero integral γ p-unit at all p places.

Suppose those residues have one common value modulo p^j, ignoring owner if present in the fiber. The exact relative power-basis argument gives Wγ∈S=L+Lζ if each high relative coefficient norm is strictly <p^j. For fixed γ this holds when (Bp^h)^(1/e)<c p^j, and for varying integral twists of house≤H a sufficient condition is
\[
 (Bp^h H^d)^{1/e}<c p^j.
\]
Indeed relative coefficients A_i of Wγ have house O(H(Bp^h)^(1/d)), and the scalar reconstruction T modulo mathfrak l^j gives A_1 T≡−1, A_iT≡0 (i≥2); hence A_i divisible mathfrak l^j and norm test forces zero. Thus
\[
 W\gamma=A_1(\lambda+\zeta),\qquad \lambda\in L.
\]
The same unique owner argument makes A_1 a unit at the actual owner's L-prime mathfrak l_0: if A_1 vanished there, owner vanishing forces A_0 too, making the whole fiber vanish, contrary to uniqueness and p-unit twist. Consequently λ is integral at that prime and λ+ζ has exact valuation h at actual mathfrak p. In particular h_abs(λ)≥(h/d)logp−O(1) from the inverse of λ+ζ (at least h logp/d finite contribution) and the fixed ζ height.

## 1. Full Kummer ratio cover: arbitrary fixed banks and all depths of sufficient genus

Fix a finite arbitrary bank menu I and a finite fixed twist menu γ (nonzero, p-unit outside fixed support). Decompose the actual owner power as W=δ V^h, (V)=mathfrak p J where J is chosen from the fixed inverse ideal-class representatives and δ ranges over finitely many fixed generators modulo hth-power units of I J^−h. This uses actual ideal factorization and finite unit classes, exactly as earlier. No norm-square assumption.

Assume constant-fiber collapse has provided Wγ=A_1(λ+ζ), λ∈L. Let σ run over Gal(K/L), which has size e. Since A_1 and λ fixed under σ, division of conjugates gives for every σ≠1,
\[
 (\sigma V/V)^h
   =\frac{\delta\gamma}{\sigma(\delta\gamma)}
      \frac{\lambda+\sigma\zeta}{\lambda+\zeta}.
\]
All constants on the right are fixed in K^× from finite menus. Thus λ lifts to a K-rational point of the fixed simultaneous Kummer cover of the λ-line obtained by adjoining hth roots of all e−1 indicated rational functions. This is a curve over the fixed number field K (its smooth projective model). Over an algebraic closure the constants do not matter. The hth-power classes of the e−1 rational functions are independent in the group modulo hth powers: at X=−σζ for σ≠1 exactly the corresponding factor has a simple zero, so any product that is an hth power must have every exponent divisible h. More explicitly one may adjoin the roots successively; at the new unique numerator root all previous functions have valuation zero (and units reduce in the algebraically closed residue field, giving no ramification there), but the new function has valuation one, so its root adjoins degree h. This also demonstrates geometric irreducibility and cover degree h^(e−1) even for composite h.

The branch points are exactly the e roots X=−σζ. At each nonreference root one function has a simple zero, all others units, giving inertia h. At the reference root X=−ζ all functions have simple poles, but their ratios are local units with nonzero residue over algebraically closed constants; adjoining one hth root gives inertia h and all the others differ by unramified roots of units. Infinity is unramified because all functions tend to nonzero constants, and there are no other branches. In characteristic zero Riemann–Hurwitz therefore gives genus
\[
 g_C=1+\frac{h^{e-1}}{2}\bigl[-2+e(1-1/h)\bigr].
\]
Whenever e(1−1/h)>2 this is greater than one. Hence Faltings over K gives finitely many K-rational points, and finitely many λ, across the fixed cover menu. Since λ+ζ is nonzero for λ∈L and e≥2, only finitely many owner primes can divide it, contradicting large p.

Consequently for fixed arbitrary banks/twists the single-fiber constant-source exclusion under ej>h holds for all h≥2 when e≥8, and for h≥3 when e=4, INCLUDING odd h without a checked abc dependency. The older relative norm curve required gcd(h,e)>1 with sufficiently large genus. At e=4,h=2 the full ratio cover has genus exactly one, so Faltings still does not resolve the critical case (the separate D16 explicit three-quadratic-field rank-zero theorem handles it for canonical square generators). At e=2 the ratio cover is genus zero. The moving-bank result in the preceding ABC note uses a different method and remains stronger quantitatively.

## 2. Two-twist rigidity (including critical cases e≥3, arbitrary depth)

Let e≥3 and suppose TWO twists γ_1,γ_2 admissible as above, each giving a constant complete fiber, possibly different fibers. The relative collapse gives Wγ_i∈S=L+Lζ for each, and Wγ_1=A(λ+ζ) with λ∈L and A an actual owner-fiber unit as proved. Write κ=γ_2/γ_1. If κ∉L, the two subspaces S and κ^(−1)S meet in at most one relative line. More explicitly let π:K→K/S be the natural L-linear quotient map. The second collapse implies
\[
 0=\pi(\kappa(\lambda+\zeta))
   =\lambda\pi(\kappa)+\pi(\kappa\zeta).
\]
If π(κ)=0 then κ=a_0+a_1ζ with a_1∈L^× (since κ∉L), so π(κζ)=a_1π(ζ²)≠0 because e≥3 and 1,ζ,ζ² independent. This is impossible. Otherwise a nonzero coordinate of π(κ) in any fixed relative basis determines λ as the corresponding ratio −π(κζ)/π(κ), unique if the equation is consistent.

For fixed twists, such a λ is one fixed element of L, so only finitely many actual owner primes p can have its nonzero λ+ζ vanish. Thus for a fixed finite twist menu, at all sufficiently large p at most one class modulo L^× in the menu can give a constant complete fiber (even with different subsets of places).

More generally allow twists varying with p, integral and p-units at all p-places. Their absolute heights control the ratio above:
\[
 h_\mathrm{abs}(\lambda)\ll_{K,L}
  1+h_\mathrm{abs}(\kappa)
 \ll 1+h_\mathrm{abs}(\gamma_1)+h_\mathrm{abs}(\gamma_2),
\]
because extraction and projection in a fixed relative basis use boundedly many field operations and fixed trace-dual coefficients. This contradicts the actual owner lower h_abs(λ)≥(h/d)logp−O(1) whenever both twists have subpower arch house p^o(1) (integral heights then o(logp)), or even p^small-fixed-power for sufficiently small power, subject also to the collapse magnitude condition in both fibers. Thus at critical depth h=2,e=4, where the genus/abc margin is zero, TWO sufficiently small twists in different L classes cannot both give constant fibers, independently of square bank norm, parity and unit choices.

This is a uniqueness statement for successful twist classes, not a claim that any twist exists. Natural unrestricted Minkowski reconstructions may require larger heights and are not covered. No fixed-shift squarefree-infinitude assertion.
