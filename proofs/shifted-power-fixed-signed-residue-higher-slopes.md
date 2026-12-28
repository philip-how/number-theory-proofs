# Actual signed-residue square-owner lower slopes 32/5 and 13/2

28 December 2026. Unconditional partial result, independently checked algebraically. For fixed coprime integers b≥2 and a≥1, and fixed ε,σ∈{+1,−1}, suppose D=k b^m+σ>0, k a positive integer, and D² divides b^n+εa. Along any family with m→∞, liminf n/m≥32/5; for prime-power b the stronger liminf n/m≥13/2 holds. The latter may be proved at maximal m (for the specified residue sign), since smaller m inherit the bound. These are ineffective asymptotic thresholds. Both residue signs are included, extending the positive-residue results to D=k b^m−1. No unconditional additive gap at 13/2 for negative residue is asserted.

Inputs are the earlier [signed sixth bound](shifted-power-fixed-signed-residue-sixth-bound.md), the exact carry computations and classical Ridout theorem in the [higher-slope proof](fermat-pointwise-dyadic-owner-fortyfive-sevenths-bound.md), and Siegel's finiteness theorem for integral points on a fixed nonsingular genus-one affine curve. No moving-target theorem is invoked. This is a restriction on deep residue classes for genuine square divisors, not a result excluding generic singleton owners or resolving Erdős #1102. No historical priority claim.

Fix coprime b>=2,a>=1, ε in {+1,-1} shift sign, σ in {+1,-1} residue sign, X=b^m, D=kX+σ=σ(1+κX) with κ=σk. Put Q0=ε Q/a for Q=(b^n+εa)/D² positive integer. Then exact normalized equation
 (1+κX)^2 Q0=1+T, T=ε b^n/a.
All carries lie in rationals with fixed bounded denominators (powers of a and the fixed bounded negative offset j=n−6m). The earlier signed sixth bound supplies j bounded below, so n>=5m eventually. Assume n<=(6+eta)m, eta<1/2; |T|=O(X^(6+eta)), and all inverse residues in Z[1/a] valid. The Q0 sign is ε and magnitude ≫_a X (the signed sixth proof excludes Q=a for positive shift and gives Q>=X−a for negative shift).

Take subsequence k=oX or k>=epsilon X. The proof deliberately allows signed carries and hence covers all four combinations uniformly.

## 1. k=oX

Write Q0=1−2κX+tX² with t in fixed denominator lattice. If t=0, T=−κ²X²(3+2κX); after scaling by a, |3+2κX| must be b-smooth, impossible for large X (only possible common prime with b is 3, exact valuation 1 for large m if 3|b). Thus t!=0, its sign ε, |t|>=1/a, and |Q0|≫|t|X² since k=oX. Hence k²|t|=O_a(X^(2+eta)).

### 1a. 3k²<X/(2a)

Inverse residue mod X³ gives Q0=R+wX³, R=1−2κX+3k²X² positive and less than (1/2+o(1))X³/a. If w=0 exact T=κ³X³(4+3κX), impossible because |4+3κX| cannot be b-smooth (only possible prime2 with valuation2). Thus w!=0, sign w=ε, |Q0|≫|w|X³ and k²|w|=O(X^(1+eta)).

Exact carries from the product:
 A1 X=4κ³+w,
 e1 X=4A1+5κw,
 20(ε b^j/a)X=5e1−A1κ+4κ e1 X.
Indeed T=(4κ³+w)X³+(3κ⁴+2κw)X⁴+κ²wX⁵, so these are the same exact small-carry identities as +1 with signed κ,w.

If e1=0, substitution gives 16κ³+w(4+5κX)=0. Since w rational with denominator at most a, |4+5κX| divides 16a k³; but gcd(k³,4+5κX)<=64, impossible as X grows. Thus e1!=0. Also A1=O(sqrt X)+O(X^eta/k²)=oX, so |κw|≫X by e1's fixed denominator. The product size gives k=O(X^eta), and |κ A1|=O(X^(4eta−1))+O(X^eta/k)=oX for eta<1/2. Similarly e1=oX. The last exact identity then forces 5e1−A1κ=0 (fixed bounded denominator multiple of X). Combining the first two identities gives
                         6κw=κ^4−5A1.
Since |κw|≫X and A1=oX, RHS is eventually positive, and κw>0, so σ=ε. Also k^4≫X and |w|≫k³.

If 4k³<X/(2a), the inverse residue mod X⁴ is R−4κ³X³, whose sign is opposite κ=sign Q0, and absolute magnitude <(1/2+o(1))X⁴/a. Thus |Q0|≫X⁴ and k²=O(X^eta). Square divisibility after multiplication by κ^6 gives D² dividing b^j(1−6(1+κX))+ε a κ^6 when j>=0 (clear fixed denominator if j<0). Its absolute magnitude is o(D²), hence equality. This forces a k⁶ = b^j |6κX+5| in same-sign branch (or a b^(−j) k⁶=|6κX+5| if j<0). The factor |6κX+5| has gcd with k and b supported only at5, and consequently can have only bounded exponent at all primes as in earlier fixed-shift support proof (if k divisible25 or b divisible5, valuation5=1; otherwise <=v5(a)+6; other primes confined to fixed a and fixed denominator). Impossible for X large.

Hence remaining 4k³>=X/(2a); then k≫X^(1/3), |w|≫k³ as above, and N≫k^5 X^5≫X^(20/3), contradiction eta<1/2. All signs handled.

### 1b. 3k²>=X/(2a)

Put z=t/X, A=(3κ²−t)/X, c=(4κt−3A)/X, d=(2Aκ−t²−c)/X, B=3ε b^j/a. The full normalized product gives exact carries
 At−d=BX,
 L=8A²−3ct−12dκ,
 2Aκ+t²+17c=(17B−L)X²,
 z²−U=−(2Aκ+17c)/X²,
 z²+Az−B=(2Aκ−c)/X²,
 Az−(B−U)=(4Aκ+16c)/X²,
 U=17B−L.
These identities are polynomial and remain exact for signed κ,t and normalized rational variables, by direct polynomial expansion. A=0 implies t=3κ²>0 and T=κ³X³(4+3κX), forbidden by the same prime support. Thus A!=0 with fixed positive denominator gap.

**t=oX.** If κ=+k then A>constant>0 and c=o(k); hence 2Aκ+t²+17c>0 and o(X²), impossible since U fixed denominator. If κ=−k, the left is still o(X²) so U=0 exactly but no positivity. Here apply new fixed elliptic identity: substituting A X=3k²−t and c X=−4kt−3A yields
 X²t²−6Xk³−66Xkt−153k²+51t=0.
With x=6kX,y=6X(tX−33k)+153, this is exactly
 y²=x³+1242x²−10098x+23409.
Cubic discriminant −23279888760723!=0; symbolic residual factorization checked. x integer→infty, y denominator dividing fixed a. Multiply by a² and apply classical Siegel integral-points finiteness to fixed genus-one affine curve, contradiction. The identity and nonzero discriminant can be checked directly by expansion.

**|t|>=epsilon X on a subsequence.** Then |z|,|A|=O(X^eta), k=O(X^((1+eta)/2)), |c|=O(X^(1/2+eta))=oX by coupling. Put S=B−U and r=(4Aκ+16c)/X; exact At=SX+r shows r has fixed bounded denominator. Multiplying cX=4κt−3A by A gives
 4κr−3A²=X(Ac−4κ S).
Left side O(X^(2eta))=o(X) since |A| k²/X=O(X^(2eta)) and kc/X=O(X^eta); fixed denominator forces equality 4κr=3A². Substituting r and 3κ²/X=A+z yields
                 7A²+272Az+256z²=576Aκ/X².
Divide by A², |A| bounded below; RHS→0. Thus z/A approaches one of the two real roots (−17±3sqrt29)/32, both negative, neither −1 nor zero. Hence |A|,|z| comparable and k²/X=(A+z)/3 comparable to |A|. Since k²|t|=O(X^(2+eta)), we obtain |A|,|z|=O(X^(eta/2)), k=O(X^(1/2+eta/4)), |c|=O(X^(1/2+3eta/4)).
Therefore |z²−U|, |Az−(B−U)|=O(X^(−3/2+3eta/4)), and resultant (B−U)^2−A²U=O(X^(−3/2+7eta/4))=o(1), fixed denominator forces zero. Rational r0=(B−U)/A has bounded denominator since r0²=U; exact z−r0 estimate ≤4k/X²+16|c|/(|A|X²)=o(1/X) forces z=r0. Then z²+Az=B. The full actual equality gives 2κ(t−κ²)=A, impossible since |A|=O(X^(eta/2))=o(k) and a nonzero t−κ² has fixed denominator gap. This closes all small/middle cases.

## 2. k>=epsilon X

Write Q0=1+wX+vX² with signed digits w,v of sign ε or zero; choose w in [0,X) when ε=+ and (−X,0] when ε=−, w in fixed denominator lattice, v integer (or any fixed-lattice decomposition). For large Q0 sign, v has same sign. If v=0 then w!=0. Inverse mod X² gives 2κ+w=cX with c fixed denominator. Here c may signed; if |c| large it has sign κ.

If v!=0 then |c|² |v|=O(X^eta) from actual size, since |c|X=O(k) for k>=epsilon X, |Q0|≫|v|X² (w,v sign aligned). If v=0, |c|² |w|=O(X^(1+eta)). Should |c|>=X^theta on an unbounded subsequence with theta>eta, then |cw|,|w|,|c|=o(X). Exact first carries 3w²=4c+dX and X|(10cw−3d) (fixed denominators) give equality since d=oX. But |d|<= (3w²+4|c|)/X, so
 10|c||w|<=9w²/X+12|c|/X.
As |w|>=1/a, this forces |c|<=O(|w|/X)=o(1), contradiction. Hence |c|,|v|=O(X^theta).

Choose theta>eta with theta<2/5 general b, theta<1/2 prime-power b. Let z=w/X (signed bounded), 
 f(T)=(c-T)^2(v+T)−4ε b^j/a,
 g(T)=9T²−(10c−8v)T+E.
The same exact polynomial expansion and normalized first carries yield g(z)=12(c+v)/X² and f(z)=O(X^(−2+2theta)), E=O(X^theta), all rational denominators fixed. Direct remainder 81(f mod g)=P T+R, where P=c²−88cv−8v²−9E and R=81(c²v−4ε b^j/a)+E(8c−v), as in the +1 proof; size O(X^(−2+2theta))=o(1/X) implies Pz+R=0 exactly.

If C=c+v=0 then g(z)=0; the rational root z has bounded denominator (leading9, coefficients fixed-denominator). Since f(z) is o(1) with bounded denominator, f(z)=0. If c=v=0, Q0=1−2κX, forbidden by the exceptional support factor. Otherwise |c|²|v|=|c|³=O(X^eta) and the full normalized equality can be written
 [(c-z)X²+2]^2 [(v+z)X²+1]=4ε b^j X^6/a+4.
The polynomial difference has fixed denominator and coefficient magnitudes O(X^eta), eta<1; a nonzero highest term dominates. Hence exact formal identity, impossible squarefree RHS because |c-z|=2k/X>=2epsilon. Thus C!=0.

If P!=0, denominator of rational z is O(X^(2theta)); exact g(z)!=0 with magnitude O(X^(−2+theta)) gives contradiction for theta<2/5. For prime-power b and maximal m, k not divisible b, w≡−2κ mod X in fixed a-denominator lattice; gcd(a,b)=1 gives v_ell(w)=v_ell(2k)<=e−1+v_ell(2), so reduced z denominator ≫X. This contradicts theta<1/2.

Thus P=R=0, g|f. If g splits with distinct rational roots, bounded denominators and separation plus tiny nonzero g(z) force z to equal a root, impossible. If double root r, then g(z)=9(z-r)^2, so C>0. Delta=w-rX has delta²=4C/3 and bounded denominator, |delta|=O(X^(theta/2)), |r| bounded. Substitution gives fixed-degree polynomial difference
 [(c-r)X²−delta X+2]^2 [(v+r)X²+delta X+1]−4ε b^j X^6/a−4=0.
If v!=0, |c|=O(X^(eta/2)), product coefficients O(X^(2theta))=oX; if v=0 then r=5c/9 bounded, so c,delta bounded. Since |c-r|>=epsilon eventually, leading polynomial nonconstant. Nonzero formal difference has dominating highest monomial, contradiction to squarefree binomial.

If g irreducible, P=0 gives discriminant 96(c+v)^2 and fixed sqrt6 roots, separated by constant times |C| (nonzero fixed denominator). Exact g(z) implies distance to one root O(X^-2), so raw rational [9w−(5c−4v)X]/[2(c+v)X] approximates fixed ±sqrt6. Multiply numerator/denom by fixed factor to clear a lattice, raw denominator still has X factor and magnitude H=O(X^(1+theta)); cancellation G leaves S-part >=X/G. Classical fixed-target Ridout with epsilon0 chosen (2+epsilon0)(1+theta)<3 gives lower exponent >−2, contradiction.

All cases exhausted. This proves the intended liminf32/5 general,13/2 prime-power for signed shifts and negative residue as well. The estimates establish precisely the stated limiting slopes; no additive gap at 13/2 for D− is claimed.
