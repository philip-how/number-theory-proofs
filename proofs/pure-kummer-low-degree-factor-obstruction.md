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
