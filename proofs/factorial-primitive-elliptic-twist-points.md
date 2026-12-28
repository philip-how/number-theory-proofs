# Primitive elliptic twist points for actual shifted factorials

28 December 2026. AI-assisted research note, no priority claim. Unconditional actual-row theorem for factorial shifts, not a squarefree-infinitude result. Companion to [uniform dyadic primitive points](dyadic-uniform-primitive-elliptic-twist-points.md).

**Theorem.** Uniformly for every sufficiently large integer n and every nonzero signed integer c with log|c|≤n^(3/4), write
 n! = a b³, with a positive cubefree and b>0,
 n!+c = T z², with T positive squarefree and z>0.
(The second expression is positive for large n.) Define K=Q(√T), taking K=Q if T=1, B=c a², N=a b, and E_B:y²=x³+B. Then the actual point P=(N,a z√T) has positive canonical height and is primitive in E_B(K): there is no R∈E_B(K) and integer j≥2 with P=[j]R. In particular this holds for every fixed positive or negative c for all sufficiently large n, and for nonzero integral polynomial shifts on their nonzero rows. This does not bound z or establish z=1.

## 1. A large bank of internal additive places

Put M=floor(n^(1/8)), use all integers 4≤k≤M with 3∤k, and for each such k take primes q in (n/(k+1), n/k]. Every such q>√n for large n, so its factorial valuation is exactly k. Write k=3t+e with e=1 or2, t≥1. Then v_q(a)=e, v_q(b)=t.

We use the unconditional prime number theorem in short intervals of Huxley, in the form proved by [Heath-Brown, Canadian J. Math. 34 (1982), 1365–77](https://doi.org/10.4153/CJM-1982-095-9), theorem on p.1365, for interval exponent θ>7/12. In this bank all intervals have length n/[k(k+1)]≫n^(3/4), with upper end x=n/k≤n, so uniformly the length is ≫x^(3/4). The theorem stated at fixed power length x^θ gives the uniform asymptotic for longer intervals here by partition into intervals of length x_i^(2/3) and a final shorter remainder, whose trivial von Mangoldt mass O(x^(2/3) log x) is negligible. Prime powers of exponent≥2 contribute O(√x log²x), also negligible. Thus the logarithm-weighted prime count in each interval is (1+o(1))n/[k(k+1)], with uniform error tending to zero as n→∞, since every interval endpoint tends to infinity.

It follows that the weighted valuation mass of the bank is
 S(n)=∑_q v_q(n!) log q
     =(1+o(1)) n ∑_(4≤k≤M,3∤k) 1/(k+1)
     =(1/12+o(1)) n log n.
For any prime ℓ, delete q=ℓ and all q|c; this costs at most M(log n+log|c|)=o(n log n), uniformly in the allowed c and ℓ. Call the remaining bank I_ℓ. Both I_ℓ and the bank with only q|c deleted have mass (1/12+o(1)) n log n and are nonempty.

The cubefree remainder satisfies log a ≤2∑_(q≤n prime)log q=O(n). Hence
 L=h(x(P))=log(ab)=(1/3)log(n!)+(2/3)log a=(1/3+o(1)) n log n,
 log(2|B|)=O(n+n^(3/4))=O(n).

## 2. Exact local depth at every internal bank prime

Let q be a bank prime not dividing c; write e,t as above. At a place of K above q, the local field is F=Q_q(√T)=Q_q(√c), since (n!+c)/c lies in 1+q Z_q and is a square there (q odd), and z² does not change its squareclass. This extension is unramified or trivial since c is a q-adic unit. Normalize v_q(q)=1. We have v_q(B)=2e and v_q(N)=t+e.

The short integral model E_B is minimal at q>3: its discriminant −432B² has valuation 4e<12, so no positive integral scaling to smaller discriminant valuation is possible. It has additive potentially good reduction (j=0 and positive minimal discriminant valuation). The finite quotient E_B(F)/E_1(F) has connected nonsingular additive part of order q or q², and component group of order at most4. Its ℓ-primary part is trivial for every prime ℓ≥5, ℓ≠q, and the 3-primary part has exponent at most3. E_1 is a pro-q formal group.

Put w=a√c∈F and P₀=(0,w) or (0,−w) as appropriate, of exact order3. Choose sign so v_q(y(P)+w)=e: both divided by q^e are units, and y(P)²−w²=N³, so one of the two sums has exactly the minimal unit valuation (q odd). By the addition formula,
 x(P−P₀)=[(y(P)+w)/N]²−N
has valuation −2t<0. Thus P−P₀ belongs to E_1 at exact formal parameter depth t. The class of P is the nonzero order3 class of P₀, as E_1 has no 3-torsion. In this quotient [3] cannot hit that class, so P is not divisible by3 over K.

Suppose P=[ℓ]R, ℓ≥5 prime, and take any q∈I_ℓ. Since ℓ is coprime to the order of the finite quotient, choose s=±1 inverse to ℓ modulo3; R−sP₀ lies in E_1, and [ℓ](R−sP₀)=P−P₀. Multiplication by ℓ is a formal unit map, preserving depth t. Writing R−sP₀=(X,Y), we have v_q X=−2t, v_q Y=−3t. Then
 x(R)=2sw(sw−Y)/X²
and v_q x(R)=e−3t+4t=e+t=v_q N. This equality uses the actual factorial row and the actual point, not an averaged local model.

At any one such q there is no ℓ-torsion in E_B(F), because neither the pro-q formal subgroup nor the reduction quotient has ℓ-torsion. If K is quadratic, R+bar R is ℓ-torsion since P+bar P=O, hence bar R=−R and x(R)∈Q. If K=Q this is automatic. Summing positive q-adic valuations of the rational number x(R) over I_ℓ gives a lower bound for its numerator height:
 h(x(R))≥∑_(q∈I_ℓ)(e+t)log q≥(1/3)∑_(q∈I_ℓ)k log q
       ≥(1/12+o(1)) L.

## 3. Height and halving bounds for signed B

The elementary signed version of the duplication bounds in the linked dyadic theorem holds for every nonzero integral B, on points with rational x=a₀/b₀ in reduced form, b₀>0. Put H=max(|a₀|,b₀), F₀=a₀(a₀³−8B b₀³), G₀=4b₀(a₀³+B b₀³). The proof of gcd(F₀,G₀) dividing 36B² is unchanged by the sign (using the same prime valuations), including the cases of a₀=0 and G₀=0. Upper max≤9|B|H⁴. For |a₀|≤b₀/2, |G₀|≥(7/2)b₀⁴; if b₀/2<|a₀|≤b₀, opposite signs of a₀³ and B give |F₀|≥4|B|b₀⁴, and matching signs give |G₀|≥4|B|b₀⁴. If |a₀|>b₀, either |a₀³−8B b₀³|≥|a₀|³/2, or a₀³ and B have the same sign and b₀/|a₀|>(16|B|)^(-1/3), giving |G₀|≥4(16|B|)^(-1/3)H⁴. Therefore max≥H⁴/(4|B|). Iteration in the canonical height construction gives
 |2 hhat(S)−h(x(S))|≤ C_B=(log(144|B|³))/3
for all rational x, as in the dyadic theorem. For the actual factorial B we have C_B=O(n)=o(L). This proves hhat(P)>0. If P=[ℓ]R for ℓ≥5,
 2 hhat(P)=ℓ²·2 hhat(R)≥25((1/12+o(1))L−C_B)> L+C_B≥2 hhat(P)
for sufficiently large n, since 25/12>1 and C_B=o(L). Contradiction, uniform in ℓ and c.

For P=[2]R, the monic quartic U⁴−4NU³−8BU−4BN=0 for U=x(R) gives integral U if U∈Q. Then U³+B|9BU with U³+B≠0. The same signed absolute-value argument shows |U|≤4√|B| and N≤72|B|². If U irrational, K quadratic and R+bar R is a nonzero rational 2-torsion point, forcing B=d³ for a nonzero signed integer d. The unique rational 2-torsion is (−d,0). The translated coordinate V=U+d has VV'=3d², and J=V+V'∈Z by integrality. The translated doubling formula is
 N+d=(J²−12d²)/(4(J−3d)).
Consequently J−3d divides 3d², |J|≤3|d|+3d²≤6d², and N≤12 d⁴+|d|≤13 |B|². Thus in either case log N≤log72+2log|B|=O(n), contradicting L∼n log n/3.

Excluding all prime divisibilities proves primitivity. All internal additive places came from the true prime valuations of n!, with signed c only removing negligible mass. At an exterior prime p>n with p∤cT and p|z, the true point can nevertheless reduce to two-torsion and have 2P in its formal subgroup. Primitivity is not a prohibition on this local behavior, and there is no inference of fixed-shift squarefree infinitude.
