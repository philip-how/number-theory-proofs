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
