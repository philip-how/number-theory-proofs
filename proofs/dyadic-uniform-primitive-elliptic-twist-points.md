# Uniform primitive elliptic points attached to every odd positive dyadic shift

28 December 2026. AI-assisted research note; no priority claim. This generalizes the actual plus-three primitive-point construction. It does not exclude arbitrary repeated prime factors.

**Theorem.** Let c be any positive odd integer, and let n≥60 log₂(2c). Write n=3m+r with r∈{0,1,2} and 2^n+c=Tz² with T positive squarefree, z>0. Set K=Q(√T) (Q when T=1), B=c·2^(2r), N=2^(m+r), E_B:y²=x³+B, and P=(N,2^r z√T). Then P has positive canonical height and is primitive in E_B(K): P=[k]R with R∈E_B(K), k≥2, is impossible. The bound is uniform in c, allowing moving c in the stated range. Nothing asserts that z=1.

## Local prime-to-two quotient

At a place of K above 2 choose the embedding into F=Q₂(√T). Since n≥3 and z is odd, T≡c mod8; thus F=Q₂(√c), allowing equality F=Q₂. Its residue field is F₂ or F₄. Put w=2^r√c∈F and P₀=(0,w), of exact order3 (doubling slope0 yields −P₀). Let E_short,1 be the formal subgroup on the given integral short model. It is open pro-2: its elements are O and points with x of negative valuation, formal parameter −x/y in the maximal ideal. The minimal model formal group is also open pro-2. Their intersection has finite power-of-two index in each, so the finite quotients by either formal subgroup have the same odd-primary parts.

The curve has j=0, hence potentially good reduction. Its reduction over F is either good or additive. In additive reduction the geometric component group has order ≤4 (Kodaira types for potentially good reduction), and the nonsingular connected quotient is an additive group of order 2 or4. Thus there is no prime-to-two primary part except possibly order3. In good reduction prime-to-two torsion injects, so #E(k) is divisible by3. Hasse gives #E(F₂)≤5, #E(F₄)≤9, whence the possibilities are 3,6,9 (over F₂ only3). In case #E(F₄)=9 the Frobenius endomorphism π has characteristic polynomial (X+2)². Thus (π+[2])²=0, which implies π=[−2] because any nonzero elliptic curve endomorphism is an isogeny and no nonzero endomorphism is nilpotent. Consequently E(F₄)=ker(π−1)=E[3], of exponent3. In particular every odd-primary part of E_B(F)/E_short,1 has exponent3 and no ℓ-primary part for ℓ≥5. P₀ has nonzero order3 class as a pro-2 group has no order3 element.

Normalize v₂(2)=1. Choose sign of w so that v₂(y(P)+w)=r+1. This is possible since y(P)²−w²=N³=2^(3m+3r), y(P)/2^r and w/2^r units, and the difference between (y(P)±w)/2^r has valuation1. Their valuation sum is n≥3, so the smaller equals1. By the addition formula
 x(P−P₀)=[(y(P)+w)/N]²−N,
and the first term has valuation 2−2m<0. Thus Q=P−P₀ belongs to E_short,1 at exact formal parameter depth m−1 (v₂(x(Q))=−2(m−1)). In particular P has nonzero class of order3. Multiplication by3 on the local finite quotient cannot give a nonzero 3-primary class; so P is not divisible by3, even in E_B(F).

For a prime ℓ≥5, suppose P=[ℓ]R. Choose s=±1 with sℓ≡1 mod3. Because multiplication by ℓ is invertible on the local finite quotient, R−sP₀ belongs to E_short,1, and [ℓ](R−sP₀)=Q. Formal multiplication by an odd ℓ preserves every positive parameter depth (linear coefficient ℓ unit), so R−sP₀ has depth u=m−1. Writing it as (X,Y), we have v₂(X)=−2u, v₂(Y)=−3u. Translation by the torsion point gives x(R)=2sw(sw−Y)/X², so v₂(x(R))=1+r−3u+4u=m+r.

If K is quadratic, conjugation gives [ℓ](R+bar R)=P+bar P=O, and no ℓ-torsion exists in E_B(F), as its formal subgroup is pro-2 and quotient has no ℓ-primary part. Hence bar R=−R and x(R)∈Q. If K=Q this is automatic. In either case h(x(R))≥(m+r)log2.

## Uniform height comparison

For a non-torsion rational x-coordinate a/b (coprime integers, b>0), the duplication formula is x(2R)=F/G, F=a(a³−8Bb³), G=4b(a³+Bb³). The same formula applies whenever x is rational, whether the point is rational or not. Put H=max(|a|,b). D=gcd(F,G) is prime to b, divides 4(a³+Bb³), and divides 36Ba (subtract 4F from 4a(a³+Bb³) and cancel b³). If a=0, the formula gives F=0,G=4Bb⁴, b=1 and D=4B divides 36B². Otherwise, for a prime q dividing a, if v_q(a)>v_q(B) then v_q(D)≤v_q(4B), since 3v_q(a)>v_q(B); in the other case D|36Ba gives v_q(D)≤v_q(36B²). For q not dividing a the same bound follows directly. Thus D≤36B².

Also max(|F|,|G|)≤9BH⁴. For |a|≤b, if a≥0 or |a|≤b/2, then |G|≥(7/2)b⁴. If a<−b/2, |F|≥4Bb⁴. For |a|>b, if |a³−8Bb³|≥|a|³/2 then |F|≥H⁴/2; otherwise a>0 and b/|a|>(16B)^(-1/3), giving |G|≥4(16B)^(-1/3)H⁴. Therefore max(|F|,|G|)≥H⁴/(4B). The rational height discrepancy is bounded by log(144B³). The same homogeneous formula, interpreted at infinity (coordinate [1:0]), also has this bound there and at order-two points. Iterating the canonical height limit yields
 |2 hhat(R)−h(x(R))|≤ C_B=(log(144B³))/3
for every point of rational x, including P (all doubled coordinates stay rational). Here hhat is the standard Néron–Tate height with hhat([k]R)=k² hhat(R).

Write L=(m+r)log2=h(x(P)). Since B≤16c, C_B≤log c+4.43, and n≥60 log₂(2c) gives L≥20 log(2c)>C_B, we get positive height. If P=[ℓ]R with ℓ≥5, then 25(L−C_B)≤2 hhat(P)≤L+C_B, impossible since L>(13/12)C_B.

## Divisibility by two, including cube-coefficient twists

If P=[2]R then x(R)=U is a root of the monic integral quartic U⁴−4NU³−8BU−4BN=0 by duplication. If U∈Q it is an integer; U³+B≠0 (R is not 2-torsion). The formula implies U³+B|9BU. If |U|>4√B, then |U³+B|≥|U|³−B>9B|U|, impossible. Consequently |U|≤4√B and N=|x(2R)|≤72B² (denominator integer ≥4, numerator ≤256B²+32B^(3/2)).

If U∉Q, K is quadratic. The rational point R+bar R has order2 or1 since [2](R+bar R)=O. It cannot be O, because then U rational. A rational point of order2 exists only if B=d³ with d positive integer, and then the unique such point is S₀=(−d,0). Put V=U+d and V'=bar U+d. The usual addition formula with S₀ gives bar U=x(S₀−R)=x(S₀+R)=−d+3d²/V; so VV'=3d². U and bar U are algebraic integers from the quartic. Hence J=V+V' is an integer. In the translated x-coordinate V the curve is y²=V³−3dV²+3d²V; its doubling formula yields
 N+d=(V²−3d²)²/[4V(V²−3dV+3d²)] = (J²−12d²)/[4(J−3d)].
The denominator is nonzero since R not 2-torsion. Thus J−3d divides 3d², so |J|≤3d+3d²≤6d², and N≤12 d⁴≤12B². In either case N≤72B². But L=logN≥20log(2c)>log72+2log(16c), a contradiction. This covers all positive odd c without excluding cubes or the class5 mod8.

Every composite k≥2 has a prime divisor, so the three exclusions prove primitivity. This detects a global arithmetic restriction on the actual fixed dyadic row's point even for arbitrary T and z, rather than a profile hypothesis. It does not imply no prime divides z: a primitive elliptic point can have a y-coordinate divisible by a prime. For a generic actual repeated owner p∤6cT, 2P belongs to the p-adic formal subgroup with depth v_p(z), so a depth-two owner is still a possible primitive point.
