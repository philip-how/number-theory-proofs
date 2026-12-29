# Exact away-modulus discriminants of all fixed composite dyadic division fields
29 December 2026. AI-assisted research note. This is a local refinement of [all fixed composite division fields](dyadic-all-composite-division-fields.md) and the [global prime-division discriminant theorem](elliptic-global-rational-prime-division-discriminants.md). It does not rule out isolated prime-square contacts.

Fix positive odd c and integer m≥2. For all sufficiently large n, use the actual data 2^n+c=Tz², n=3s+r (0≤r<3), B=2^(2r)c, N=2^(s+r), E_B:y²=x³+B, P=(N,2^r z√T), K=Q√T. The rational x-fiber field of [m]R=P is irreducible of degree m² by the preceding all-composite theorem. Its rational twist presentation uses
 E_D:Y²=X³+D, D=B T³, P'=(TN,2^r T² z).
Multiplying x by T identifies the two rational x-fibers. Note gcd(T,c)=1 and T is odd. Put J=m², g_2=gcd(2,m)², g_3=gcd(3,m). Then at every rational q not dividing m the maximal-order field discriminant exponent is as follows.

**q≥5.** If q|T, the exponent is (J−1_{m odd})/2. Otherwise if q∤B it is zero. If q|B (necessarily q∤T), put t=6/gcd(6,v_q(B)). In the following table t denotes the exact tame inertia order; the discriminant exponent is J−b_t where b_t is the number of label orbits:
 t=1: b_t=J;
 t=2: b_t=(J+g_2)/2;
 t=3: b_t=(J+2g_3)/3;
 t=6: b_t=(J+g_2+2g_3+2)/6.

**q=2** (m odd). If r=2 the exponent is zero. If r=0 or1 it is 2(J−1_{3∤m})/3.

**q=3** (3∤m). Determine whether D is a cube in Q_3, equivalently whether B is. For noncube D put j=2 if v_3(D)≡0 mod3 (unit noncube after cube scaling), and j=6 otherwise. Then
 d_3 = J−(J+g_2+6 gcd(2,m)+4)/12 + j(J−1)/6.                (1)
For D cube, put e=1 if v_3(N³+B)>0, and e=0 otherwise. Then
 if m odd: d_3=3(J−1)/4;
 if m even and e=0: d_3=3J/4−2;
 if m even and e=1: d_3=3J/4.
Thus for m odd coprime6 these reduce to the prior global rational theorem. When 3 or 2 divides m, new fixed-point counts appear even at primes not dividing m. No formula here is claimed at q|m.

## 1. General local principles

For any fixed q∤m, pass to a sufficiently large finite unramified extension U of Q_q, which leaves local algebra discriminant exponents unchanged. For an elliptic curve with potentially good reduction, after a finite extension of U with good reduction, reduction identifies each prime-to-q m-fiber with its m² geometric special-fiber preimages of the actual reduced point: multiplication by m is finite étale on the good proper model and formal multiplication by m is an isomorphism. Reduction of m-torsion is injective. The inertia action on the fiber therefore equals its action on these reduced labels. If the reduced point is O, its unique formal preimage is an inertia-invariant origin, so the action is linear. If a rational local m-preimage exists for any other reason, this likewise gives linear inertia. In the tame case the different exponent of the rational fiber algebra equals degree minus number of inertia orbits. In the wild case the Artin conductor/discriminant formula for the permutation representation adds, for each lower group I_i (i≥1), the codimension of its invariants weighted by |I_i|/|I_0|. These are standard local facts also used in the companion theorem.

## 2. q≥5

If q|T then q∤B, so E_B has good reduction and K/Q_q is ramified quadratic. All prime-to-q preimages over K are unramified. In the rational x-fiber sign is absorbed: if σ is the ramified involution, labels transform as R↦−σR. The linear part on m-torsion is negation, because good-reduction torsion is unramified. When m odd, a map v↦b−v has one fixed label. When m even, projection to the halfpoint fiber by multiplication by m/2 shows no fixed labels: a hypothetical fixed halfpoint R_2 would satisfy −σR_2=R_2, but σ acts trivially on its good reduction over the enlarged unramified residue field, so 2 times its reduction would be O. In fact [2]R_2=P reduces to the nonzero 2-torsion point given by N mod q, y=0 (q|T, q∤BN). Contradiction. Thus the involution has only transpositions in the even case and one singleton plus transpositions in the odd case, giving d_q=(J−1_{m odd})/2.

If q∤BT, E_D has good reduction, so d_q=0. If q|B and q∤T, the exponent of the sextic twist is v_q(B); the curve acquires good reduction over a tame extension of ramification degree t=6/gcd(6,v_qB) by scaling with a sixth root of D (unit part can be absorbed over U). The inertia acts on its good reduction by the corresponding order-t CM automorphism. The actual rational P' lies in the identity reduction subgroup over the original local field: its x,y are units, and if the model is minimal additive it reduces to a nonsingular point of its cuspidal cubic (y nonzero, q≥5). If a rational minimal scaling removes a positive sixth-power valuation, its scaled x is nonintegral, so it is already formal. If the scaled model is good there is no inertia at all. In the additive case the identity reduction subgroup is an extension of the nonsingular additive group by the formal pro-q group; multiplication by m prime to q is an automorphism there, giving a local origin in the m-fiber.

Hence inertia acts linearly. In characteristic q≥5, nonidentity CM automorphisms of orders2,3,6 have respectively fixed torsion label counts gcd(2,m)², gcd(3,m),1: negation fixes E[m]∩E[2], order3 difference is a separable degree-3 isogeny with kernel order3, and order6 difference is a unit CM automorphism (minimal polynomial X²−X+1). Burnside's lemma now gives the table for cyclic inertia of order t.

## 3. q=2 and m odd

For n≥3 the unit 1+2^n/c is a square in Q_2, so T and c have the same local squareclass. Thus D=2^(2r)cT³ is square in Q_2, with v_2(√D)=r. Pick the sign S=(0,√D) of the rational 3-torsion point closest to P'. As n increases, P'−S tends arbitrarily deeply into the formal group over Q_2. For example y(P')²−D=(TN)³ and v_2(TN)=s+r→∞; the smaller valuation of y(P')±√D is bounded by v_2(2√D)=r+1, and the other tends to infinity, so the addition formula with the closer sign gives a formal point of depth tending to infinity. Since m odd, it is divisible by m in the formal group. Accordingly the actual inertia action on the m-fiber of P' is isomorphic to that of the point S, by translation by a rational preimage of P'−S.

Use the good model from the companion theorem: u⁶=4D, X'=u²X, Y'=u³(Y+1/2) on E_D, giving Y²+Y=X³. Choose u³=2√D already rational. The tame inertia order is t=3/gcd(3,v_2(4D))=3/gcd(3,2+2r). When t=1 there is no ramification. Otherwise inertia generator acts on good reduction by (X,Y)↦(ζ₃^(-2)X,Y), and its fixed geometric points are exactly O and (0,0),(0,1), the order-3 kernel. The reduced S is one of the two nonzero kernel points. Therefore the m-fiber of S has a unique fixed point of the generator if 3∤m, and none if 3|m; its other labels are three-cycles. This gives the exact q=2 formula.

## 4. q=3 and m prime to 3

Use the explicit good model of the global prime-division companion: take d³=D,u⁴=3d², and substitute x=u²X−d, y=u³Y. The model Y²=X³−√3 X²+X has supersingular good reduction Y²=X³+X. The companion calculation proves that, over U, the inertia group is C4 if D is cube, and otherwise C3⋊C4 (the C4 generator inverts C3), with wild lower ramification groups C3 for j=2 or6 levels according as v_3D≡0 mod3 or not; all further groups trivial. These exact local good reduction and ramification computations are independent of m.

If D is noncube, the order-three wild element acts on good reduction by a nonzero translation in X (and fixes Y). It therefore fixes no geometric point except O. Because P' is rational over the original local field, its reduction is fixed by inertia, so it must reduce to O. The m-fiber consequently has an invariant formal origin, and its inertia action is linear. The group C3⋊C4 of order12 has one identity, one element order2, two order3, six order4, and two order6 (write elements a^i b^j with b acting by inversion). Their fixed counts on E[m] are J, g_2,1,gcd(2,m),1 respectively. For order3 this follows from the nonzero wild translation on X just noted; for order4 the automorphism difference has separable degree2 (ker(φ−1) consists of O and the unique fixed affine 2-torsion point); order6 has difference a unit, or directly if φ=−ρ then φ−1=−(ρ+1), a unit because ρ²+ρ+1=0. Burnside gives number of I_0 orbits (J+g_2+6 gcd(2,m)+4)/12. The wild subgroup C3 has (J+2)/3 orbits, hence codimension 2(J−1)/3, weighted by 1/4 each of the j lower levels. This proves (1).

If D is cube then d=T d_B with d_B³=B in Q_3. The good-model x coordinate of P' is (TN+d)/u², of 3-adic valuation
 v_3(N+d_B)−v_3(d_B)−1/2.
Here N is a 3-unit. If v_3(d_B)>0, the valuation is negative, N³+B is a unit, and P' reduces to O. If d_B unit, the valuation is negative unless N+d_B divisible by3, which holds exactly when N³+B is divisible by3. In that contact case the valuation is positive and the good-model equation forces Y positive valuation also; the reduced P' is (0,0), the nonzero 2-torsion point fixed by the tame C4 generator. Thus noncontact means reduced point O, and contact means the unique nonzero fixed point of the order4 automorphism.

For odd m the fixed counts under the order4 generator and its square are always one, regardless of these two possible target points (both belong to the relevant 2-primary fixed groups, on which odd multiplication is invertible), so d_3=3(J−1)/4. For even m and noncontact the linear fixed counts under generator, square, inverse generator are 2,4,2: Burnside gives (J+8)/4 orbits, hence 3J/4−2. For even m and contact there are no fixed labels under any nonidentity element of C4, because a fixed point lies in the 2-torsion subgroup (for generator or its square), killed by even m; it cannot map to the nonzero reduced target. All cycles then length4, giving 3J/4.

The q=2 and q=3 calculations account exactly for the additional 2- and 3-primary phenomena away from division primes. The remaining local exponents at q|m are not addressed here.
