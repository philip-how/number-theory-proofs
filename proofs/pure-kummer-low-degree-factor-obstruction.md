# Quantitative one-factor degree obstruction in pure shifted-power fields

30 December 2026. Unconditional. Strengthens the [sparse pure-Kummer note](shifted-dyadic-pure-kummer-sparse-factor-obstruction.md)'s two-factor support and one-factor binomial restrictions. It does not establish that an arbitrary prospective class generator must have a short polynomial representation.

## 1. Statement

Fix an odd squarefree integer c with |c|≥3, signed allowed. Let r be a sufficiently large odd prime, ordinary to |c| (c^(r−1) not≡1 mod r²), K=Q(θ), θ^r=−c, α=2−θ. Then O_K=Z[θ]: the natural polynomial is Eisenstein at each q|c, and the shifted polynomial (T−c)^r+c is Eisenstein at r by ordinariness. Its discriminant has no other prime divisors; the local Eisenstein uniformizer powers are integral bases at those primes, using their distinct fractional valuations. Norm α=2^r+c>0, prime to c. No rational prime divides α in this ring, since its power-basis coefficients 2,−1 are coprime.

Put D_r=floor(r^(1/3)/(log r)^2). For any integer 1≤l<r, let G∈Z[X] be a nonzero polynomial of degree≤D_r, and suppose γ=G(θ^l) is an integral divisor of α. If γ and α/γ are both nonunits then necessarily c=3, l=1, r≡2 mod3, and
 G(X)=±(X²+X+1)^e
for a positive integer e≤v_7(2^r+3). In particular, in every other case there are no such proper divisors, regardless of the coefficient sizes. The assertion for c=3, l=1 is exact, including the finite exceptional low-degree factors: whenever r>7, r≡2 mod3, the indicated polynomial values do divide α for precisely 1≤e≤v_7(2^r+3), whether or not they exhaust α. 

More generally if G has degree<r, each of its nonconstant primitive irreducible factors of degree≤D_r, for a proper divisor as above, must be X²+X+1 in that same exception. Thus an actual prime p>r square owner with principal class power P^m, 1≤m≤h=v_p(2^r+c), has no generator G(θ^l) with degree≤D_r and integral coefficients, for sufficiently large r. For l=1 this gives an unconditional effective growing degree floor for every power-basis representative of every such generator (the sufficiently-large eventual properness uses Schinzel–Tijdeman/Siegel as previously explained). This remains a restriction on generators, not a class-order lower bound independent of their representations.

## 2. Norm versus evaluation

Every irreducible polynomial factor H of primitive G evaluates at θ^l to an integral divisor of α. Content of G must be ±1, since any content prime would divide α. We may therefore assume H primitive irreducible, degree d≤D_r, leading coefficient a, roots β_1,...,β_d. All H(θ^l) are nonzero when d<r. Write u=H(θ^l). Because α∈(u), the quotient O_K/(u) is generated as a ring by rational integers, since θ=2 in it and O_K=Z[θ]. Its additive cardinality is |N_K/Q u|, so
 |N u| divides H(2^l).                                           (1)
If H(2^l)=0 then H is ±(X−2^l); its value is an integral multiple of θ−2. As it also divides α, it is associate to α, forcing the original complementary factor α/γ to be a unit (all polynomial factors are integral). This is excluded by properness. Also H=X is impossible, since |N(θ^l)|=|c|^l is not coprime to c.

Since gcd(r,l)=1, θ^l has minimal polynomial T^r−(−c)^l. Therefore
 |N u|=|a|^r ∏_{j=1}^d |β_j^r−(−c)^l|.                          (2)
Set M=M(H)=|a|∏max(1,|β_j|)=exp(d h(β_j)), where h is the absolute logarithmic Weil height. These equalities are valid also for nonmonic primitive H.

## 3. Uniform lower bound for noncyclotomic factors

Use the classical complex Baker–Wüstholz theorem in its modified-height normalization (A. Baker and G. Wüstholz, Logarithmic forms and group varieties, J. reine angew. Math. 442 (1993), 19–62, https://doi.org/10.1515/crll.1993.442.19; exact formulation also in G. Wüstholz, One Century of Logarithmic Forms, pp. 5–6, https://assets.cambridge.org/97805218/07999/excerpt/9780521807999_excerpt.pdf). For a nonzero linear form in t logarithms in degree d, the constant is 18(t+1)! t^(t+1)(32d)^(t+2) log(2td), multiplied by the product of modified heights h'(w)=max(d h(w),|log w|,1)/d, and by a coefficient height at most max(log B,1) for an integer coefficient bound B. We use t≤3 and principal complex logarithms (zero-coefficient terms may be discarded).

If β is a nonzero root of H not equal to a root of unity, consider the ratio β^r/(−c)^l. Whenever its distance from 1 is <1/2, choose the unique logarithm Λ close to 0 of this ratio. Explicitly Λ=r log β−l log |c|−b log(−1), with integer b of the appropriate parity and |b|≤r+2. It is nonzero, since otherwise β^r=(−c)^l would force degree r. Moreover |Λ|≤2|β^r/(−c)^l−1|, by the elementary logarithm series on this disk. The field of these at most three algebraic arguments is Q(β), degree d. The coefficients are bounded by r+2. At any conjugate β, |log β|≤log M+π: both |β| and |β|^−1 are at most M, using the height of β and of 1/β. Thus h'(β)≤(log M+π+1)/d, while the fixed rational arguments |c| and −1 have modified heights O_c(1/d). Baker–Wüstholz gives, with an effective constant C_c uniform in all d,l,r,H,
 log|Λ|≥−C_c d² log(2d)log(2r)(1+log M).
On the indicated disk, max(|β|^r,|c|^l)≤(3/2)|c|^l. Outside it, |β^r−(−c)^l| is at least a fixed positive constant times max(|β|^r,|c|^l) (if |β|^r≥2|c|^l use the reverse triangle inequality, else the distance threshold). So in all cases, after enlarging C_c,
 log|β^r−(−c)^l| ≥ max(r log|β|,l log|c|)−E,
 E=C_c d² log(2d)log(2r)(1+log M).                             (3)

Compare the evaluation product bound
 log|H(2^l)|≤log|a|+d log2+∑_j max(log|β_j|,l log2).
Take κ=max(1/r,log2/log|c|)≤log2/log3<1 for r≥3. Each latter maximum is at most κ times max(r log|β_j|,l log|c|). The rational leading term similarly satisfies log|a|≤κ r log|a|. From (2)–(3),
 log|N u|−log|H(2^l)| 
 ≥ (1−κ)(r log|a|+∑_j max(r log|β_j|,l log|c|))−d(log2+E)
 ≥ (1−κ)r log M−d(log2+E).                                    (4)

For a primitive irreducible noncyclotomic polynomial with nonzero roots, the classical Dobrowolski–Voutier lower bound gives log M≫1/(log(2d))³ effectively, uniformly in d (P. Voutier, An effective lower bound for the height of algebraic numbers, Acta Arith. 74 (1996), 81–95, https://matwbn.icm.edu.pl/ksiazki/aa/aa74/aa7417.pdf; for d≥3 use the stated 1/4·(loglog d/log d)^3 bound, and for d≤2 the finite bounded-Mahler coefficient enumeration gives a fixed positive effective gap, equivalently the elementary quadratic gap; d=1 directly). It follows that (1+log M)/log M≪(log(2d))³. Since d≤r^(1/3)/(log r)^2,
 d³(log(2d))^4 log(2r)/r≪1/log r→0.
Hence the last expression in (4) is positive for all sufficiently large r, uniformly in all H,l and coefficient sizes. This directly contradicts (1). Every low-degree H that survives must therefore be cyclotomic.

## 4. Cyclotomic comparison and exact exceptional factor

If H=±Φ_j, degree φ(j)≤D_r<r−1 implies r∤j (if r|j then φ(j)≥r−1). Raising primitive j-th roots to r permutes them. Formula (2) becomes
 |N u|=|Φ_j((−c)^l)|.
For |c|^l≥2^l+2, with strict > when |c|≥5 or l≥2, every root ζ of unity satisfies
 |(−c)^l−ζ|≥|c|^l−1>2^l+1≥|2^l−ζ|.
Thus the norm is larger than the evaluation, contradicting (1). The remaining |c|=3,l=1 with c=−3 (positive center +3) also has strictly larger norm factorwise, since |x−ζ| strictly increases for real x>1. So just c=3,l=1 remains.

For any j, with φ=φ(j), the cyclotomic product formula for |x|>1 gives
 |Φ_j(−3)|≥3^φ∏_{v≥1}(1−3^(−v))≥3^φ/2,
 Φ_j(2)≤2^φ∏_{v≥1}(1−2^(−v))^(−1)≤(32/9)2^φ.
Here the first product bound uses ∏(1−a_v)≥1−∑a_v, and for the second split v=1,2 and use remaining ∑_{v≥3}2^(−v)=1/4. The individual cyclotomic factors satisfy the corresponding bounds even for negative x (e.g. (1+t)^−1≥1−t). Hence for φ≥6 the ratio is at least (9/64)(3/2)^φ>1. The remaining j with φ(j)≤4 are precisely 1,2,3,4,5,6,8,10,12; their pairs (|Φ_j(−3)|,Φ_j(2)) are respectively
 (4,1),(2,3),(7,7),(10,5),(61,31),(13,3),(82,17),(121,11),(73,13).
Only j=3 has the norm dividing the evaluation. Since content is ±1, all low-degree irreducible factors of G in a proper divisor must be this unique polynomial.

Now r>7 and r≠3, so u=θ²+θ+1 has absolute norm 7, hence generates a prime ideal Q above 7 with residue degree one. Its residue θ is one of 2,4, and θ^r=−3≡4 mod7; therefore θ≡2 when r≡2 mod3, and θ≡4 when r≡1 mod3. In the former case only Q among primes above 7 divides α (the defining polynomial has simple root 2 there, and O_K=Z[θ]); its valuation is v_7(2^r+3). In the latter Q does not divide α at all. This proves the exact exception and the polynomial-factor assertion. 

For the stated actual owner p>r, the unique degree-one P dividing α above p has v_P(α)=h. An integral generator γ of P^m, m≤h, divides α. It is nonunit; for sufficiently large r its complement is nonunit as well, since otherwise 2^r+c=p^h would be a perfect power, impossible eventually for fixed nonzero c via Schinzel–Tijdeman and Siegel on Y^h=2X²+c with X=2^((r−1)/2), exactly as in the preceding sparse-factor note. The exception has norm 7^e and cannot generate P^m for p>r>7. Thus every such γ in any integer-polynomial representation G(θ^l) has degree>D_r (if such representation exists; O_K=Z[θ] ensures it for l=1). The integer-polynomial condition is essential for l>1; a general rational basis change can introduce c-power denominators, which this proof does not treat.

## Scope

Unlike the preceding two-factor sparsity statement, this theorem bounds the degree of either single factor independently of its complement and of arbitrary coefficient height. It also completely excludes bounded-degree irreducible factors of dense factor representations, apart from the fixed norm-seven component. It cannot force a degree floor larger than r−1, or bound the degree of an arbitrary class generator above, so it does not exclude an unrestricted actual owner.

## 5. Remove ordinariness and squarefreeness from the statement

In fact the theorem holds for every fixed signed odd integer |c|≥3, and all sufficiently large odd prime r, without requiring c squarefree or r ordinary to |c|. For integer-polynomial representations G(θ^l) and their small polynomial factors the proof is unchanged after the following quotient observation. Moreover for l=1 the degree floor applies to rational power-basis representations as well: every integral element whose rational degree is ≤D_r must have integer coefficients, even in the nonmaximal cases. For squarefree c, any incomplete-support rational power-basis representation is integral-coefficient, independently of degree. Thus also the earlier single-factor binomial theorem for +3 no longer needs the base-three ordinariness restriction.

Indeed take r>|c|+2 and r>max_{q|c} v_q(c). Irreducibility of T^r+c follows from any q|c and the exact valuation-denominator r of a root. The power order has discriminant supported only on primes dividing rc. Hence O_K⊂Z[θ,1/(rc)]. The norm of α is 2^r+c, coprime to c and to r (Fermat congruence gives 2+c not divisible by r). No rational prime q divides α: such a q would divide the norm, so q∤rc, where the power order is maximal locally. In its local basis 1,θ,...,θ^(r−1), α has coefficient −1 and is not divisible by q.

For any integral divisor u of α, |N u| is coprime to rc. Therefore all integers dividing rc are units in the finite quotient O_K/(u), with their inverses represented by rational integers (Bezout with its additive cardinality). As O_K⊂Z[θ,1/(rc)] and θ=2 there, the quotient ring is again generated by rational integers, hence cyclic of cardinality |N u|. More explicitly the localized order equals the localized maximal order, and localization at rc does not alter this quotient. So (1) holds for every l and integer polynomial H. The remaining algebraic norm, transcendental and cyclotomic arguments do not require c squarefree or r ordinary. At the lone possible c=3 exception, localization at 7 is the power order as before.

For completeness lower-degree rational-coefficient representations are automatically integer-coefficient, as follows. At each q|c with t=v_q(c), the degree-r field is totally ramified at q by the root valuation t/r. For an element γ=Σ_{j<r} a_j θ^j, a_j∈Q, the local valuations of distinct nonzero terms are distinct modulo integers, since gcd(t,r)=1. Integrality at q therefore forces every term to have nonnegative valuation and each v_q(a_j)≥−floor(jt/r). As D_r max_{q|c}t<r eventually, any representation of degree≤D_r has all coefficients q-integral. Also when c is squarefree all j<r work at q, irrespective of degree.

At r there are two cases. If c^(r−1) not≡1 mod r², the shifted polynomial (T−c)^r+c is Eisenstein at r, so the natural powers are a local integral basis. Otherwise c^(r−1)≡1 mod r²; then the unit −c has an r-th root b in Q_r. To see this, its Teichmüller root component in μ_(r−1) is already an r-th power, and its principal-unit component lies in 1+r² Z_r by the stated congruence; the r-adic logarithm carries 1+r Z_r isomorphically onto r Z_r for odd r, so division of its log by r gives a principal-unit r-th root. Consequently
 K⊗Q_r ≅ Q_r × Q_r(ζ_r),
with θ mapping respectively to b and bζ_r, since the local polynomial factors as (T−b) times the scaled r-th prime cyclotomic polynomial. Let b_j=a_j b^j. Integral closure in the second component has Z_r-basis 1,ζ_r,...,ζ_r^(r−2). By Σ ζ_r^j=0, integrality requires all b_j−b_(r−1)∈Z_r for j≤r−2. In the first component it also requires Σ_j b_j∈Z_r. In particular r b_(r−1)∈Z_r, and if any coefficient a_j vanishes, the congruences force all b_j∈Z_r. As b is an r-adic unit, all a_j∈Z_r. Every incomplete-support representation, including all degree≤D_r representations, meets this condition. At primes outside rc the power basis is already maximal. Combining these local integrality statements gives integer coefficients as claimed.

Thus the unrestricted prime-exponent low-degree obstruction is unconditional for every fixed odd |c|≥3. The special S-integral wrapped bases θ^l for l>1 can have denominators at q|c; those are not controlled by the integer-polynomial assertion, as explicitly scoped above. No control of arbitrary dense rational generators or of singleton owners follows.

## 6. Wrapped-support width-product bound for a single actual divisor

This variant permits denominators from a wrapped rational power-basis change, and gives a norm bound even when the original support has exponents near r. Retain fixed signed odd |c|≥3 and a sufficiently large prime r, with no ordinariness or squarefreeness condition. Let γ be a proper nonunit integral divisor of α and write its rational power-basis representative
 γ=Σ_(j=0)^(r−1) a_j θ^j.
For an integer 1≤k<r, suppose each support residue kj mod r has a signed integer representative e_j in an interval of span d<r, with e_0=0. Then there exist constants ε_c>0,C_c>0 such that, whenever
 k≤r/4,  d³ log(2d)log(2r)≤ε_c r,    d≥1,                     (5)
one has
 log |N_K/Q γ|≤C_c k d.                                       (6)
Here d is the actual exponent span (or any upper bound satisfying (5)). Thus an actual high-prime p>r class generator of P^m, m≤h, must obey k d≫_c m log p for every such compressed support; in particular no joint width-product kd=o(log r) is possible. No direct sparsity bound on arbitrary generators is claimed. For a sparse support contained in a fixed-width modular dilation with fixed k, the norm of any such proper divisor is uniformly bounded, independent of every coefficient size. The case d=0 would be a rational unit and is excluded.

First, the norm of γ is coprime to c. At any q|c the local term valuations are distinct modulo integers, as in §5, so at least one term must have valuation 0 there and only the j=0 term can. In particular a_0 is a nonzero integer (r-adic and outside rc integral as below) and a q-unit. Thus support contains 0 as asserted. With d<r−1 by (5), the support is incomplete, so the local argument at Wieferich r in §5 proves all coefficients r-integral. At q|c, §5 gives v_q(a_j)≥−floor(j v_q(c)/r)≥−(v_q(c)−1). Hence all rational coefficients have denominators dividing the fixed integer
 B_c=∏_(q|c) q^(v_q(c)−1).
Set H=max |a_j|≥|a_0|≥1.

Let l∈[1,r−1] be inverse of k modulo r and t=(kl−1)/r≥0. Write U=θ^l, so U^r=(−c)^l and θ=(−c)^−t U^k. For support j put t_j=(j−l e_j)/r∈Z. Let e_min,e_max be min,max representatives (e_min≤0≤e_max, e_max−e_min=d). Define the polynomials
 G(X)=Σ_j a_j(−c)^(t_j) X^(e_j−e_min),
 A(X)=2−(−c)^−t X^k.
Both are in Z[1/c][X], degrees d,k. We have G(U)=U^(−e_min)γ and A(U)=α. The polynomial A is irreducible over Q by Eisenstein at 2 after scalar multiplication, since −c is odd. It cannot divide G in Q[X]: its leading coefficient is a unit of Z[1/c], so if it did, its quotient B would belong to Z[1/c][X] by polynomial division; evaluation would give α dividing γ in the localized maximal order O_K[1/c], hence also in O_K as Nα is coprime to c. This contradicts properness. Consequently their resultant is nonzero.

Put v=ceil(l e_max/r)≥0. Since −v≤t_j≤d+1 for all support j, the polynomial G_0=B_c |c|^v G has integer coefficients, bounded by B_c H |c|^(2d+1). Also A_0=|c|^t A is integral. The ordinary integer resultant R_int=Res(G_0,A_0) belongs to the ideal (γ) in O_K[1/c] by the standard Bézout identity for the resultant and evaluation at U. The quotient O_K/(γ) is cyclic generated by rational integers as in §5, and localizing at c does not change it. Therefore
 |Nγ| divides R_int (a nonzero integer).                        (7)

For an archimedean bound on this resultant, choose θ to be its unique real r-th radical and U=θ^l, writing R=|U|=|c|^(l/r). Set
 P(Z)=Σ_j a_j θ^j Z^(e_j−e_min).
Then G(U Z)=U^(−e_min)P(Z) and A(U Z)=2−θ Z^k. The latter's roots have absolute value (2/|θ|)^(1/k)≤2^(1/k). Each value |P(z)| at these roots is at most |c|H(d+1)2^(d/k), because |θ|^j≤|c|. The product formula for the resultant and change of variable by U give
 |Res(G,A)|=R^(−dk)|Res(G(UZ),A(UZ))|
 ≤ R^(−e_max k) |c|^(d/r) (|c|H(d+1))^k 2^d.
Multiplying by (B_c |c|^v)^k |c|^(td) to get R_int, the R^(−e_max k) cancels the principal denominator contribution since v−l e_max/r≤1. Also t≤k, and all remaining factors satisfy
 log |R_int|≤k log H+C_c k d                                 (8)
for all d,k≥1, with adjusted constant for B_c. Hence (7) gives the same upper bound on log |Nγ|.

For the lower bound, factor G_0 into primitive integer irreducibles; every root β of G has degree at most d, nonzero as G has nonzero constant coefficient, and its algebraic Mahler measure is at most M(G_0)≤(d+1) B_c H |c|^(2d+1). (The content and every primitive integer factor have Mahler measure≥1.) Apply the Baker–Wüstholz bound (3) individually with algebraic argument β and exponent l, as its degree is <r so β^r≠(−c)^l. The proof there allows any degree≤d and gives with the present Mahler upper bound a uniform error
 E_1=C_c d² log(2d)log(2r)(1+log H+d).
For β a root of unity the same bound is automatic from |β^r−(−c)^l|≥|c|^l−1≥(2/3)|c|^l; otherwise the identical complex logarithm argument applies. Taking the product over d roots with multiplicity yields
 log |N G(U)|≥r log M(G(U Z))−d E_1.
Here M of a complex polynomial is the usual multiplicative archimedean Mahler measure, and the formula follows from the leading coefficient term and ∑ max(r log|β|,l log|c|): scaling by the real U makes log M(G(UZ)) equal to log|lead G|+∑ log max(R,|β|). As G(U)=U^(−e_min)γ and G(UZ)=U^(−e_min) P(Z), the common factor in both norms cancels, giving
 log |Nγ|≥r log M(P)−C_c d³ log(2d)log(2r)(1+log H+d).
The coefficient bound for any complex polynomial of degree d says each coefficient has absolute value≤2^d M(P), by expanding roots. Some coefficient of P has absolute value≥H (|θ|≥1). Consequently
 log |Nγ|≥r(log H−d log2)−C_c d³ log(2d)log(2r)(1+log H+d).    (9)

Combine (8)–(9). Choose ε_c in (5) small enough that C_c d³ log(2d)log(2r)≤r/4; also k≤r/4. Moving all log H terms to the left leaves coeffici