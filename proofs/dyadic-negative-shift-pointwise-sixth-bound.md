# Pointwise sixth-exponent bound for actual square divisors of negative fixed shifts

28 December 2026; AI-assisted research. Independently audited algebraic proof. No historical priority claim.

Theorem. Let a be any fixed positive odd integer, X=2^m≥C=2^16 a^4, D=1+kX with arbitrary positive integer k. If D² divides N=2^n−a>0, then N>X⁶/C. In particular m≤(n+log₂ C)/6, independently of all other factors and the odd part of D−1. For a=3 one can take C=4096 and m≥16, giving n≥6m−11. This is an actual integer equality result, not a congruence inventory. No fixed-shift squarefree infinitude follows.

Proof. Suppose N=D²Q≤X⁶/C. Since D≥X+1 and Q≥1, 2^n=N+a>X², so n≥2m. Thus Q≡−a mod X and Q≥X−a≥X/2. Consequently N≥(X+1)²(X−a)>X³/2, so n≥3m. Inverse formula Q≡−a(1+kX)⁻² mod X^j is valid whenever n≥jm.

A: k≥X/(4a). Then N≥k² X²·X/2≥X⁵/(32a²)>X⁴, so n≥4m. Also Q≤16a²X²/C. Write Q=−a+wX, w≥1 and w≤17a²X/C. By inverse modulo X², 2ak=w+cX with integer c; w<k implies c≥1, and cX≤2ak. Then N≥c²w X⁵/(8a²), so c²w≤8a²X/C and cw≤8a²X/C. Exact expansion:
(2a)²2^n=(3aw²−4a²c)X²+(w³+2acw)X³+(2cw²−ac²)X⁴+c²wX⁵.
Since n≥4m and a odd, X|(3w²−4ac); write 3w²−4ac=dX. Here c≤sqrt(8a²X/C), so 4ac<X; hence d≥0. Divide the equality by X³, reduce modulo X, multiply by 3 and substitute 3w²=4ac+dX. It follows that X|(10acw+3ad). But
0<10acw+3ad≤[80a³/C+9a(17a²/C)²]X<X,
contradiction.

B: k<X/(4a). Inverse mod X² gives Q=−a+2akX+tX² with integer t≥0 (0<−a+2akX<X²/2). If t=0, exact multiplication gives 2^n=a k² X²(3+2kX), impossible since 3+2kX is odd >1. Thus t≥1, Q≥tX², k²t≤X²/C, N>X⁴ and n≥4m.

B1: 3ak²<X/2. Inverse modulo X³ gives Q=−a+2akX−3ak²X²+vX³ with v≥1. Hence Q≥vX³/2 and N>D²X³/2>X⁵/2, so n≥5m. Also v≤2X/(Ck²). Exact multiplication gives
2^n=(v−4ak³)X³+(2kv−3ak⁴)X⁴+k²vX⁵.
Modulo X⁴ gives 4ak³=v+cX, c integer. As v<X, c≥0. Reducing modulo X⁵ gives X|(−c+2kv−3ak⁴). Multiply by 4 and substitute 4ak³=v+cX to obtain X|(5kv−4c).
Here 5kv≤10X/C<X and 4c≤16ak³/X<8k/3<X (since 3ak²<X/2). Thus 5kv=4c exactly. Substituting into 4ak³=v+cX gives 16ak³=v(4+5kX). For L=4+5kX, gcd(k,L)≤4; hence gcd(k³,L)≤64, so L divides 1024a. But L≥4+5X>1024a. Contradiction. This handles even k as well as odd k.

B2: 3ak²≥X/2. Then t≤6aX/C, and Q's inverse modulo X³ gives t+3ak²=cX with c positive integer. From the exact product and this carry,
3·2^n=X³[3c+4kt+(2kc+3k²t)X].
As n≥4m, write 3c+4kt=dX with positive integer d. If n<5m, N<X⁵ gives k²t<X. As k≥sqrt(X/(6a)), 4kt<4sqrt(6aX), while c<1+3a. For X≥C these give 3c+4kt<X, impossible. Thus n≥5m. Dividing by X⁴ and reducing modulo X yields X|(d+2kc+3k²t). Multiply by a and use 3ak²=cX−t to give X|(ad+2akc−t²). Multiply by 12k, then substitute both carries:
12k(ad+2akc−t²)=(8c²−3dt)X+ct+12akd.
Thus X|(ct+12akd). But ct≤(36a²/C²+3a/C)X and dk≤3/C+9aX/C^(3/2)+4X/C, because k²t≤X²/C, k≥1 and k≤X/sqrt(C). Therefore 0<ct+12akd<X, contradiction.

All inequalities hold for the stated general C=2^16 a^4, X≥C. For a=3 they continue to hold for C=4096, X≥65536: the A final coefficient is 2160/C+27(145/C)^2<0.562; the sharper w≤145X/C follows from Q≤144X²/C and a/X≤X/C. The remaining B2 final coefficient is bounded by 324/C²+9/C+36(3/(CX)+27/C^(3/2)+4/C)<0.042. Thus n>6m−12, equivalent to n≥6m−11.

Overlap: the positive-shift +1 version is established in [the positive-shift carry theorem](fermat-pointwise-dyadic-owner-sixth-bound.md). Negative signs require the new B1 coprime divisor obstruction rather than the original all-positive short carry. No generic owner exclusion is claimed.

Computational supplementary checks: 12,150 exact coefficient comparisons at sample integer parameters, and 744,110 exhaustive actual candidate pairs for m=12,...,20, n up to 6m−30 (older looser C=2^30). No violations. These check polynomial signs and actual small ranges, not the infinite proof.

Stronger exhaustive checker PASS: 11,011,564 candidate pairs across a=3,C=4096,m=6..15; a=1,C=65536,m=7..16; a=5,C=65536·625,m=10..19; a=7,C=65536·2401,m=11..19. All positive k (even and odd), all 3m≤n with 2^n−a≤X^6/C and D²(X−a)≤2^n−a. Tested using maximal n bound for each k, so includes some pairs whose individual size fails, harmless. No contact. Most rows deliberately below asserted asymptotic m threshold. Exact reproducible Python equivalent:

    total=0
    for a,C,m0,m1 in [(3,4096,6,15),(1,65536,7,16),(5,65536*625,10,19),(7,65536*2401,11,19)]:
        for m in range(m0,m1+1):
            X=1<<m
            nmax=(X**6//C+a).bit_length()-1
            if nmax<3*m: continue
            Nmax=(1<<nmax)-a
            k=1
            while (1+k*X)**2*(X-a)<=Nmax:
                ds=(1+k*X)**2
                r=pow(2,3*m,ds)
                for n in range(3*m,nmax+1):
                    assert r!=a%ds,(a,m,k,n)
                    r=2*r%ds
                    total+=1
                k+=1
    assert total==11011564

## Arbitrary coprime base extension
The general theorem also holds for integer base b≥2, positive integer a with gcd(a,b)=1, and m≥2 with X=b^m≥C=2^16 a^4. Replace every 2^n by b^n. The inference b^n>X^j/2 ⇒ n≥jm holds since b≥2. Inverse case A needs only gcd(a,X)=1 (not odd a). The only parity-dependent argument was t=0: its exact product b^n=a k² X²(3+2kX) is impossible because every prime common to 3+2kX and b is 3; if 3|b then v₃(3+2kX)=1 since m≥2. Thus 3+2kX>3 is not b-smooth. The B1 coprime divisor bound gcd(k³,4+5kX)≤64 remains valid for any X. Conclude b^n−a>X⁶/C and n>6m−log_b C. The a=3 sharper constants hold for any coprime b, m≥2, X≥65536, by the same inequalities. No claim of arbitrary noncoprime base/shift without removing their common factor first.
