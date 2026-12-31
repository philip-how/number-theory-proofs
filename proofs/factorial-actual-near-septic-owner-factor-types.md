# Near-septic factorial square owners: all no-linear factor types excluded

07:30 pass. Partial complement to the monic growing-offset irreducibility theorem. Fix signed squarefree c≠0 and consider actual n!+c=p²(p⁵+b), p>n, |b|≤n^κ for sufficiently small fixed κ. Put G=T⁷+bT²−c. Irreducible G is excluded by the uniform derangement-prime argument already pinned. We prove that ALL reducible no-linear factor types are likewise excluded; a linear times irreducible sextic is also excluded. The only remaining algebraic case is one linear times two irreducible cubics. Thus b is then one of the two fixed offsets c±1. We do not claim the remaining case is impossible.

The polynomial is squarefree: if b=0 then G and its derivative have no common root since c≠0. If b≠0, a common root α≠0 would satisfy α⁵=−2b/7 and α²=7c/(5b), hence α is rational by dividing α⁵ by (α²)². Rational roots are integers r=±1 because r²(r⁵+b)=c and c is squarefree; then b=c−r and G'(r)=5+2cr≠0. At most one linear factor is possible.

## 1. Quadratic divisor forces a unique explicit factor type

Suppose Q=T²+uT+v is an irreducible monic quadratic divisor, u,v integers, v≠0. Reduce T⁷ modulo Q using T²=−uT−v. Its remainder has T coefficient A=u⁶−5u⁴v+6u²v²−v³ and constant B=u⁵v−4u³v²+3uv³. The two identities A=b u, B=bv+c imply u≠0, u|v³, and
    c u=uB−vA=v²(u⁴−3u²v+v²).
Also v|c and is squarefree because c is squarefree. At every q|v, this identity first forces q|u. Write u=v k, k≠0. Then
    c k=v³(v²k⁴−3v k²+1).
For q|v the bracket is a unit, so v_q(k)=2. Since u|v³, k has no other prime divisors. Thus k=ε v², ε=±1, u=ε v³. With t=v⁵ we obtain
    c=ε v(t²−3t+1),     b=ε(t³−5t²+6t−1),
    Δ₂=disc(Q)=v(t−4).
The value |c| determines v uniquely: for |v|=1 the positive and negative choices give respectively 1 and5, and for integers j≥2 the two values j¹¹−3j⁶+j and j¹¹+3j⁶+j strictly interlace between successive j. Indeed the increment of j¹¹ is ≥11j¹⁰, which exceeds 3((j+1)⁶+j⁶) for j≥2 by (j+1)/j≤3/2. Therefore ε is fixed by c too, so there is at most one quadratic divisor. Since G is squarefree, the no-linear case 2+2+3 is impossible. Nor can a quadratic coexist with a linear root: b−c=ε[t³−5t²+6t−1−v(t²−3t+1)] has absolute value 2 or8 when v=±1, and >1 when |v|≥2 (|t|≥32 and |v|≤|t|/16, so the leading cubic term dominates all indicated lower terms). It cannot equal ±1 as required by a linear root. Therefore G must factor quadratic×irreducible quintic.

## 2. Quadratic×quintic admits a simultaneous derangement

The standard discriminant computation from G'=T(7T⁵+2b) gives
    Δ_G=c(4·5⁵ b⁷−7⁷ c⁵).
Here gcd(c,b)=1 for ANY reducible monic G of this trinomial shape with squarefree c: if q|b,c, reduction G modq is T⁷, so each proper monic factor reduces to a positive power of T. Their constants would both be q-divisible, contradicting q²∤c.

When |v|≥2, F=t²−3t+1 is squarefree, odd and >5, so it has a prime q∤10. Such q divides c and does not divide v or Δ₂=v(t−4) (F(4)=5). As gcd(c,b)=1, v_q(Δ_G)=1 from the displayed formula. The factor-discriminant identity Δ_G=Δ₂ Δ₅ Res(Q,H)² then gives an odd valuation also in quintic discriminant Δ₅. Thus both Δ_G and Δ₅ are nonsquares. For v=1 one checks Δ_G=−836043, Δ₂=−3, and their quotient 278681 lies strictly between 527² and528², hence again both nonsquare. For v=−1, Δ_G=5⁶(4·13⁷−7⁷), Δ₂=5; the bracket N=250170525 is congruent3 mod7 (nonresidue) and v_5(N)=2, so Δ_G and Δ_G/5 are nonsquares. Signs ε do not change these discriminants.

Thus the irreducible quintic factor's transitive group contains odd permutations. Such a subgroup of S5 is either S5 or F20: its Sylow5 count is 1 or6 since S5 has six. If1, the group is in the normalizer C5⋊C4 and any odd element projects to a generator of C4, so it is F20; if6 it contains all 5-cycles, which generate A5, and any odd element gives S5. Both groups have a unique quadratic quotient (S5 sign; for F20 the commutator is C5 and the quotient cyclic4). Hence the quintic splitting field has exactly one quadratic subfield, its discriminant field. The nonsquare product Δ_G means this differs from the quadratic factor field (since Δ_G=Δ₂ Δ₅ times a square). Their compositum has product Galois group, in which an element can be inert on the quadratic factor and a 5-cycle on the quintic simultaneously. Chebotarev supplies a good no-root prime q≤n, contradicting n!=G(p). The b inventory is finite for fixed c by §1, so fixed-field Chebotarev suffices.

## 3. Cubic×quartic: nonsquare total discriminant gives simultaneous derangements

Now assume G has no linear or quadratic factors, so if reducible it factors irreducible cubic×irreducible quartic. If |c| has a prime q∤10 then gcd(b,c)=1 above gives v_q(Δ_G)=1. We claim a nonsquare Δ_G suffices for a simultaneous derangement in the two root actions.

The cubic group is C3 or S3, and the transitive quartic group is one of C4,V4,D4,A4,S4 (the usual elementary classification of transitive subgroups of S4). The compositum group is the fibre product over the Galois intersection, whose Galois group is a common quotient of both. If intersection trivial, any two derangements can be combined. A common C2 quotient is possible only for S3 on the cubic side; choose a 3-cycle there, mapping to identity, and a derangement in the kernel of the quartic's C2 quotient: a double transposition in S4, central half-turn in D4 or C4, or the kernel's nonidentity element in regular V4. All these are derangements. If the common quotient is S3, the quartic must be S4 via quotient by V4, and the shared quadratic sign subfield forces the two polynomial discriminants to have equal squareclasses, hence Δ_G square. If common quotient C3, the cubic is C3 and quartic is A4 via quotient by V4; both discriminate square, again Δ_G square. These are all possibilities for a Galois quotient of C3 or S3. Therefore Δ_G nonsquare ensures the claimed simultaneous derangement. Fixed-field Chebotarev applies because the argument concerns any fixed b, but one should use uniform polynomial-discriminant Chebotarev as in the near-quintic note for the entire growing b range; the degree of the compositum is bounded and its discriminant polynomial in b.

It remains to handle c=±1,±2,±5,±10. The following small exhaustive factor-coefficient check shows no cubic×quartic factorization WITHOUT a linear factor for these c. Write
    cubic=T³+uT²+vT+w,
    quartic=T⁴−uT³+(u²−v)T²+C T+D.
The missing T³,T coefficients give
    C=−u³+2uv−w,    D=u⁴−3u²v+v²+2uw,
    vD+wC=0,    wD=−c.
Since gcd(w,D)=1, v=w k with integer k. Thus k(D+2uw)=u³+w. Eliminating k yields the sextic
    F(u)=(u⁴+2uw−D)(D+2uw)²
           −3u²w(u³+w)(D+2uw)+w²(u³+w)²=0.
It has leading coefficient −w² and constant w⁴−D³. For each signed integer divisor w of c put D=−c/w. Enumerate u=0 if F(0)=0; remove all factors of u from F and enumerate signed divisors of its resulting nonzero constant term for all other integer roots. Retain only roots F(u)=0. If B=D+2uw≠0, take k=(u³+w)/B when integral and check both coefficient equations. If B=0, original equations require u³+w=0, forcing |w|=1,u=−w,D=2 by coprimality; then the equation for D is k²−3wk−3=0 with discriminant21, no integer k. For each retained u,k set v=w k and calculate b=uD+vC+w(u²−v). This exact finite algorithm returns only:
    c=1,b=2: (u,v,w)=(-1,0,1) or (0,1,-1);
    c=−1,b=−2: the sign-transformed triples (1,0,-1) or (0,1,1).
No candidates for c=±2,±5,±10. In both surviving rows G has the rational root −1 or +1 respectively, so is outside this no-linear case. The finite enumeration uses signed divisors of the nonzero constant term only, not an empirical bounded u search. A standalone integer-arithmetic checker follows.

```python
from sympy import symbols, Poly
from sympy import divisors
u = symbols('u')
out=[]
for c in (1,-1,2,-2,5,-5,10,-10):
    for w0 in divisors(abs(c)):
        for w in (w0,-w0):
            D=-c//w
            A=u**3+w; B=D+2*u*w
            F=Poly((u**4+2*u*w-D)*B**2-3*u**2*w*A*B+w**2*A**2,u)
            R=F; cand=set()
            while R.eval(0)==0:
                cand.add(0)
                R=R.exquo(Poly(u,u))
            for d in divisors(abs(int(R.eval(0)))):
                cand.update((d,-d))
            for j in cand:
                if F.eval(j)!=0: continue
                aa=j**3+w; bb=D+2*j*w
                if bb==0: continue # denominator-degenerate case ruled out algebraically
                if aa%bb: continue
                k=aa//bb; v=w*k; C=-j**3+2*j*v-w
                if v*D+w*C or D!=j**4-3*j*j*v+v*v+2*j*w: continue
                b=j*D+v*C+w*(j*j-v)
                out.append((c,b,j,v,w))
assert sorted(out)==sorted([(1,2,-1,0,1),(1,2,0,1,-1),(-1,-2,1,0,-1),(-1,-2,0,1,1)])
```

## 4. Remaining genuine linear+3+3 case

If G has its one simple rational root ±1, then b=c∓1 is fixed. No quadratic divisor can coexist by §1. Its remaining sextic therefore is either irreducible or irreducible cubic×cubic. For irreducible sextic, derangement fraction ≥1/6 by Burnside's ordered-pair argument, and exclusive inertia allocates >1/7 of all factorial log mass to the linear factor, impossible because log p=(1/7+o(1))log n!. This still leaves two irreducible cubics. There is a real obstruction to the elementary valuation-capacity method here: c=−1,b=−2 gives
    T⁷−2T²+1=(T−1)(T³+T²−1)(T³+T+1).
The two irreducible cubics have nonsquare distinct quadratic discriminants −23,−31, hence S3 splitting fields with trivial intersection. Their simultaneous derangement density is 1/9, less than the degree fraction 1/7 of the linear factor. Thus the preceding allocation argument does not close this type. This is a genuine remaining case, not claimed solved. The named fixed-shift radical deficit abc tier would separately exclude actual prime square owners in this near-septic height sector, but is not used for these unconditional factor-type exclusions.


# Exact classification of the remaining monic near-septic linear×cubic×cubic factorization

07:50 pass. This completes the coefficient classification in the earlier near-septic factor-type note. For fixed squarefree nonzero c, G=T⁷+bT²−c can factor as one rational linear factor times two monic irreducible cubics ONLY when c=−1,b=−2 or its sign-reflection c=1,b=2. The factorization for c=−1 is
    T⁷−2T²+1=(T−1)(T³+T²−1)(T³+T+1).
Together with the independently audited other factor types (subject to their scope), this reduces actual n!+c=p²(p⁵+b), |b|≤n^κ, to those two fixed c,b pairs. Neither pair is claimed pointwise excluded here. For fixed |c|>1 no offset is left.

By replacing T with −T and multiplying the polynomial by −1 if needed, assume the rational root is +1, so b=c−1. Then
    G/(T−1)=T⁶+T⁵+T⁴+T³+T²+cT+c.
Suppose the quotient factors
    (T³+A T²+B T+U)(T³+(1−A)T²+E T+V)
with integers A,B,E,U,V. We only need monic factorization and do not use cubic irreducibility in the coefficient analysis. Since UV=c is signed squarefree, U,V are nonzero coprime integers. The T coefficient requires B V+E U=UV. Thus U|B,V|E, write B=Uk, E=V(1−k) for integer k.

Set odd integers x=2A−1, y=2k−1, and s=U+V,t=U−V, S=(x²+3)/2. Matching coefficients T⁴,T³,T² respectively gives
    s+y t=S,
    (5−xy)s+(y−x)t=4,
    8(s−x t)+(1−y²)(s²−t²)=16.                       (1)
For example the T⁴ equation is A(1−A)+Uk+V(1−k)=1, and the T² equation is A V+(1−A)U+UV k(1−k)=1; these transform exactly as stated. Interchanging the two cubic factors sends (x,y,t) to (−x,−y,−t), preserving s, so assume y≥1.

## 1. Solve y=1

Here (1) gives s+t=S and s−x t=2, hence (x+1)t=(x²−1)/2. If x≠−1, then t=(x−1)/2. The middle equation becomes (5−x)S−4t=4, giving
    x³−5x²+7x−11=0.
No integer root: the only possible signed divisors of11 are ±1,±11, none vanishes. If x=−1 then S=2, the middle equation gives t=2,s=0, hence U=1,V=−1,c=−1. We have A=0,k=1, B=1,E=0, giving the cubics T³+T+1 and T³+T²−1 as claimed.

## 2. Prove a finite universal bound for y≥3

Eliminate s from the first two equations. Define D=x(y²−1)−4y, which is nonzero for odd x and odd y≥3: D=0 would give x=4y/(y²−1); at y=3 this is 3/2, and for y≥5 it is strictly between0 and1. Then
    t=[4−(5−xy) S]/D,
    s=[S(y−x)−4y]/D.
We first show |x|≤99. Suppose X=|x|≥100. Since y≥3,
    (7/8)X y² < |D| < (21/20)X y²
(the lower follows from 1−1/9−4/300>7/8, the upper from 1+4/300<21/20).
Also S=(X²+3)/2≥5000. The t numerator magnitude lies between 0.98 S X y and 1.02 S X y by the triangle inequality, so
    0.9 S/y ≤ |t| ≤ 1.2 S/y.
The displayed formulas give
    |s|/|t| ≤ [(1+4/S)/X+1/y]/0.98 < 1/2.
Consequently the left side of the last equation in (1) is at least
    −8(X+1/2)|t|+(y²−1)(t²−s²)
    ≥−3.2(X+1/2)S+0.54 S².
This exceeds16 when X≥100, since S≥50X. Contradiction.

It remains |x|≤99. If y≥10, then |D|≥|x|y²(1−1/100−4/10)≥(1/2)|x|y², and the t numerator is bounded above by 2S|x|y. Thus |t|≤4S/y. The integer t is nonzero for y≥3: if U=V, coprimality forces U=V=±1; s=S>0 then s=S=2,x²=1, and the last equation in (1) gives y²=1, contradiction. Therefore y≤4S for y≥10, and universally y≤max(9,4S)≤19608. This universal finite bound is independent of c.

## 3. Exact finite integer checker

The remaining odd integer pairs −99≤x≤99, 3≤y≤max(9,4S) give no solution. The following pure integer checker uses the exact rational formulas for s,t and all divisibility/parity conditions needed for U,V; it even tests a larger set without requiring coprimality or squarefree UV. It returns no candidates (independently mirrored in JavaScript BigInt during this pass).

```python
out=[]
for x in range(-99,100,2):
    S=(x*x+3)//2
    for y in range(3,max(9,4*S)+1,2):
        D=x*(y*y-1)-4*y
        assert D!=0
        N=4-(5-x*y)*S
        if N%D: continue
        t=N//D
        s=S-y*t
        if (s+t)%2: continue
        U=(s+t)//2; V=(s-t)//2
        if U==0 or V==0: continue
        if 8*(s-x*t)+(1-y*y)*(s*s-t*t)!=16: continue
        out.append((x,y,U,V))
assert out==[]
```

Thus y=1's unique solution after symmetry is the only one. Reversing the sign reflection if the original root was −1 sends c→−c and b→−b, yielding the second pair c=1,b=2. Both cubics of the displayed surviving c=−1 factorization are irreducible by the rational root test and have S3 splitting fields with distinct sign discriminants −23,−31; this explains why the earlier valuation-capacity approach did not exclude the actual rows.

## Actual-owner consequences

Combine the complete factor-type classification with the previously pinned uniform moving-offset derangement exclusion. For any fixed squarefree c with |c|>1, all sufficiently large n have no actual exterior owner p² with cofactor p⁵+b, |b|≤n^κ. For c=±1, only the single offset b=2c survives the algebraic method. A separate simultaneous Wilson-offset derangement argument for a finite fixed polynomial menu supplies ≫X/log X rows clearing that single remaining profile, and hence the entire growing b sector, but not all rows. Neither statement addresses arbitrary square-owner cofactors.


The [simultaneous Wilson menu theorem](factorial-finite-polynomial-menu-wilson-tame-derangement.md) moreover excludes both residual fixed offsets on ≫X/log X common rows in every arithmetic progression, while all other offsets satisfying this theorem are excluded pointwise. This does not settle the two residual profiles pointwise.
