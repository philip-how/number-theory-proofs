# Local power-class independence for shifted powers

*AI-assisted proof note. These bounds exclude small prescribed prime supports after removing arbitrary prime-power factors. They do not exclude unrestricted singleton square witnesses.*

## Arbitrary many simultaneous odd shifts of base 2

Let C≥3, and take any finite set of distinct pairs (n,c) with A≤n≤B, A≥4, |c|≤C, c odd, 3|c and c≡3 or 5 mod 8. Assume 2^A>C, so all values are positive. Put H=B−A and let K be the number of selected pairs. Their squareclasses are independent if

B > K(H+log₂ C+5)+1.

Consequently any fixed m distinct shifts satisfying the congruences give all m(H+1) classes independent for H≤(1−ε) sqrt(N/m), in [N,N+H] for sufficiently large N. This includes BOTH 2^n−3 and 2^n+3 at EVERY consecutive exponent (not merely alternate exponents), although for each individual sign the first pass gave the stronger single-sign window ~sqrt(2N). Taking shifts 3,27,51,..., m grows with N, rank remains ≥cN/log N for suitable m≈N/log N with H=0. In any such family, at most |Q| pairs can have (2^n+c)/b² supported in squareclass on an arbitrary fixed menu Q, with unrestricted square divisor b²; this applies jointly across all shifts.

Proof. Restrict to a candidate nonempty square mask of size k≤K. Modulo 8 its counts of 3 and 5 must both be even, so k=2r. Modulo 3 the sum S of exponents is even. Put D=kB−S, t=2^−B and write P(T)=product (1+c·2^(B−n)T), F(T)=P(T)^(1/2) at zero, G its Taylor truncation at degree r. All linear factors are distinct: the 2-valuation of c·2^(B−n) recovers n and then its odd part recovers c. Hence Δ=P−G² is a nonzero polynomial over Q. For every j, F's coefficients have dyadic denominator dividing 2^(2j), from v₂(binomial(1/2,j))=−2j+s₂(j) and integrality of the linear factors. Thus 2^(2k)Δ has integer coefficients. Let L=C2^H≥1. Absolute coefficients of P are bounded by those of (1−LT)^−k; those of G² by those of (1−LT)^−2k, using |binomial(1/2,j)|≤1 and nonnegative coefficient majorants. For j≤k, their sum is bounded by 2^(3k+1)L^k, using binomial(F,j)≤2^F. Thus every coefficient of 2^(2k)Δ is bounded by 2^(5k+1)L^k, strictly less than 2^B by the hypothesis. By the rational-root theorem its root cannot be 2^−B, since that would require the nonzero leading coefficient to be divisible by 2^B.

The actual square root is 2^(S/2)F(t). Each scaled G coefficient of degree j<r is an integer: its 2-valuation is at least (r−j)B−D/2−2j, and B−rH−2r>0 follows from the displayed condition. The scaled degree-r term's denominator divides 2^(D/2+2r). For j≥r+1, the evaluated absolute Taylor coefficient is at most 2^(k+j)(C2^−A)^j. Thus the absolute tail of the scaled square root times 2^(D/2+2r) is bounded by

2^[rH−A+2r+k+(r+1)log₂(2C)]/(1−2C·2^−A),

strictly below 1 under the displayed bound (which gives A>(2r−1)H+2r log₂C+10r+1, r≥1, C≥3; in particular 2C·2^−A<1/2). If the scaled truncation is nonintegral, its distance from every integer is at least the reciprocal denominator bound, so the square root is not integral. If the scaled truncation is integral, the analytic tail is nonzero by Δ(t)≠0 and less than 1. Again no square product.

## Prime ℓ-th powers for bases divisible by ℓ

Fix prime ℓ|a and an integer c≠0 with ℓ∤c. Assume there are congruence selectors of the following type: (i) for a product of powers of a^n+c to be an ℓ-th power, total mask weight k is divisible by ℓ; (ii) weighted exponent sum S is divisible by ℓ. For instance if ℓ odd, (i) holds when c^(ℓ−1)≠1 modulo ℓ² (take n≥2), and (ii) holds if a prime q|c, q∤a, satisfies ℓ|(q−1) with a not an ℓ-th power modulo q. One explicit case is ℓ=a=3, c=7: 7²≠1 mod9 and 3 is not a cube mod7. For ℓ=2, a=2, c=3 the mod8 and mod3 selectors suffice.

For any ε>0, the classes in Q×/Q×^ℓ of a^n+c are independent over F_ℓ on N≤n≤N+(sqrt(ℓ/(ℓ−1))−ε) sqrt N when N is large. Consequently every such block contains at most |Q| rows with ℓ-free cofactor supported on an arbitrary prime menu Q after removing any ℓ-th power factor. In particular a varying Q_X of size o(sqrt X) covers only o(X) rows in [X,2X].

Proof. Mask weights e_i are in {1,...,ℓ−1}. Put k=sum e_i, S=sum e_i n_i, r=k/ℓ, D=kB−S; the selectors make r and S/ℓ integers. With t=a^−B, c_j=[T^j]product(1+c·a^(B−n_i)T)^(e_i/ℓ). Exact v_ℓ(c_j)=−j−v_ℓ(j!) holds: each binomial numerator consists of ℓ-units over ℓ^j, multinomial integrality gives sum v_ℓ(j_i!)≤v_ℓ(j!), and putting any degree off the unique largest row contributes additional positive valuation v_ℓ(a) sum (B−n_i)j_i. Thus again a unique minimum comes from concentrating the degree in that largest row. The coefficients have no denominator at q≠ℓ, since rational e_i/ℓ belongs to Z_q and binomial polynomials map Z_q into itself by continuity/density of integers.

The scaled truncation a^(S/ℓ)sum_{j≤r}c_j t^j has all j<r terms integral under B−rH≫_a,ℓ r, as a power of a clears the denominator at ℓ and all other primes. Its rth term has strictly negative ℓ-valuation −v_ℓ(a)D/ℓ−r−v_ℓ(r!), so it is nonintegral and the denominator divides a^(D/ℓ)ℓ^(r+v_ℓ(r!)). With distinct indices, sum_i |c|a^−n_i≤(|c|a/(a−1)) a^−A, and the same multinomial absolute majorant applies (fractional upper parameters belong to (0,1)); scaled error times the denominator is at most a^(rH−A) exp(O_{a,ℓ,c}(r+1)). Thus rH≤(1−δ)A suffices. Since r≤(ℓ−1)(H+1)/ℓ, the stated window gives this margin. This gives an actual higher-power cofactor exclusion, not a closure of unrestricted high-singleton owners.

## Fully general base and prime-degree independence, up to one relation

Let a≥2, ℓ any prime (no need ℓ|a), and take K distinct pairs (n,c) in A≤n≤B, with 0<|c|≤C, gcd(a,c)=1. Set H=B−A and J=(ℓ+2)log_a2+2log_aℓ+2. Assume

A > ((ℓ−1)K+ℓ)(H+log_a C+J).

Then the classes of a^n+c in Q×/Q×^ℓ have rank at least K−1. They have full rank when all chosen n are multiples of ℓ. More generally the kernel has no nonzero relation whose weighted exponent sum is 0 mod ℓ. This eliminates all selector and base-divisibility restrictions, at the cost of one possible relation and a smaller window. For arbitrary fixed a,c,ℓ this gives K≈sqrt(N/(ℓ−1)) consecutive rows up to a factor 1−ε; multiple shifts give K≈sqrt(mN/(ℓ−1)).

Proof: Given a nonempty mask e_i∈{1,...,ℓ−1} with k=sum e_i, S=sum e_i n_i divisible by ℓ, set r=floor(k/ℓ), E=S/ℓ−rB, L=C a^H and t=a^−B. Let P(T)=product (1+c_i a^(B−n_i)T)^(e_i); F=P^(1/ℓ) at the origin; G its Taylor polynomial through degree r. Distinct linear factors and exponents e_i not divisible by ℓ imply Δ=P−G^ℓ is a nonzero polynomial. As proved above each degree-j Taylor coefficient has denominator dividing ℓ^(2j), no assumption on a. Thus multiplying Δ by ℓ^(2k) clears its coefficient denominators. For any j≤k, coefficients of P and G^ℓ are respectively bounded in absolute value by those of (1−LT)^−k and (1−LT)^−(ℓK'), where K'≤k is mask support size. Consequently the cleared coefficients are bounded by ℓ^(2k)2^[(ℓ+1)k+1]L^k<a^B (by the stated hypothesis). Rational root theorem gives Δ(t)≠0.

The real root is a^(S/ℓ) F(t). Every term in a^(S/ℓ) G(t) has denominator dividing M=ℓ^(2r) a^max(0,−E), by construction. The tail with this multiplier is bounded above by

M a^(S/ℓ) 2^K' (2C a^−A)^(r+1)/(1−2C a^−A).

In the exponent of a, S/ℓ+max(0,−E)=rB+max(0,E)≤kB/ℓ, and therefore this log_a bound is at most (kH−A)/ℓ + (K'+r+2) log_a2 + (r+1)log_a C+2r log_aℓ, since 2C a^−A<1/2. Each positive term after multiplication by ℓ is bounded in aggregate by (k+ℓ)(log_a C+J). Thus the tail has absolute size <1/M and is nonzero because Δ(t)≠0. The scaled truncation is either integral or has distance ≥1/M from the integers, proving the real root nonintegral. Finally the kernel of squareclass relations is a linear F_ℓ-subspace. The weighted exponent sum is a linear functional, and is injective on that subspace by the argument, so its dimension is at most one. In particular a prime menu Q can support at most |Q|+1 classes among the selected values.

Exact BigInt cross-check: exhaustively tested 2,439 nonempty masks with ℓ|S across four small families, including multiple shifted squares in base 2, cubes of 2^n±3 and 3^n+7, and fifth powers of 2^n±3. All passed.
