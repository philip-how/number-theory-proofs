# Exact global discriminants of multiplication x-fiber orders, with a fixed-degree shifted-power application

29 December 2026. AI-assisted research note; no priority claim. The classical multiplication-polynomial resultant used below is due to Harry Schmidt; the fiber discriminant is a short derivative corollary. Its application with the separately derived maximal-field discriminants gives exact global indices, including on a fixed arithmetic progression of actual positive dyadic rows. Neither direction proves infinitely many rows have a given index.

## 1. Odd multiplication fiber polynomial discriminants

Let C(U)=U³+aU+b be a short Weierstrass cubic with integral a,b and nonzero discriminant, and set Δ=−16(4a³+27b²). Let k≥3 be an odd integer, Q=k², m=Q−1. Write the classical multiplication map of E:y²=C(x) on x-coordinates as A(U)/D(U)=φ_k(U)/ψ_k(U)², where A is monic of degree Q, D has degree m and leading coefficient k². Take any integral N with C(N)>0. The polynomial
 f(U)=φ_k(U)−N ψ_k(U)²
is monic of degree Q. Its roots are the distinct x-coordinates of the [k]-preimages of the real point P=(N,√C(N)): equality of two x-coordinates would negate the point, but P is not of order two.

**Exact polynomial formula:**
 disc f = (−1)^((k−1)/2) · 2^m · k^Q · |Δ|^[m(2Q−3)/12] · C(N)^(m/2).

The exponent m(2Q−3)/12 is an even integer: if 3∤k then m is a multiple of 24, and if 3|k then 2Q−3 is divisible by3 and m divisible by8.

The known multiplication resultant is
 Res(φ_k,ψ_k²)=|Δ|^(Qm/6).
See Harry Schmidt, [Resultants and discriminants of multiplication polynomials for elliptic curves](https://doi.org/10.1016/j.jnt.2014.10.007), J. Number Theory (2015). Schmidt uses the cubic discriminant −(4a³+27b²), so 16 times his discriminant is our Δ. For odd k the exponent is even and the resultant is nonnegative. No novelty claim is made for this resultant.

Let θ be a root of C. The exact odd division-polynomial evaluation is
 ψ_k(θ)=(−1)^((k−1)/2) C′(θ)^(m/4).
For k=1 it is immediate and for k=3 substitution of b=−θ³−aθ into ψ₃=3θ⁴+6aθ²+12bθ−a² gives −(3θ²+a)². Every even division polynomial vanishes at θ (it contains y). Induct using ψ_(2j+1)=ψ_(j+2)ψ_j³−ψ_(j−1)ψ_(j+1)³: when j is odd the first term alone survives; when j even the negative second survives. In either case the exponent sum is j²+j=((2j+1)²−1)/4 and the sign is (−1)^j. Thus
 |∏_(C(θ)=0) ψ_k(θ)| = |disc C|^(m/4) = (|Δ|/16)^(m/4).

For each preimage P_i=(U_i,Y_i) the invariant differential dx/(2y) gives
 f′(U_i)=ψ_k(U_i)² · k √C(N)/Y_i.
Also ∏_i ψ_k(U_i)² = Res(f,ψ_k²)=Res(φ_k,ψ_k²), and
 ∏_i Y_i² = ∏_i C(U_i) = −∏_(C(θ)=0) f(θ).
Since [k] fixes two-torsion, φ_k(θ)=θ ψ_k(θ)², and −∏ f(θ)=C(N)∏ψ_k(θ)². Taking absolute values in the derivative product yields
 |disc f|= k^Q C(N)^(m/2) · |Δ|^(Qm/6) / (|Δ|/16)^(m/4).
This is the claimed magnitude. Its sign follows from the real fiber: [k] on E(R) has exactly k real preimages of a real point for odd k (each component is a circle, and odd k induces an automorphism on the at-most-two component group). Equivalently complex conjugation on E[k] has ±1 eigenlines at every odd prime-power factor. Thus f has exactly k real roots, because an x-coordinate fixed by conjugation cannot correspond to a negated preimage unless P=−P. Its discriminant sign is (−1)^((k²−k)/2)=(−1)^((k−1)/2).

For the Mordell specialization a=0 this resultant can also be rederived locally using the explicit potentially-good models in [the exact global field discriminant note](elliptic-global-rational-prime-division-discriminants.md). If x=a₀+u²X conjugates the x-map to a good model over a finite extension at a rational prime, the normalized numerator and denominator of the conjugated x-map are u^(−2Q)(φ_k(a₀+u²X)−a₀ψ_k²(a₀+u²X)) and u^(−2m)ψ_k²(a₀+u²X). Their resultant is u^(−2Qm) times the original. On a good elliptic scheme the x-map descends through the quotient by inversion to a morphism of P¹ of degree k² in every fiber, even in residue characteristic dividing k: the degree equality follows from composing the degree-two x-map with [k]. One can form the quotient over the valuation ring using the finite x-map; the invariant sheaf is O_P¹ since every invariant function is in the fixed fraction field and integral over the normal affine base. Its geometric fibers are precisely the inversion orbits, so invariant morphisms descend. The descended map has integral degree-Q homogeneous coordinates with unit resultant; the numerator can be made monic because the origin maps to the origin, i.e. infinity maps to infinity in every fiber. Thus the displayed normalized resultant is a unit. The discriminant scales by u^12, proving the valuation identity v(Res)=Qm v(Δ)/6, consistent with Schmidt's theorem. This is just a local confirmation for the good-model changes, rather than an independent novelty claim.

The updated [exact checker](../checks/elliptic-division-depth-polynomial-discriminant.js) verifies the entire signed discriminant as an integer, not just valuations, on ten cases including k=3,5,7,9, positive and negative b, and a≠0; all passed. It also retains the thirteen exact p=5,7 contact-depth valuation checks.

## 2. Exact global index in actual primitive Mordell rows

For an actual integral Mordell row N³+B=T z₀², N³+B>0, with primitive P in E_B(Q√T) as in the [dyadic](dyadic-uniform-primitive-elliptic-twist-points.md) or [factorial](factorial-primitive-elliptic-twist-points.md) theorem, choose any prime p≥5 not dividing 6B. Set Q=p², m=Q−1, E=m(2Q−3)/12. The rational x-fiber polynomial is irreducible with full affine-normalizer Galois group by the [division theorem](elliptic-owner-division-depth-discriminant.md). For F=Q(U), a field generated by any root, the polynomial formula gives
 v_q [O_F:Z[U]] = (m·1_(q=2) + Q·1_(q=p) + E v_q(−432B²) + (m/2)v_q(N³+B) − v_q disc F)/2.
The [maximal field discriminant theorem](elliptic-global-rational-prime-division-discriminants.md) supplies all the indicated field exponents whenever p itself is an exterior actual contact. At every exterior q≥5, q≠p, q∤B, that theorem gives field exponent m/2 if v_q(N³+B) is odd and zero if even, independently of whether p is an actual contact (the proof away from p uses only the rational twist and local tame inertia). Hence the exact exterior index law is
 v_q [O_F:Z[U]]=(m/2) floor(v_q(N³+B)/2).
This identifies every repeated exterior prime through a fixed-degree monogenic order, without requiring a division degree that grows with that prime. The index reflects the square part, not a bound on it.

## 3. An explicit progression with fixed degree 25 and exact global index

Consider the actual fixed shift +3, on exponents n=60j≥180. Write
 2^n+3=T z²,   m₁=n/3,   N=2^(m₁),   B=3.
The uniform primitive theorem applies (n≥60 log₂6). Choose division prime p=5, so degree Q=25, m=24, E=94. Here p does not divide N³+B, because N≡1 mod25 (order of 2 modulo25 is20), and N³+3≡4 mod5. Thus P=(N,√(N³+3)) is locally over Q₅, by Hensel, with unit y-coordinate; K is split at 5. We determine the previously uncovered non-contact degree-25 local exponent.

The reduction E_B/F₅ has trace zero (cube bijective), and its group order is6 prime to5. Thus P is 5-divisible over Q₅ if and only if [6]P is a 5-multiple in the formal subgroup. Indeed [6]P belongs to the formal subgroup; if P=[5]R then [6]P=[5][6]R with [6]R formal, and conversely combine a formal preimage with integer Bézout for 5 and6. The formal logarithm identifies [5]E₁ with E₂ over Q₅, so this is equivalent to depth at least2 for [6]P.

For the degree-six division polynomial write
 A=N³+B,   W=N⁶+20BN³−8B²,   Ψ₃=3N⁴+12BN,
 Ψ₅=32 A² W−Ψ₃³,   ψ₆(P)/y(P)=Ψ₃(2Ψ₅−8W²).
These follow directly from the standard division recurrences. At N≡1 mod25, B=3, the final expression is 20 modulo25 (unit y(P) does not change its valuation), so v₅ψ₆(P)=1. The numerator φ₆(N) is a unit because the multiplication x-map has unit resultant at this good prime and its denominator vanishes modulo5. Consequently v₅ x([6]P)=−2, so [6]P is at exact depth1 and P is not 5-divisible.

Choose a local point R₀ lifting the unique residue [5]-preimage of P; existence follows from smooth good reduction. Then H=P−[5]R₀ belongs to E₁ and has exact formal depth1: if depth≥2 it would be a 5-multiple by the formal logarithm, contradicting the calculation. The supersingular height-two [5] formal equation [5](t)=t(H) is Eisenstein of degree25, with derivative of valuation1 by the invariant differential, exactly as in the division-depth theorem. Translating by R₀ gives the full degree-25 field of a [5]-preimage of P over Q₅. Its x-coordinate generates the field, because fixing it cannot negate the point. Thus d₅=25 in the rational x-field discriminant, even though 5 is not a contact prime on this progression.

At every other place use the exact global rational field discriminant theorem. The rational twist coefficient D=B T³=3T³ is odd and congruent to1 modulo8 (T≡3 mod8), hence its local quadratic twist at2 is split, and the tame cubic order at2 is3 (v₂(4D)=2). Thus d₂=16. At3, v₃D=1 because 3 does not divide 2^n+3, so d₃=(23/12)·24=46. At q≥7 the exponent is12 exactly for q|T. The sign is positive. We obtain the exact fixed-degree formula
 **disc F=2^16 · 3^46 · 5^25 · T^12.**

The monogenic polynomial discriminant formula from §1, using Δ=−432·3² and A=2^n+3, gives exponents v₂=24+94·4=400, v₃=94·5=470, v₅=25, and v_q=12 v_q(A) for q≥7. Thus the exact global index is
 **[O_F:Z[U]]=2^192 · 3^212 · z^12.**
In particular on this fixed exponent progression the actual shifted integer 2^n+3 is squarefree if and only if this fixed-degree field's distinguished monogenic order has precisely the fixed index 2^192·3^212 (equivalently maximal at every q≥5). This supplies an unconditional, explicit arithmetic reformulation on a single fixed positive shift and an infinite progression. It does not establish that the index takes its minimum infinitely often.


## 4. Even multiplication: complete polynomial discriminant formula

For completeness the same derivative argument gives a formula at every even integer k≥2 as well, which can be used with the [all-fixed-composite dyadic division theorem](dyadic-all-composite-division-fields.md) and its maximal local discriminants. Keep C(U), Δ, N, Q=k² as in §1 and assume C(N)>0. Then
    disc f = 2^Q · k^Q · Δ^[Q(2Q−5)/12] · C(N)^(Q/2)              (k even).
The exponent Q(2Q−5)/12 is an integer (if 3|k the square Q supplies the factor 3; otherwise 3 divides 2Q−5; and 4 divides Q). Its parity equals k/2 modulo2.

Indeed at a two-torsion x-coordinate θ, ψ_k(θ)=0. The odd evaluation formula already proved shows
    φ_k(θ)=−ψ_(k−1)(θ)ψ_(k+1)(θ)=C′(θ)^(Q/2).
The signs of the two odd evaluations have product −1, and the exponents add to Q/2. Here Q is even, so ∏_i C(U_i)=∏_(C(θ)=0) f(θ); the product of the y_i in absolute value is (|Δ|/16)^(Q/4). Combining the derivative product with Schmidt's unchanged multiplication resultant gives magnitude 2^Q k^Q |Δ|^[Q(2Q−5)/12] C(N)^(Q/2).

If Δ<0, the real elliptic curve is connected and there are k real preimages, giving sign (−1)^(k/2). If Δ>0 it has two connected components and even [k] maps both to the identity component: the number of real preimages is 2k or zero depending on the component of P. In either case the polynomial discriminant sign is positive since k even. This is exactly the sign of the indicated power of Δ. The formula preserves rational x-label injectivity because P is not two-torsion (C(N)>0). At k=2, for the Mordell curve, it gives the halfpoint polynomial discriminant −2^12·27B²(N³+B)², as in the [fixed-resolvent quartic theorem](dyadic-plus3-fixed-cubic-resolvent-halfpoint-quartic.md).

The same exact integer checker has been extended to six complete signed even cases k=2,4,6, using both signs of Δ; all passed. Together the two parity formulas recover the full global polynomial discriminant for every integral multiplication degree k≥2 (maximal-order discriminants must still be computed separately).
