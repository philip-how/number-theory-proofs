# Low algebraic-height screens for the actual H-power companion source

December 30, 2026. This is the uncompensated companion-source counterpart of [compensated rational height at actual depth-two owners](compensated-tame-source-rational-height.md). It applies at any bounded or moderately growing depth, for every fixed positive odd dyadic shift, with no class-group exception. The parameters distinguish the even class annihilator H (fixed) from the coefficient bound K (variable).

**Theorem.** Fix c=s²c₀ positive odd with c₀ squarefree, and an even class annihilator H of each of the two fields Q(√−ac₀), a=1,2. For an actual repeated owner p∤2c of exact depth h=v_p(2^n+c)≥2, let S be the genuine product of the conjugate H-power generators of its actual companion prime ideals, raised to their actual valuations, reduced modulo the oriented prime ideal above p and considered modulo global units. For each fixed polynomial degree bound D≥1, call S low-algebraic-height at K if a raw representative of S is a root modulo p of a nonzero integer polynomial of degree ≤D with all coefficients of absolute value ≤K. Require 2≤K<X≤p≤Y<X² so that the polynomial cannot reduce to the zero polynomial. Count each rational p at most once even if it arises on many rows, phases or orientations. Then for 2≤L and all h≤L, the number of such p is
$$
\ll_{c,H,D} \sqrt{Y} K^{D+1} L²,
$$
uniformly in K,L,X,Y in this range. The constant may depend on the fixed finite class ideal menus but not on the row n.

In particular fix 1<B<2, δ≥0 and κ>0 with B/2+(D+1)κ+2δ<1. On density-one integer or prime exponent rows n∈[X,2X], every actual ordinary repeated owner X<p≤X^B of depth h≤X^δ (or fixed bounded depth for δ=0) has no polynomial representative of the indicated degree with coefficients ≤X^κ. For D=1 this gives an actual, uncompensated rational-height lower bound. The same count also yields relative-density-one rational primes r with the universal conclusion for all repeated p≤r^B, r|p−1, at those depths, without an actual-rank hypothesis. No claim of a generic singleton exclusion is made.

## 1. Fixed small trace representation

Use the notation and proof of [actual tame-source growth](arbitrary-shift-actual-tame-source-growth.md). Write n=2m+ε, a=2^ε, d=ac₀, η=a2^m+s√−d, and fix a finite integral ideal menu with J in the inverse class of the oriented owner prime 𝔭. Let b=N J, let β be a fixed generator of J^H, and δ₀ a generator of 𝔭 J, so Nδ₀=bp and γ_p=δ₀^H/β generates 𝔭^H. Exclude the finite set of p dividing 2c or the menu norms. The trace t=Tr δ₀ is a nonzero integer, p∤t, with |t|≤2√(bp).

The actual H-power companion aggregate, modulo the oriented prime with global units factored out, has representative
$$
z=C\barβ^h/t^{Hh},\qquad C=(4c)^{H/2}.
$$
Indeed η^H/a^{H/2} is, up to a unit, the product of the actual oriented H-power generators raised to their valuations; conjugating, omitting the owner factor and reducing at 𝔭 gives this expression because barη≡−2s√−d and barδ₀≡t. Both numerator and denominator are p-units. A raw representative of the quotient S can thus be taken as ζ z for some global unit ζ of the fixed quadratic field. There are at most six choices for ζ.

If F(T)=Σ_{j=0}^D f_jT^j is a nonzero polynomial as in the theorem and F(ζ z)≡0 mod 𝔭, the algebraic integer
$$
G(t)=\sum_{j=0}^D f_j(ζ C\barβ^h)^j t^{Hh(D−j)}
$$
is divisible by 𝔭. Hence if G(t)≠0, the rational p divides the nonzero rational integer Norm(G(t)).

## 2. Nonzero markers and height

Both embeddings of β have absolute value b^{H/2}. With |t|≤C_c√Y, 2≤K<X≤Y<X², the absolute norm of this marker satisfies
$$
\log|N G(t)|\ll_{c,H,D} h\log X.
$$
This follows immediately by bounding each embedding by a sum of at most D+1 terms, with powers of fixed coefficients and |t|. Consequently for fixed F,t,h,ζ and class menu element the marker can have only O_{c,H,D}(h) distinct rational prime divisors ≥X. There are O_c(√Y) candidate traces, O_D(K^{D+1}) polynomials and finitely many menus and units. Summing over h≤L gives O_{c,H,D}(√Y K^{D+1}L²) nonzero-marker candidate primes.

## 3. Zero markers

It is important not to silently discard G(t)=0. In that case ζ z is an actual nonzero complex root of F. Divide out any power of T from F; its remaining constant term is a nonzero integer, and its other coefficients are bounded by K. The standard elementary Cauchy bound applied to the reversed polynomial shows that every nonzero complex root has absolute value at least 1/(1+K). Explicitly if |α|<1/(1+K), its nonzero integer constant term cannot be canceled by the sum of the remaining terms, whose absolute value is bounded by K|α|/(1−|α|)<1. Therefore
$$
C(b^{1/2}/|t|)^{Hh}=|ζ z|\ge(1+K)^{-1},
$$
which, since h≥2, implies |t|≤√b[C(1+K)]^{1/(2H)}≪_{c,H}K^{1/(2H)}. This bound is simultaneous in h,F and ζ. For each such fixed trace integer t, the owner generator δ₀ has real coordinate t/2 and imaginary-coordinate multiplier V with 2V integral, |V|≤C_c√Y by Nδ₀=bp. Each integer 2V determines p uniquely for the given b and parity. Thus all zero markers together contribute only O_{c,H}(√Y K^{1/(2H)}), absorbed by the theorem's first bound. This covers even the classes where β has a rational power, and does not require a nonvanishing result for variable polynomial coefficients.

## 4. Actual row and rank consequences

For any ordinary p>X its order at modulus p² exceeds X, so the single contact congruence for 2^n+c has at most one solution in the dyad [X,2X]. Take K=X^κ, Y=X^B, L=X^δ (replace L by any fixed depth bound when δ=0), rounding as needed. Since B/2+(D+1)κ+2δ<1, the count is o(X/log X), giving the density-one actual exponent statements. For the separate prime-rank interpretation, take r∈[X,2X], Y=(2X)^B and analogous ceilings for L,K. Each candidate p< X² determines at most one r: two distinct primes ≥X dividing p−1 would have product ≥X². Thus all but o(X/log X) such prime r have the stated conclusion on every actual owner with r|p−1; this does not assert the rank of an individual companion. All exponents are fixed strictly inside the boundary. The use of actual p-norm generator trace is crucial for the count.
