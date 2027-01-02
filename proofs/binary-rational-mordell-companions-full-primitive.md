# Both rational Mordell companions primitive modulo torsion for all fixed binary exponential rows

2 January 2027. Extends the audited all-fixed coprime shifted-power primitivity to arbitrary fixed binary rows, including noncoprime bases and arbitrary fixed coefficients. No cofactor profile/owner restriction. Uses fixed-field S-unit finiteness for finitely many fixed exceptional division primes and for the rational 2-torsion correction.

Fix integers b>d≥1, a>0,c≠0. For sufficiently large n put u_n=a b^n+c d^n=T y²>0 with T positive squarefree. Write n=6J+s, 0≤s<6, and set
  D=a b^s, C=c d^s, R=(b/d)^J, Z=y/d^(3J).
Then T Z²=D R^6+C. The two genuine rational points are
  E_1,T:y²=x³+D² C T³,     Q1=(D T R²,D T² Z);
  E_2,T:y²=x³+C² D T³,     Q2=(C T/R²,C T² Z/R³).
The two identities follow directly and all coordinates are rational (even for negative C). Every coefficient color s is fixed. We prove both points are primitive modulo torsion in their own rational Mordell–Weil group for all sufficiently large rows.

## 1. Fixed-curve height and uniform local finite exceptional divisibility primes

Write b0=b/gcd(b,d), d0=d/gcd(b,d), so R=(b0/d0)^J and b0>d0≥1, b0≥2. Under the twist isomorphism over Q(sqrt T), normalized x-coordinate x/T is D R² or C/R² on one of the fixed curves with coefficient D²C or C²D. Its logarithmic height equals 2J log b0+O_fixed(1), so the actual canonical height is
  hat h(Q_i)=J log b0+O_fixed(1)
by fixed-curve height comparison independent of T. Thus both are non-torsion eventually. A putative rational preimage P has normalized x-coordinate v=x(P)/T∈Q, and |hat h(P)−h(v)/2|≤O_fixed(1).

At every rational q|b0 set e_q=v_q(b0)>0, q∤d0. For large J, T/C is a square in Q_q since T Z²/C=1+(D/C)R^6 is a deep principal unit. Its square root has fixed valuation (v_q(T) is fixed by the parity of v_q C). Thus at such q, each local curve E_i,T is the fixed coefficient twist by C, scaled by sqrt(T/C), of a valuation independent of J. The isomorphism may not be by a unit, but transports any chosen sufficiently deep formal subgroup on the fixed local model to a deep subgroup on E_i,T with t-valuation shifted by a fixed constant. Their finite quotient orders are independent of J. Let S0 be the finite set containing the primes dividing b0,3, and all primes dividing these fixed finite local quotient orders over q|b0 and coefficient colors. For ℓ∉S0, multiplication [ℓ] is an automorphism of the finite quotients and a formal isometry (ℓ q-unit), hence acts invertibly on the entire local groups.

For Q1, the local order-three point S_q=(0,y0) exists with y0²=D² C T³, since C T is a square in Q_q. Its y-valuation is fixed. Choosing sign y(Q1)/y0 close to1, the ratio squared differs from1 by (D/C)R^6 of valuation 6J e_q+O(1). The exact addition formula as in the audited all-base proof gives x(Q1−S_q) negative valuation −4J e_q+O(1), hence formal t depth 2J e_q+O(1). For ℓ∉S0 the unique preimage lies on the corresponding nonzero order3 torsion coset with exactly the same formal depth. The exact identity
  x(S+H)= [2y0/(t(H)x(H))] [1+y0 t(H)/x(H)]
shows its x valuation is identical to that of Q1 at all such q, hence v_q(v)=2J e_q+O_fixed(1). Therefore h(v)≥2J log b0−O_fixed(1). For Q2 itself x-valuation −2J e_q+O(1) puts it in the transported deep formal group; its ℓ-preimage for ℓ∉S0 is formal with same depth, giving v_q(v)=−2J e_q+O_fixed(1), and again h(v)≥2J log b0−O_fixed(1). In both cases ℓ² hat h(P)=hat h(Q_i) contradicts the fixed-curve height comparison uniformly for all ℓ outside the finite set S0, for sufficiently large J.

## 2. Every fixed exceptional division prime by S-unit fiber finiteness

Fix ℓ∈S0, ℓ≥2 and fixed color. On the normalized fixed curve the x-multiplication map has coprime integral polynomials φℓ(v), Dℓ(v) of degrees ℓ², ℓ²−1 respectively, φ monic. If Q_i=[ℓ]P, then the rational value φℓ(v)/Dℓ(v) is D R² or C/R², a fixed rational S-unit (only primes dividing a,b,c,d). Enlarge S to contain leading coefficients, resultants, and root denominators/difference supports in a FIXED splitting field of φℓ Dℓ. At any rational prime outside S with negative v valuation the monic numerator dominates to give negative valuation of the ratio, impossible for an S-unit. Thus v is integral outside S. Each root α of φℓ is integral outside S; if v−α vanishes modulo any prime ideal outside S, the polynomial denominator is a unit there and numerator is divisible, again impossible for an S-unit ratio. Therefore v−α is an S-unit in the fixed splitting field for every root α of the numerator. None is zero since target x≠0.

There are at least two distinct roots α,β: indeed φℓ has degree ℓ²≥4 and its roots are simple over char0, as the points with x=0 are nonzero order-three points, multiplication by ℓ is unramified, and neither source nor target of such a point is a 2-torsion branch of the x-coordinate quotient. Consequently
  (v−α)/(β−α) + (−(v−β))/(β−α)=1
is a nondegenerate two-variable S-unit equation in this fixed field, and the classical S-unit theorem gives finitely many v. Then the normalized target x-coordinate ranges over finitely many values, impossible as J→∞ (R grows). This handles EVERY fixed ℓ including2,3, independently of cube or square coefficients, with no integer target requirement. Together with §1 both actual points are exactly rationally indivisible eventually.

## 3. Full primitivity modulo torsion

First T takes any fixed value only finitely often. For fixed T and one of the six colors, Q1 is on a fixed elliptic curve with coordinates integral outside the fixed primes of d. As J grows, x=D T R² is unbounded and distinct; Siegel's S-integral point theorem gives finiteness. The rational Mordell torsion classification after removing sixth powers from coefficient now shows that eventually torsion on either curve is trivial or C2. Indeed a square coefficient fixes the parity support of T to the parity kernel of its fixed factor; the exceptional torsion coefficients 1 or −432 also force T in a finite list supported at fixed primes. This holds even if T shares some fixed primes with the fixed factor. The rational 2-torsion occurs precisely when the relevant fixed factor B (D²C or C²D) is an integer cube W³, W signed nonzero; then torsion generator τ=(−TW,0). Odd divisibility modulo torsion is excluded by exact primitivity and invertibility on C2. We need only exclude Q_i=[2]P+τ.

The normalized x-coordinate X=x(Q_i)/T is the fixed-S-unit rational value D R² or C/R². For a cube coefficient W³, its normalized curve relation is
  X³+W³ = T × (nonzero rational square)
by the displayed actual points, since normalization is quadratic twist. Factor X³+W³=(X+W)(X²−WX+W²).

The squareclass of the second factor cannot lie in ANY fixed rational prime support for infinitely many J. Otherwise for one fixed positive squarefree integer D0 in the finite squareclass list,
  X²−WX+W²=D0 v², v rational,
at infinitely many X. Importantly X may be rational here; enlarge the fixed prime set to include all its possible denominators and D0,3W. Then v is S-integral, since v²=F(X)/D0 integral outside S. In fixed Q(sqrt D0) put γ=2X−W+2v sqrt D0, barγ its conjugate. Both are integral outside fixed S, norm −3W² (fixed S-unit), hence themselves S-units. The equation
   γ+barγ−4X=−2W
is a fixed three-variable S-unit equation after division by the RHS, since X is an S-unit. It is nondegenerate except possibly finitely many fixed X: singles nonzero, γ+barγ=0 would force X=W/2, γ−4X=0 or barγ−4X=0 forces by the relation and fixed product X=3W/8. These are the only proper zero-subsums; this argument also covers D0=1 and rational γ. The S-unit theorem yields finitely many X, contradiction by distinctness. Thus for all large J there is a rational q outside fixed support dividing X²−WX+W² to odd valuation. Since X,W are q-units and q∤3, it cannot divide X+W simultaneously (substitute X=−W). The actual twist squareclass identity gives q|T and q∤X+W.

At q≥5 outside fixed B, curve coefficient W³ T³ has valuation3, minimal additive I0* (components exponent2). Thus every double is in nonsingular E0 reduction subgroup. Write ρ=−TW. Exact torsion addition is
   x(Q_i+τ)=ρ+3ρ²/(x(Q_i)−ρ).
Since x(Q_i)−ρ=T(X+W) has valuation1, both terms have valuation1. Their sum cannot have valuation≥2 because the resulting y² would have odd valuation3; it is not O by non-torsion. Hence x valuation1 and y≥2, singular reduction, contradicting double. This excludes Q_i=[2]P+τ, completing full primitive modulo torsion for both rational binary points.

All steps are uniform for sufficiently large rows of the fixed binary recurrence; no second-base ratio bound, no coprimality of b,d or coefficients, and no arbitrary actual squareowner condition. The additional inputs are only fixed S-unit finiteness and Siegel S-integral finiteness, standard formal groups/Kodaira components, and fixed-curve height comparison. The result supplies the free-primitive input needed in the general CM-rank multiplicity and exponential-gap arguments, not a proof of unrestricted squarefreeness.