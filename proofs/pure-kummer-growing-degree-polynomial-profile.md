# Growing-degree polynomial profiles for actual factors in pure Kummer fields

This extends the [fixed-degree monomial-factor theorem](pure-kummer-fixed-degree-monomial-factor.md) to degree tending to infinity with the row exponent, with no coefficient-height bound, and generalizes the [prime-exponent, base-two growing-degree result](pure-kummer-low-degree-factor-obstruction.md) to arbitrary fixed a,c in the stated range and composite row exponents satisfying binomial irreducibility. The quantitative logarithmic-form method is the same as the latter note. It constrains a proposed actual principal ideal generator, not the existence of an arbitrary square divisor.

## 1. Statement

Fix integers a≥2 and c with |c|>a (either sign). Let n tend to infinity through integers for which T^n+c is irreducible over Q. This includes every n satisfying gcd(n,v_q(c))=1 for some prime q|c, and all sufficiently large prime n for every such c. Let θ^n=−c, K=Q(θ), and α=a−θ. Suppose a nonzero element

    γ=θ^i P(θ^k),    0≤i<n, 1≤k<n, gcd(k,n)=1,
    P ∈ Z[T], P(0)≠0, deg P≤n^(1/3)/(log n)^2,

is an integral divisor of α with nonunit complementary integral factor and gcd(|N_K/Q γ|,nac)=1. For all sufficiently large n (depending only on a,c), either γ=±1, or i=0, k=1 and P is up to sign a product of cyclotomic polynomials. No height restriction on P is imposed.

When gcd(a,c)=1 the condition on the norm is equivalent to coprimality with n alone. For all admitted n (including composites), the surviving cyclotomic indices belong to a fixed finite set depending only on a,c, given by the test in §6. For large prime n=r this reduces to the fixed set

    S(a,c)={j≥1: |Φ_j(−c)| divides Φ_j(a)}.

If c<0 this set is empty, since |x−ζ| strictly increases for real x>1 and any root of unity ζ, and −c>a. In particular for a=2,c=3, S(2,3)={3}; §6 proves that the same exact classification holds at composite n as well: every such divisor is ±(1+θ+θ²)^J, J≥0. In the nonunit case its absolute norm is 7^J and n≡2 mod3. The exponent threshold need not be numerically practical.

## 2. Local evaluation and irreducible factors

By irreducibility [K:Q]=n. The norm of α is a^n+c. Since the norm of γ is coprime to ac and |Nθ|=|c|, i=0. Let Q=|Nγ|. Every prime p|Q is coprime to nac. The discriminant of T^n+c is supported only on nc, so Z_p[θ] is the maximal order at p. Exactly one prime of K over p can divide α: the simple linear root T=a modulo p. Its completion is Q_p and residue degree is one. The actual valuation is v_p(a^n+c). If p^m||Q, divisibility by α gives θ≡a mod p^m in that completion, hence P(a^k)≡0 mod p^m. Thus Q divides the integer P(a^k). This integer cannot vanish: otherwise T−a^k divides P(T), and θ^k−a^k has α as a factor, making α divide γ integrally, contrary to properness.

By Gauss's lemma write P as its integer content times primitive irreducible factors in Z[T], with repetitions. Each individual factor evaluated at θ^k is a proper integral divisor of α, since the complement includes the original nonunit complementary factor. Their norms divide Q. The same local argument applied to any integer content u shows |u|^n divides u, hence |u|=1. Each irreducible factor f of positive degree d≤n^(1/3)/(log n)^2 therefore has f(0)≠0, Q_f=|N f(θ^k)| coprime to nac, and

    1≤Q_f≤|f(a^k)|.                                      (1)

It suffices to show every such f is cyclotomic.

## 3. Uniform complex logarithmic-form estimate

Write f(T)=A∏_(j=1)^d(T−β_j), A an integer nonzero leading coefficient. Put m=log|A|+Σ log^+|β_j|=log M(f)≥0. For any root β, the absolute logarithmic height satisfies d h(β)=m because f is primitive irreducible. Also |log|β||≤m, using the positive logs of conjugates for |β|≥1 and the same height identity for β^(-1) when |β|<1. Thus the principal complex logarithm satisfies |log β|≤m+π. The field Q(β) has degree d; the other two numbers −c and −1 are rational.

For each β, β^n≠(−c)^k: the n conjugates of θ^k are distinct because gcd(k,n)=1, so T^n−(−c)^k is irreducible of degree n. Equality would contradict d<n. Set W=β^n/(−c)^k. When |W−1|<1/2, its small logarithm is a nonzero expression

    Λ = n log β − k log(−c) − 2j log(−1)

with an integer |j|=O(n), by the principal arguments and k<n. Use the complex Baker–Wüstholz theorem in its modified-height normalization ([Baker and Wüstholz, J. reine angew. Math. 442 (1993), 19–62](https://doi.org/10.1515/crll.1993.442.19), also stated by Wüstholz [here, pp. 5–6](https://assets.cambridge.org/97805218/07999/excerpt/9780521807999_excerpt.pdf)). For t nonzero log terms in a degree-d field its constant is O_t(d^(t+2) log(2d)), multiplied by the t modified heights h'(w)=max(d h(w),|log w|,1)/d and by the coefficient height O(log(2n)). Here t≤3; the modified height of β is O((m+1)/d), and for the fixed rational numbers −c and −1 the modified heights are O_c(1/d). Thus even when d varies, the product cancels d^t and gives

    log|Λ| ≥ −C_c d² log(2d) log(2n)(m+1).             (2)

Zero log terms can be omitted. This is the reason for using the modified-height theorem rather than a coarser logarithmic form estimate.
In the small-disk case |Λ| and |W−1| are comparable, as are |β|^n and |c|^k. Outside that case, |β^n−(−c)^k|≥(1/3)max(|β|^n,|c|^k) by the triangle inequality. Enlarging C_c proves in all cases

    |β^n−(−c)^k| ≥ max(|β|^n,|c|^k)
                     exp(−C_c d² log(2d) log(2n)(m+1)). (3)

## 4. The two norm bounds and elimination of height

The conjugates of θ^k are exactly the n roots of T^n−(−c)^k since gcd(k,n)=1. Taking the resultant of f and that binomial gives

    Q_f=|A|^n ∏_(j=1)^d |β_j^n−(−c)^k|.

Summing the losses in (3), write

    E=C_c d³ log(2d) log(2n).

The resultant has both lower bounds

    log Q_f≥n m−E(m+1),
    log Q_f≥d k log|c|−E(m+1).                           (4)

For the second, use |A|≥1. The upper bound (1) and |a^k−β_j|≤(a^k+1)max(1,|β_j|) give

    log Q_f≤m+d k log a+d log 2.                         (5)

Let Δ=log(|c|/a)>0. Combining the second bound of (4) with (5),

    d k Δ≤m+E(m+1)+d log 2.

Substitute this into (5) and compare with the first bound of (4):

    n m≤C_(a,c) [(E+1)(m+1)+d].

Because E≥d after increasing the constant, and d≤n^(1/3)/(log n)^2, E+1≪_c n/(log n)^4=o(n). The coefficient of m on the right is eventually at most n/2. Consequently

    m≪_(a,c) 1/(log n)^4.                         (6)

This is uniform in every coefficient of f, and in k.

If m>0 then m≫1/(log(2d))³ with an absolute implied constant. For a nonmonic f this is immediate from |A|≥2. For a monic f it follows from the effective Dobrowolski bound in [Voutier, Acta Arith. 74 (1996), 81–95](https://arxiv.org/abs/1211.3110) on d h(β) for algebraic numbers other than zero and roots of unity (the degree ≥3 formula is (1/4)(log log d/log d)^3; the fixed smaller degrees have a positive gap, by finiteness of bounded-height algebraic numbers of bounded degree). But the right side of (6) is o(1/(log(2n))³), impossible. Hence m=0. By Kronecker's theorem and f(0)≠0, f is up to sign a cyclotomic polynomial. This applies separately to every factor, including repeated ones.

For a positive degree cyclotomic polynomial all |β_j|=1, so without any logarithmic loss Q_f≥(|c|^k−1)^d. On the other hand |f(a^k)|≤(a^k+1)^d. For k≥2, |c|≥a+1 implies |c|^k−1>a^k+1. This contradicts (1). Thus k=1, as claimed. If P is constant it must be ±1.

## 5. Finite surviving support for prime exponents

For n=r growing through primes, each possible index j has φ(j)≤n^(1/3)/(log n)^2<r−1, so r cannot divide j (since then φ(j)≥r−1). Raising primitive j-th roots to r permutes them, so

    |N Φ_j(θ)|=|Φ_j(−c)|.

Each such factor is proper and coprime in norm to rac as above. Local evaluation requires this norm to divide Φ_j(a), hence j∈S(a,c). For real x with |x|>1 the Möbius product gives

    |log|Φ_j(x)|−φ(j) log|x|| ≤ C(|x|),
    C(v)=Σ_(l≥1) −log(1−v^(−l)).

Therefore j∈S(a,c) implies φ(j) log(|c|/a)≤C(a)+C(|c|), a bound independent of n and the polynomial degree. Since the totient tends to infinity, S(a,c) is finite. For (a,c)=(2,3) the explicit evaluation from the fixed-degree note applies unchanged: C(2)+C(3)<1.96<6 log(3/2), requiring φ(j)≤4. The only divisibility among j=1,2,3,4,5,6,8,10,12 is |Φ_3(−3)|=Φ_3(2)=7. Thus norm 7 is the only surviving prime factor, for r≡2 mod3 (the actual oriented prime over 7 is principal there, generated by Φ_3(θ), as checked in that note).

In particular if p^h|2^r+3, p∤6r, p≠7, and an oriented actual class power P_p^m is principal for 1≤m≤h with a proper integral generator, no generator can have the displayed form for any dilation k coprime to r with degree ≤r^(1/3)/(log r)^2, even if the coefficients grow arbitrarily. For h≥2 the antecedent note's Schinzel–Tijdeman and Siegel argument excludes an improper generator for all sufficiently large r. No assertion is made for arbitrary reduced supports modulo r: writing a reduced polynomial in the displayed form can introduce denominators when exponents wrap. The theorem concerns actual integral monomial-polynomial representations only. It neither proves nonprincipality of arbitrary owners nor excludes dense generators, and in particular leaves both fixed-shift cases of Erdős #1102 open.

## 6. Finite support at composite exponents and the exact +3 classification

The prime-exponent hypothesis is not needed for a finite surviving index set, provided the norm is coprime to nac. Given a surviving cyclotomic factor Φ_j(θ), let g=gcd(n,j), u=j/g. The map ζ↦ζ^n sends the primitive j-th roots onto the primitive u-th roots, with constant fiber size φ(j)/φ(u) (reduction of the units modulo j onto the units modulo its divisor u is surjective). Consequently

    Q_j=|N Φ_j(θ)|=|Φ_u(−c)|^(φ(j)/φ(u)).

Local evaluation gives Q_j divides Φ_j(a), and Q_j is coprime to nac. Necessarily

    log(|c|/a) ≤ C(|c|)/φ(u) + C(a)/φ(j)
              ≤ [C(|c|)+C(a)]/φ(u),

from the same Möbius-product estimate as in §5; φ(j)≥φ(u) since u|j. Thus u is in an explicit finite set independent of n and j.

Moreover |Φ_u(−c)|≥(|c|−1)^φ(u)>1. Choose any prime ℓ dividing this fixed integer. Then ℓ∤nac and ℓ|Φ_j(a). Write j=wℓ^v with ℓ∤w. Reduction of the cyclotomic polynomial in characteristic ℓ gives Φ_j(T)=Φ_w(T)^φ(ℓ^v) as polynomials modulo ℓ (when v=0 the assertion is literal, and for v≥1 it follows from the cyclotomic prime-power product identity and the Frobenius map). As ℓ∤w, the roots of Φ_w modulo ℓ are precisely the elements of exact multiplicative order w. Thus w=ord_ℓ(a). Since g|n and ℓ∤n, g|w, in particular g≤ℓ−1. We have bounded both u and g, hence j=ug, uniformly. More explicitly, for each of the finitely many u satisfying the displayed inequality, discard those with |Φ_u(−c)| not coprime to ac; fix any one prime ℓ dividing |Φ_u(−c)|; list g|ord_ℓ(a) and retain only j=ug with Q_j|Φ_j(a). This finite list contains every possible survivor at all n. The actual condition gcd(n,j)=g and coprimality of Q_j with n may restrict it further.

For a=2,c=3, as before u belongs to {1,2,3,4,5,6,8,10,12}. The u=1,2,4,8 values have even norm and are disallowed. For the other five use the following exact data:

    u     |Φ_u(−3)|     ℓ      ord_ℓ(2)
    3          7        7         3
    5         61       61        60
    6         13       13        12
    10       121       11        10
    12        73       73         9

None of these u is divisible by its selected ℓ, and ℓ∤g, so ℓ∤j. Necessarily j=ord_ℓ(2), not merely a multiple of g. For u=3 this gives j=3, g=1, Q_j=7=Φ_3(2). For u=5 it gives j=60,g=12, Q_j=61^4=13,845,841>Φ_60(2)=80,581. For u=6 it gives j=12,g=2,Q_j=13²>Φ_12(2)=13. For u=10 it gives j=10,g=1,Q_j=121>Φ_10(2)=11. For u=12 it gives j=9, which is not divisible by u. Only Φ_3 survives, with gcd(n,3)=1.

A simpler exact classification applies when |c|≥a+2, without prime-exponent restrictions. If |c|≥a+3, the factorwise lower bound Q_j≥(|c|−1)^φ(j) is strictly larger than Φ_j(a)≤(a+1)^φ(j). Hence there are no nonunit profiles. When |c|=a+2, equality in both bounds is necessary and forces all primitive j-th roots to equal −1 in the evaluation bound, so j=2. The norm bound is then an equality exactly when (−1)^n has the sign of −c. Thus only ±(1+θ)^J can occur, and a nonunit occurs only for odd n if c>0, even n if c<0. Its absolute norm is (a+1)^J; the stated coprimality and actual divisibility premises continue to apply. This covers all gaps except the adjacent-base case |c|=a+1, whose finite test above suffices.

Therefore for **all sufficiently large integer n**, since T^n+3 is irreducible at 3, any proper integral divisor of the specified growing-degree profile whose norm is coprime to 6n is ±Φ_3(θ)^J with norm 7^J. If J>0, p=7 must be coprime to n and divide 2^n+3, so n≡2 mod3. Conversely when n≡2 mod3 and 7∤n, the simple prime over 7 with θ=2 has norm 7, and Φ_3(θ) generates it exactly by the norm identity. All powers J up to the actual depth give integral divisors, including all those having nonunit complement. This extends the exact prime-row classification to composite exponents, but still only for the prescribed polynomial representation. It does not exclude any arbitrary actual square owner or settle Erdős #1102.

AI-assisted research note; no independent human or formal verification is claimed.
