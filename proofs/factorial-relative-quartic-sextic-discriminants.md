# Exact relative quartic and sextic discriminants for actual shifted factorials

29 December 2026. AI-assisted research note; no priority claim. This is an arithmetic depth detector for actual factorial rows, not exclusion of isolated square divisors. It builds on the uniformly primitive shifted-factorial elliptic point theorem and the half-point quartic method.

**Theorem.** Fix a nonzero signed integer c. For all sufficiently large n, write n!=a b³ where a>0 is cubefree, let B=c a², N=ab and A=N³+B=a²(n!+c)>0, and write n!+c=Tz² with T>0 squarefree. Let
  C=Q(θ), θ³=−B,
  f(U)=U⁴−4NU³−8BU−4BN,
  L=Q(u), f(u)=0,
  β=N²+Nθ+θ²,
  J=C(√β).
Then C and L have degrees 3 and 4, the splitting field of f has group S₄ and cubic resolvent C, and J/C is a nontrivial quadratic extension. Put
  D=∏_(p>n, v_p(n!+c) odd) p.
The signed field discriminants satisfy
  disc L = (disc C) D²,
  disc J = (disc C)² D².
Every place of C above a rational prime q≤n splits in J/C, and all infinite places split in the usual étale sense (in particular the single real place remains real). At p>n with h=v_p(n!+c)>0, there is a distinguished degree-one unramified place of C corresponding to θ≡N mod p. J/C is unramified at this place (its residue square criterion is (3/p)). At every other place above p, J/C ramifies exactly when h is odd, tamely with relative discriminant exponent1. At an exterior prime with h=0, J/C is unramified everywhere.

Writing I_C=[O_C:Z[θ]], I_L=[O_L:Z[u]] for the positive monogenic indices and z_ext=∏_(p>n) p^floor(v_p(n!+c)/2), one has
  I_L = 64 I_C a² |c| z_ext².
Equivalently the local index at every p>n has exponent 2 floor(h/2), including exact-depth-two square contacts, whose corresponding quartic polynomial has maximal-order discriminant exponent0 and index exponent2. This says neither that z_ext=1 nor that this occurs infinitely often.

## 1. Global Galois group and quadratic resolvent extension

The primitive point theorem in [companion note](factorial-primitive-elliptic-twist-points.md) applies to E:y²=x³+B over K=Q(√T), with P=(N,a z√T). Its canonical height is positive and there is no R∈E(K) with [2]R=P.

For large n the internal prime bank of that theorem contains q>3 not dividing c with v_q(n!)≡1 or2 mod3. Thus v_q(B)=2 or4 is not a multiple of3, so B is not a rational cube. The pure cubic C has degree3 and its normal closure M has group S₃, since the polynomial X³+B has discriminant −27 B², not a rational square.

The four points R+v, v∈E[2], with 2R=P are distinct, and their x-coordinates are distinct: if two x-coordinates coincide, the points are equal or negatives, the second possibility forcing P=−P, inconsistent with the positive height. Each x-coordinate satisfies f by the duplication formula. For a Galois automorphism σ over Q, σ(P)=±P since x(P) rational and y(P) in K. Multiplying σ(R+v) by this sign gives again a half of P, inducing on the x-labels the affine map v↦t_σ+σ(v), because negation is trivial on E[2]. Thus the action on the three partitions of the four labels into two pairs is exactly the Galois action on nonzero E[2], and its image is S₃. The quotient S₄→S₃ with kernel Klein V₄ identifies M.

If a root u were rational, corresponding R has rational x. Every automorphism fixing K sends R to ±R, and the negative sign impossible since 2R=P non-torsion. Hence R∈E(K), contradicting primitivity. So the permutation group G has no fixed point. An intransitive action with no singleton has two orbits of size2 and order at most4, impossible with its S₃ quotient. Therefore G transitive, its order divisible by4 and6. The only possibilities are 12 or24; order12 would be index2 A₄, whose quotient on partitions is only C₃. Hence G=S₄, f irreducible.

Write θ_i for the three roots of X³+B and β_i=(N−θ_j)(N−θ_k) where {i,j,k}={1,2,3}. We have ∑β_i=3N², ∑_{i<j}β_i β_j=3NA and β_1β_2β_3=A². Choose square roots d_i of β_i with product A. The four numbers U=N±d_1±d_2±d_3 with product of the signs +1 are exactly the roots of f. Indeed the polynomial of the four signed sums s=U−N is
 s⁴−2(∑β_i)s²−8A s+∑β_i²−2∑_{i<j}β_i β_j,
and substituting the identities and s=U−N yields f directly. If β_1 were square in C then all β_i would be square in M by conjugacy, the f roots would lie in M, a contradiction to the S₄ group. Thus J degree6. Since β= (θ+N/2)²+3N²/4 at any real embedding, its real embedding is positive and the real place splits. Complex places always split étale.

## 2. Every internal local algebra and all internal quadratic places

Let q≤n and let e=v_q(a) in {0,1,2}, t=v_q(b), k=v_q(n!)=3t+e. If q∤6c then v_q(N)=e+t, v_q(B)=2e. The Newton polygon of f has points
 (0,t+3e), (1,2e), (3,t+e), (4,0).
Since q≤n, k≥1. For e=0 we have t≥1; for e>0 we may have t=0. In either case t+e>2e/3. Hence the first segment has slope −(t+e) and horizontal length1, followed by slope −2e/3 of length3 (the cubic-coefficient point lies strictly above the latter). The first segment produces exactly one root of f in Q_q.

For the finitely many q|6c, as n→∞, t→∞, whereas e=v_q(a) and v_q(B)=v_q(c)+2e stay bounded. Writing b_q=v_q(B), λ=v_q(N), the four heights at 0,1,3,4 are v_q(4)+b_q+λ, v_q(8)+b_q, v_q(4)+λ,0. Eventually the first segment has slope v_q(2)−λ of length1 and the second slope −(v_q(8)+b_q)/3 of length3; again there is one root in Q_q. This holds uniformly for all q|6c for fixed c and large n.

A local Galois decomposition group in S₄ fixing one x-label identifies its permutation action on the other three labels with its action on the three partitions: associate to another label the unique partition pairing it with the fixed label. Therefore the local quartic étale algebra and cubic one obey
 L⊗Q Q_q ≅ Q_q × (C⊗Q Q_q).
Their local maximal-order discriminant exponents agree, including wild primes 2 and 3 and primes dividing c. This does not assert that the quartic and cubic power bases are individually maximal.

We next prove β is a square in each component of C⊗Q Q_q, stronger than equality of discriminants. Choose a local root U∈Q_q of f, with a corresponding half R of P over the algebraic closure. Since U rational locally, y_R²=U³+B belongs to Q_q. Also y_P/y_R belongs to Q_q and is nonzero: the doubling law y(2R)/y(R) is a rational function of x(R) and B, valid because R is not 2-torsion, and agrees with this ratio. For each component containing θ_i put V=U−θ_i. In the coordinate V, E has equation y²=V³+3θ_i V²+3θ_i² V. Duplication of this equation gives
 N−θ_i=(V²−3θ_i²)²/(4y_R²).
No term inverted vanishes: R not 2-torsion and N−θ_i≠0 since A>0. Then
 β_i=A/(N−θ_i)
    =4 y_P² y_R²/(V²−3θ_i²)²
    =[2(y_P/y_R)y_R²/(V²−3θ_i²)]²
in the relevant component itself. Thus J/C splits at every internal place.

## 3. Exterior local discriminants

For n large enough to include all prime factors of 6c, any p>n is odd, p>3, with B and N units. Put x=U/N and δ=A/N³; the normalized quartic is
 F(x)=g(x)²−4δ(2x+1), g(x)=x²−2x−2.
If h=v_p(n!+c)=v_p(δ)=0, no multiple root modp exists. Indeed δ≠0,1 modulo p, since δ−1=B/N³ unit. A common root with F' would give δ=gg'/4 and g[g−g'(2x+1)]=0; the bracket equals −3x². The possibility g=0 forces δ=0; otherwise x=0 forces δ=1. Thus f discriminant unit, L unramified. Similarly the cubic is unramified since X³+B separable modp, and β_i=A/(N−θ_i) a unit everywhere, so J/C unramified.

Now suppose h>0. Over a suitable finite unramified extension F₀/Q_p choose √3 and the square roots of the units 2x₀+1 at x₀=1±√3; these units are nonzero modulo p since their product is −3. The roots of F fall into two disjoint residue discs at these x₀. On each disc the analytic map
 x ↦ g(x)/√(2x+1)
has simple zero at x₀ and derivative a unit, with the square-root branch chosen there. By Hensel's lemma it is an invertible local analytic coordinate, and solving F=0 on that disc is equivalent to the coordinate taking values ±2√δ. Thus after an unramified enlargement, the two pairs of roots split over an unramified extension when h even (unit square roots can be adjoined unramified), and each pair splits over the same tame quadratic ramified extension when h odd. In the latter case inertia is exactly a double transposition, since the nontrivial ramified automorphism exchanges the two signs independently in both discs. Equivalently after unramified base change the local quartic is two tame quadratic fields, giving maximal-order discriminant exponent 2; unramified base change preserves the exponent. Therefore
 v_p(disc L)= 2·(h mod2).

The cubic C is unramified at p as above. Mod p the equation θ³=−B has one distinguished root θ=N since A divisible p, and its derivative there is a unit, yielding a degree-one place. At this place β=(N−θ_j)(N−θ_k) is a unit with residue 3N², so the quadratic extension is unramified and splits iff (3/p)=+1. Every other place above p has N−θ a unit and β=A/(N−θ) of valuation h in the unramified local field. A quadratic extension by √β there is ramified iff h odd, with tame discriminant exponent1. Summing residue degrees over these other places gives 2, so norm of the relative discriminant of J/C at p has exponent 2·(h mod2). Combining internal splitting and all exterior computations yields norm(disc(J/C))=D². The standard tower discriminant formula gives disc J=(disc C)²D²; the sign is positive since the complex place of C yields two complex places in J, while the real place splits.

Finally disc L has same sign as disc C: complex conjugation projects to a transposition on the three partitions, so, being of order2, it is a transposition on the four labels (a 4-cycle would have order4). Thus their discriminants are both negative. Combining all local exponents gives exact disc L=(disc C)D².

## 4. Exact index and actual prime depth

The discriminants of the monogenic orders are disc(Z[θ])=−27B² and disc(Z[u])=−2¹²·27 B² A² (the second by the quartic Sylvester determinant or direct expansion). Thus
 I_L²=(disc(Z[u]))/(disc L)=2¹² I_C² A²/D²,
 whence I_L=64 I_C A/D.
For all large n every internal valuation v_q(n!+c)=v_q(c) at q≤n: if q∤c, n! divisible q gives valuation zero, and for fixed q|c eventually v_q(n!)>v_q(c). Therefore n!+c=|c|D z_ext², and A=a²|c|D z_ext², proving the exact index formula.

The relative quadratic field J is unramified at every even-depth exterior prime, and all internal places split regardless of depth. These statements give genuine field-theoretic signatures of actual square owners but do not force them absent. At fixed c=1 they say that an isolated depth-two exterior divisor p contributes exactly p² to the monogenic index of a globally irreducible quartic f, whereas no order discriminant factor remains at p. No general bound on that index relative to its minimal internal contribution is available here.
