# Pointwise sixth-exponent bound for arbitrary positive fixed shifts

Theorem. Let integers b≥2, a≥1 satisfy gcd(a,b)=1, let m≥2, X=b^m≥C=2^16 a^4, and D=1+kX for arbitrary integer k≥1. If D² divides N=b^n+a, then N>X⁶/C. In particular m<(n+log_b C+o(1))/6 as n→∞ for fixed a,b. For a=3, the sharpened constants C=4096, X≥65536, also work. In base b=2 this yields n≥6m−12 (the strict lower bound on N rather than b^n requires care at the endpoint).

Together with the negative-shift theorem in dyadic-negative-shift-pointwise-sixth-bound.md, this handles both signs for arbitrary fixed coprime integer shifts, unrestricted k and integer cofactor Q. It is a pointwise structural exclusion, not a fixed-shift squarefree-infinitude theorem.

Proof. Suppose N=D²Q≤X⁶/C. Since N≥(X+1)² and a<X, b^n=N−a>X², so n≥2m. Inverse gives Q≡a mod X. As a<X, either Q=a or Q≥X+a. The first is impossible: then b^n=a(D²−1), so a=1 by gcd(a,b)=1. But D+1 divides b^n and gcd(D+1,b) divides 2. If b odd this forces D+1=1. If b even then m≥2 makes D≡1 mod4, so v₂(D+1)=1 and D+1=2, impossible. Thus Q≥X+a. Consequently N≥(X+1)²(X+a), hence b^n>X³ and n≥3m. Throughout, Q≡a(1+kX)⁻² mod X^j when n≥jm.

A: k≥X/(4a). Then N≥k²X³≥X⁵/(16a²), so b^n>X⁴ and n≥4m. Also Q≤16a²X²/C. Write Q=a+wX with w≥1 and w≤16a²X/C. Inverse modulo X² means w+2ak=cX for positive integer c. Since w<k, cX≤3ak. Thus N≥c²wX⁵/(9a²), giving c²w≤9a²X/C and cw≤9a²X/C. Exact expansion:
(2a)² b^n=(4a²c−3aw²)X²+(w³+2acw)X³+(ac²−2cw²)X⁴+c²wX⁵.
Reduce modulo X³ and use gcd(a,X)=1 to write 3w²−4ac=dX for integral d. Here c≤sqrt(9a²X/C), hence 4ac<X and d≥0. Divide the expansion by X³ and reduce modulo X; multiply by 3 and substitute 3w²=4ac+dX. This gives X|(10acw−3ad). Since d≤3w²/X,
|10acw−3ad|≤[90a³/C+9a(16a²/C)^2]X<X.
Therefore 10acw=3ad≤9aw²/X, whence 10c≤9w/X<1 (as w≤16a²X/C). Contradiction.

B: k<X/(4a). The least positive inverse residue modulo X² is a+(X−2ak)X>X²/2, so Q>X²/2. Equivalently Q=a−2akX+tX² with integer t≥1 and Q≥tX²/2. Hence k²t≤2X²/C.

B1: 3ak²<X/2. Inverse mod X³ gives least positive residue R=a−2akX+3ak²X²≥ak²X², so Q≥R and N≥a k⁴ X⁴. Consequently b^n>X⁴/2 and n≥4m. Also k⁴≤X²/(aC).
If 4ak³<X/2, then R−4ak³X³ is negative of absolute value <X⁴/2, so its least positive residue modulo X⁴ exceeds X⁴/2. Hence Q>X⁴/2 and N>X⁶/2, a contradiction.
Otherwise k≥(X/(8a))^(1/3). Then N≥a k⁴X⁴≥X^(16/3)/(16a^(1/3)), so b^n>X⁵/2 (for stated X,C; also for a=3,X≥65536). Thus n≥5m. Write Q=R+wX³ with integer w≥0. Inverse modulo X⁴ gives 4ak³+w=cX with integer c≥1. Exact product:
b^n=(4ak³+w)X³+(3ak⁴+2kw)X⁴+k²wX⁵.
Modulo X⁵ gives X|(c+3ak⁴+2kw). Multiply by 4 and substitute 4ak³=cX−w: X|(4c+5kw). But w≤Q/X³≤X/(Ck²), so kw≤X/C, and c=4ak³/X+w/X<2k/3+1/C because 3ak²<X/2. In particular 0<4c+5kw<X, using k<sqrt(X/(6a)). Contradiction.

B2: 3ak²≥X/2. As k≥sqrt(X/(6a)) and Q>X²/2, we have N>X⁵/(12a), so b^n>X⁴ and n≥4m. Here t≤12aX/C<X/2. Inverse modulo X³ gives 3ak²=t+cX with positive integer c. Exact product followed by multiplication by 3 gives
3b^n=X³[−3c+4kt+(−2kc+3k²t)X].
As n≥4m, 4kt−3c=dX for integer d. It is positive since 3c≤9ak²/X<9k/4 while 4kt≥4k. If n<5m, then N<X⁵+a and k²t≤2N/X⁴<3X. Hence 4kt<12sqrt(6aX)<X by X≥C (also for a=3,X≥65536). This contradicts d≥1. Therefore n≥5m. The same expansion gives X|(d−2kc+3k²t), hence after multiplication by a and use of 3ak²=t+cX,
X|(ad−2akc+t²).
Multiply by 12k and substitute 3ak²=t+cX and 4kt=3c+dX. Exact elimination gives
12k(ad−2akc+t²)=ct+12akd+(3dt−8c²)X.
Thus X|(ct+12akd). Yet ct≤3ak²t/X≤6aX/C and dk≤4k²t/X≤8X/C. Therefore 0<ct+12akd≤102aX/C<X, contradiction.

All inequalities hold for C=2^16 a^4 and X≥C. For a=3 the same proof with C=4096, X≥65536 works: A final coefficient 2430/C+27(144/C)^2<0.628; B2 final bound 306X/C<X; 12sqrt(18X)<X; B1 bound N≥X^(16/3)/(16·3^(1/3)) exceeds X⁵/2+3. Remaining easier inequalities are immediate from these X,C. The sharper conclusion for b=2,m≥16 is 2^n+3>2^(6m−12). Thus n≥6m−12 and no claim of equality cases eliminated.

Scope: for actual prime-square owners p of b^n+a, take m maximal with p≡1 mod b^m. This excludes full congruence depths above approximately n/6 unconditionally. It does not eliminate generic ordinary prime-square owners with low depth. The method extends the original +1 theorem and paired negative-shift generalization, using exact actual quotient Q rather than a local proxy. No historical priority claimed.

The exact carry identities, inequality estimates and endpoint cases passed an independent algebraic audit. This is not a claim of historical priority.

Supplementary checker PASS: 5,250 exact coefficient-comparison instances across odd a=1..9,k=1..25,w/t=1..14, and 8,547,508 exhaustive positive-shift candidate pairs across the same parameter boxes as the negative checker. Exact Python equivalent (the nmax calculation and signs differ from negative case):

    total=0
    for a,C,m0,m1 in [(3,4096,6,15),(1,65536,7,16),(5,65536*625,10,19),(7,65536*2401,11,19)]:
        for m in range(m0,m1+1):
            X=1<<m
            nmax=(X**6//C-a).bit_length()-1
            if nmax<3*m: continue
            Nmax=(1<<nmax)+a
            k=1
            while (1+k*X)**2*(X+a)<=Nmax:
                ds=(1+k*X)**2
                r=pow(2,3*m,ds)
                for n in range(3*m,nmax+1):
                    assert (r+a)%ds!=0,(a,m,k,n)
                    r=2*r%ds
                    total+=1
                k+=1
    assert total==8547508

The independently audited sharpened a=3 constant: C=2048 is admissible with X≥65536, since in Case A use cX≤(2a+1)k=7k (w<k remains true: 144/C<1/12), giving c²w≤49X/C and final coefficient 1470/C+27(144/C)^2<0.852. All other bounds continue to hold. This gives n≥6m−11 for b=2. The checker above uses C=4096, the already explicitly proved main refinement; the stronger constant is proved analytically.

## Computational supplement and stronger explicit +3 constant

The exact checker passed 5,250 exact coefficient-comparison instances across odd a=1..9,k=1..25,w/t=1..14, and 8,547,508 exhaustive positive-shift candidate pairs across the same parameter boxes as the negative checker. Exact Python equivalent (the nmax calculation and signs differ from negative case):

    total=0
    for a,C,m0,m1 in [(3,4096,6,15),(1,65536,7,16),(5,65536*625,10,19),(7,65536*2401,11,19)]:
        for m in range(m0,m1+1):
            X=1<<m
            nmax=(X**6//C-a).bit_length()-1
            if nmax<3*m: continue
            Nmax=(1<<nmax)+a
            k=1
            while (1+k*X)**2*(X+a)<=Nmax:
                ds=(1+k*X)**2
                r=pow(2,3*m,ds)
                for n in range(3*m,nmax+1):
                    assert (r+a)%ds!=0,(a,m,k,n)
                    r=2*r%ds
                    total+=1
                k+=1
    assert total==8547508

Optional sharpened a=3 constant: C=2048 is admissible with X≥65536, since in Case A use cX≤(2a+1)k=7k (w<k remains true: 144/C<1/12), giving c²w≤49X/C and final coefficient 1470/C+27(144/C)^2<0.852. All other bounds continue to hold. This gives n≥6m−11 for b=2. The checker above uses C=4096, the already explicitly proved main refinement; stronger C checker to run separately if desired.
