# Arbitrary coprime fixed base and signed shift: two genuine Mordell points are primitive

2 January 2027, 07:30 Dot-only pass. Stronger all-base generalization of the exact +3 primitivity and odd-shift dyadic height proof. No higher-rank cofactor assumption. Only exact rational divisibility is asserted when rational torsion exists. Both conclusions hold for every sufficiently large genuine row, for every fixed b≥2 and signed c≠0 with gcd(b,c)=1. In particular b may be odd with c even, or b,c composite. No fixed-shift squarefree closure follows.

## 1. Fixed normalizations and local divisibility at primes of the base

For n large write b^n+c=Tz²>0, T positive squarefree, z positive, gcd(b,Tz)=1. Put n=3k+r with 0≤r<3, A=c b^(2r), X=b^(k+r). Also n=6J+a with 0≤a<6, C=c² b^a. The two genuine rational points are
  E_T:y²=x³+A T³,       Q=(T X,b^r T²z);
  E'_T:y²=x³+C T³,      Q'=(cT/b^(2J),cT²z/b^(3J)).
By isomorphism over Q(sqrt T), normalized x-coordinate u=x/T is rational on a fixed curve E_A or E_C, with uniform fixed-curve canonical-height comparison
  |hat h(P)−(1/2)h(u)|≤O_(b,c)(1).
Indeed for any fixed Mordell curve the standard height comparison is independent of the degree of its points, and the canonical height is invariant under elliptic isomorphism. Thus
  hat h(Q)=(k+r)log b/2+O_(b,c)(1),
  hat h(Q')=J log b+O_(b,c)(1).
Both are non-torsion for all sufficiently large n. Rational torsion may exist on these twists; exact rational nondivisibility is asserted, and free-part primitivity follows at primes not dividing rational torsion order.

For a rational q|b write e_q=v_q(b)>0. For sufficiently large n, T/c is a square unit in Q_q, since Tz²/c=1+b^n/c is a deep principal unit and q∤cz. Hence locally E_T and E'_T are integral unit-scalings of the fixed twists with coefficients A c³ or C c³; the scaling factor sqrt(T/c) is a q-unit. The subgroup H_q of points with negative x-valuation (t=−x/y∈q Z_q) is the integral formal subgroup, even on a nonminimal short model. Local curves and their finite quotients by this subgroup are isomorphic to a fixed member of a finite set (q and coefficient color r or a). Let S be the finite set of rational primes dividing b,3, or any order of any of these finite quotient groups across all q|b and all coefficient colors. The precise orders are not needed.

The original point Q is close to the q-local order-three point S_q=(0,y0), y0²=A T³. Its square root exists by T/c local square, and v_q(y0)=r e_q. Choose the sign such that y(Q)/y0 is close to1: the ratio squared minus1 has valuation n e_q. For odd q, v_q(y(Q)+y0)=r e_q; for q=2 choose ratio ≡1 mod4, yielding v_2(y(Q)+y0)=r e_q+1. The addition formula
  x(Q−S_q)=((y(Q)+y0)/x(Q))²−x(Q)
has unique least term of valuation −2k e_q+2v_q(2), for large k. Thus Q=S_q+R_q with R_q∈H_q and v_q(t(R_q))=k e_q−v_q(2). Exact addition at the torsion coset gives, for any nonzero formal R,
  x(S_q+R)=(2y0/(t(R)x(R)))(1+y0 t(R)/x(R)),
  v_q x(S_q+R)=r e_q+v_q(2)+v_q(t(R)).
The second factor is a unit because v_q(t(R))>0 and y0 is integral. This is the same algebraic identity as the +3 proof, independent of q.

For any rational prime ℓ outside S, multiplication [ℓ] is an automorphism of every H_q (isometric formal power series since ℓ is a q-unit) and its finite quotient in the local group. It is therefore an automorphism of the full local group. If Q=[ℓ]P globally, at each q|b its unique local preimage is S_q'+R_q' with nonzero order3 S_q'=±S_q and same formal depth. Thus
   v_q(u(P))=(k+r)e_q for all q|b.
The integer numerator of rational u(P) is divisible by b^(k+r); hence h(u(P))≥(k+r)log b. Uniform height comparison contradicts hat h(Q)=ℓ² hat h(P) for all ℓ∉S, simultaneously for all large n.

For reciprocal Q', at each q|b it is formal with v_q x(Q')=−2J e_q and t-depth J e_q. For ℓ∉S a preimage must be formal at every q|b with the same depth. Hence h(u(P))≥2J log b from its denominator, and uniform height comparison again contradicts hat h(Q')=ℓ² hat h(P) for all ℓ∉S. We have reduced both rational primitive assertions to finitely many FIXED divisibility primes ℓ∈S, depending only on b,c. Since any composite m-divisibility implies divisibility by a prime of m, these suffice.

## 2. Original point: fixed exceptional primes eliminated by integral rational map

Fix ℓ≥2 (in particular any ℓ in the finite set S). On the fixed E_A, the rational x-coordinate multiplication map has standard division-polynomial form
  x([ℓ]P_norm)=φ_ℓ(u)/D_ℓ(u),
where φ_ℓ,D_ℓ∈Z[u] are coprime, φ_ℓ monic of degree ℓ² and D_ℓ=ψ_ℓ² polynomial of degree ℓ²−1 with nonzero leading coefficient ℓ². The degrees and coprimality follow also from the degree-ℓ² Lattès map induced on the x-line (see Silverman, Arithmetic of Elliptic Curves, III §3; these are standard multiplication formulas for any integral short model).

If Q=[ℓ]P, this ratio is X=b^(k+r), a positive integer. At ANY rational prime q with v_q(u)<0, the monic numerator has unique least-valuation term, valuation ℓ² v_q(u), and the integral denominator has valuation ≥(ℓ²−1)v_q(u). The ratio therefore has strictly negative valuation, impossible. Hence u∈Z.

Since the two polynomials are coprime over Q, there are integer polynomials U,V and a nonzero integer R with Uφ_ℓ+V D_ℓ=R (clear denominators in the Euclidean Bézout identity). Thus for any integer u, gcd(φ_ℓ(u),D_ℓ(u)) divides R. The integer x-coordinate ratio implies D_ℓ(u) divides φ_ℓ(u); denominator is nonzero because the multiple is not O. It follows |D_ℓ(u)|≤|R|. As D_ℓ is nonconstant, u ranges over a finite set of integers depending only on A and ℓ. Therefore X also belongs to a fixed finite set, impossible for all sufficiently large n. This works for every fixed ℓ including3, without any local 3-divisibility assumption, and is stronger and simpler than the earlier special factorization of the numerator.

The finite set S and finite coefficient colors r therefore give full eventual rational indivisibility of Q for arbitrary coprime b,c, not only even bases.

## 3. Reciprocal point: fixed exceptional primes via strict subset-height bound

Fix ℓ∈S and a color a. Suppose Q'=[ℓ]P and write u=x(P)/T∈Q, so the same rational map on fixed E_C gives
  φ_ℓ(u)/D_ℓ(u)=c/b^(2J).
Partition the finite rational primes dividing b into F (those with v_q(u)<0) and I (those with v_q(u)≥0), and write
  L_F=∑_(q∈F) e_q log q,    L_I=∑_(q∈I) e_q log q,
  L_F+L_I=log b=:L.

For q∈F, P lies in the rational integral short formal subgroup (T q-unit). Exact formal valuation under multiplication gives
  v_q(t([ℓ]P))=v_q(t(P))+v_q(ℓ).
For q≠ℓ this is the formal power series isometry. For q=ℓ≥3, reduction of the [q] series in characteristic q has no terms of degree <q (zero differential, factors through Frobenius), and the integral lower-degree coefficients are divisible by q. Since v_q(t(P))≥1, q t is the unique least valuation term: degrees2,...,q−1 have valuation≥1+2v_q t and degrees≥q have valuation≥q v_q t>1+v_q t. For q=ℓ=2, the explicit doubling x-ratio u(u³−8C)/(4(u³+C)) has numerator least term u^4 and denominator least term 4u³ for v2(u)<0, giving v2(x([2]P)/T)=v2(u)−2. This is the same exact formal depth shift. Consequently, for all q∈F,
  v_q(u)=−2J e_q+2v_q(ℓ).
Their denominator contributions yield h(u)≥2J L_F−O_(b,ℓ)(1).

For q∈I the numerator φ_ℓ(u) is q-integral; the ratio c/b^(2J) has valuation exactly−2J e_q by gcd(b,c)=1. Hence v_q(D_ℓ(u))≥2J e_q. These are numerator contributions to the rational number D_ℓ(u) in lowest terms, even when u has denominators at other primes. Thus
  h(D_ℓ(u))≥2J L_I.
The fixed polynomial degree ℓ²−1 gives h(D_ℓ(u))≤(ℓ²−1)h(u)+O_(C,ℓ)(1). Combining,
  h(u)≥2J max(L_F, L_I/(ℓ²−1))−O_(b,c,ℓ)(1).              (1)

The coefficient in this maximum is STRICTLY greater than L/ℓ² for every possible partition. Indeed equality for positive L would require L_F=L/ℓ² and L_I=(ℓ²−1)L/ℓ². Put b_F=∏_(q∈F)q^e_q and b_I=b/b_F with coprime disjoint supports. That equality means b_F^(ℓ²)=b_F b_I, i.e. b_F^(ℓ²−1)=b_I, impossible unless b_F=b_I=1, contrary b≥2. The empty/full partitions also give strict inequality. There are finitely many partitions, so the excess above L/ℓ² has positive minimum δ_(b,ℓ)>0. From (1) and canonical height,
  ℓ² hat h(P) ≥ J L + ℓ² δ_(b,ℓ) J−O_(b,c,ℓ)(1),
while hat h(Q')=J L+O_(b,c)(1). Contradiction for all sufficiently large J. This works for every fixed ℓ, no condition on whether ℓ divides the base, and uses only elementary exact formal valuations and a strict weighted height argument. In particular no Thue/S-unit theorem or moving-prime logarithm lower bound is needed.

Together with §1 and finiteness of colors and S, both genuine points are rationally indivisible for every fixed coprime pair b,c and all sufficiently large n. The stronger +3 dyadic exact all-small-index proof and rank-one local saturation remain separate. No theorem on size/frequency of arbitrary squareowners or fixed-shift squarefree infinitude is inferred from this structural result.
