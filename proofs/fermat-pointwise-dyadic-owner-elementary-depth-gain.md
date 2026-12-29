# Elementary pointwise square-owner depth bound approaching 45/7

AI-assisted unconditional partial result, 29 December 2026. A genuine integer-divisibility exclusion, for arbitrary residual index and arbitrary cofactor. It improves the [previous positive linear sixth gain](fermat-pointwise-dyadic-owner-positive-linear-sixth-gain.md) (73/12) to every coefficient strictly below 45/7, with an elementary proof and no Ridout or unproved approximation input. This is not a fixed-shift squarefree-infinitude theorem.

**Theorem.** Fix an integer b≥2 and any real 0<η<3/7. For all sufficiently large positive integers m, every integer k≥1 and any n≥1,

    (1+k b^m)^2 | b^n+1  implies  n>(6+η)m.

Thus along any sequence of genuine square owners with m→∞, liminf n/m≥45/7. For b=2, this is the pointwise bound limsup v_2(p−1)/n≤7/45 when v_2(p−1)→∞. No assumption on primality, ordinary companion multiplicities, or odd residual index is needed.

## 1. Setup and small-index regime

Put X=b^m, D=1+kX, N=b^n+1=D²Q. Assume m→∞ and n≤(6+η)m. The [explicit earlier sixth bound](fermat-pointwise-dyadic-owner-sixth-bound.md) gives n≥6m−O_b(1), so j=n−6m is an integer bounded below independently of m, with j≤ηm. In particular n≥5m and B=3b^j has fixed bounded denominator, B≪X^η. Also N≤2X^(6+η).

Choose a fixed δ>0 so small that η+2δ<3/7. The upper k split will be X^(1−δ), and the near-square split X^(1/2+η/2+δ). These two exponents are ordered since η+4δ<1, which follows from δ<(3/7−η)/2.

As in the previous proofs, Q≠1: otherwise (D−1)(D+1)=b^n; all odd primes of b divide D−1 and cannot divide D+1. If b odd, D+1 odd would have to be 1; if b even, it would have to be 2 by v_2(D+1)=1 for large m. Both impossible. Since Q≡1 mod X, Q≥X+1. For l≤5 the actual inverse residues are

    Q≡Σ_{i=0}^{l−1} (−1)^i(i+1)k^i X^i  mod X^l.

Consider k<X^(1−δ). Then k<X/4 for large X, and Q≥1+(X−2k)X>X²/2.

### 1a. 3k²<X/2

The least positive residue R=1−2kX+3k²X² modulo X³ satisfies Q≥R≥k²X². If 4k³<X/2, the residue R−4k³X³ is negative of magnitude less than X⁴/2, giving Q>X⁴/2. Hence k²≤4X^η. In this subcase use the square modulus itself. Since kX=D−1,

    (kX)^6≡1−6D mod D².

Multiplying the actual divisibility by k^6, and clearing the fixed denominator of b^j if needed, gives D² dividing the corresponding fixed-denominator integer multiple of b^j(1−6D)+k^6. This signed integer has magnitude o(D²), because D≥kX, k^4/X²=O(X^(2η−2))=o(1), and b^j/D=O(X^(η−1)/k)=o(1). It must vanish, so

    k^6=b^j(6kX+5).

Every prime divisor of 6kX+5 is a prime of b or k, by this exact equality, and any such prime other than 5 is impossible by reduction modulo that prime. Thus 6kX+5 is a power of 5. If 5|b then its 5-adic valuation is exactly one for large m. If 5 does not divide b, the equality gives v_5(6kX+5)=6v_5(k); when v_5(k)≥2 the left side is instead exactly one, impossible. Hence that power of 5 is at most 5^6, contradicting X→∞. This argument allows negative j too, since clearing b^j introduces only primes dividing b.

Otherwise (X/8)^(1/3)≤k<sqrt(X/6). Write Q=R+wX³ with integer w≥0. The exact inverse residue modulo X⁴ gives 4k³+w=A X for a positive integer A. Full expansion yields

    b^n=(4k³+w)X³+(3k⁴+2kw)X⁴+k² w X⁵.

As X⁵|b^n, H=(A+3k⁴+2kw)/X is an integer. Multiplying by four and substituting 4k³=A X−w gives 4H=3kA+J where J=(4A+5kw)/X is a positive integer. The exact equality b^n=(H+k²w)X⁵ now gives

    (4kJ−20b^j)X=kA−5J.                                   (A)

Indeed 20b^j X=20H+20k²w=15kA+5J+4k(JX−4A). We have

    kw≤2X^(1+η)/k,
    A=4k³/X+w/X=O(k³/X+X^η/k²)=o(X)

since k≤sqrt(X/6). As J≥1 and 4A=o(X), necessarily kw≫X, hence k=O(X^η). Therefore

    kA=O(k⁴/X+X^η/k)=O(X^(4η−1)+X^(η−1/3))=o(X),
    J=O(A/X+X^η/k)=O(X^(η−1/3)+o(1))=o(k),

using η<3/7<1/2 and k≥(X/8)^(1/3). The coefficient 4kJ−20b^j in (A) has fixed bounded denominator, but |kA−5J|=o(X); it must vanish. Then kA=5J=o(k), impossible A≥1.

### 1b. 3k²≥X/2

Write Q=1−2kX+tX² with integer t≥1; t≤2Q/X² and k²t≤4X^(2+η). The exact carry equations are

    3k²=aX+t,                       (1)
    4kt=3a+cX,                      (2)
    2ak=t²+c+dX,                    (3)
    at−d=B X.                       (4)

Here a,d can be signed; c>0 eventually because 3a≤9k²/X=o(k) and t≥1. For completeness, expand the product as

    b^n=(t−3k²)X²+2k(t−k²)X³+k²tX⁴,

then substitute (1) and multiply by three:

    3b^n=X³[−3a+4kt−2akX+atX²+t²X].

Successively using X⁵|b^n gives (2),(3), and the exact equality 3b^n=X⁵(at−d)=B X⁶ gives (4). Also a≠0: if a=0, substitution t=3k² gives b^n=k³X³(4+3kX), an impossible factor since every odd prime of b is coprime to 4+3kX and its exact 2-adic depth is 2 when b even and m large.

Define L=8a²−3ct−12dk. Multiply (3) by k and substitute (1),(2); exact elimination gives

    X L=at+12ck.
    2ak+t²+17c=(17B−L) X².          (5)

For the second identity, from (2) get 12ck=(48k² t−36ak)/X=(16t²+16atX−36ak)/X. Then X L=17at+(16t²−36ak)/X; substitute (3),(4) and rearrange. All of these are polynomial identities.

**Middle range** X^(1/2+η/2+δ)<k<X^(1−δ). Here t≤4 X^(1−2δ)=o(X), so a>0 eventually. Thus the left side of (5) is positive, and after dividing X² each term tends to zero:

    2ak/X²≤6k³/X³≤6X^(−3δ),
    t²/X²≤16X^(−4δ),
    c/X²≤4kt/X³≤16X^(−1+η)/k=o(1).

Hence 0<17B−L=o(1), despite its denominator dividing a fixed integer; contradiction.

**Near-square range** sqrt(X/6)≤k≤X^(1/2+η/2+δ). Put z=t/X, U=17B−L. We have

    z=O(X^η), a=O(X^(η+2δ)),
    c=O(X^(1/2+3η/2+δ)), ak=O(X^(1/2+3η/2+3δ)).

By (5),

    z²−U=−(2ak+17c)/X².              (6)

Dividing the exact expanded product by X⁶ and using (1) gives

    z²+az−B=3a/X³−6k(t−k²)/X³.

Combining with (6), substituting t−k²=(2z−a)X/3 and (2), gives the exact simplification

    az−(B−U)=(4ak+16c)/X².           (7)

Unlike the previous 19/3 argument, we need not force (7) itself to vanish when a>0. Define z_0=(B−U)/a (a≠0) and Δ=a(z−z_0)=(4ak+16c)/X². Using (6),(7),

    a²(z_0²−U)=a²(z²−U)−2azΔ+Δ².

Write θ=η+2δ<3/7. We have a,z=O(X^θ), and ak,c=O(X^(1/2+3θ/2)), by the preceding bounds. The first two terms on the right are O(X^(−3/2+7θ/2))=o(1), while Δ²=O(X^(−3+3θ))=o(1). The left side equals (B−U)²−a²U, a rational number of fixed bounded denominator. Thus z_0²=U exactly.

We also have the stronger estimate c=o(X): indeed kz≤4X^(1+η)/k=O(X^(1/2+η))=o(X), and (2) gives c=4kz−3a/X. Also k=o(X).

If a>0, then Δ>0 and

    0<z−z_0=(4k+16c/a)/X²=o(1/X).

Because z=t/X≥1/X, this implies 0<z_0<z. Consequently z²>z_0²=U, contradicting (6) which is strictly negative when a,c>0.

If a<0, then |a|<z by (1), so |ak|<kz=o(X). Hence Δ=o(1/X), and the left side of (7) has denominator dividing a fixed integer times X. It must vanish. Thus z=z_0 and z²+az=B. In the exact product expansion

    b^n=(t−3k²)X²+2k(t−k²)X³+k²tX⁴,

the last term equals (a+z)z X⁶/3=B X⁶/3=b^n. The remainder forces 2k(t−k²)=a. This is impossible since a≠0 and |a|<z=O(X^η)=o(k). This completes k<X^(1−δ).

## 2. Large-index regime: exact elementary remainder

Now k≥X^(1−δ), so Q≤2X^(2+η+2δ). Write uniquely

    Q=1+wX+vX², 0≤w<X, v≥0 integers,
    v=O(X^(η+2δ)).

The inverse residue modulo X² gives 2k+w=cX for a positive integer c. Thus

    2D=cX²−wX+2.

We first establish c=O(X^(η+δ)). If v≥1 and c≥2, then k≥(c−1)X/2≥cX/4, so c²v X⁶/16≤N and c²v≤32X^η; thus c=O(X^(η/2)). For c=1 trivial. If v=0, w≥1. In case c≥2 the same lower bound gives c² w≤32X^(1+η), and c=O(X^((1+η)/2))=o(X). If c≥X^(η+δ) on an unbounded subsequence, these estimates give cw=O(X^(1−δ))=o(X), w=O(X^(1−η−2δ))=o(X). The following carry equations, obtained by reducing the product with v=0 modulo X³ and X⁴, hold:

    3w²=4c+dX,     X|(10cw−3d).

They also follow from the general expansion just below. Here d≥0 eventually since 4c<X, and d≤3w²/X=o(X). Thus the multiple 10cw−3d must vanish, giving 10c≤9w/X, impossible. This proves c=O(X^(η+δ)).

Put h=c+v≥1, z=w/X∈[0,1), u=c−z=2k/X>0. In particular h=O(X^(η+2δ)), so h²=o(X).

The exact product expansion

    (cX²−wX+2)^2(1+wX+vX²)=4N

has nonconstant coefficients at powers X²,X³,X⁴,X⁵,X⁶ respectively

    4(c+v)−3w²,
    w³+2cw−4wv,
    c²−2cw²+(w²+4c)v,
    c²w−2cwv,
    c²v.

The X coefficient vanishes. Reduction modulo X³ and X⁴ gives

    3w²=4h+dX,
    X|(w³+2cw−4wv−d).

Multiply the second congruence by three and substitute the first to obtain X|((10c−8v)w−3d). Write E=((10c−8v)w−3d)/X∈Z. Then the quadratic g and cubic f defined by

    g(T)=9T²−(10c−8v)T+E,
    f(T)=(c−T)^2(v+T)−4b^j

satisfy exact identities

    g(z)=12h/X²,                                             (8)
    f(z)=−(4uh−3u²)/X²−4h/X⁴.                               (9)

Indeed (8) follows by substituting d=(3w²−4h)/X. Divide the full product by X⁶:

    (u+2/X²)^2(h−u+1/X²)=4b^j+4/X⁶.

Expand the left side: u²(h−u)+(4uh−3u²)/X²+4h/X⁴+4/X⁶. Cancelling the last term gives (9).

The crucial new step is the exact polynomial remainder

    81f(T)=(9T−8c+v)g(T)+aT+b0,
    a=c²−88cv−8v²−9E,
    b0=(8c−v)E+81c²v−324b^j.

The coefficient a is an integer and b0 has bounded denominator. Substitute z=c−u into (8), which gives

    E=9c²−8hc−9u²+8hu+12h/X²,
    a=81u²−72hu−8h²−108h/X².

Also 9z−8c+v=h−9u. Combining the remainder with (8),(9) gives the further exact identity

    a z+b0=(3a+12h²)/X².                                   (10)

This follows directly since
 81f(z)−(h−9u)g(z)
 = [243u²−216hu−12h²]/X²−324h/X⁴
 = (3a+12h²)/X².
No common-root argument or asymptotic resultant estimate is needed.

Since 0<u≤c≤h, we have |a|=O(h²). The left side of (10) has denominator dividing C_b X (fixed C_b), whereas the right side has magnitude O(h²/X²)=o(X^−1). Hence (10) vanishes identically. Therefore

    a=−4h²≠0,  z=−b0/a,
    81(u/h)^2−72(u/h)−4=108/(h X²).                         (11)

As 0<u/h≤1, the last equality implies u/h→ρ=(4+2sqrt(5))/9∈(0,1). In particular u/h≥ρ and u/h≤(1+ρ)/2 for large X (the other quadratic root is negative).

If v=0, h=c and z=c−u≥(1−ρ)c/2, while z<1. Hence c and h are bounded. If v≥1, c≥u≥ρ(c+v) implies c≥2 and h≤c/ρ. The already established c²v≤32X^η now gives h=O(X^(η/2)). Thus in both cases h^5=o(X²). But z=−b0/a has denominator O(h²), since a=−4h² and b0 has bounded denominator. The nonzero rational g(z) has denominator O(h⁴), so (8) implies 12h/X²≥C/h⁴ for a fixed C>0, contradicting h^5=o(X²). This excludes the entire large-index range and proves the theorem. ∎

## Scope

The threshold is asymptotic (all sufficiently large m for each η<3/7), not a claimed coefficient 45/7 with a uniform strict inequality. It uses the actual full integer equality, not a congruence-only countermodel. The exact linear remainder (10) eliminates the previous quadratic root classification and Ridout entirely; the extra square-modulus lift, middle carry (A), and rational-square identity a²(z_0²−U)=0 extend the earlier 19/3 threshold to 45/7. The earlier explicit finite threshold for coefficient six remains available. This strengthens a pointwise obstruction to very deep b-adic owner congruence, but does not constrain arbitrary small valuations of p−1 and hence does not settle unrestricted high-index isolated owners.
