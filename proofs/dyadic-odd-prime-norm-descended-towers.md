# Odd-prime class towers from actual even dyadic rows

*AI-assisted proof adjunct to [the even-row norm-descended quadratic bank](dyadic-even-row-norm-descended-towers.md). The arguments passed separate AI proof audits. This explicit construction concerns ordinary unramified class towers of degree-ℓ Kummer twists of actual rows. It does not exclude repeated prime-square divisors.*

Let ℓ be any odd rational prime, b≥1, 2^b|n, h=[H:Q] for a fixed subfield H of E=Q(ζ_{2^b}), and put B=2^{n/2^{b−1}}. Impose B≡1 mod ℓ³; for fixed ℓ,b this holds on the infinite progression n divisible by lcm(2^b, 2^{b−1} ord_{ℓ³}(2)). Define
```
D = (2^n+1)/2,       L = H(ζ_ℓ),       K = L(D^(1/ℓ)).
```
Then [L:Q]=h(ℓ−1), [K:Q]=ℓ(ℓ−1)h, and

    rank_ℓ Cl(K) ≥ h−1.

Here and throughout rank means dim over F_ℓ of Cl(K)/ℓCl(K). If h−1 > 2+2√(ℓ(ℓ−1)h/2+1), K has an infinite ordinary Hilbert ℓ-class-field tower. For each fixed ℓ one can choose a fixed large power-of-two h and a fixed dyadic cyclotomic H of that degree. As n runs through the prescribed progression the resulting fields include infinitely many distinct fields of the same degree.

## 1. The explicit norm bank

Put ζ=ζ_{2^b}. For j odd mod 2^b, let

    γ_j = (1−Bζ^j)/(1−ζ^j).

For each Galois orbit of Gal(E/H) on the primitive roots take its norm A_j=N_{E/H}(γ_j), with one representative per orbit. There are h such A_j and
```
∏ A_j = ∏_{j odd}(1−Bζ^j)/(1−ζ^j)
      = (B^(2^{b−1})+1)/2 = D.
```
The ratio to the constant primitive-root factor is important: it makes the bank locally trivial at ℓ. The cyclotomic fields of coprime conductors 2^b and ℓ have trivial intersection, hence [L:Q]=h(ℓ−1), with finite ramification only at 2 and ℓ.

The integer R=2^n+1 is not an ℓth power. Otherwise R=y^ℓ for odd y>1, and 2^n=(y−1)(1+y+...+y^(ℓ−1)) has an odd divisor greater than one. Choose an odd p|R with e=v_p(R) not divisible by ℓ. Since R≡2 mod ℓ, p≠ℓ. The equality B^(2^{b−1})≡−1 mod p forces ord_p B=2^b, so p splits completely in E and H. At each prime of E over p exactly one conjugate factor 1−Bζ^j is nonunit, since reductions of all 2^bth roots are distinct; its valuation is exactly e by the product identity for R. The denominators are p-units because 1−ζ^j has rational norm 2. At each prime of H over p exactly one packet A_j has valuation e, and all others have valuation zero. As the primes vary, every packet is singled out, by the transitive Galois action. L/H is unramified at p, so these valuation vectors remain unchanged at primes over them in L.

It follows that the h packet classes in L×/L×^ℓ are independent: for any product of powers that is an ℓth power, at the place singling out each packet its exponent is zero modulo ℓ, since e is nonzero modulo ℓ. In particular D represents the nonzero all-ones combination, and K/L has degree ℓ. Elementary Kummer theory says the kernel of L×/L×^ℓ → K×/K×^ℓ is exactly the line spanned by D (equivalently the unique degree-ℓ extension killed by adjoining D^(1/ℓ)). The images of the h packet classes therefore span a dimension h−1 space in K.

## 2. The elementary extension is everywhere unramified

At an odd rational prime q≠ℓ, either all packet factors are units or q divides R. In the latter case the same distinct-root argument applies, q splits E and H, and the nonzero packet valuations at each L-place are exactly v_q(R). If ℓ divides this depth, those valuations are already multiples of ℓ. Otherwise D has that depth and K/L has ramification index ℓ at these places. In either case the packet valuations in K are divisible by ℓ.

At 2, every numerator is a unit (B is even). Each 1−ζ^j is a uniformizer at the sole dyadic place of E; E/H is totally ramified, so the norm valuation of each packet in H is −1. The additional cyclotomic field Q(ζ_ℓ) is unramified at 2, so every L-place has the same valuation −1. D has valuation −h at such places, and h is a power of two, so ℓ does not divide h. Thus K/L is totally ramified of degree ℓ at 2, and all packet valuations again become multiples of ℓ.

At ℓ every denominator 1−ζ^j is a unit (norm 2), and each γ_j≡1 modulo ℓ³ locally by the hypothesis on B. Norming keeps this congruence. In any finite local field of characteristic zero over ℓ, a unit congruent to 1 modulo ℓ³ is an ℓth power by the strong Hensel criterion applied at 1 to X^ℓ−A_j: the error has valuation at least 3v(ℓ)>2v(ℓ). Hence packet roots induce the trivial extension at all places above ℓ, also after passing to K.

K contains ζ_ℓ, so the radical extensions are cyclic of degree dividing ℓ. At finite places of residual characteristic not ℓ, a Kummer radical with valuation divisible by ℓ gives an unramified extension: remove a suitable local uniformizer power and adjoin the root of a unit; the latter has a separable reduction and acquires a root in an unramified extension. No infinite place ramifies (K is totally imaginary). Consequently the compositum of all packet radicals is an everywhere-unramified elementary abelian ℓ-extension of K of degree exactly ℓ^(h−1). The ordinary class-group rank bound follows from global class field theory.

## 3. Infinite towers and infinitely many distinct fixed-degree fields

The Golod–Shafarevich class-tower criterion in its standard refined form suffices: if d_ℓ Cl(K)>2+2√(r_1+r_2+1), the Hilbert ℓ-class-field tower is infinite. See Hajir–Maire, *Tamely Ramified Towers and Discriminant Bounds for Number Fields*, Theorem 3 (T empty), [doi:10.1023/A:1017537415688](https://doi.org/10.1023/A:1017537415688), and the cited general criterion and underlying references in [Growth of Fine Selmer Groups in Infinite Towers, Theorem 5.3](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CD4EFE6D0F0F40113E30B21426E49762/S0008439520000168a.pdf/growth-of-fine-selmer-groups-in-infinite-towers.pdf). Here r_1=0, r_2=ℓ(ℓ−1)h/2, because K contains ζ_ℓ and has the degree proved above. For h any sufficiently large power of 2 the desired strict inequality holds, e.g. h≥8ℓ(ℓ−1) rounded up to a power of two. Take H=Q(ζ_{2^b}) with h=2^{b−1} that large, or any fixed dyadic subfield of that degree.

For distinctness, rational positive row classes R_n in Q×/Q×^ℓ have infinitely many distinct values, even restricted to the chosen progression. Otherwise finitely many representatives C∈N, positive and ℓ-power-free, would contain all R_n=C y^ℓ. For each C and each residue r of n modulo ℓ, 0≤r<ℓ, this would give
```
C y^ℓ−2^r x^ℓ = 1,    x=2^((n−r)/ℓ).
```
C is odd and greater than 1, and has a valuation at an odd prime not divisible by ℓ. The binary form is irreducible over Q: the prime-degree binomial X^ℓ−C/2^r is irreducible when C/2^r is not a rational ℓth power (the usual binomial irreducibility criterion; alternatively a root would have a nonintegral ℓ-denominator valuation at a prime of C, forcing local ramification index divisible by ℓ). The classical Thue finiteness theorem then allows only finitely many integral solutions, contradiction.

As R_n is prime to ℓ and odd, the classes of D_n=R_n/2 lie in the subgroup of Q×/Q×^ℓ supported on primes other than ℓ. This subgroup injects into L×/L×^ℓ: away from 2,ℓ the field L is unramified, and at 2 its ramification index is h, prime to ℓ, so an ℓth power in L has all those rational valuations divisible by ℓ. Thus the infinitely many D_n classes remain distinct in L. The cyclic degree-ℓ extensions correspond to lines in L×/L×^ℓ, each containing only ℓ−1 nonzero classes; infinitely many of our extensions are distinct. They are also infinitely many as abstract Q-fields, since each fixed degree extension has only finitely many embeddings into a fixed algebraic closure.

## 4. Arbitrarily large class rank in the fixed degree ℓ(ℓ−1)

The norm-packet theorem can be supplemented by a many-layer construction with no dyadic subfield at all. Let u be any odd integer whose prime divisors have odd base-two order (for example primes congruent to 7 mod 8), excluding ℓ. Put n=u v, B=2^v, where v is divisible by both ℓ and ord_{ℓ³}(2). We may also require v even. There is a constant c_ℓ fixed independently of u such that, whenever v≥c_ℓ u log(u+2),

    rank_ℓ Cl(Q(ζ_ℓ, ((2^n+1)/2)^(1/ℓ))) ≥ τ(u)−1.             (4)

In particular this is a bound in degree exactly ℓ(ℓ−1), independent of u. The proof is effective, including the uniform bound on layer powers described next.

**Elementary nonpower lemma.** Let f(T) be a monic integral polynomial of degree m≥1 with simple roots, all of absolute value 1. For each odd prime ℓ there is a constant C_ℓ such that f(x^ℓ) is not an ℓth power in the integers for any positive integer x>exp(C_ℓ m log(m+2)).

Write its reversed polynomial F(z)=z^m f(1/z)=∏(1−αz) with |α|=1. On |z|<1 choose the analytic ℓth-root branch of F with constant term 1, and write G(z)=∑ a_j z^j. By the binomial expansion of (1+(F−1))^(1/ℓ), the rational coefficient a_j has denominator dividing ℓ^j j!. Indeed to determine it only binomial terms of order r≤j matter, and their denominators divide ℓ^r r!, each of which divides the indicated common integer. By Cauchy's estimate on |z|=1/2,

    |a_j| ≤ 2^j (3/2)^(m/ℓ).

Let k=floor(m/ℓ), Q=ℓ^k k!, and P(X)=∑_{j=0}^k a_j X^(m−ℓ j) in Q[X], so QP is integral. For large positive x the positive real root of f(x^ℓ) is x^m G(x^(−ℓ)). The Taylor tail is bounded in absolute value by

    (3/2)^(m/ℓ) x^m (2/x^ℓ)^(k+1)/(1−2/x^ℓ)
       ≤ 2^(k+2)(3/2)^(m/ℓ)/x

for x≥2, since m−ℓ(k+1)≤−1. For x>exp(C_ℓ m log(m+2)), this is strictly less than 1/Q on increasing the fixed constant if necessary. If the root were an integer y, the rational distance |y−P(x)|, if nonzero, would be at least 1/Q; hence y=P(x).

But the polynomial

    W(X)=Q^ℓ(f(X^ℓ)−P(X)^ℓ)

is a nonzero polynomial in Z[X]. It is nonzero because f(X^ℓ) has only simple nonzero roots, so cannot equal any ℓth power of a polynomial. The coefficients of f have sum of absolute values at most 2^m by its unit-root factorization. Thus every coefficient of W has size at most

    Q^ℓ(2^m+((k+1)2^k(3/2)^(m/ℓ))^ℓ)
       = exp(O_ℓ(m log(m+2))).

The leading nonzero integer coefficient has absolute value at least 1. Cauchy's polynomial root bound therefore prohibits W(x)=0 for x>exp(C_ℓ m log(m+2)) after a further increase of the fixed constant. This proves the lemma with an effective constant. A pure-power input x^ℓ is essential to this elementary argument.

**The independent layers.** Factor the actual row as

    R=B^u+1 = ∏_{d|u} Φ_{2d}(B).

No prime dividing 2u divides R: the row is odd, and each prime q|u has odd ord_q(2), so −1 is not a power of 2 mod q. Also ℓ∤R since B≡1 mod ℓ³. If q divides the layer Φ_{2d}(B), then q∤2d and ord_q(B)=2d. In particular the odd prime supports of the layers are pairwise disjoint. Each polynomial is monic with simple roots of absolute value 1, degree m≤u, and B=x^ℓ with x=2^(v/ℓ). The preceding effective lemma makes every layer a non-ℓ-power for v≥c_ℓ u log(u+2).

Use the rational radicands

    A_1=(B+1)/2,      A_d=Φ_{2d}(B) for d>1.

Their product is D=R/2. They are all congruent to 1 modulo ℓ³ in the ℓ-adic integers: for d>1, Φ_{2d}(1)=1 (2d has at least two distinct prime factors), and for d=1 divide by the unit 2. Each layer has its own odd prime q with nonzero depth modulo ℓ, since it is not an ℓth power and all its prime divisors are odd. Valuation at these distinct q proves independence of the τ(u) classes in L=Q(ζ_ℓ), which is unramified outside ℓ. After adjoining D^(1/ℓ) exactly one line is lost.

The resulting extension by the remaining radicals is everywhere unramified just as in §2: at an odd prime q≠ℓ dividing R the nonzero valuation of its unique layer equals v_q(R), and the D-twist ramifies to index ℓ precisely when this is not divisible by ℓ. At 2 only A_1 has negative valuation, equal to −1, and D has the same valuation; L is unramified at 2 and the twist kills this valuation. At ℓ the radicands are local ℓth powers by strong Hensel, and there are no real places. Thus the explicit elementary unramified extension has rank τ(u)−1, proving (4). Since D has valuation −1 at 2 the radical degree is ℓ, and the total degree is exactly ℓ(ℓ−1).

For each fixed ℓ one can take u to be a fixed product of sufficiently many different primes 7 mod 8, excluding ℓ, so τ(u)−1 exceeds the Golod–Shafarevich threshold 2+2√(ℓ(ℓ−1)/2+1). All sufficiently large v in the required progression then yield infinite ℓ-class towers in fixed degree ℓ(ℓ−1). For ℓ=3, just three such distinct primes suffice: τ(u)−1=7>6, and the field degree is six. The Thue argument of §3, here with H=Q, confirms infinitely many distinct fields in each such family.

The same effective estimate permits u to grow. Take u_k as the product of the first k primes congruent to 7 mod 8, omitting ℓ if necessary, and let v_k be the smallest admissible common multiple at least c_ℓ u_k log(u_k+2). Then n_k=u_k v_k, log u_k∼k log k by the prime number theorem in the fixed progression, and log n_k∼2 log u_k. Consequently along these explicit rows,

    rank_ℓ Cl(Q(ζ_ℓ, ((2^n_k+1)/2)^(1/ℓ)))
        ≥ 2^k−1 = exp((log 2/2−o(1)) log n_k/log log n_k).

This is an actual unbounded class-rank family in the same fixed degree. Its mechanism is many disjoint actual layer primes, not an upper bound on even-depth factors; no least prime-square divisor or squarefree row claim follows.

## 4.1. A selected-layer optimization of the growing-rank family

The preceding effective nonpower lemma need only be applied to the retained layer factors. This improves the last growing-rank exponent to the logarithm of the golden ratio, without changing the degree of the fields.

Fix an odd prime ℓ and put 𝜑=(1+√5)/2. Let u_k be the product of the first k primes congruent to 7 modulo 8, excluding ℓ, and let P_k be the largest such prime. Fix 0<θ<1. Retain exactly the layers d|u_k whose number of prime factors is at most j_k=⌊θ k⌋. Their number, denoted s_k, is

    s_k=∑_{i=0}^{j_k} binom(k,i) ≥ binom(k,j_k).

Every retained d satisfies d≤T_k=P_k^{j_k}; in particular the degree of Φ_{2d} is at most T_k. Take v_k to be the least multiple of the fixed integer lcm(2,ℓ,ord_{ℓ³}(2)) that is at least c_ℓ T_k log(T_k+2), with c_ℓ chosen sufficiently large as in the effective nonpower lemma of §4. Set n_k=u_k v_k and B_k=2^{v_k}. Then B_k is an integer ℓth power, B_k≡1 mod ℓ³, and every retained value Φ_{2d}(B_k) is not an ℓth power, by that lemma. Nothing is asserted about the power depths in unretained layers.

As in §4, no prime of 2u_k or ℓ divides R_k=B_k^{u_k}+1, and all layers Φ_{2d}(B_k) for d|u_k have pairwise disjoint rational prime supports. Thus each retained layer has an odd prime q≠ℓ with valuation not divisible by ℓ, and these primes are distinct. For each retained d>1 take A_d=Φ_{2d}(B_k), and take A_1=(B_k+1)/2. The s_k rational radicands have independent classes in L=Q(ζ_ℓ) modulo ℓth powers by their private valuations at the selected q's (L/Q is unramified at all these primes). Put

    D_k=R_k/2,    K_k=L(D_k^(1/ℓ)).

The degree of K_k/L is ℓ because v_2(D_k)=−1 and L/Q is unramified at 2. Adjoining D_k^(1/ℓ) kills at most one dimension of the retained span. All retained radical extensions over K_k are unramified: at odd q≠ℓ dividing a retained layer, that layer contributes the full valuation of R_k by the disjointness of the supports, so the D_k-twist multiplies any nonzero residue valuation modulo ℓ by ℓ. At 2 the twist multiplies the valuation −1 of A_1 by ℓ. At ℓ every A_d is ≡1 modulo ℓ³ and hence a local ℓth power by strong Hensel; there are no real places. The omitted layers do not interfere with any of these checks. Consequently

    [K_k:Q]=ℓ(ℓ−1),    rank_ℓ Cl(K_k)≥s_k−1.

By the prime number theorem in the fixed progression 7 modulo 8, log u_k∼k log k and log P_k∼log k. Hence log T_k∼θ log u_k, and the choice of the next fixed admissible multiple implies log v_k∼θ log u_k and

    log n_k∼(1+θ)log u_k,    k∼log n_k/((1+θ)log log n_k).

Stirling's formula gives log binom(k,⌊θk⌋)=(H(θ)+o(1))k, where H(θ)=−θ log θ−(1−θ)log(1−θ). Therefore along these explicitly selected rows,

    rank_ℓ Cl(K_k) ≥ exp((H(θ)/(1+θ)−o(1)) log n_k/log log n_k).

The derivative of H(θ)/(1+θ) has the sign of 2log(1−θ)−log θ, which decreases through zero at θ=(3−√5)/2, since (1−θ)^2=θ. At that point H(θ)/(1+θ)=log((1−θ)/θ)=log 𝜑. We obtain the improved estimate

    rank_ℓ Cl(Q(ζ_ℓ, ((2^n_k+1)/2)^(1/ℓ)))
        ≥ exp((log 𝜑−o(1)) log n_k/log log n_k).

This optimizes the displayed retained-layer entropy bound, not the unknown maximal rank attainable by other arithmetic constructions. In particular it yields unbounded class rank and eventually infinite ordinary ℓ-class towers in the fixed degree ℓ(ℓ−1); the fields include infinitely many nonisomorphic examples since the ranks are unbounded. As before this concerns actual parity-independent Kummer divisibility classes, not exclusion of even-depth square owners or a squarefree-infinitude result.

## 4.2. A small explicit degree-six example

The preceding class-tower construction can be checked exactly at the row n=630, with ℓ=3, u=105=3·5·7, v=6 and B=64. The coprime-support hypothesis of §4 is weakened here only at the known shared prime 5, whose total depth is not divisible by 3. Write

    R=2^630+1, D=R/2, L=Q(ζ_3), K=L(D^(1/3)).

For d=1,3,5,7,15,21,35,105 put F_d=Φ_{2d}(64). Their product is R. These exact integer values can be obtained recursively from F_1=B+1 and F_d=(B^d+1)/∏_{e|d,e<d}F_e. The only prime of 2u dividing R is 5, with v_5(F_1)=v_5(F_5)=1 and v_5(F_d)=0 otherwise; for example v_5(R)=v_5(B+1)+v_5(u)=2 by LTE. Direct recursion verifies the layer depths. Put C_d=F_d/5^{v_5(F_d)}. The following small-prime certificates give C_d not a cube, since for a prime q≡1 mod3 any nonzero cube residue has power (q−1)/3 equal to 1.

| d | q | C_d mod q | C_d^((q−1)/3) mod q |
|---:|---:|---:|---:|
| 1 | 19 | 13 | 11 |
| 3 | 13 | 3 | 3 |
| 5 | 7 | 3 | 2 |
| 7 | 13 | 7 | 9 |
| 15 | 31 | 21 | 5 |
| 21 | 31 | 25 | 25 |
| 35 | 31 | 13 | 5 |
| 105 | 31 | 5 | 5 |

In particular each C_d has a prime of nonzero valuation modulo 3, necessarily outside 2u. These primes belong to disjoint layers by the exact order criterion ord_q(B)=2d for q∤2u. It follows that A_1=F_1/2, A_d=F_d for d>1, supply eight independent cubic classes in L, and their product is D. At the shared prime 5 the two local depths are 1 and 1, while v_5(D)=2, so the degree-three twist K/L ramifies there and makes both valuations divisible by 3. The other odd prime valuations are cleared as in §4, and v_2(D)=−1 clears the dyadic denominator of A_1 and guarantees [K:L]=3.

At 3 all the rational A_d are 1 modulo 9 since B≡1 mod9 and Φ_{2d}(1)=1 for d>1. Such rational 3-adic units are cubes already in Q_3: for any a∈Z_3, solving (1+3t)^3=1+9a amounts to t+3t²+3t³=a, whose derivative is 1 modulo 3 and which has a root by Hensel from t≡a mod3. Thus all radical extensions split at the places over 3. All eight packet radicals adjoined to K give an everywhere-unramified elementary cubic extension of degree exactly 3^7.

Consequently [K:Q]=6 and rank_3 Cl(K)≥7>2+2√4=6. This explicit field, with no conjectural inputs and no full factorization of the 190-digit shifted-power value, has an infinite ordinary Hilbert 3-class-field tower. The claim is only a class-tower result for an actual row, not squarefreeness; indeed this row already has the square factor 5².

## 5. Scope

The construction is compatible with square factors at arbitrary native depths: an even valuation need not be zero modulo ℓ, and if it is nonzero, the degree-ℓ twist deliberately ramifies and removes the residue depth from every packet. This gives a different, explicit higher-prime analogue of the quadratic even-row norm bank, not an argument that any of these rows has no square owner. The fixed-shift squarefree-infinitude problem remains open.
