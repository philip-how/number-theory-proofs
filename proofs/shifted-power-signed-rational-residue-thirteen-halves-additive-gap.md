# Additive gap at 13/2 for both signed rational residues and every fixed base

*AI-assisted proof note, independently checked.* Uses classical fixed-coefficient S-adic Subspace theorem, no effective or moving-target hypothesis. The scaled resultant and exact bracket polynomial build on [the earlier carry identities](shifted-power-elementary-positive-full-depth-slope-gap.md). The [elementary local proof](shifted-power-effective-fixed-base-signed-thirteen-halves.md) handles zero carries. This strengthens the additive boundary previously available for +1, positive residue and prime-power base.

Theorem. Fix integers b≥2,a,s≥1,r≠0, sign ε=±1. Along all hits sD=k b^m+r, D² | b^n+εa>0, k,D>0, as m→∞ one has n−(13/2)m→+∞. Equivalently, for every fixed real K there are no such hits with n≤(13/2)m+K and sufficiently large m. No primality or coprimality restrictions. This is a fixed rational-residue shape theorem, not a generic square-owner result.

Assume an unbounded sequence of counterexamples. Normalize maximal b-depth by absorbing complete b-factors of k into X=b^m; this preserves the upper bound n≤6.5m+K. Thus b∤k and on a subsequence one base prime has fixed bounded vℓ(k), as in the elementary fixed-base proof. Put κ=k/r,T=κX,c=ε b^(n−6m)/a,W=cX,Q0=ε r²Q/(as²), Q=(b^n+εa)/D². Then d0 Q0=1+cX^6, d0=(1+T)^2. Prior effective 6m lower bound ensures c denominator fixed, |c|≳1. Here |c|=O(√X). Every denominator lattice below is fixed independently of the sequence.

Classical inhomogeneous lemma (proved in earlier public +1 boundary proof): for fixed real algebraic A≠0,B, fixed finite S, rational x in a fixed lattice, positive S-unit integer Y→∞, if |x−AY−B|=O(Y^−ε0) for fixed ε0>0, then on an infinite subsequence A,B are rational and equality exact. Clear fixed denominators in x; apply S-adic Subspace theorem to (Y,x,1) with arch form x−AY−B and coordinate forms, finite places S coordinate forms. Subspace yields a fixed rational linear relation; asymptotic implies both coefficients exact. See the existing proof in proofs/fermat-pointwise-dyadic-owner-fortyfive-sevenths-bound.md and standard Schlickewei/Bombieri–Gubler theorem. We invoke only fixed algebraic targets.

Use small fixed λ inverse partition. j≥5 baseline 2+j+2/j>6.5. The j3 and j4 exclusions below work slightly beyond the boundary; remain j1,j2.

## 1. j3 and j4

j3 prior §5 carry gives |4κM'−5c|≪|c|/(kX)+k⁴/X². The first term tends zero since k≳X^(1/3), |c|=O(√X). The second term ≤constant λ² from partition k²≤λX; choose λ sufficiently small vs fixed-lattice spacing (bound constant comes from exact M' identity and |T| large). Therefore 4κM'=5c exactly. The same prior calculation gives M'=5k⁵/[4r⁴(6kX+5r)], impossible since fixed denominator and gcd(6kX+5r,k)|5r. This also works for any fixed δ<1, |c|≤X^δ.

j4: inverse R4=1−2T+3T²−4T³, B=(Q0−R4)/X⁴ in fixed lattice. Exact multiplication gives
 d0 B−κ⁴(5+4T)=cX².
Thus D_c=(B−5κ⁴)/X in fixed lattice and D_c+2κB−4κ⁵∈X times fixed lattice, from comparison after first division by X. Multiply by 5, substitute 5κ⁵=κ(B−D_cX), to obtain 5D_c+6κB∈X times fixed lattice. Partition k³≤λX, k≳X^(1/4), and exact d0 identity gives |B|≪|c|/k²+k³/X. Thus |D_c|≪k⁴/X+|B|/X=o(X), while |κ B|≪|c|/k+k⁴/X=o(X). Hence exact 5D_c+6κB=0, yielding (5+6κX)B=25κ⁴. Fixed denominator B forces 5r+6kX to divide fixed integer times k⁴, gcd with k bounded by |5r|; contradiction. With |c|≤X^δ these size estimates hold for any fixed δ<1.

## 2. j1 scaled resultant and fixed-target approximation

Previous §4 gives A'BX=U'X²−V', A'=α²−27C, U'=81c−48αC, V'=81C−15α², and V'/X=v in fixed lattice. Earlier α≪|c|, |B|/X≪|c|, C=O(c²) remain valid at the additive boundary by exactly the same proof; upper |c|≤C₀√X replaces X^δ. Hence v bounded; fix v on a subsequence. If v=0, local j1 argument of the elementary fixed-base proof applies without change: A'B=XU', α≈(3/2)κ² and B≈−2κ at deficient base prime. Contradiction. Thus v≠0, and |c|≳√X since |v|X≪c². With X=b^m=ρY², Y=b^floor(m/2), choose parity ρ fixed; c/Y is a signed fixed constant after taking subsequence, since n−6m−floor(m/2) is bounded integer. Set c0=c/√X fixed algebraic, u=1/√X, A=α/√X, P=B/X^(3/2), Cn=C/X=(15A²+v)/81. A,P bounded. The two exact scaled equations are
 3P²/4−5AP/3+Cn=2A u^5,
 (4A²+v/3)P−48A Cn=−81c0 u²+v u^5.
The leading resultant eliminating P at u=0, up to a nonzero constant, is
 (v−12A²)^2(v+15A²).
This is checked symbolically below. Since v≠0, every root is nonzero; real roots are simple or double, distinct clusters. Along subsequence A tends to a root A0. The resultant coefficients are analytic in u, and their perturbation from u=0 is O(u²). At simple root, implicit function gives A=A0+O(u²). At double root, analytic factorization by root clusters (Weierstrass preparation) gives a monic quadratic in A−A0 whose linear and constant coefficients are O(u²); its discriminant is analytic O(u²). Its square root either starts with nonzero term of order u and is analytic after factoring u², or starts at order at least u^(3/2) (or vanishes identically). Hence, after choosing a branch, A=A0+A1 u+O(u^(3/2)), with algebraic fixed coefficients A0,A1; the case A1=0 allowed. Rational/ algebraic coefficient statement follows by finite Taylor coefficient recursion for root-cluster factors, or directly by dominant coefficient comparison in resultant; A1 determined by a quadratic over algebraic numbers. Thus
 α=A0√ρ Y + A1 + O(Y^(-1/2)).
By fixed S-adic inhomogeneous lemma, α is exactly an affine rational polynomial in Y on an infinite subsequence.

Now C=(15α²+vX)/81, c fixed multiple of Y, X=ρY². Hence A',U' polynomials in Y with rational coefficients. The exact carry reduces to A'B=XU'−v. If A' identically zero, then α²=−vX/12, so α=A0'Y with A0'≠0 and C=α²/27. Then U'=81c−16α³/9, and XU'−v is a nonzero polynomial (degree five), impossible on infinitely many Y. Otherwise B is a rational function of Y. Perform polynomial division: B=P0(Y)+R(Y)/A'(Y) where P0 rational polynomial and proper remainder tends zero (constant denominator case immediate). B and P0(Y) lie in fixed lattices, so this remainder must vanish exactly for large Y. Thus B polynomial on the subsequence. Then κ=αX−B/2 is polynomial and nonzero; d0=(1+κX)², Q0=1+BX. The true equality d0Q0=1+cX^6 now holds at infinitely many Y between rational polynomials, hence formally. But the RHS is a degree-thirteen squarefree binomial with nonzero constant term; 1+κX nonconstant. Contradiction.

## 3. j2: fixed-target approximation from exact bracket polynomial

First check the maximal [1/1] second size alternative, which cannot simply be dropped at the additive boundary. The exact nonzero diagonal carry M lies in a fixed lattice and satisfies
 d0 M=cX(1+5T/4)+κ^5/4.
Thus |M|≪|c|/k+k³/X². The inverse j2 partition gives k≳√X. If k is not bounded below by a positive multiple of X^(2/3), pass to k=o(X^(2/3)). Then nonzero |M|≳1 and |c|≪√X force k≍√X, |c|≍√X; M bounded and fixed nonzero on a subsequence. Set X=ρY²,Y=b^floor(m/2), ρ fixed after taking parity, c=C0Y fixed signed rational coefficient after taking subsequence, κ=K̃Y, u=1/Y. The exact M identity becomes
 Mρ² K̃²−(5/4)C0ρ²K̃−K̃^5 u/4+(2MρK̃−C0ρ)u³+M u⁶=0.
Its nonzero limiting root K0=5C0/(4M) is rational and simple, as derivative Mρ²K0 nonzero. By analytic implicit-function theorem K̃=K0+K1u+O(u²) with fixed rational K1. Therefore κ=K0Y+K1+O(Y^-1), and rational lattice discreteness makes equality exact. Substituting in M identity gives formal polynomial equality in Y. Its constant term is M=K1^5/4, hence K1≠0, but its coefficient of Y on the left is zero, on the right 5K1^4K0/4≠0, contradiction. So this second-alternative regime is impossible. We may pass to the remaining k≳X^(2/3) case.

Use prior §3 exact carry q=q'=(W−M)/κ, v=(3B²+108q)/X, H=4Bq+153c−(4/3)vκ, and H X=v+72M. The first residual proof remains valid at additive boundary in this first alternative: from k≳X^(2/3), |c|≪√X and B upper, B/κ²=o(1) and the partition smallness apply just as before; the first residual gives k≳X^(3/4), B≍|c| X²/κ² in absolute value, M∼κ³/(4X²), |q|≍|c|X/|κ|, v=O(c²)=O(X), and B²≫|q| by small λ. Thus H bounded fixed lattice. If H=0 exactly, local bracket contradiction from the elementary fixed-base proof applies without change. Otherwise fix nonzero H. Since M/X=O(λ³), choose λ sufficiently small vs its lattice spacing; then v≍H X and v positive, hence H>0. In particular B≍X. Combining with k≳X^(3/4) and B comparability gives |c|≳√X, k≍X^(3/4). Thus X=ρY⁴, Y=b^floor(m/4), ρ from fixed parity modulo four, c=C0 Y² for fixed nonzero signed rational C0 after taking subsequence.

The previous exact equations (6),(7) give
 9κ²−4BκX+4q X²=3B,
 (4B²+72q)κ X=(4Bq+81c)X²−(108q+3B²).
Eliminate q via the first, c via second. In bracket definition this gives the exact polynomial
 H X⁴/3=B² X²+66BXκ+51B+6Xκ³−153κ².
Indeed substituting q=Bκ/X−9κ²/(4X²)+3B/(4X²) and the expression for c from the second into 4Bq+153c−(4/3)vκ yields 3 times the displayed right side divided by X⁴. Also exact first B identity gives (1+κX)²B=cX⁴+κ²(3+2κX).

Scale κ=K̃Y³, B=L̃Y⁴, u=1/Y. The two equations become exactly
 ρ² K̃²L̃−C0ρ⁴−2ρK̃³u⁵+2ρK̃L̃u⁷−3K̃²u¹²+L̃u¹⁴=0,
 ρ²L̃²−Hρ⁴/3+6ρK̃³u³+66ρL̃K̃u⁵−153K̃²u¹⁰+51L̃u¹²=0.
The scaled variables bounded above and away from zero. After subsequence K̃→K0,L̃→L0, both fixed algebraic, satisfying K0²L0=C0ρ² and L0²=Hρ²/3. Signs select limits. Jacobian determinant nonzero since K0,L0≠0: the leading second eq derivative in K̃ zero, L̃ derivative 2ρ²L0; first K̃ derivative 2ρ² K0 L0. Analytic implicit-function theorem gives
 K̃=K0+K3 u³+O(u⁵), L̃=L0+L3 u³+O(u⁵)
because all forcing coefficients below u³ vanish and u⁴ coefficient vanishes by comparison. All expansion coefficients algebraic, rational if K0,L0 rational. Hence κ=K0 Y³+K3+O(Y^-2), and fixed S-adic inhomogeneous lemma with S-unit Y³ forces K0,K3 rational and κ exact. Then L0=C0ρ²/K0² rational, L3 rational via implicit derivatives. Thus B=L0Y⁴+L3Y+O(Y^-1) is exactly that rational polynomial by fixed lattice. Now Q0=1−2κX+B X² and d0=(1+κX)² are polynomials in Y, and true equality d0Q0=1+C0ρ^6Y^26 forces formal identity. Squarefree RHS and nonconstant 1+κX impossible.

## Conclusion and status

Every inverse branch is exhausted at any fixed additive upper K. The theorem follows for the normalized and original exponents. All proofs use classical fixed-target S-adic theorem only; no moving-target estimate or strict linear margin beyond 13/2 is claimed. The j1 leading resultant was independently recomputed via exact SymPy resultant (output (-12*A**2+v)**2*(15*A**2+v)/729), and j2 bracket polynomial via exact substitutions. The proof has passed independent mathematical checking.
