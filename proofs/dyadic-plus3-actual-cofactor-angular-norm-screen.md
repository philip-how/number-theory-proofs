# Actual dyadic +3 cofactor angular norm screen (AI-assisted proof note, 27 Dec 2026)

This is a direct norm-equation restriction on genuine high ordinary square owners, not a generic squarefree assertion. The ordinary prime p and its actual quotient are used, with no sparse binary hypothesis, no local proxy/ray-class construction. It excludes a specified angular near-ray branch.

Fix X<n≤2X, ordinary p>X, p≥5, with p²|N=2^n+3. Put:
- n=2m: y=2^m, d=3, z=y+√(-3), norm N.
- n=2m+1: y=2^(m+1), d=6, z=y+√(-6), norm 2N.
Then p≤√N≤y+1, and there is an actual integral divisor ρ of z in O_{Q(√(-d))} with norm p² and the form
    ρ=C+D√(-d),   C=r a²−q b², D=2ab,
    p=r a²+q b², rq=d,
where a,b∈Z and the available (r,q) are (1,3) for d=3, (1,6) or (2,3) for d=6. Define Γ=z/ρ=u+v√(-d), u,v∈Z. This is the actual norm quotient, of norm (y²+d)/p² (twice N/p² on odd rows). Its coordinates are
    u=(y C+dD)/p², v=(C−yD)/p².
In particular |C|≤p, |D|≤p/√d, and Γ is unique up to the stated choices, which do not affect the following counting upper bounds.

## 1. Exact norm factor construction

The prime p is unramified and split in Q(√(-d)), since p|norm z and z has coefficient 1 on √(-d), excluding inert divisibility. More explicitly z and conjugate z differ by 2√(-d), a unit at p; so just one prime ideal 𝔭 above p divides z, and its valuation is at least 2. We construct a principal generator ρ of 𝔭².

For d=3 the Eisenstein ring is Euclidean (class number one). Any prime generator π of norm p can be represented by integer coordinates a+b√(-3): if its standard coordinates (a0+b0√(-3))/2 have both a0,b0 odd, multiply by one of the units (1±√(-3))/2, choosing sign so both new numerators a0∓3b0, ±a0+b0 are divisible by 4 (these divisibilities are equivalent because −3≡1 mod4). If both even there is nothing to do. Thus p=a²+3b² and ρ=π²=(a²−3b²)+2ab√(-3). Dividing z by ρ gives an algebraic integer with rational coordinate denominators odd (dividing p²), so its standard half-integral coordinates must in fact be integral.

For d=6, O=Z[√(-6)] has class number 2: Minkowski bound (2/π)√24<3.2 means each class represented by an ideal of norm ≤3. The ramified ideal 𝔞₂ above 2 is not principal (no integer a²+6b²=2), and 𝔞₂𝔞₃=(√(-6)), so the class group has exactly two classes. If 𝔭 is principal, square a generator a+b√(-6) of norm p, giving r=1,q=6. Otherwise 𝔭𝔞₂ is principal, say θ=2a+b√(-6) of norm 2p (rational coordinate even because 𝔞₂=(2,√(-6))). Then ρ=θ²/2=(2a²−3b²)+2ab√(-6) generates 𝔭² since 𝔞₂²=(2). This is r=2,q=3. Again Γ integral, and O has integer coordinates. The formulas follow by multiplying with conjugate ρ. Since p=r a²+q b² is an odd prime ≥5, gcd(a,b)=1 and both a,b nonzero unless p=2 or3; in particular C,D not both zero.

## 2. Ray screen and a direct neighboring norm equation

Let (s,t) be any nonzero integral pair. Say the actual cofactor satisfies the near-ray condition
    |s u+t v|≤ H y/p²,
with H≥0. Define
    L=sC−tD, M=d sD+tC, J=t²+d s²>0.
Then
    p²(su+tv)= y L+M,
and
    M²−J p²=−d L².                                         (1)
The second identity follows by expansion of M²+dL²=(t²+d s²)(C²+dD²), with C²+dD²=p². Consequently
    |L|≤ H+ (√d |s|+|t|) p/y≤ H+O_d(|s|+|t|).
For fixed rays and fixed H, this is a fixed finite integer menu for L with **no upper prime-height cap**.

The L=0 case gives at most finitely many p per ray. If s=0 then D=0, impossible p≥5. If s≠0 and J nonsquare, (1) makes M²=Jp² impossible. If J square, the original equation s(r a²−q b²)−2tab=0 gives the rational slopes
    a/b=(t±√J)/(rs).
There are at most two primitive integer directions, each with bounded norm p because gcd(a,b)=1 (b=0 excluded). Thus at most two primes per representation type and ray. For nonzero L and square J, (M−√J p)(M+√J p)=−dL² gives finitely many p, and O(τ(dL²)) choices (a fixed constant for signs).

For nonsquare J, let K=Q(√J), D0=sf(J), J=D0 f² with f positive integer. Put ξ=M+p√J>0. Equation (1) yields N_K ξ=−dL². For fixed J,L≠0, ξ lies in finitely many unit orbits ξ=ξ0 ε^k, k∈Z, where ε>1 is the positive norm-one fundamental unit (totally positive), splitting a possible norm-minus-one/sign orbit into at most two fixed choices. Indeed integral principal ideals (ξ) have norm dL², finitely many ideals, and generators differ by units. Their number of possible ideals is at most τ(dL²) in any quadratic field, from the local prime-ideal counts. Since ξ and its conjugate have norm fixed and |M|≤√J p,
    0<ξ≤2√J p,  |bar ξ|≤2√J p,
so |k|=O_{J,L,orbit}(log p+1). More precisely either ξ or |bar ξ| is comparable to p with fixed positive constants, and |k|→∞ as p→∞.

## 3. All-height integer-row density-one clearance of fixed rays

Fix a finite ray menu and fixed H. The nonzero nonsquare-J branch above gives finitely many fixed orbits. In each, put
    U=−2^n/3,  W=ξ/barξ=(ξ0/barξ0) ε^(2k).
These lie in a fixed finitely generated algebraic multiplicative group in K. Their rational norms are U² and 1; for n sufficiently large U²≠1. W is negative real, and n,p large exclude W=−1 (M=0 forces J p²=dL², a bounded p). Thus W is not torsion, and U,W are multiplicatively independent for all sufficiently large relevant pairs by taking the norm.

At every finite place ℘ above p outside the fixed primes dividing 3dLJ, ξ and barξ are units (fixed norm), and ξ−barξ=2p√J is divisible by p. Also U−1=−(2^n+3)/3 is divisible by p². Hence those places contribute ≥log p (or certainly a fixed positive multiple thereof) to the logarithmic gcd of U−1,W−1.

Apply the same primary Corvaja–Zannier Corollary 1 / equation (1.3), arXiv:math/0311030, as the previous fixed-algebraic-base screen. For any ε>0 and apart from finitely many independent pairs in that fixed group, the normalized total gcd is ≤ε max(h(U),h(W)). Consequently log p ≤C_{orbit,J,L} ε max(n,|k|+1). Finitely many exceptional pairs are excluded uniformly as n>X→∞ because U determines n. Actual p≤2^{X+1} for n≤2X, and |k|=O(logp+1), so max(n,|k|+1)=O(X). Sending ε→0 gives log p=o(X), and hence |k|=o(X), uniformly in the entire finite menu. Each fixed orbit index determines at most one positive p through the coefficient of √J. Thus only o(X) possible p. Since p ordinary and p>X, its period modulo p² is p·ord_p(2)>X and it owns at most one row in (X,2X]. This proves all-height density-one clearance on integer rows of the specified cofactor near-rays, both parities. Fixed positive whole-row p cutoffs not required.

## 4. Uniform moving ray/threshold count at finite height (including prime rows)

Let 1≤R,B,P be real cutoffs. Consider any primitive or nonprimitive integer ray (s,t) with max(|s|,|t|)≤R, nonzero, and |L|≤B for some actual ordinary square owner X<p≤P in (X,2X]. The number of owner-row pairs for **all** such rays is
    O(R² B log²(2B) log(2RP)),                           (2)
with absolute constants (the three fixed representation types only multiply a constant). For fixed nonzero L, J nonsquare, #ideals of norm dL²≤τ(dL²) uniformly. Each unit orbit has O(log(2RP)) possibilities with |ξ|,|barξ|≤2√J P≪RP, because nonzero norm ≥1 gives reciprocal lower bound and the positive unit log gap in every real quadratic field is at least a fixed absolute constant (a positive real integral unit >1 has conjugate ± reciprocal, integer trace; smallest possible such unit is ≥(1+√5)/2). This works even when K varies. Square J count ≤O(τ(dL²)), and L=0 constant per ray as above. Summing |L|≤B uses τ(dL²)≤τ(d)τ(L²)≤τ(d)τ_3(L) and Σ_{L≤B}τ_3(L)≪B log²(2B) by elementary divisor summation. Multiply by O(R²) rays and ordinary unique-owner property, proving (2). There is no primality distribution assumption.

For actual ray threshold |su+tv|≤H y/p² choose B=ceil(H+C R P/y_min)+1, where y_min≥2^{X/2} and C absolute accounting for d≤6. In particular for polynomial P=X^A, R=X^ρ, H=X^η with fixed finite A≥1, ρ,η≥0 and 2ρ+η<1, (2) is o(X/log X). Thus density-one even relative to prime exponent rows (odd n for large X) excludes every such owner in the specified prime-height band and moving near-ray menu. For fixed R,H (or fixed finite rays), the elementary count also covers up to log P=o(X/log X), provided RP/y_min negligible (automatic at this height). This is a direct cofactor angular restriction, not an owner-angle distribution claim; universal rational approximation to the cofactor slope does not place every cofactor in this menu, so generic owners remain uncontrolled.

## 5. All-height relative-density-one prime-row clearance in the conjugation-invariant ideal branch

For fixed ray and fixed nonzero L, retain nonsquare J. Suppose the ideal (ξ) in §2 is invariant under rational conjugation. A sufficient condition depending only on J,L is that every rational prime dividing dL is nonsplit in K. In that sufficient case ξ and barξ have identical prime ideal exponents; since the rational norm is −dL², (ξ)^2=(dL²), so ξ²/(dL²) is a totally positive norm-one unit. The same follows under the directly stated ideal-invariance condition. Since every ℓ|d occurs in dL² with odd exponent, invariant ideal forces ℓ ramified (split invariant pair or inert ideal gives even norm exponent). This does not imply d|D0, since ramification of 2 can also occur for odd D0. Instead put g=gcd(d,D0), E=dD0/g² squarefree, so √(d/D0)=(d/g)/√E, and E=1 iff D0=d.

With positive fundamental norm-one unit ε>1 we have ξ²/(dL²)=ε^j, j∈Z. Since ξ>0 and barξ=−dL²/ξ,
    p = |L|(d/g)/(2 f√E) · (ε^{|j|/2}+ε^{−|j|/2}).          (3)
In particular |j|=O(logp), and §3 yields |j|=o(X) uniformly for these actual owners as well. Trace expression plus primality makes the possible indices sparse enough for prime exponent rows.

If E>1, j is odd: if even, trace of integer power of ε is a rational integer and RHS of (3) irrational. Put η=√ε>1 and T_b=η^b+η^(−b) for positive integers b. T_1²=ε+ε^(−1)+2∈Z. For odd j, T_|j|/T_1 = U_|j| is a positive integer (odd Chebyshev trace polynomial divided by its argument, an integral polynomial in T_1²). Consequently rationality of p implies T_1=c√E with c∈Z_{>0}: T_1 is a rational multiple of √E, and its square integral and E squarefree force integral coefficient. Equation (3) says |L|(d/g)c U_|j|=2fp, so U_|j| divides 2fp. If odd |j|=r_0 m_0 composite with r_0 the least prime factor, then m_0≥√|j| tends to infinity for unbounded composites, and
    U_|j| = U_m0 · (T_|j|/T_m0).
Both factors are positive integers by the same odd Chebyshev identity, since T_m0²∈Z. Both tend to infinity (η>1, r_0≥3 and m_0→∞, with trace quotient ≥η^[(r_0−1)m_0]/2). For large p>2f, at least one factor must divide fixed 2f because their product divides 2fp, impossible when both >2f. Thus odd |j| must be prime apart from bounded exceptions.

If E=1, j is even. If j were odd, T_|j| rational by (3), and T_|j|/T_1∈Z_{>0} would make T_1 rational. Then T_1 integral because algebraic integer, and η solves X²−T_1X+1=0, has quadratic field K (ε=η²∈K nonrational), conjugate η^(−1)>0, and is a smaller positive norm-one integral unit than ε, contradiction. For j even let k_0=|j|/2 and S_k=ε^k+ε^(−k)∈Z. Equation (3) gives |L| S_k0=2fp, since E=1 implies D0=d and g=d. If any odd prime r_0|k_0, write k_0=r_0 m_0; S_k0=S_m0·(S_k0/S_m0), both positive integers by the odd trace polynomial. For m_0 above a fixed bound (depending ε,f), both factors exceed 2f, contradicting primality as before. Therefore possible large k_0 are either powers of two or bounded multipliers of an odd prime. The j=0 case in either branch gives bounded p and is harmless.

Thus in both cases the number of indices up to Y is O(Y/log(2Y)) (constants depend fixed J,L); each index determines p in (3). Since |j|=o(X), these count o(X/log X) actual owner rows by the ordinary period, proving the all-height relative-density-one screen for prime exponents in this invariant-ideal subbranch. This is automatic, e.g., for primitive ray (s,t) with t divisible by d and L=±1: every prime dividing d ramifies in K since J=t²+d s² has exact valuation one at those primes (gcd(s,t)=1). More generally any fixed L with all primes dividing dL nonsplit works. This is ordinary ideal factorization of a concrete norm equation, not a statement about class-field proxies. No all-height prime-row clearance for arbitrary fixed L is asserted without this or another proven thin-index property.

## 6. Invariant-ideal branch: the angular hypothesis is automatic

Fix any nonzero integral ray (s,t) with J=t²+ds² nonsquare, for either parity construction in §1, but now do not impose any near-ray bound on the actual cofactor. For all sufficiently large p>X (specifically p>J and p≥5), its actual L=sC−tD is nonzero and coprime to p. The case L=0 is impossible by (1) with nonsquare J. If p|L, (1) gives p|M as well. The two linear forms (L,M) in (C,D) have determinant J, invertible modulo p because p>J. Hence p|C,D, impossible since D=2ab≠0 and |D|≤p/√d<p (a,b nonzero for p≥5). Thus p∤L with no ancillary size assumption.

Suppose (ξ)=(M+p√J) is conjugation-invariant, with this unrestricted actual L. The algebraic identity (3) in §5 applies before any counting argument: ξ²/(dL²)=ε^j as before, and D0,f,g,E,ε depend only on the fixed ray and d, not on L. If E>1, j must be odd, T_1=c√E is fixed with c a positive integer whenever such an actual solution exists, and
    |L|(d/g)c U_|j|=2fp,
with U_|j| a positive integer. If E=1, j is even; put k_0=|j|/2 and obtain
    |L| S_k0=2fp,
where S_k0=ε^k0+ε^(−k0) is the integral trace defined in §5 (including S_0=2). In both cases |L| divides 2fp. Since p∤L, this gives the **absolute fixed bound |L| divides 2f**, independent of n,p and without an imposed angular hypothesis.

Consequently §5 now applies to a finite set of possible L automatically, yielding the following all-height unconditional conclusion: for every fixed finite ray menu (on either parity), on a relative-density-one set of prime exponent rows, **every actual ordinary p>X** has non-conjugation-invariant (ξ) for each fixed nonsquare-J ray in the menu. The same holds on density-one integer rows. Equivalently, apart from the density-zero row loss, each such ξ has asymmetric valuations at the two ideals over some rational prime ℓ that splits in K=Q(√J). Such an ℓ must divide dL, by the exact rational norm. In particular, for a fixed ray at which all primes dividing d are nonsplit (e.g. primitive (s,t) with d|t), some prime dividing the actual L must split in K. This last split-factor condition does not constrain the full generic prime p: the actual L of an arbitrary owner need not have only nonsplit factors or any bounded size. The conclusion is stronger than requiring an assumed angular near-ray profile, but is still only an arithmetic restriction, not unrestricted singleton exclusion.

### Moving rays with no angular hypothesis

There is also a fully uniform finite-height count for the invariant-ideal branch. Consider all integer rays |s|,|t|≤R, nonzero, with nonsquare J, and suppose (d+1)R²≤X<p≤P. The p∤L proof remains uniform since J≤X<p. Every invariant solution thus has |L| dividing 2f, with f≤√J≪R. Summing the elementary norm-orbit count of §4 over nonzero L of this divisor menu gives per ray
    O( τ(2f) τ(d(2f)²) log(2RP) ) ≪_ε R^ε log(2RP)
for every ε>0, using the elementary divisor bounds and divisor-monotonicity of τ (dL² divides d(2f)²). There are O(R²) rays, so the total actual invariant owner-row pair count is
    O_ε(R^(2+ε) log(2RP)).                                 (4)
The fixed three norm-representation types only change constants, and ordinary unique-owner period again transfers a prime count into a row count. No angular threshold, independence hypothesis, or height-dependent CZ uniformity is needed for (4).

Consequently at any fixed polynomial height P=X^A, A≥1, for R=X^ρ with fixed 0<ρ<1/2, choose ε>0 small with ρ(2+ε)<1. Then (4) is o(X/log X), so relative-density-one prime exponent rows simultaneously exclude all such invariant ideals at every nonsquare-J ray in this growing power-height menu. The same bound applies to integer exponent rows. More generally (4) is valid for all finite P and R satisfying (d+1)R²≤X, and gives a negligible count whenever its displayed bound is o(X/log X) (prime rows) or o(X) (integer rows).

Without any prime-height cap, the fixed finite-menu theorem of §6 gives at least one unbounded, possibly arbitrarily slowly growing menu size R(X)→∞ on which the same simultaneous noninvariance statement holds on density-one integer rows and relative-density-one prime rows. Indeed for each integer j fix the finite ray menu of height j in both parity types. Choose increasing cutoffs X_j→∞ sufficiently large that for all X≥X_j its failure fraction in either sample is ≤1/j, also making J<p for all p>X in the menu. Put R(X)=max{j:X_j≤X}. Then the failure fraction tends to zero. This diagonal extension has no effective rate and does not assert that an arbitrary actual owner has an invariant ray in the resulting menu.

Scope and novelty: previous fixed-algebraic-base/Pell neighboring-kernel screens considered p satisfying fixed short recurrence order profiles. Here actual quotient in the fixed imaginary norm fields Q(√(-3)), Q(√(-6)) gives a new direct implication from angular cofactor alignment to a bounded neighboring Pell **norm** M²−(t²+d s²)p²=−dL², with both parities, moving rational-ray menu and uniform elementary count, all-height integer-row clearance and specified prime-index subbranch. Section 6 removes the prior angular assumption completely on the actual conjugation-invariant branch by proving |L| divides 2f directly, with a growing concrete power-height ray menu at polynomial owner heights and slow diagonal growth at all heights. The CZ step is the same previously audited primary theorem, not a new Diophantine approximation input. No assertion that general high square owners or cofactors lie in either screened branch, hence no solution to fixed-shift squarefree infinitude.
