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

## Stronger asymptotic lower slopes for fixed shifts

# Transfer of the 32/5 and 45/7 actual owner slopes from +1 to arbitrary positive shifts

Claim. Fix b≥2,a≥1 with gcd(a,b)=1. Along actual D²|b^n+a, D=1+k b^m, liminf_(m→∞) n/m≥32/5. If b is a prime power, liminf≥45/7. This is the same higher-slope result as for +1, transferred without new moving-target estimates. It relies on the full audited +1 proof at [the preceding +1 slope proof](fermat-pointwise-dyadic-owner-fortyfive-sevenths-bound.md). The +a sixth bound was separately proved. This note gives all changes needed in that argument, not a standalone full rederivation.

Normalize Q'=(b^n+a)/(aD²)=Q/a, so D²Q'=b^n/a+1. Thus Q'∈a^(-1)Z is positive. Since actual Q≠a by the earlier exceptional-factor proof, Q≥X+a, Q'≥X/a+1, X=b^m. Congruences are in Z[1/a] as gcd(a,X)=1. All polynomial carry identities of the +1 proof survive unchanged, replacing each b^n by b^n/a and b^j by b^j/a. Every carry now has denominator dividing a fixed power of a; since a is fixed, a nonzero rational in X Z[1/a] with such denominator has magnitude ≫_a X. Thus the same o(X) carry contradictions work. Likewise rational approximations to fixed rational roots have the same Ω_a(1/X) gap.

Detailed admissibility/growth changes:
1. If k=o(X), choose large X so 2k<X/(2a). The inverse mod X² gives Q'≥X²/(2a), as the positive carry t∈a^(-1)Z is ≥1/a. Split at 3k²<X/(2a), otherwise k≥sqrt(X/(6a)). In the first branch, R=1−2kX+3k²X² lies in (0,X³/(2a)); Q'=R+wX³ with w∈a^(-1)Z≥0. If 4k³<X/(2a), inverse mod X⁴ gives Q'≥X⁴/(2a); hence k²=O_a(X^η) in the n≤(6+η)m regime. The square-divisibility argument changes exactly to
 D² | b^j + a k^6 −6b^j D
after clearing fixed bounded denominators if j<0 (j=n−6m bounded below by positive-shift sixth theorem). The magnitude divided by D² is still o(1), so a k^6=b^j(6kX+5). Every prime factor of 6kX+5 either divides a or is 5 (since gcd with b and k supported only at 5). For prime factors other than 5, valuation is at most v_p(a)+O_a(1) from the exact equality, since they cannot divide b or k. For 5, if v5(k)≥2 or 5|b, then v5(6kX+5)=1; otherwise v5(k)≤1 and 5∤b, so exponent ≤v5(a)+6. Thus 6kX+5 is bounded, contradiction. The remaining branch k≥(X/(8a))^(1/3) has exactly the same carries A=(4k³+w)/X>0, e0=(4A+5kw)/X>0, both with fixed bounded denominator. Hence kw≫_a X, k=O_a(X^η); the additional carry now reads 20(b^j/a)X=5e0−Ak+4e0kX, so Ak=5e0 and 6kw=k^4−5A. The original size contradiction is unchanged.

2. In the k=o(X), 3k²≥X/(2a) branch, t≥1/a and k²t=O_a(X^(2+η)). Exact carries of +1 proof hold with B=3b^j/a, A,c,d rational fixed bounded denominators; c>0 eventually since 3A=o(k) while 4kt≥4k/a. A=0 is impossible since then b^n=a k³ X³(4+3kX) and 4+3kX cannot be b-smooth (m large). Carry identity 2Ak+t²+17c=(17B−L)X² and all three subsequent identities carry over exactly. L has fixed bounded denominator, as do B and U=17B−L. The rational resultant (B−U)²−A²U is therefore zero via the same exponent η<3/7. Since A≠0, |A| has fixed positive lower bound, so r=(B−U)/A approximates z=t/X within o(1/X), and r has bounded denominator because r²=U. Rational gap forces z=r exactly. Full expansion then gives 2k(t−k²)=A. If nonzero, |t−k²|≥1/a; since |A|=O_a(X^η)=o(k), impossible. This transfers the entire small-middle bound η<3/7.

3. In the large-k case k≥εX, write Q'=1+wX+vX² with 0≤w<X, w∈a^(-1)Z, integer v≥0 (take v=floor((Q'−1)/X²)). Mod-X² carry 2k+w=cX gives c∈a^(-1)Z, c>0. Growth bounds c=O(X^θ) for θ>η follow as before: v≥1 gives c^2v=O_a(X^η), while v=0 implies c²w=O_a(X^(1+η)), w≥1/a. Large c contradiction uses 3w²=4c+dX with d fixed bounded denominator, d≥0 eventually since 4c=o(X), then 10cw−3d=0 and 10c≤9w/X. Exact polynomials f,g,P,R and their linear remainder are unchanged with A_normalized=4b^j/a; all coefficients now have fixed bounded denominators. Pz+R has denominator dividing fixed constant times X and size o(1/X), so equals zero. P≠0 implies z denominator O_a(X^(2θ)); fixed denominator of g coefficients gives g(z)≥constant/q², contradiction for θ<2/5. For prime-power b=ell^e take maximal m. As a is coprime ell, w≡−2k mod X preserves v_ell(w)=v_ell(2k)≤e−1+v_ell(2); denominator of z=w/X is ≫_a X, contradiction for θ<1/2.

4. P=R=0 means g|f exactly. Rational roots of g have bounded denominators (leading coefficient fixed integer 9, coefficients fixed bounded denominators); distinct roots separated uniformly. Thus simple-root rational gap unchanged. Double root argument has fixed bounded denominators throughout; f special binomial is now 4b^j T^6/a+4, still squarefree in characteristic zero, and highest-monomial dominance unaffected by fixed denominators. The irreducible discriminant remains 96(c+v)², so the fixed target is still sqrt6. The approximant beta=[9w−(5c−4v)X]/[2(c+v)X] has raw denominator H=O_a(X^(1+θ)) after multiplying numerator and denominator by a fixed power of a. This denominator still contains X as a factor, so after reduction by G its S-part is ≥X/G, S=prime divisors of b. Exactly the +1 fixed-target Ridout bound applies. No change in the exponent requirement.

Therefore the positive-shift +a lane inherits both slopes. Note this transfer does not cover negative shifts, because Q'=−Q/a after normalization there is negative and several signs/positivity arguments fail. It also does not claim the same slopes for arbitrary fixed residues r≠1 without checking additional denominator and maximal-depth issues.

## 13/2 prime-power improvement transfers too
The newly audited +1 addendum in [the +1 addendum](fermat-pointwise-dyadic-owner-fortyfive-sevenths-bound.md) strengthens the middle branch to every eta<1/2. It survives the same normalization Q'=Q/a. Write carry A (signed), B=3b^j/a, U as before, S=B−U and R=(4Ak+16c)/X. The exact identity At=SX+R shows R has a fixed bounded denominator (indeed At, S have fixed bounded denominators; no integrality needed). Multiplying cX=4kt−3A by A gives 4kR−3A²=X(Ac−4kS). The left side O_a(X^(2eta))=o(X) while the right side is a multiple of X divided by a fixed nonzero denominator. Thus 4kR=3A² exactly. If A>0, the same substitutions yield 7A²X+16At+192kc=0, impossible. If A<0, |A|≤z=t/X, c=O(kz), z≥epsilon, and exact identities (II),(IV) sharpen the residual errors to O_a(kz/X²). Thus the resultant (B−U)²−A²U is O_a(kz³/X²)=O_a(X^(-3/2+3eta))=o(1); fixed denominator makes it zero. Rational r0=(B−U)/A has bounded denominator and |z−r0|≤4k/X²+16c/(|A|X²)=o(1/X), using |A|≥1/a. Therefore z=r0. The same full expansion gives 2k(t−k²)=A, impossible since A≠0, t denominator bounded, A=o(k). This transfers the entire eta<1/2 middle case. Large prime-power branch already gives eta<1/2; thus the +a result is liminf n/m≥13/2 for prime-power b coprime a, and ≥32/5 for general coprime fixed b. No new Ridout input.
