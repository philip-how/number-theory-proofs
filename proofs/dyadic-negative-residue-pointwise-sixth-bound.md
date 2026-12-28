# Actual square divisors congruent to −1: sixth-exponent bound for both signs of a fixed shift

Theorem. Let b≥2,a≥1 be coprime integers, m≥3, X=b^m≥C=2^16 a^4, and D=kX−1 with arbitrary positive integer k. Let N=b^n±a>0. If D² divides N, then N>X⁶/C. This bounds the full b-adic congruence depths of actual square divisors in BOTH classes ±1 and for BOTH signs of the fixed shift, combined with the previous D=1+kX theorems ([positive shift](dyadic-positive-shift-pointwise-sixth-bound.md), [negative shift](dyadic-negative-shift-pointwise-sixth-bound.md), including its coprime-base appendix). No primality or cofactor restrictions. In particular for base 2, max(v₂(p−1),v₂(p+1))≤n/6+O_a(1) for all sufficiently deep actual prime-square owners of 2^n±a. This does not exclude low-depth generic owners or resolve squarefree infinitude.

Proof. Suppose N=D²Q≤X⁶/C. We use D²≥(3/4)k²X² (and occasionally the weaker half). Initially b^n≥D²−a>X²/2, so n≥2m and Q≡±a mod X. For N=b^n+a, Q=a is impossible: then b^n=a(D−1)(D+1) gives a=1 by coprimality. But D−1=kX−2>2, all primes common to D−1 and b divide 2, and if b even v₂(D−1)=1 since m≥3. Therefore D−1 cannot divide b^n. Consequently Q≥X+a. For N=b^n−a, Q≥X−a. In either case b^n≥(X−1)²(X−a)−a>X³/2 and n≥3m. Inverses use Q≡±a(1−kX)⁻² mod X^j whenever n≥jm.

## A. Large k: k≥X/(4a), both signs

Since N≥k²X³/4≥X⁵/(64a²), n≥4m. Also Q≤32a²X²/C. Write Q=±a+wX, w≥1 and w≤33a²X/C<k. In both cases below c is positive, cX≤(2a+1)k, and Q≥wX/2. Thus N≥c²wX⁵/[4(2a+1)²], so c²w≤36a²X/C, cw≤36a²X/C, c≤6a sqrt(X/C). We use
d=(3w²+4ac)/X⇒d≤3(33a²/C)²X+4ac/X
and the bounds
10acw+3ad≤[432a³/C+9801a⁵/C²]X<X.
(The 12a²c/X term is ≤72a³/C≤72a³X/C.)

Positive N=b^n+a. Inverse modulo X² gives 2ak=w+cX. Then 2aD=−2a+wX+cX². Exact expansion:
(2a)² b^n=(−3aw²−4a²c)X²+(w³−2acw)X³+(ac²+2cw²)X⁴+c²wX⁵.
Modulo X³, using gcd(a,X)=1, gives 3w²+4ac=dX positive. Divide by X³; reduce mod X and multiply by 3. Substituting 3w²=dX−4ac gives X|(10acw+3ad). But this is positive and <X, contradiction.

Negative N=b^n−a. Inverse modulo X² gives 2ak+w=cX. Then 2aD=−2a−wX+cX². Exact expansion:
(2a)² b^n=(3aw²+4a²c)X²+(w³−2acw)X³+(−ac²−2cw²)X⁴+c²wX⁵.
Modulo X³ gives 3w²+4ac=dX positive. Next gives X|(−10acw+3ad) by same multiplication/substitution. The absolute value is <X, hence 10acw=3ad. Substituting d gives c(10wX−12a)=9w². Since 12a≤wX, c≥1 and w<X, left side ≥9wX>9w², contradiction.

## B. Small k: k<X/(4a), positive shift

Inverse mod X² gives Q=a+2akX+tX², integer t≥0. If t=0, exact product gives b^n=ak²X²(2kX−3), impossible since 2kX−3>3 and all its primes common to b must be 3, with v₃=1 when 3|b (m≥3). Thus t≥1, Q≥tX², k²t≤2X²/C; b^n≥(3/4)X⁴−a>X⁴/2, hence n≥4m.

B1. If 3ak²<X/2, inverse mod X³ gives Q=a+2akX+3ak²X²+wX³, integer w≥0. Indeed the displayed degree-two part lies strictly between 0 and X³. If w=0, exact product gives b^n=ak³X³(3kX−4), impossible since 3kX−4>4, all its primes common to b divide 2, and if b even v₂(3kX−4)=2 (m≥3). Thus w≥1. Q≥wX³≥X³ implies N≥(3/4)k²X⁵, hence n≥5m. Also w≤2X/(Ck²)<X. Exact identity:
b^n=(w−4ak³)X³+(3ak⁴−2kw)X⁴+k²wX⁵.
Modulo X⁴ write 4ak³=w+cX; w<X gives c≥0. Modulo X⁵ gives X|(−c+3ak⁴−2kw). Multiply by 4 and substitute to get X|(4c+5kw). As c≤4ak³/X<2k/3 and kw≤2X/C, this is positive <X. Contradiction.

B2. If 3ak²≥X/2, then t≤12aX/C<X/2, and inverse mod X³ gives 3ak²=t+cX with c≥1. The exact product gives
3b^n=X³[−3c−4kt+(2kc+3k²t)X].
As n≥4m, write 3c+4kt=dX with d≥1. If n<5m, N<X⁵+a means k²t<3X; then c≤3ak²/X<9a and 4kt<12sqrt(6aX), giving 0<3c+4kt<X, impossible. Thus n≥5m. Mod X⁵ gives X|(−d+2kc+3k²t). Multiply by a and substitute 3ak²=t+cX: X|(−ad+2akc+t²). Multiply by 12k and substitute both carries:
12k(−ad+2akc+t²)=−ct−12akd+(8c²+3dt)X.
Hence X|(ct+12akd). But ct≤6aX/C, and dk≤9ak³/X²+4k²t/X≤9a·2^(3/2)X/C^(3/2)+8X/C, so 0<ct+12akd<X. Contradiction.

## C. Small k: k<X/(4a), negative shift

Inverse mod X² gives Q=−a−2akX+tX², integer t≥1. Since 2ak<X/2 and a<X, Q≥tX²/3 (check t=1 with X≥C), so k²t≤4X²/C.

C1. If 3ak²<X/2, then inverse modulo X³ (n≥3m already) gives Q=−a−2akX−3ak²X²+vX³, integer v≥1. The negative lower-degree part has magnitude <3X³/4. Therefore Q≥vX³/4. If k≥2 then N≥(3/4)k²X²·X³/4≥3X⁵/4. If k=1 then Q≥X³−3aX²−2aX−a>3X³/4, so N>9X⁵/16. Hence in either case n≥5m. Also v≤6X/(Ck²). Exact expansion:
b^n=(v+4ak³)X³+(−2kv−3ak⁴)X⁴+k²vX⁵.
Modulo X⁴ write v+4ak³=cX with c≥1, then mod X⁵ gives X|(c−2kv−3ak⁴). Multiply by 4 and substitute: X|(4c−5kv). Since c≤6/C+4ak³/X<6/C+2k/3 and kv≤6X/C, absolute value <X. Thus 4c=5kv, and substitution yields 16ak³=v(5kX−4). Since gcd(k,5kX−4)≤4, gcd(k³,5kX−4)≤64, so 5kX−4 divides 1024a, impossible.

C2. If 3ak²≥X/2, then Q≥X²/3, N≥X⁵/(24a), and hence n≥4m. Also t≤24aX/C<X/2. Inverse modulo X³ gives t+3ak²=cX, c positive. Exact product:
3b^n=X³[3c−4kt+(−2kc+3k²t)X].
As n≥4m, 4kt−3c=dX for integer d. It is positive since 3c≤3t/X+9ak²/X<3t/X+9k/4<4kt, using k,t≥1 and X large. If n<5m, N<X⁵, so k²t<4X and 4kt<16sqrt(6aX)<X, impossible as d≥1. Thus n≥5m. Modulo X⁵ gives X|(−d−2kc+3k²t). Multiply by a, substitute 3ak²=cX−t: X|(−ad−2akc−t²). Multiply by 12k and substitute both carries:
12k(−ad−2akc−t²)=−ct−12akd−(8c²+3dt)X.
So X|(ct+12akd), but ct≤(576a²/C²+12a/C)X and dk≤4k²t/X≤16X/C, making 0<ct+12akd<X. Contradiction.

Every inequality above holds for C=2^16 a^4, X≥C. This is an actual integer equality theorem; the sign changes matter, especially the two exceptional short quotients excluded by their unsmooth factors. The carry identities and inequalities passed independent algebraic audit.

Computational supplement PASS. All 10,500 exact coefficient-comparison instances across a=1,3,5,7,9, k=1..25, w/t/v=1..14. Exhaustive 16,093,016 candidate pairs across both signs, a=1,3,5,7 and every k including even, no genuine square contacts. Most m deliberately below formal theorem threshold. Reproducible Python equivalent:

    total=0
    for a,m0,m1 in [(1,7,16),(3,9,18),(5,11,19),(7,11,19)]:
        C=65536*a**4
        for s in (1,-1):
            for m in range(m0,m1+1):
                X=1<<m
                nmax=(X**6//C-s*a).bit_length()-1
                if nmax<3*m: continue
                Nmax=(1<<nmax)+s*a
                k=1
                while (k*X-1)**2*(X+s*a)<=Nmax:
                    ds=(k*X-1)**2
                    r=pow(2,3*m,ds)
                    for n in range(3*m,nmax+1):
                        assert (r+s*a)%ds!=0,(a,s,m,k,n)
                        r=2*r%ds
                        total+=1
                    k+=1
    assert total==16093016

## Higher asymptotic slopes for the negative shift and positive residue

# Higher slopes for the actual negative shift, D=1+kX

Claim. Fix coprime b≥2,a≥1. For actual D²|b^n−a>0, D=1+k b^m, liminf n/m≥32/5; for prime-power b, liminf≥13/2. Proof adapts the full audited +1 proof at [the +1 proof](fermat-pointwise-dyadic-owner-fortyfive-sevenths-bound.md), including its 13/2 addendum. This note supplies the sign-specific changes.

Set X=b^m, T=b^n/a, Q'=Q/a>0, so D²Q'=T−1. Equivalently D²(−Q')=1−T, permitting direct use of the exact +1 polynomial carry identities with negative Q, negative monomial. All coefficients/carries have denominators bounded by fixed powers of a, congruences in Z[1/a]. The sixth bound gives j=n−6m bounded below; put B=3b^j/a. Assume unbounded hits with n≤(6+eta)m, eta<1/2. In large k for general bases take eta<2/5. In this note A=normalization constant a (original positive shift size), and lowercase c,d denote carries; where needed use B'=−B for normalized +1 identities.

## 1. k=o(X)

For large X inverse mod X² gives Q'=−1+2kX+tX², t∈a^(-1)Z≥0. If t=0, T=k² X²(3+2kX), so 3+2kX divides b^n but only possible b-prime is 3 of valuation one (if 3|b); impossible. Thus t≥1/a, k²t=O_a(X^(2+eta)).

### 1a. 3k²<X/(2a)

Inverse mod X³ gives Q'=−1+2kX−3k²X²+vX³, v∈a^(-2)Z (indeed denominators dividing a suffice), v>0 and v=O(X^(1+eta)/k²) since Q'≥vX³/2. Exact product:
 T=(v−4k³)X³+(2kv−3k⁴)X⁴+k²vX⁵.
Define cX=4k³−v (signed), eX=5kv−4c via the next carry (n≥5m eventually by sixth bound). Both c,e have fixed bounded denominator. If e=0 then 16k³=v(4+5kX), impossible since 4+5kX would divide fixed constant (16a² times gcd(k³,4+5kX)≤1024a²). Also c=o(X), from k=O(sqrt X) and v=O(X^(1+eta)/k²); hence e cannot be negative, since kv>0 and a nonzero e is bounded away from zero. Thus e>0, kv≫X, and N/a≫kX⁶ implies k=O(X^eta).

One more exact carry: 4(−c+2kv−3k⁴)=(e−3kc)X, so
 20(b^j/a)X = 5e+kc+4keX.
Since |kc|≤4k⁴/X+kv/X=O(X^(4eta−1))+O(X^eta)=o(X) and e=o(X), equality 5e+kc=0 is forced (bounded denominator). In particular c<0. Multiply cX=4k³−v by k and substitute kc=−5e, eX=5kv−4c: 4k⁴+24kv−20c=0, impossible. This handles all small k for eta<1/2.

### 1b. 3k²≥X/(2a)

Use Q'=−1+2kX+tX². Inverse and exact product give
 cX=3k²+t,  dX=3c+4kt, 
 3T=X³[3c+4kt+(2kc+3k²t)X].
c,d are positive rational bounded-denominator. In normalized +1 proof variables take t'=-t, signed A'=c, c'=-d, B'=-B. The exact middle identities (I)–(IV) there apply verbatim: with z'=−t/X=−z, U=B'·17−L, we have
 2ck+t²−17d=U X²,
 z'^2−U=−(2ck−17d)/X²,
 z'^2+c z'−B'=(2ck+d)/X²,
 c z'−(B'−U)=(4ck−16d)/X².
If t=o(X), then c≥3k²/X≥1/(2a) and d=3c/X+4kt/X=o(k). The first left side is positive and o(X²): c=o(X),k=o(X),t=o(X), d=o(k). Contradicts fixed denominator of U. Thus pass to t≥εX. From k²t=O(X^(2+eta)), k≥sqrt(X/(6a)), get c,z=O(X^eta), k=O(X^((1+eta)/2)), d=O(X^(1/2+eta))=o(X).

Now use the 13/2 addendum's exact extra identity with S=B'−U and R=(4ck−16d)/X, where R= c t'−S X has bounded denominator. It gives
 4kR−3c²=X(c c'−4kS)=X(−cd−4kS).
The left side O(X^(2eta)) is o(X) exactly as in +1 since |ck²/X| and kd/X have that order. Thus 4kR=3c²; substituting R, cX, dX yields
 7c²X−16ct−192kd=0,
 7c²−272cz+256z²=576ck/X².
As 0<z/c<1 and k/(cX²)≤1/(3kX)→0, dividing by c² shows z/c tends to the unique root of 7−272λ+256λ² in (0,1), namely (17−3sqrt29)/32. In particular z is comparable to c and k²=(c−z)X/3 is comparable to c X. Hence k²t is comparable to c² X², forcing c,z=O(X^(eta/2)), k=O(X^(1/2+eta/4)), d=O(kz)=O(X^(1/2+3eta/4)).
The exact identities above now give |z'^2−U|, |cz'−(B'−U)|=O(X^(-3/2+3eta/4)). Thus the bounded-denominator resultant
 (B'−U)^2−c²U
has magnitude O(X^(-3/2+7eta/4))=o(1), so is zero. Rational r=(B'−U)/c has bounded denominator (r²=U), and last identity gives |z'−r|≤4k/X²+16d/(cX²)=o(1/X) since c≥constant and d=o(X). Hence z'=r exactly. Then z'^2+cz'=B'. The normalized +1 full expansion yields 2k(t'−k²)=c, impossible because t'<0 and c>0. This completes the small/intermediate branch for all eta<1/2.

## 2. k≥εX

Write Q'=−1+wX+vX², with w∈a^(-1)Z, 0≤w<X/a, v∈a^(-1)Z≥0. Such decomposition follows from inverse mod X, taking w the residue of (Q'+1)/X on its 1/a lattice modulo X/a and v the remaining quotient. Inverse mod X² gives cX=2k−w, c∈a^(-1)Z≥0 because w is the smallest nonnegative representative modulo X/a. If c=v=0, then Q'=−1+2kX, previously impossible. Use normalized +1 variables w'=-w,v'=-v,z'=-w/X,c unchanged. c=O(X^theta) for theta>eta, theta<1/2, as in +1: v>0 implies k≥cX/2 and c²v=O(X^eta) so c=O(X^(eta/2)); v=0 implies c²w=O(X^(1+eta)). If c≥X^theta, then cw=o(X), w=o(X), c=o(X), and the first carries 3w²=4c+d0 X with d0≥0, X|(−10cw−3d0) force positive magnitude zero, impossible. Thus both c,v=O(X^theta).

The +1 exact polynomials f,g and linear remainder apply with w',v',z', A_normalized=−4b^j/a. In particular g(z')=12(c−v)/X² (not necessarily positive), and f(z')=O(X^(−2+2theta)). Remainder coefficients have bounded denominators and size O(X^(2theta)), hence P z'+R=0 exactly. If P≠0, z' has denominator O(X^(2theta)); for prime-power b with maximal m, inverse w≡2k mod X implies denominator ≫X, contradiction. For general b, if c≠v then nonzero |g(z')|≫1/q² implies contradiction for theta<2/5 as before.
Special c=v case: c=v>0 since both zero impossible. Then g(z')=0 and rational root z' has bounded denominator. Thus f(z') also has bounded denominator (all f coefficients do), and is o(1), hence zero. As c²v=c³=O(X^eta), the exact normalized product
 [ (c−z')X²+2 ]² [1+(v'+z')X²] = 4−4 b^j X⁶/a
has coefficients O(X^eta) with fixed bounded denominators. A nonzero formal difference polynomial would have dominating leading monomial at X. Thus the polynomial identity holds, impossible because first factor is nonconstant (c−z'=2k/X≥2ε) and binomial squarefree. This handles all c=v cases regardless of P.

Hence may assume P=R=0 and c≠v, so g|f. If g has distinct rational roots they have bounded denominators and separation bounded below; g(z') small forces z' to equal one root, contradictory g(z')≠0. Double root is nonnegative r=(10c−8v')/18=(10c+8v)/18>0 bounded away from zero, since c,v nonnegative fixed-denominator and not both zero. As z'≤0, g(z')=9(z'−r)^2 cannot be small. If g irreducible, discriminant is 96(c−v)², roots [5c+4v±2sqrt6(c−v)]/9. Their separation is proportional to |c−v|≥constant. Thus z' is within O(X^−2) of one root and beta=[9w'−(5c+4v)X]/[2(c−v)X] approximates fixed ±sqrt6 with error O(X^−2). Multiply numerator/denominator by fixed power of a; raw denominator contains X and is O(X^(1+theta)). Same fixed-target Ridout bound as +1 applies for theta<1/2. Thus large case exhausted. Combined with §1, liminf n/m≥32/5 general, ≥13/2 prime power.

This is a pointwise deep residue owner restriction for arbitrary fixed negative shift, not generic squarefree infinitude.
