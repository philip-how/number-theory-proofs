# Full depth-two slope 6 by a three-stage pure-base carry congruence

28 December 2026. AI-assisted research. In the earlier fixed signed shift and fixed rational residue theorem, assume integer base b≥2 and fixed a,s≥1, r≠0, ε=±1, positive integer hits sD=k b^m+r and D² | b^n+εa>0 with m→∞. We prove liminf n/m≥6. This is an obstruction for fixed rational residue shapes, not unrestricted square owners. All branches except j=2 maximal diagonal already force slope ≥6 by the preceding [low-carry Padé theorem](shifted-power-maximal-pade-low-carry-hankel.md).

## 1. Exact carry equations and leading estimates

Suppose n≤(6−δ)m for fixed δ>0 infinitely often in the sole potentially limiting branch. Put X=b^m, κ=k/r, T=κX, W=ε b^h/a, h=n−5m. Previous case C gives 0<h<m, |W|≫k≫X^(2/3), |B|/k²=o(1), q=(W−M)/k nonzero in a fixed rational lattice, |q|≍|W|/k and |q|≳1. All fixed rational lattice denominator constants depend only on a,s,r,b. Here B denotes the inverse-truncation cofactor, and M=M1. Exact identities from F2(T)=(3+2T)/(1+T)^2, U1=3−T/4, V1=1+5T/4 are
 D0=(1+T)^2,
 D0 B = W X³+κ²(3+2T),
 M0=(B−3κ²)/X,
 M=( (1+5T/4)B−κ²(3−T/4) )/X³
   = (κ³+5κB)/(4X²)+M0/X²,
 D0 M0 = W X²+κ³(−4−3T),
 D0 M = W(1+5T/4)+κ⁵/4.
In particular B ~ W X/κ² (the κ² term in its numerator is negligible: κ²(3+2T)/(W X³)=O(k³/(|W|X²))=o(1)), M0∼−3κ²/X, M∼κ³/(4X²), M=o(k), and z=M/W=o(1). These are signed asymptotics, valid negative r and either shift sign.

## 2. Pure-base congruence and first size gain

Put D_*=M0²−64 κ M, to distinguish it from the original divisor.
Then D0²D_* belongs to b^h times fixed rational lattice: W terms explicit; the pure remainder is κ⁶[(−4−3T)²−16 D0], polynomial vanishes at T=0, hence contains T=κ X, divisible by b^h after clearing fixed denominators. At every prime dividing b, D0 is a p-adic unit for sufficiently large m. Consequently R=D_*/W belongs to a fixed rational lattice. Leading asymptotics give
 D_* ∼ −7κ⁴/X²,
so D_*≠0 and |W|≪k⁴/X², equivalently |q|≪ |W|^(3/4)/X^(1/2).

## 3. First residual gives stronger size gain

The fixed-lattice quantity H=r q R+28M satisfies the exact identity
 H=28M²/W+(1−z) E,
 E=D_*/κ+28M.
Using the exact definitions of M0,M one obtains
 E=(−51κ B+B²/κ−36 M0)/X².
As B∼W X/κ² and B/κ²=o(1), E∼−51κ B/X² and |E|≍ |q|/X. In detail the second term relative to κ B is B/κ²=o(1); the third relative to κB is O(k/(X |B|))≪ k³/(|W|X²)=o(1).

Meanwhile |M²/W|≍k⁶/(X⁴ |W|)≍|W|⁵/(|q|⁶ X⁴). Its ratio to |E| is ≍|W|⁵/(|q|⁷ X³)≫X^(1/2)/|W|^(1/4)→∞ by the prior bound q≪W^(3/4)/X^(1/2). Hence H∼28 M²/W is nonzero. As H has fixed denominator, |M²/W|≫1, or
 k≫(|W| X⁴)^(1/6),  |q|≪ |W|^(5/6)/X^(2/3).

## 4. Second residual is forced to vanish, yet nonzero

Define J=H W−28M². It belongs to a fixed rational lattice, and exactly J=(W−M)E. Thus
 J X = r q(−51κ² B+B²−36κ M0)/X.
The next fixed-lattice quantity
 L=J X+51 r q W−24 r q M
 equals r q/X times
 G=−51(κ² B−W X)+B²−36κ M0−24MX
  =−51(κ² B−W X−2κ³/X)+B²−66κ B/X−24M0/X.
The second equality is just the displayed exact expression for M and M0. Moreover
 κ² B−W X−2κ³/X =
 [−W X(1+2T)−κ⁴−2κ³/X]/D0,
by the exact equation for B. In particular its magnitude is O(|W|/k+k²/X²).

It follows that G=B²+O(|W|/k+k²/X²+|κ B|/X+|M0|/X). Since B∼W X/κ², the error terms are o(B²). For example (|W|/k)/B²≍k³/(|W| X²)=o(1), |κ B|/X similarly; k²/X² relative to B² tends zero as B≫X/k since |W|≫k and k=o(X). Thus G∼B² is nonzero.

But the stronger q bound gives
 |L|≍ |q| B²/X ≍ |q|⁵ X/|W|² ≪ |W|^(13/6)/X^(7/3) = o(1)
because |W|≤C X^(1−δ). In fact exponent at δ=0 is −1/6. Since L is in a fixed rational lattice, L=0 for all sufficiently large hits, contradicting G∼B² and q≠0. This excludes every fixed margin below slope 6.

The use of the classical Subspace theorem only enters the preceding unconditional Padé/additive admission; all new identities, divisibility, and asymptotic inequalities are elementary and signed. Composite bases and fixed rational residues require no coprimality. Depth two now reaches the same limiting coefficient 2e+2 as all fixed e≥4; depth three is still separately treated. No claim about arbitrary moving residue or a solution of fixed-shift squarefree infinitude.
