# Elementary 45/7 pointwise square-owner depth bound for every fixed positive shift

AI-assisted unconditional partial result, 29 December 2026. This extends the [positive unit-shift theorem](fermat-pointwise-dyadic-owner-elementary-depth-gain.md) to all fixed positive integer shifts, including 3, with arbitrary residual index and arbitrary actual cofactor. It is not a fixed-shift squarefree-infinitude theorem.

**Theorem.** Let b≥2 and C≥1 be fixed integers, and fix 0<η<3/7. For all sufficiently large integers m, all integers k≥1 and n≥1,

    (1+k b^m)^2 | b^n+C  implies  n>(6+η)m.

Consequently, along any sequence of genuine square owners with m→∞, liminf n/m≥45/7. No primality of the owner, coprimality between the owner and C, or restriction on the odd part of the owner is assumed. In particular this applies to prime-square contacts of 2^n+3 as well as 2^n+1.

## 1. Normalization and fixed lattices

Write X=b^m, D=1+kX, and let Q=(b^n+C)/(C D²) and N=b^n/C+1, so D²Q=N. These are positive rationals, with C Q an integer. For n≥lm, since D is invertible modulo X^l, the original integer quotient C Q satisfies

    Q−Σ_{i=0}^{l−1} (−1)^i(i+1)k^i X^i ∈ (X^l/C) Z.     (R)

We call a rational quantity of **fixed denominator** if it belongs to M^(-1)Z for an integer M depending only on the fixed b,C (and any fixed constants chosen in advance), not on m,k,n. A bounded sum/product of such quantities has fixed denominator. Whenever a relation is obtained by dividing one of the displayed polynomial expansions by a power X^l and reducing modulo X, this means membership in X M^(-1)Z, not necessarily XZ. In the proof below the relevant expansions are given explicitly. This convention is essential when C has primes not dividing b.

For all sufficiently large m we have n≥m, since b^n+C≥D². Moreover Q≠1: if Q=1 then C(D−1)(D+1)=b^n. Every prime of b divides D−1, so no odd prime of b divides D+1. If b odd then D+1 is odd and has no prime factor; if b even, X is divisible by 4 and v_2(D+1)=1. Both contradict D>1. Thus by (R) with l=1 and X>C, Q≥1+X/C (a negative lattice step would make Q<0).

## 2. Preliminary uniform sixth bound with general shift

We first prove that the actual equality forces

    n≥6m−O_(b,C)(1).                                      (S)

This cannot simply be imported from the unit-shift proof, which used integer quotients. To avoid rounding in the lower n bounds, replace m by m'=m−1 and k by k'=bk≥2 temporarily (D is unchanged); in this section let X=b^(m') and k=k'. Then n≥m' for large m', and the preceding Q≥1+X/C implies b^n=C(D²Q−1)≥k²X³−C≥X³, so n≥3m'. We show N>ε X⁶ for a sufficiently small fixed ε=ε(C)>0 and all large X. Suppose instead N≤ε X⁶, with ε to be chosen. Bounds using O_C(·) below have constants independent of ε in the range 0<ε≤1.

### 2a. k≥X/(4C)

Since Q≥X/C and D≥kX, N≥X⁵/(16C³), hence n≥4m' for large X. On the other hand Q≤16 C² ε X². Write Q=1+wX, where w∈C^(-1)Z, w≥1/C and w≤16C² ε X. Choose ε so small that w<X/(100C), hence w≤k. By (R) with l=2, r=(2k+w)/X lies in C^(-1)Z and is positive. Thus r≥1/C and rX≤3k. The actual product gives

    r² w X⁵/9 ≤ k² X² wX ≤ N,    r²w≤9ε X.              (S1)

In particular rw≤9C ε X and r=O_C(sqrt(X))=o(X). The exact expansion of

    (rX²−wX+2)^2(1+wX)=4N

has constant term 4, vanishing X coefficient, and coefficients 4r−3w², w³+2rw, r²−2rw², r²w at powers X²,X³,X⁴,X⁵ respectively. Since N−1=b^n/C with n≥4m', it yields

    3w²=4r+dX,    d∈C^(-3)Z,
    w³+2rw−d ∈ X C^(-3) Z.

Multiplying the latter by three and substituting gives 10rw−3d∈X C^(-3)Z. As r=o(X), the first equation and d's fixed lattice imply d≥0 for large X; also d≤3w²/X=O_C(ε² X). Hence |10rw−3d|=O_C(ε X). By a fixed choice of ε sufficiently small, it must be zero. But then 10r≤9w/X<9/(100C), contradicting r≥1/C.

### 2b. k<X/(4C)

By (R) with l=2, the least positive residue of 1−2kX modulo X²/C is 1+(X/C−2k)X>X²/(2C); hence Q>X²/(2C).

**If 3k²<X/(2C):** The residue R=1−2kX+3k²X² is positive, lies below X³/C, and is at least k²X². Thus Q≥k²X², N≥k⁴X⁴, and n≥4m' because k≥2. If 4k³<X/(2C), the next residue R−4k³X³ is negative of magnitude less than X⁴/(2C), so Q>X⁴/(2C) and N≥k²X⁶/(2C), contradicting sufficiently small ε.

Otherwise k≥(X/(8C))^(1/3), so N≥k⁴X⁴≫_C X^(16/3), and n≥5m'. Write Q=R+wX³, with w≥0 and w∈C^(-1)Z. The inverse residue gives A=(4k³+w)/X∈C^(-1)Z positive. Direct multiplication gives

    b^n/C=(4k³+w)X³+(3k⁴+2kw)X⁴+k²wX⁵.

As n≥5m', H=(A+3k⁴+2kw)/X∈C^(-1)Z. Hence 4A+5kw=X(4H−3kA)∈X C^(-1)Z, positive. But w≤Q/X³≤ε X/k² and k=O_C(sqrt(X)), so A=O_C(sqrt(X))+ε/k²=o(X), kw≤ε X/k≤ε X. With small enough fixed ε, this positive lattice multiple is less than X/C, contradiction.

**If 3k²≥X/(2C):** Now k≥sqrt(X/(6C)), so N≥k²X⁴/(2C)≫_C X⁵ and n≥4m'. Write Q=1−2kX+tX² with t∈C^(-1)Z, t≥1/C and t≤2Q/X² (because 2kX<X²/(2C)<Q). It follows that k²t≤2ε X². Since k²≥X/(6C), choosing ε small ensures t≤12C ε X<X/(4C). Thus

    3k²=aX+t,    a∈C^(-1)Z, a>0.

The exact expanded product is

    b^n/C=(t−3k²)X²+2k(t−k²)X³+k²tX⁴,
    3b^n/C=X³[−3a+4kt−2akX+atX²+t²X].

As n≥4m', r=(4kt−3a)/X∈C^(-2)Z. This r>0 since 4kt≥4k/C whereas 3a≤9k²/X<9k/(4C), so r≥1/C². If n<5m', then N≤X⁵/C+1 and k²t≤O_C(X), so rX≤4kt=O_C(sqrt(X)), contradicting r≥1/C². Consequently n≥5m'. The next carry is

    2ak=t²+r+dX,    d∈C^(-2)Z,

from the second expansion. Multiplying by k and substituting the previous two carry equations yields the exact identity

    XL=at+12rk,    L=8a²−3rt−12dk ∈ C^(-3)Z.

The right side is positive but ≤3k²t/X+48k²t/X≤102ε X. For sufficiently small fixed ε this contradicts the fixed lattice. All choices of ε above are finitely many positive constant upper bounds in terms of C, so a common choice exists. Therefore N>ε b^{6(m−1)}, proving (S). ∎

## 3. Improved-depth proof: small-index regimes

Return now to X=b^m, k the original residual integer. Suppose on an unbounded sequence m→∞ that n≤(6+η)m. By (S), j=n−6m is an integer bounded below; write P=b^j/C and B=3P. Their denominators are bounded independently of m, |P|=O(X^η), and n≥5m for large m. Also N=O_C(X^(6+η)). Fix δ>0 with θ=η+2δ<3/7. We use the same algebraic identities as the earlier unit-shift proof, but verify all lattice reductions and bounds explicitly.

First take k<X^(1−δ), so k<X/(4C) eventually. By (R), Q>X²/(2C).

### 3a. 3k²<X/(2C)

The least positive residue R=1−2kX+3k²X² modulo X³/C satisfies Q≥R≥k²X².

If 4k³<X/(2C), the next residue R−4k³X³ is negative of absolute value less than X⁴/(2C), hence Q>X⁴/(2C). Thus k²=O_C(X^η). Since (kX)^6=(D−1)^6≡1−6D mod D², the actual divisibility D²|b^n+C shows that D² divides a fixed-denominator clearing integer multiple of

    b^j(1−6D)+Ck^6.

Indeed multiply b^n+C by k^6 and clear the bounded denominator of b^j. This expression is o(D²), because k^6/D²≤k⁴/X²=O(X^(2η−2)) and b^j D/D²=O(X^(η−1)/k). It must vanish. Thus

    C k^6 = b^j(6kX+5).                                    (A)

Every prime ℓ dividing 6kX+5 divides b, C or k by (A). A prime ℓ≠5 dividing either b or k cannot divide 6kX+5. Any remaining ℓ≠5 has ℓ|C and ℓ∤bk, and (A) gives its valuation exactly v_ℓ(C). If 5|b then v_5(6kX+5)=1 for large m. If 5∤b, (A) gives v_5(6kX+5)=v_5(C)+6v_5(k); when v_5(k)≥2 the left side is instead 1, impossible. Hence this valuation is at most v_5(C)+6. All prime factors and their valuations therefore belong to a fixed bounded menu, contradicting 6kX+5→∞. This includes negative j, since (A) is exact in rational valuations.

Otherwise (X/(8C))^(1/3)≤k<sqrt(X/(6C)). Write Q=R+wX³ with w≥0, w∈C^(-1)Z. By (R), A=(4k³+w)/X∈C^(-1)Z positive. The exact product is

    b^n/C=(4k³+w)X³+(3k⁴+2kw)X⁴+k²wX⁵.

Because n≥5m, H=(A+3k⁴+2kw)/X∈C^(-1)Z, and 4H=3kA+J with J=(4A+5kw)/X∈C^(-1)Z positive. From b^n/C=(H+k²w)X⁵ obtain the exact identity

    (4kJ−20P)X=kA−5J.                                      (B)

Indeed multiply the preceding equality by 20 and use 5kw=JX−4A. Here

    kw≤kQ/X³=O(X^(1+η)/k),
    A=4k³/X+w/X=O(k³/X+X^η/k²)=o(X).

Since J≥1/C, the definition of J forces kw≫_C X, hence k=O(X^η). It follows

    kA=O(X^(4η−1)+X^(η−1/3))=o(X),
    J=O(A/X+X^(η−1/3))=o(k),

as η<3/7<1/2 and k≫_C X^(1/3). The left coefficient in (B) has fixed denominator and the right side is o(X); hence (B) forces kA=5J=o(k), contradicting A≥1/C.

### 3b. 3k²≥X/(2C)

Write Q=1−2kX+tX² with t∈C^(-1)Z, t≥1/C and t≤2Q/X². Thus k²t=O(X^(2+η)). The same explicitly expanded product as in §2b and (R) give exact carry equations

    3k²=aX+t,    4kt=3a+rX,
    2ak=t²+r+dX,    at−d=B X,                             (1)

where a∈C^(-1)Z, r,d∈C^(-2)Z (hence all fixed-denominator); at−d=B X follows from the full equality 3b^n/C=X⁵(at−d). Here r>0 eventually by 3a≤9k²/X=o(k), whereas 4kt≥4k/C. Also a≠0: otherwise t=3k² and exact substitution gives b^n=C k³X³(4+3kX), impossible since 4+3kX can have no odd prime divisor of b, and if b even its 2-adic valuation is exactly two for large m. If b odd, the base-supported factor would be 1, likewise impossible.

The polynomial carry identities from (1) are

    XL=at+12rk,    L=8a²−3rt−12dk,
    2ak+t²+17r=(17B−L)X².                                 (2)

For verification, multiply the third equality in (1) by k and substitute the first two to obtain the first identity. Then 12rk=(48k²t−36ak)/X=16at+(16t²−36ak)/X; use the last two equations of (1). In particular L and 17B−L have fixed denominators.

**Middle range** X^(1/2+η/2+δ)<k<X^(1−δ). Here t=O(X^(1−2δ))=o(X); since 3k²≥X/(2C), a>0. Dividing (2) by X² gives a positive quantity tending to zero, because

    2ak/X²≤6k³/X³=O(X^(−3δ)),
    t²/X²=O(X^(−4δ)),
    r/X²≤4kt/X³=O(X^(−1+η)/k)=o(1).

This contradicts the fixed denominator of 17B−L.

**Near-square range** sqrt(X/(6C))≤k≤X^(1/2+η/2+δ). Put z=t/X and U=17B−L. Bounds from (1) imply

    z=O(X^η), a=O(X^θ), ak,r=O(X^(1/2+3θ/2)).

From (2) and the exact first expansion in §2b,

    z²−U=−(2ak+17r)/X²,
    z²+az−B=3a/X³−6k(t−k²)/X³.

Combining and using t−k²=(2z−a)X/3 and 4kz=3a/X+r gives

    az−(B−U)=(4ak+16r)/X².                                 (3)

Define z0=(B−U)/a (a≠0) and Δ=a(z−z0)=(4ak+16r)/X². Then

    a²(z0²−U)=a²(z²−U)−2azΔ+Δ².

The right-hand terms are respectively O(X^(−3/2+7θ/2)), O(X^(−3/2+7θ/2)), and O(X^(−3+3θ)), hence o(1). But the left side is (B−U)²−a²U, a rational of fixed denominator, so z0²=U exactly.

We also have r=o(X): from k²t=O(X^(2+η)), kz=O(X^(1+η)/k)=O_C(X^(1/2+η))=o(X), and (1) gives r=4kz−3a/X. Also k=o(X). If a>0, its positive fixed lattice lower bound implies 0<z−z0=(4k+16r/a)/X²=o(X^−1). Since z=t/X≥1/(CX), this yields 0<z0<z, so z²>U, contradicting the first equation above (3). If a<0, |a|<z by (1), so |ak|<kz=o(X). Thus Δ=o(X^−1); since the left of (3) belongs to 1/(MX)Z for fixed M, it vanishes. Consequently z=z0 and z²+az=B. In the exact expansion

    b^n/C=(t−3k²)X²+2k(t−k²)X³+k²tX⁴,

the last term is (a+z)z X⁶/3=B X⁶/3=b^n/C, and the remainder gives 2k(t−k²)=a. But t−k²∈C^(-1)Z, while a≠0 and |a|<z=O(X^η)=o(k); impossible. This exhausts k<X^(1−δ).

## 4. Large-index regime: normalized exact remainder

Now k≥X^(1−δ), hence Q=O(X^(2+θ)). Since Q−1∈(X/C)Z, uniquely write

    Q=1+wX+vX²,    w∈C^(-1)Z, 0≤w<X/C,
    v∈C^(-1)Z, v≥0, v=O(X^θ).

Indeed divide the nonnegative integer C(Q−1)/X by X. The inverse residue modulo X²/C gives 2k+w=rX with r∈C^(-1)Z positive; 2D=rX²−wX+2.

We establish r=O(X^(η+δ)). If v>0 and r≥2, then v≥1/C and k≥(r−1)X/2≥rX/4, so r² v X⁶/16≤N gives r²v=O(X^η), r=O(X^(η/2)). If r<2 the bound is automatic. If v=0, w≥1/C; for r≥2 the same lower bound gives r²w=O(X^(1+η)) and r=O_C(X^((1+η)/2))=o(X). If r≥X^(η+δ) along a subsequence, then rw=O(X^(1−δ))=o(X), w=O(X^(1−η−2δ))=o(X). The carry calculation of §2a (valid also now because n≥5m) gives d=(3w²−4r)/X∈C^(-3)Z, d≥0 for large X and 10rw−3d∈X C^(-3)Z. Since d≤3w²/X=o(X), the latter expression must vanish; then 10r≤9w/X, contradicting positive r≥1/C with w=o(X). Thus r=O(X^(η+δ)).

Put h=r+v≥1/C, z=w/X∈[0,1/C), u=r−z=2k/X>0. Then h=O(X^θ) and h²=o(X). The exact product

    (rX²−wX+2)^2(1+wX+vX²)=4N

has constant coefficient 4, zero X coefficient, and coefficients

    4(r+v)−3w²,
    w³+2rw−4wv,
    r²−2rw²+(w²+4r)v,
    r²w−2rwv,
    r²v

at powers X² through X⁶. As n≥5m, the first two reductions yield

    3w²=4h+dX,    d∈C^(-3)Z,
    w³+2rw−4wv−d ∈ X C^(-3)Z.

Multiply the second by three and use the first to obtain ((10r−8v)w−3d)/X=E∈C^(-3)Z. Define

    g(T)=9T²−(10r−8v)T+E,
    f(T)=(r−T)^2(v+T)−4P.

Then exactly g(z)=12h/X². Dividing the full product by X⁶ gives

    (u+2/X²)^2(h−u+1/X²)=4P+4/X⁶,

so f(z)=−(4uh−3u²)/X²−4h/X⁴. The polynomial identity

    81f(T)=(9T−8r+v)g(T)+aT+b0,
    a=r²−88rv−8v²−9E,
    b0=(8r−v)E+81r²v−324P

shows a,b0 have fixed denominators. Substituting z=r−u into g(z) gives a=81u²−72hu−8h²−108h/X², and 9z−8r+v=h−9u. Thus the same exact remainder simplification as in the unit-shift proof holds:

    az+b0 = [243u²−216hu−12h²]/X²−324h/X⁴
          = (3a+12h²)/X².                                  (4)

Here 0<u≤r≤h and h≥1/C, so |a|=O(h²). The right side is o(1/X) by h²=o(X), while the left belongs to 1/(MX)Z for fixed M. Hence a=−4h²≠0 and z=−b0/a. The formula for a then gives

    81(u/h)^2−72(u/h)−4=108/(hX²).

As 0<u/h≤1, the ratio tends to ρ=(4+2sqrt(5))/9∈(0,1). If v=0, h=r and z/h=1−u/h→1−ρ>0; since z<1/C, h is bounded. If v>0, u≤r implies h≤O(r) from the same positive limiting ratio. For r<2 this bounds h, while r≥2 and v≥1/C give r²v=O(X^η) as above, hence h=O(X^(η/2)). In all cases h⁵=o(X²). But z=−b0/a has denominator O_C(h²) (both b0 and a have fixed bounded denominators, |a|=4h², and h≥1/C). The nonzero rational g(z) has denominator O_C(h⁴), so g(z)=12h/X² implies h⁵≫_C X², a contradiction.

All regimes are impossible, proving the theorem. ∎

## Scope

This is an asymptotic coefficient strictly larger than every fixed number below 45/7, not an explicit finite threshold at the endpoint. The entire proof uses only exact actual integer divisibility and fixed rational lattices. Arbitrary fixed positive C is allowed; the negative shift is not claimed because the normalized quotient is then negative and the positivity arguments fail. For b=2, it bounds genuine plus-3 as well as plus-1 square contacts in terms of the full dyadic depth of their owner, without imposing any companion profile. It still does not rule out arbitrary small dyadic depths, so it does not establish fixed-shift squarefree infinitude.
