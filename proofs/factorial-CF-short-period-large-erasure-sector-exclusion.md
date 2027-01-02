# New literal factorial continued-fraction short-period exclusions beyond the midpoint criterion

**Scope:** AI-assisted mathematical proof note, checked by a separate review pass. No resolution of the fixed-shift cases of Erdős #1102 is claimed.

Uses the [midpoint theorem](factorial-literal-Pell-midpoint-continuant-exact-erasure.md). These are exact exclusions of specified short-period sectors at genuinely large actual square-erasure height, not an arbitrary isolated owner exclusion.

Fix c>0, s=±1, F=n!/c=D A² and F+s=T z², D,T>1 squarefree, A,z positive, gcd(D A,T z)=1. The canonical integer Pell unit beta=2F+s+2Az sqrt(DT) has canonical word length 2k, the number of digits through its convergent in the standard CF of sqrt(DT), which equals an odd multiple of the minimal period if beta is not fundamental. Let delta=(-1)^(k−1), and N=[[u,v],[w,t]]=M(a1)...M(a_(k−1)), M(a)=[[a,1],[1,0]], be the palindromic half-prefix. In the small-erasure branch z<A, delta=s, exact midpoint identities give
    u=z,  A=j z+v,  D A=l z+w,
    j=floor(A/z)>=1,   0<v,w<z,
    w≡D v mod z,  z t−v w=s.                         (1)
We work with actual z>1. Since D supported on primes≤n, log D=O(n), while log A=(1/2+o(1))n log n, so A exceeds every fixed power of D for all sufficiently large n. No prime-valuation asymptotic needed. The variable l in (1) is the initial digit a0, not used below. Put integer m=(D v−w)/z>=0 because w is the least positive residue of Dv modulo z, and define L0=m v+t. From (1),
    D v²+s=z L0.
Substituting A=j z+v in D A²+s=T z² gives the exact second congruence
    2 D j v+L0≡0 mod z.                               (2)
Multiplying by v and using D v²≡−s mod z, equivalently
    2s j≡v L0 mod z.                                  (3)

## 1. Positive canonical length SIX

For s=+1 and canonical length6, k=3 and delta=+1=s, so z<A automatically. The two-digit prefix has
    z=a b+1, v=a, w=b, t=1,
hence z=v w+1. The relation Dv=w+m z becomes
    v(D−m w)=w+m.                                     (4)
If m>=1 then D−m w is a positive integer. Thus m,w<D or at most D, and v<=w+m<=2D, so z=v w+1<=2D²+1. Accordingly whenever z>3D² we must have m=0, w=Dv and
    z=D v²+1.                                         (5)
Then L0=1 and (3) says 2 j≡v mod z. If also z²>2A, then 0<2j<z and 0<v<z, so 2j=v exactly. Thus
    A=j(z+2),  4D j²=z−1,  4F=(z−1)(z+2)²,
    T=(z+3)/4.                                       (6)
The last identity follows by expanding 4(F+1)=(z−1)(z+2)²+4=z²(z+3). Since z odd, T integer as already known. Define the explicit smaller positive integer-order unit
    eta=(z+1)/2 + v sqrt(DT).
Its norm is one because (z+1)²−4=(z−1)(z+3)=4 D T v². Its trace is z+1, and the trace of eta³ is (z+1)^3−3(z+1)=(z−1)(z+2)^2+2=4F+2, exactly the trace of beta. Since both positive >1 with norm one, beta=eta³. In particular beta is NOT primitive. If its canonical length is6 then the integer-order fundamental period must be2 and beta the third power of that fundamental unit.

Therefore on ANY primitive canonical row with positive sign and canonical length6,
    z <= max(3D², sqrt(2A)).
For sufficiently large n the second term dominates, giving z<=sqrt(2A). Equivalently no actual positive period-six primitive row can have full rough square erasure z>F^(1/4+epsilon) for fixed epsilon>0, since A<=sqrt F. This is not an assertion that low period occurs often.

Even without primitivity input, a violation for canonical length6 forces the EXACT cubic factorial equation (6). The named Bui–Pratt–Zaharescu Thm 1.1 on polynomial values equal to a fixed multiple of n! gives O_c(X^(33/34)) such rows on n∈[X,2X], by applying it to c(z−1)(z+2)^2=4 n!. Alternatively, using Ma's named pointwise odd-valuation log-mass asymptotic for factorials, the excluded cubic branch is impossible on every sufficiently large row: odd-valuation primes of 4F can only occur in z−1 since (z+2)^2 is a square, so their weighted log mass is <=log(z−1)=(1/3+o(1))log F; after the fixed normalization by c and 4 the named Ma estimate gives (1/2+o(1))log F instead. These preprint inputs are separate from the elementary conditional-on-primitivity result.

## 2. Negative canonical length EIGHT

For s=−1 and canonical length8, k=4, delta=−1=s, again z<A automatically. The three-digit prefix M(a)M(b)M(d), a,b,d>=1, has
    z=abd+a+d,  v=ab+1,  w=bd+1,  t=b.
If m>=1, the equation w=Dv−m z becomes
    l(ab+1)=bd+m a+1,     l=D−m d>=1.                 (7)
In particular m,d,l<=D. Rearrange in two ways:
    a(l b−m)=b d+1−l,
    b(l a−d)=m a+1−l.                                (8)
Neither coefficient on the left can vanish: if l b=m and the first right vanishes then b d+1=l, so D=m d+l=l(bd+1)=l². If l a=d and the second right vanishes then ma+1=l, so again D=l(ma+1)=l². Both contradict squarefree D>1.

If a<=2D, the second relation in (8) bounds b by |ma+1−l|<=2D²+D<=3D². If a>2D, then l a−d>a/2 and the same relation bounds b<=2D; then the first nonzero coefficient bounds a<=|bd+1−l|<=3D². In either case ab<=6D³ and a,d<=3D²,D, giving z=abd+a+d<=10D⁴ for D>=2. Therefore if z>10D⁴ necessarily m=0. Then w=Dv, and bd+1=D(ab+1) gives
    b(d−D a)=D−1,   1<=t=b<=D−1.
Also (1) implies D v²−1=z t, hence v²=(z t+1)/D<z+1. Now (3) says
    2j+t v≡0 mod z.
For z>10D⁴ we have t v<=D sqrt(z+1)<z/2. If in addition z²>4A then j<A/z<z/4, so 0<2j+t v<z, contradiction. Thus on every such row (NO primitivity hypothesis),
    z <= max(10D⁴, 2sqrt A).
For all sufficiently large n the second term dominates. Consequently negative canonical length8 cannot have z>F^(1/4+epsilon) for any fixed epsilon>0. When beta primitive this applies directly to minimal period8.

## 3. Scope and exact sizes

These results improve the existing period exclusion significantly in the restricted large-erasure/short-length sector: the elementary continuant size bound alone only forces z^k <=(C D A)^(k−1), which permits z roughly A^(2/3) at k=3 and A^(3/4) at k=4. Here actual midpoint congruences force the much smaller scale sqrt A, or the explicit cubic nonprimitive exception. They apply to FULL square erasure z, not necessarily to a chosen p alone. In particular when p^e|z and p^e>F^(1/4+epsilon), the indicated short canonical lengths are impossible (positive outside the cubic exception, negative unconditionally). Generic actual squareowners may have longer periods; nothing here forces any row into the excluded period sectors.

## 4. Exact nonrecurrence of the large full erasure in positive canonical length six

The decisive identity (5) has another direct actual consequence without primitivity or any named preprint input. Suppose two positive signed rows n<m both have canonical length6 and the SAME full square erasure z, with
    z>3 max(D_n,D_m)^2.
Then (5) applies at each row, so
    z−1=D_n v_n²=D_m v_m².
The unique squarefree kernel of z−1 is therefore both D_n and D_m. Thus m!/n!=(A_m/A_n)^2 is a square. This is impossible for m−n>=2 by the classical Erdős–Selfridge theorem for consecutive products. For lag1 the ordinary actual common p² transfer already forbids the pair: choose ANY prime p|z, exterior to both n,m, then p² divides both normalized F_i+1, so p² divides m!/n!−1=m−1, impossible p>m. Hence no two such rows exist.

In particular in the actual sector where the chosen full erasure consists of a single prime power z=p^e and z>3D_i², the SAME prime with the SAME square-erasure depth e cannot recur in two positive canonical-length-six rows satisfying that height threshold. This is exact nonrecurrence of a full erasure (or a lone repeated prime at fixed depth), considerably stronger than a gap bound in that narrow structural sector, but it is not an exclusion of an isolated p owner. If the prime occurs alongside other repeated factors so that the two full erasures differ, no such conclusion is asserted.
