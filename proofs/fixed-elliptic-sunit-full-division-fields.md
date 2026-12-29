# Full division fields for quadratic points with fixed S-unit x-coordinate

29 December 2026. AI-assisted mathematical research; no priority claim. This gives a short general finiteness argument using isogenies and S-integral points. It is not a theorem excluding prime-square divisors of any shifted power.

**Theorem.** Let F be a number field, let E/F be a fixed nonsingular elliptic curve in short Weierstrass form y² = x³ + Ax + B, let S be a fixed finite set of places (including the archimedean places), and fix m ≥ 2. Consider P = (x,y) ∈ E(overline F) with x ∈ F and K = F(y), so [K:F] ≤ 2.

1. Fix a ∈ F for which a³ + Aa + B ≠ 0. Among points with x−a an S-unit of F, all but finitely many x have the full relative translation group E[m] in the splitting field of [m]⁻¹(P) over K(E[m]).
2. If gcd(m,6)=1, the same conclusion holds among all x in the ring O_{F,S} of S-integers; a unit condition is unnecessary.

More strongly one may enlarge the fixed torsion field by any fixed finite extension of F in the base of the relative splitting field. The exceptional finite set may depend on the curve, field, S, shift, m, and this extension. No uniform cutoff as m varies is asserted.

For x outside the exceptional set the m² x-coordinates in the division fiber are distinct, form an irreducible rational x-fiber polynomial over F of degree m², and remain irreducible over K. If F=Q and E is real with connected real locus and P real, then there are exactly m real embeddings of this field.

## 1. A rational-function finiteness lemma

Fix a number field D, a finite set of places S_D, and a nonconstant rational function f on the projective line over D.

* If f has at least three distinct geometric poles, there are only finitely many t ∈ P¹(D) for which f(t) is an S_D-integer.
* If the combined geometric zero and pole set of f contains at least three distinct points, there are only finitely many t ∈ P¹(D) for which f(t) is an S_D-unit.

For a direct proof enlarge D by the fixed finite splitting field of numerator and denominator, and enlarge S_D to include the finitely many primes of bad reduction for the homogeneous numerator/denominator, for the distinct marked points, and for the changes of coordinates below. At every remaining place, the homogeneous numerator and denominator have disjoint zero sets after reduction. Hence an integral value of f cannot come from a point reducing to a pole, and a unit value cannot come from a point reducing to a pole or zero. Choose three distinct points in the relevant marked set, and choose a fractional linear map h taking them to 0, 1, ∞. Outside the enlarged finite set, h has good reduction and the three points remain distinct, so u=h(t) and 1−u both have valuation zero. The equation u+(1−u)=1 is the two-variable S-unit equation in a fixed number field. Its solutions are finite by the S-unit theorem (e.g. [Evertse, Schlickewei and Schmidt, Annals of Mathematics 155 (2002), 807–836](https://annals.math.princeton.edu/2002/155-3/p04)). Thus only finitely many t occur. Values at a marked point itself are excluded by the required finite integral or nonzero unit value. This proof also covers points at infinity via homogeneous coordinates.

## 2. The fixed auxiliary field and the quadratic involution

For every prime ℓ dividing m and every cyclic subgroup C of E[ℓ] of order ℓ, choose the quotient isogeny φ_C:E→E_C=E/C and its dual ψ_C:E_C→E, so ψ_Cφ_C=[ℓ]. Choose one finite Galois extension D/F containing the coordinates of E[m], all the quotient curves and isogenies (as given by the usual quotient construction), and E_C[4] for every C with ℓ=2. Enlarge D by any prescribed fixed extra field. These are finitely many data and D is independent of P.

In either part of the theorem x is an S-integer after enlarging S by the fixed primes of denominators of a. If K⊂D, then P lies in E(D). Outside a fixed enlargement of S_D, containing the primes above S and the denominators of A,B, the equation for y² shows that y too is integral. Siegel's theorem for S-integral points on an elliptic curve gives only finitely many such points P in the fixed field D. Discard their x-coordinates. (See C. L. Siegel, *Über einige Anwendungen diophantischer Approximationen*, 1929; [original and English translation](https://link.springer.com/book/10.1007/978-88-7642-520-2).)

For every remaining point K is quadratic and is not contained in D. Thus L=DK is quadratic over D, and its involution τ fixes D and sends P to −P. Discard also the finitely many x of points of order dividing two.

## 3. A proper translation group forces an isogeny lift

Let R be an m-division point of P, and consider the splitting field of the m-division fiber over L. Since E[m] is rational over L, its Galois group acts by translations W⊂E[m], by σ↦σR−R. If W is proper, then for at least one prime ℓ|m the projection [m/ℓ]W is proper in E[ℓ]. Indeed the finite primary decomposition and Nakayama's lemma say that surjectivity of every such prime projection implies W=E[m]. Choose a one-dimensional line C of E[ℓ] containing that proper projection, allowing an arbitrary line if the projection is zero.

Put R_ℓ=[m/ℓ]R and Q=φ_C(R_ℓ). Then Q is fixed by every element of the splitting field group and hence is L-rational, with ψ_C(Q)=P. No assumption on the Galois irreducibility of E[ℓ] is needed: the finite auxiliary field D already makes every C rational.

The point J=τQ+Q belongs to ker ψ_C=φ_C(E[ℓ]), so J is in E_C(D). If ℓ is odd, choose T∈ker ψ_C with 2T=−J (multiplication by two is invertible on this group). If ℓ=2, choose T∈E_C[4] with 2T=−J. Such a T is again D-rational by construction. In either case there are only finitely many possible T, independent of P.

Then Q'=Q+T satisfies τQ'=−Q', so t=x(Q') belongs to P¹(D). The corrected point satisfies ψ_C(Q')−ψ_C(T)=P, where ψ_C(T) is a fixed point of E[2], since 2ψ_C(T)=−ψ_C(J)=O. In the odd-prime case it is simply O.

## 4. The induced rational map and its marked points

The function x(ψ_C(U)−ψ_C(T)) on E_C is invariant under U↦−U because ψ_C(T) has order dividing two. It therefore descends through the x-coordinate map E_C→P¹ to a rational function f_{C,T} on P¹ over D. Its degree is ℓ, as can be seen by comparing degrees in the quotient diagram: ψ_C has degree ℓ, and both x-coordinate maps have degree two. At t=x(Q') we have f_{C,T}(t)=x(P).

For part 1, consider f_{C,T}−a. The two points of E over x=a are distinct negatives and are not points of order dividing two by the hypothesis on a. Their preimages under the translated isogeny U↦ψ_C(U)−ψ_C(T) are 2ℓ distinct points, since the isogeny is separable in characteristic zero. They form ℓ distinct pairs U,−U, with no fixed points under negation: a point of order dividing two could not map to a non-2-torsion point after translation by 2-torsion. Thus f_{C,T}−a has exactly ℓ distinct geometric zeros. It also has at least one pole, distinct from the zeros. Even for ℓ=2 the union has at least three points. Since f_{C,T}(t)−a is an S-unit, Section 1 gives finitely many t.

For part 2, every possible ℓ is at least five and odd, so ψ_C(T)=O. The ℓ points of ker ψ_C are one point fixed by negation (the identity) and (ℓ−1)/2 distinct negative pairs. Their images under x give exactly (ℓ+1)/2 distinct geometric poles of f_{C,T}. This is at least three. Applying the integral-value part of Section 1 gives finitely many t since f_{C,T}(t)=x is an S-integer.

In both parts there are only finitely many C,T and corresponding rational maps. Therefore the set of x=f_{C,T}(t) admitting any proper translation group over L is finite. The group over K(E[m]) contains the translation group over the enlarged field L, so it too is full outside this exceptional set. The same argument proves the stated extension by any additional fixed finite field.

## 5. Fiber irreducibility and shifted powers

The full relative group is transitive on the m² division points. Their x-coordinate labels are distinct unless P=−P, already excluded: identical x would imply two points are negatives or equal. Conjugation over F sends P only to P or −P, and the latter changes division points to their negatives without changing the set of x-labels. Consequently the monic polynomial of these labels has coefficients in F, and transitivity over L implies irreducibility over L, over K, and over F. For the stated connected real case multiplication by m on the real circle group has exactly m real preimages. A real x-label must be represented by a real division point, since complex conjugation cannot take such a point to its negative while fixing P≠−P.

In particular take integers a₀≥2 and c>0, choose n=3s+r with r∈{0,1,2}, and write a₀^n+c=D_n z² with D_n squarefree. Then put

E_r: y²=x³+a₀^(2r)c,   P_n=(a₀^(s+r), a₀^r z√D_n).

For each fixed residue class r the curve is fixed, x(P_n) is a unit outside the fixed prime divisors of a₀, and x=0 on E_r does not give a 2-torsion point. Thus every fixed division modulus m gives full translations for all sufficiently large n, for any integer base a₀, not only 2. This gives a shorter proof of the fixed-m part of [the dyadic all-composite theorem](dyadic-all-composite-division-fields.md), and extends it to arbitrary bases and fixed S-unit families. The earlier explicit dyadic proof remains stronger where it gives a threshold independent of m or explicit local discriminants. Part 2 also applies to arbitrary integral x on a fixed elliptic curve when m is coprime to six.

The conclusion concerns division fields of actual fixed-curve points. It does not establish squarefreeness of a₀^n+c or bound the number of exceptional square owners in the underlying shifted-power sequence.

## 6. Why the coprimality restriction in the integral-only version matters

Without the shifted-unit hypothesis, primes 2 and 3 cannot simply be included for arbitrary curves and fixed S. Here are two explicit infinite families.

For ℓ=3 take E:y²=x³+1. The quotient by the subgroup generated by (0,1) is E':y²=x³−27; its dual isogeny ψ:E'→E has x-coordinate map (t³−108)/(9t²). For t=2^k, k≥3, set Q'=(t,√(t³−27)) and P=ψ(Q'). The x-coordinate of P is in Z[1/6], and is unbounded and eventually increasing. The y-coordinate is a nonzero rational multiple of y(Q'), so Q' is defined over K=Q(y(P)). For a point R satisfying φ(R)=Q', one has [3]R=ψφ(R)=P and all translations over K(E[3]) are in ker φ, a proper line. Thus there are infinitely many such integral-only exceptions.

For ℓ=2 take E:y²=x³−x, quotient by (0,0), with E':y²=x³+4x. The dual x-map is (t+4/t)/4. For t=2^k, k≥3, set Q'=(t,√(t³+4t)), P=ψ(Q'). Then x(P) lies in Z[1/2], grows without bound, and again y(P) is a nonzero rational multiple of y(Q'), so Q' is K-rational. The translations in the two-division fiber lie in the kernel of the quotient isogeny, which is a proper line of E[2].

These are counterexamples only to removing the coprimality restriction from the general S-integral version; neither family contradicts the shifted-S-unit theorem or gives an exception in the claimed fixed-power families.

## 7. A uniform extension: arbitrary exponents on a fixed finite prime support

**Theorem.** Fix a finite nonempty set Λ of rational primes. In part 1 of the main theorem, one finite exceptional set of x works simultaneously for every m≥2 whose prime divisors lie in Λ, with no bound on the exponents of these primes. In part 2 the same uniform conclusion holds if Λ is disjoint from {2,3}.

Choose D₀/F finite Galois containing E[ℓ] for all ℓ∈Λ, all the corresponding cyclic quotient curves and isogenies, and all the 4-torsion of the quotient curves for ℓ=2. Any prescribed additional fixed finite field may be included. Let

A∞ = D₀(E[d] : every prime divisor of d is in Λ).

This infinite Galois extension is unramified outside a fixed finite set of finite places of F: include the ramified places of D₀, bad reduction of E, and places above Λ. At any other place the prime-to-residue-characteristic torsion of the good-reduction curve is unramified, by the finite étale torsion group scheme over the unramified local base. Consequently only finitely many quadratic K/F can be contained in A∞. Indeed such fields are unramified outside that fixed set; there are finitely many quadratic extensions with this property (by local finiteness and Hermite–Minkowski, or quadratic Kummer theory and the finiteness of the unit and ideal-class groups modulo squares). For those finitely many K, Siegel's theorem excludes all but finitely many x of the S-integral points considered here. Thus after a finite exclusion K∩A∞=F.

Suppose a permissible m has a proper translation group even after base change to K A∞. The same finite prime projection argument as before gives ℓ∈Λ with proper projection and a cyclic subgroup C. The isogeny lift Q lies in E_C(K A∞), and its correction Q'=Q+T by a fixed torsion point T in D₀ makes it anti-invariant under the involution τ of K A∞/A∞. Thus t=x(Q') belongs to P¹(A∞), and ψ_C(Q')=P+ψ_C(T) with fixed ψ_C(T) of order at most two.

For each g∈Gal(A∞/D₀), extend g uniquely to K A∞ fixing K. The extensions commute with τ, because K∩A∞=F and both extensions over F are Galois; equivalently their Galois group is the direct product in this compositum. Since g fixes P, the isogeny and T, the difference V_g=gQ'−Q' lies in ker ψ_C. All points of this kernel are D₀-rational. Therefore the orbit of Q', and in particular of t, under Gal(A∞/D₀) has at most ℓ elements. In addition τ fixes V_g but satisfies

τ(V_g)=gτ(Q')−τ(Q')=−V_g.

If ℓ is odd, this forces V_g=O. Hence t∈P¹(D₀) already, independently of the torsion levels in A∞. For ℓ=2, t generates an extension of D₀ of degree at most two, contained in A∞. Such quadratic fields are unramified outside a fixed set of primes of D₀ and are therefore again finite in number. Their compositum with D₀ is a fixed finite field D₁, independent of m. In every case t∈P¹(D₁). This use of degree at most two can also be replaced by bounded-degree local finiteness and Hermite–Minkowski using the orbit bound ℓ.

Now the finite list of f_{C,T} maps is fixed once Λ is fixed. The three-puncture S-unit argument, applied over D₁, yields a finite set of possible x independently of m. Hence the entire group over K A∞ is E[m] for every allowed m outside this one finite set, which also proves the conclusion over K(E[m]).

There is a useful local-in-the-modulus version of the argument for each fixed odd prime ℓ. Fix D₀ only for that ℓ and its quotient curves. For any m divisible by ℓ, and any finite Galois field A/F containing D₀ and E[m], if K is not contained in A, the involution argument descends the corrected isogeny lift all the way to D₀. Consequently (under the unit hypothesis, or under integrality if ℓ≥5) the ℓ-projection is full outside a finite exceptional set independent of the other prime divisors or powers in m, whenever this quadratic-disjointness condition holds. This last condition cannot automatically be imposed on unrestricted torsion fields, which can contain additional quadratic fields.

For the fixed-base shifted-power families in Section 5, this improves “each fixed m” to one threshold in n for **all** m supported on any prescribed finite prime set Λ. It does not give a common threshold over an unbounded set of auxiliary primes. The theorem remains a full-division-field statement, not fixed-shift squarefree infinitude.

## 8. CM refinement: arbitrary extra torsion primes, and uniformity in all moduli on the noncube dyadic residues

There is another strengthening when E has complex multiplication and all its endomorphisms are defined over the fixed base F. Then the full torsion representation is abelian: at each prime its action on the rational Tate module commutes with the CM quadratic algebra, whose centralizer is commutative, and hence all finite torsion restrictions commute.

Fix an odd prime ℓ, and retain the S-unit hypothesis of Part 1 (or just the S-integral hypothesis when ℓ≥5). There is then a finite exceptional set independent of **all** m divisible by ℓ, with no restriction on the other primes dividing m: the ℓ-projection of the translation group is full for every such m.

To prove this, choose D₀=F(E[ℓ]) as the fixed torsion field, over which all the ℓ-isogeny quotients and their dual kernels are defined. As before, only finitely many relevant x have K⊂D₀ by Siegel. For any m divisible by ℓ put L=K D₀(E[m]); this is abelian over F by the CM torsion property and the fact that K/F is quadratic. If the ℓ-projection over L is proper, form the quotient lift Q∈E_C(L) with ψ_C(Q)=P as in Section 3.

Since K is not contained in D₀, choose τ∈Gal(L/D₀) acting nontrivially on K, so τP=−P. For every g∈Gal(L/KD₀), put V=gQ−Q and J=τQ+Q. Both lie in ker ψ_C⊂E_C(D₀). In particular they are fixed by g and τ. Abelianity now gives

V=τV=g(τQ)−τQ=g(−Q+J)−(−Q+J)=−V.

As ℓ is odd, V=O. Thus Q descends to KD₀. Over this quadratic extension of D₀, correct by a half of −J in the odd-order kernel as before. The corrected x-coordinate lies in D₀. The three-puncture argument yields finitely many x, with no dependence on m. This proof works even when K is contained in the larger torsion field; that is the new role of CM abelianity, compared with Section 7.

For the actual dyadic sequence 2^n+c with fixed c positive odd, take F=Q(ζ₃), E_B:y²=x³+B with B=2^(2r)c, r=n mod 3, and the normalized actual point of Section 5. The preceding theorem at ℓ=3 supplies one eventual threshold in n for the full 3-projection over every m containing 3. For every ℓ≥5, the uniform dyadic primitivity and local scalar-Sah argument in [all composite division fields, §2](dyadic-all-composite-division-fields.md) already supplies full ℓ-projection for all m containing ℓ, including any powers of 2 or 3 elsewhere in m, throughout a single primitivity range independent of ℓ. For ℓ=2, if B is not a rational cube, [the noncube Sah argument, §3](dyadic-all-composite-division-fields.md) likewise works uniformly for every even m.

Combining primary projections, we obtain:

* For every fixed positive odd c, after one threshold depending on c and the residue r but **not m**, all odd-primary projections are full for every m≥2. In particular the full relative translation group is E[m] for every odd m simultaneously.
* On each residue with B noncube, the full relative translation group is E[m] for **all m≥2 simultaneously** after the one threshold. If c is not a cube this includes all three residues; if c is a cube, it includes r=1,2.

The finite exceptional set for ℓ=3 is not given numerically. The proof can therefore assert an eventual threshold but not an explicit cutoff.

When B=b³ is a rational cube, the restriction on the even primary part cannot be eliminated in a uniform-all-m statement. At any actual point with x=N>0, the rational number α₀=N+b has its square root in a finite cyclotomic field (the elementary quadratic case of Kronecker–Weber, or quadratic Gauss sums). Choose an even m divisible by that cyclotomic conductor. The Weil pairing places the corresponding roots of unity and hence √α₀ in the m-torsion field. The two other halving radicands α₁=N+bζ₃ and α₂=N+bζ₃² have product with α₀ equal to y(P)². The field K(E[m]) contains ζ₃, for instance from the 2-torsion splitting polynomial. Therefore the three halving squareclasses have rank at most one in this field. The elementary halving criterion of the linked composite theorem gives a proper mod-2 translation projection for this choice of m. Thus even though each fixed even m eventually has full group and each fixed finite prime support works uniformly, no threshold can ensure full group for every unrestricted even m on the cube residue: m can depend on the actual row.

This uniform division-field result strengthens the global structural understanding of the actual points. No conclusion about the existence or absence of even prime-square depth at an arbitrary exterior prime of 2^n+c follows from it.

## 9. Effective exceptional-set enumeration for the unshifted Mordell S-unit family

For E:y²=x³+B with fixed nonzero B, the unshifted S-unit case x∈O_{F,S}× admits an effective version in principle, including the fixed-support and CM refinements above. For the step excluding K contained in a fixed field D, enlarge D to a fixed field D' by adjoining square roots of generators of the finitely generated S-unit group of F, including generators of its finite torsion subgroup. Thus every such x has a square root in D'. Put w=x√x, so w²=x³ and w is an S'-unit in D' after enlarging the fixed places. When y∈D, enlarge S' further by primes of 2B and any coefficient denominators. Then α=y+w and β=y−w are S'-integers, and αβ=B is a nonzero S'-unit, so both α,β are S'-units. The normalized variables u=α/(2w), v=−β/(2w) satisfy

u+v=1,   uv=−B/(4x³).

An effective two-variable S-unit equation solver in D' enumerates finitely many candidates; each solution gives at most three possible x by the second identity. In the rational dyadic family it gives at most one positive x. This replaces the qualitative Siegel step for this Mordell, x-unit family. The three-puncture step of Section 1 itself likewise reduces to effective two-variable S-unit equations, with explicitly constructed fields and enlarged finite prime sets.

For a fixed finite prime support, the finitely many quadratic fields needed in Section 7 can be over-enumerated by all quadratic extensions unramified outside the explicit fixed places, via unit and ideal-class squareclasses; this is an effectively finite computation. One need not determine which of them are actually contained in the infinite torsion field. For Section 8 the odd-prime CM reduction uses just the fixed field D₀. Thus the eventual dyadic moduli-uniform cutoff on the noncube residues can in principle be obtained from finitely many effective S-unit computations (together with the earlier explicit primitivity range). No numerical cutoff was computed here. This effectiveness claim is restricted to the unshifted x-unit Mordell family, not the general shifted-unit or integral-only statements.
