# Actual +3 elliptic point is primitive for every parity kernel (and exact rank-one local saturation)

2 January 2027. A different all-row arithmetic rigidity theorem, independent of six-exponentials cofactor-profile assumptions. No squarefree-infinitude conclusion. It strengthens the actual-point nondivisibility/height thresholds in the prior CM/Kummer arguments. The point is globally primitive at arbitrary prime factors, even when the parity kernel is composite and erased owners uncontrolled.

## 1. Setup and elementary local facts

Write n=3k+r, r∈{0,1,2}, k≥3, and the literal row
  2^n+3=T z²,  T>0 squarefree, z>0.
Then T,z odd, T≡3 mod8, Tz coprime3, T>1. Put X=2^(k+r), B=3·2^(2r), and
  E_T: y²=x³+B T³,
  Q=(T X, 2^r T² z).
This is the same genuine point as in dyadic-plus3-exact-rational-2selmer-prime-kernel.md (where Q is proved non-torsion and nonzero in E_T(Q)/2E_T(Q) for arbitrary T). The displayed integral short model is sixth-power-free; it may be nonminimal at2, which is harmless below.

For such short integral Weierstrass models over Q_q, the subset H of points with negative v_q(x), together with O, is the formal group at infinity with parameter t=−x/y∈q Z_q. It is a pro-q subgroup; v_q(x)=−2v_q(t). This is true on the integral model without minimality. In particular if an integral affine point Q=[m]P with P rational, then P itself is integral, since a nonintegral P at any q lies in H and every multiple remains in H. For q≥5 the displayed model is minimal. The nonsingular reduction subgroup E_0(Q_q) is a subgroup, so if an integral point Q has singular reduction, then any preimage P=[m]^{-1}Q cannot have nonsingular reduction.

At2 the local torsion point
  S=(0,y0),   y0²=B T³,  v2(y0)=r
exists, because 3T³≡1 mod8; its two possible signs are the two nonzero exact order-three points with x=0. The odd part of the finite quotient E_T(Q_2)/H has order exactly3. Indeed j=0 is integral, hence reduction is either good or additive potentially good (not multiplicative). On a minimal model E_0/E_1 has size #E(F2) in the good case, at most5 by Hasse, and the odd-order S injects into it, giving exactly3. In the additive case E_0/E_1 is additive F2 and the geometric component group has order≤4 (Kodaira types II, III, IV, I0*, IV*, III*, II*, with wild variants still same component bounds); its order on rational points divides that geometric order, so the odd part is at most3, and at least3 because S not in pro-2 E_1. For a nonminimal short H, its intersection with minimal E_1 is open in each, and both H and E_1 are pro-2, so the same odd part of the respective finite quotients follows. The class of S has exact order3 in E_T(Q_2)/H. For any integer m coprime6, multiplication [m] is an automorphism of this finite quotient and of H; it is therefore an automorphism of the full local group. On H its formal power series [m](t)=mt+O(t²) is isometric for v2. These standard local facts can also be seen directly via the integral formal group and the Kodaira component classification.

Choose the sign of S with y(Q)/y0 congruent1 mod4. The ratio is a 2-adic unit and
  v2((y(Q)/y0)²−1)=v2(X³/B)=3k+r.
Hence v2(y(Q)+y0)=r+1 and v2(y(Q)−y0)=3k+2r−1. Addition on the short model gives
  x(Q−S)=((y(Q)+y0)/x(Q))²−x(Q).
Its unique least-valuation term has v2=2−2k<0. Thus Q=S+R with R∈H and exact v2(t(R))=k−1. In particular Q mod H has exact order3 and is not divisible by3 in E_T(Q_2).

We also need the precise converse arithmetic of x on this torsion coset. For any nonzero R∈H, write t=t(R), u=x(R), and y(R)=−u/t. The curve equation yields 1/t²−u=y0²/u². Applying the addition formula with S gives the exact identity
  x(S+R)=2y0/(t u)+2y0²/u²
         =(2y0/(t u))(1+y0 t/u).
Since v2(u)=−2v2(t) and v2(y0)≥0, the second factor is a unit. Therefore
  v2(x(S+R))=r+1+v2(t(R)).                                (1)
This holds for either sign of S and removes any nonminimal-model ambiguity.

## 2. Global primitivity for all actual T

**Theorem.** For every genuine row with k≥3, the point Q is primitive in the rational Mordell–Weil group: there is no integer m>1 and rational P with Q=[m]P. In fact E_T(Q) has no rational torsion, so this is also primitive modulo torsion.

Proof. Rational torsion on a sixth-power-free Mordell model y²=x³+b with positive b is nontrivial only for b square or cube (or the special b=1). Here b=B T³ has v3=1, hence neither square nor cube. Alternatively this is the standard rational torsion classification for j=0; the same classification is in Ghadermarzi, Integral multiples of integral points on Mordell curves, Lemma 2.3 (see primary article linked below). Q non-torsion and nonzero in E_T(Q)/2E_T(Q) by the known explicit 2-Kummer parity test: choose any q|T; in F=Q(cuberoot B), x(Q)+Tβ=T(X+β) has even valuation at the selected simple root and odd at all other local factors, a nonzero squareclass. Such q>3 exists. Hence m must be odd. Section 1 shows 3∤m already over Q_2. We may therefore assume gcd(m,6)=1.

By the integral formal subgroup observation P=(x_P,y_P) is integral. At any q|T, q≥5, Q has singular reduction since v_q(x_Q)=1 and v_q(y_Q)≥2. Thus P has singular reduction as well, giving v_q(x_P)≥1. But if v_q(x_P)≥2 then v_q(x_P³)>v_q(B T³)=3, implying v_q(y_P²)=3, impossible. Thus v_q(x_P)=1 at every q|T.

At3, v3(B T³)=1; x_P divisible3 would again force v3(y_P²)=1, impossible. At any q∤6T, the model has good reduction. If q divides x_P, its reduction is a nonzero point with x=0 and y²=B T³≠0. This is an exact order-three point (horizontal tangent intersects with multiplicity3). Then [m]P mod q is also a nonzero point of that same order-three subgroup, hence has x=0. But x(Q)=T X is coprime q, contradiction. We conclude
  x_P=±T 2^j,  j≥0.                                      (2)
The possibility x_P=0 is excluded by b nonsquare. At2, multiplication by m is an automorphism of the full local group. If S' is the unique element of the cyclic subgroup <S> with mS'=S and R'∈H is the unique preimage of R, we must have P=S'+R'. Then S' is one of ±S, v2(t(R'))=k−1, and (1) yields v2(x_P)=k+r. In (2), j=k+r and x_P=±x(Q). The negative case would give y_P²=T³(B−X³)<0 since 2^n>3. Thus x_P=x(Q) and P=±Q. Non-torsion Q now contradicts m>1. ∎

This proof is entirely local-global elementary apart from the quoted basic Mordell torsion and 2-Kummer facts; it uses no height threshold on the prime divisor of m, no rank-one assumption, no condition on z, and no class capacity or auxiliary marker hypothesis. In particular every actual rational point gives a nonzero mod-p rational Kummer class for EVERY prime p, not only p larger than a height-bound threshold. For rank one, Q is necessarily a generator up to sign.

Primary references for standard terminology: Ghadermarzi, Integral multiples of integral points on Mordell curves, quasi-minimal integral model and torsion classification Lemma 2.3, https://www.impan.pl/shop/publication/transaction/download/product/115286?download.pdf (lines 223–249 in primary indexed text). Formal group and reduction filtration: Silverman, Arithmetic of Elliptic Curves, Ch. VII. Kodaira component size: all additive types except multiplicative I_n have geometric components ≤4, potentially good follows v(j)≥0. The exact all-T Kummer vector and T properties were independently audited in the linked repository proof.

## 3. Full rational rank-one localization at every actual repeated prime

If rank E_T(Q)=1, primitivity and absence of torsion give E_T(Q)=ZQ. At any actual odd repeated prime p≥5 let h=v_p(2^n+3)≥2 and e=floor(h/2)≥1. Use the same integral model, H_p its formal subgroup (minimal at p). The duplication formula gives
  x(2Q)=x(Q)(x(Q)^3−8 B T³)/(4 y(Q)^2).
For even h=2e, p∤T, x(Q) unit, y(Q) of valuation e; x(Q)^3−8 B T³=y(Q)^2−9 B T³ is a unit. Hence v_p(x(2Q))=−2e. For odd h=2e+1, p|T, valuations of x(Q), y(Q), B T³ are 1,e+2,3. Then x(Q)^3−8 B T³=y(Q)^2−9 B T³ has valuation3 and again v_p(x(2Q))=−2e. In both cases Q∉H_p and 2Q∈H_p, with exact formal parameter v_p(t(2Q))=e. Therefore the reduction class of Q mod H_p has exact order2 and
    closure(E_T(Q)) ∩ H_p = closure(Z·2Q).
For p≥5 the formal logarithm is an isometric additive isomorphism H_p→p Z_p, so this closed subgroup is exactly p^e Z_p. The rank-one rational local index at an arbitrary actual repeated owner is therefore p^(e−1), with no missing unknown global saturation factor. At p=2, use H_2={R:v2(t(R))≥2} and Q=S+R as above. Its class in E_T(Q_2)/H_2 has order3, and log on H_2 is an isometric isomorphism to 4 Z_2. The local rational image inside H_2 has log lattice 2^(k−1) Z_2, hence exact index 2^(k−3).

Thus on previously established exact rank-one parity kernels, the native dyadic digit and any actual repeated-prime depth determine exact rational local saturation (even or odd contact). In particular at even contact h≥4 or odd h≥5, Q is locally divisible by p at p but globally not; for h=2,3 the local formal logarithm is primitive. This is a direct detector of the true erased depth in a genuine arithmetic quotient, but no uniform upper bound on the local indices is inferred.


## 4. Every actual reciprocal companion is primitive as well, all six n colors

Write n=6J+a, 0≤a<6, J≥1. For the very same actual T,z, define the rational reciprocal twist and point
  E'_T: y²=x³+C T³,   C=9·2^a,
  Q'=(3T/2^(2J), 3T²z/2^(3J)).
The equation follows from x(Q')³+C T³=9T³2^(−6J)(2^n+3). This is exactly the scaled rational twist of the reciprocal point in dyadic-plus3-sextic-reciprocal-joint-kummer.md §7: there B=3·4^r, δ=2^d, d≡k+r mod2, and δ³B²=9·2^(3d+4r); after scaling off 2^6 powers the remaining exponent is a=n mod6. No restriction to n≡0 mod6 or split owner p is imposed here.

**Theorem.** The rational E'_T point Q' is primitive for every genuine T, arbitrary composite parity kernel. The curve has no rational torsion and Q' is non-torsion. The torsion statement follows because C T³ is sixth-power-free, has v3=2 (not a cube), and has a prime divisor of T of odd valuation3 (not a square). Q' is non-torsion also by its nonintegral x-coordinate at2 and Nagell–Lutz.

Suppose Q'=[m]P for m>1. At every odd q, P is integral because Q' is integral there and the formal-at-infinity subgroup excludes nonintegral preimages. At any q|T (q≥5), the model is minimal and Q' has singular reduction, so P must have singular reduction and v_q(x(P))=1 as in §2. Then v_q(y(P))≥2 because the equation reduces both x(P)^3 and C T³ to multiples of q³. If Q' were twice a rational point P0, the same reasoning applied to P0 yields
  v_q(x(2P0))=v_q(x(P0)(x(P0)^3−8 C T³)/(4 y(P0)^2))
             =4−2v_q(y(P0))≤0,
since x(P0)^3−8 C T³=y(P0)^2−9 C T³ has valuation3. This contradicts v_q(x(Q'))=1. Thus m odd. This direct duplication argument can replace the prior 2-Kummer citation in §2 for Q itself as well, with C replaced by B.

At3, T≡(−1)^n mod3 and a≡n mod2, so 2^a T³≡1 mod3. Hence the local point S3=(0,y0), y0²=C T³, v3(y0)=1 exists in Q_3 and has exact order3. The ratio (y(Q')/y0)²−1=x(Q')³/(C T³)=3·2^(−n) has valuation1. Choose the sign of y0 which makes y(Q')/y0≡1 mod3. It follows that v3(y(Q')−y0)=2 and v3(y(Q')+y0)=1. In particular the local 3-isogeny descent class y(Q')−y0 is NONCUBE.

For completeness, the map E'_T(Q_3)→Q_3^×/Q_3^×³ given by P↦y(P)−y0 away from S3,O (with its continuous extension) is a homomorphism. Direct proof: a generic line y=λx+ν through P_1,P_2 intersects at −(P_1+P_2); the product of y_i−y0 over the three intersections is (ν−y0)^3 by evaluating the monic intersection polynomial x³+y0²−(λx+ν)² at (y0−ν)/λ. Similarly (y(P)−y0)(−y(P)−y0)=−x(P)^3 is a cube. These yield the group law modulo cubes for generic lines. At S3, y−y0=x³/(y+y0) gives the continuous extension class (2y0)^(−1); at O, with formal t, y−y0≈−t^(−3) times a principal unit sufficiently deep to be a cube, so the extension there is trivial. The map is locally constant, so the generic formula extends by perturbation to all pairs. This verifies the needed homomorphism independently. Hence a point divisible by3 has trivial cube class, and 3∤m.

Now at3, Q' has singular reduction on the minimal model (v3Δ=7<12), so x(P) is divisible by3. If j=v3(x(P))≥2, then y(P) has valuation1 and by choosing a sign S3' as above, v3(y(P)+y0')=1. Consequently x(P−S3')=((y(P)+y0')/x(P))²−x(P) has valuation 2−2j<0. Thus P=S3'+R with R in the formal subgroup of depth v3(t(R))=j−1. Since m coprime3, mP=[m]S3'+[m]R has nonzero same-order-three torsion component and formal parameter depth j−1. The exact algebraic identity from (1), now at3 with v3(2y0)=1, gives v3(x(mP))=1+(j−1)=j, impossible since v3 x(Q')=1. Thus v3 x(P)=1.

At2 the displayed coefficient C T³=9·2^a T³ is sixth-power-free. The standard short Mordell minimality criterion (Ghadermarzi primary article, opening before Thm 1.1, citing Voutier–Yabuta Lemma 4.7) is that such a model is globally minimal iff b≠16 mod64. Here for a≠4 the coefficient has unequal 2-adic valuations to16; for a=4 it is ≡48 mod64 because T≡3 mod8. Hence the model is minimal and its discriminant has positive valuation 4+2a. Since j=0 it has additive potentially good reduction at2. Therefore the finite quotient by its formal group H has order with prime factors only2,3, from the additive residue count and geometric component order≤4 as in §1. As gcd(m,6)=1, [m] is an automorphism of this quotient and is isometric on H. The actual Q' is formal at2 with t-depth J (v2 x=−2J,v2 y=−3J). Consequently P∈H with the same depth and v2 x(P)=−2J.

At every remaining q∤6T, Q' has unit x-coordinate and good reduction. A negative x-valuation for P would place it in the formal group, impossible for an integral multiple there. A positive valuation would place its reduction in the nonzero order-three subgroup with x=0, impossible for the x-unit multiple with 3∤m. Hence x(P) has no other prime in numerator or denominator. Combining the exact valuations gives x(P)=±3T/2^(2J). If negative, then
  y(P)^2=9·2^(−6J) T³(2^n−3),
so T(2^n−3) is a rational square and hence an integer square. But for every prime q|T, q∤6 and q divides 2^n+3, thus q does not divide 2^n−3. The valuation of that integer at q is exactly1, contradiction. Therefore P=±Q', impossible for m>1 by non-torsion. ∎

The rational reciprocal primitive point statement, like the original primitive theorem, holds for every rational divisibility prime including2 and3; it is not just a p>height Kummer criterion. Previous full all-depth reciprocal Kummer theorem uses archimedean/CM-height comparisons for p>7. The new argument instead supplies a direct global rational saturation proof with no height estimates, for both actual points and every parity kernel. It also gives exact rank-one generators when the reciprocal twist has rank one (isogeny rank equality is NOT assumed; it is a distinct twist).
