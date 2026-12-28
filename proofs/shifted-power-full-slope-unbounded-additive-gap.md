# Unbounded additive gap beyond the full depth coefficient 2e+2

*AI-assisted proof note, internally checked. This is a fixed rational residue shape result, not a resolution of Erdős #1102.*


Fixed integer parameters e≥2,b≥2,a,s≥1,r≠0 and sign ε=±1. Consider positive integers D,k,m,n such that
 sD=kX+r, X=b^m, D^e | b^n+εa>0.
Then along any sequence of hits with m→∞,
                         n−(2e+2)m → +∞.
This strictly refines the effective bounded-loss full-slope theorem for fixed parameters. No effective rate claimed, nor a coefficient greater than 2e+2, unrestricted-residue result, or fixed-shift squarefree infinitude.

## Reduction to two boundary cases

Suppose instead n−(2e+2)m bounded above on infinite sequence. By the [effective full-slope height bound](shifted-power-effective-full-depth-slope-height-loss.md) it is bounded below, so fix one integer h0=n−(2e+2)m on infinite subsequence. Use normalized exact equation
 d Q0=1+ε b^n/a, d=(1+T)^e, T=κ X, κ=k/r, Q0=ε r^e Q/(a s^e), Q=(b^n+εa)/D^e positive integer.
Then all prior short inverse carry lattices have fixed denominators; no varying-height issue. Choose the fixed small partition constant λ as in the effective theorem and take j maximal with j=1 or k^(j−1)≤λ X, finitely capped at J>e+3. Pass to fixed j. For j≥3 the [the earlier off-diagonal Padé alternatives](shifted-power-effective-full-depth-slope-height-loss.md) (j≤e+1) and baseline (j≥e+2) imply a strict exponent margin above 2e+2, contradiction. Thus j=1 or2.

## Case j=1: bounded second inverse carry

Write B=(Q0−1)/X, α=(B+eκ)/(eX). They are nonzero fixed-lattice rationals (by no-zero inverse carry theorem), and κ=α X−B/e. Since k≳X, N≍X^(2e+2), previous baseline and comparison give |B|≪X. The exact equation is
 (1−BX/e+α X²)^e(1+BX)=1+cX^(2e+2), c=ε b^h0/a fixed nonzero.
If α is unbounded, take |α|→∞ subsequence. Then |κ|∼|α|X and |B X|→∞, so the displayed equation gives |α|^e |B|≪X. Hence |α B|=o(X), |B|=o(X). Put c2=(e+1)/(2e), c3=(e²−1)/(3e²), L=(eα−c2 B²)/X. The exact low polynomial carries from the [the previous theorem](shifted-power-uniform-full-depth-pade-slope.md) give L fixed lattice and
 L+((2e+1)/3)αB ∈ (X/C)Z
for fixed integer C: degree-two and degree-three coefficients are eα−c2B² and B(α+c3B²), and the RHS starts at degree 2e+2≥6. Now |L|=o(X), because B=o(X), and |α|^e≪X from |B|≳1. Thus the left side is o(X), so exactly zero. But |L|/|αB|≪1/(|B|X)+|B|/(|α|X)=o(1), contradiction. Therefore α is bounded. Its fixed denominator allows passing to a fixed nonzero α. The displayed equation is now a single fixed polynomial equation in X,B.

## Case j=2: k comparable to X

Write B=(Q0−R2)/X², R2=1−eκ X. Baseline gives k≪X. Suppose k/X→0 on a subsequence (otherwise k≳X). Here maximal j=2 diagonal carry and prior effective full-slope proof give k≳X^(e/(e+1)), since other Padé size alternative has exponent strictly above 2e+2. Also |B|≪X^e/k^e, hence |B/κ²|=o(1). Put h=n−(2e+1)m=m+h0, W=ε b^h/a=cX. Thus |W|≍X, all fractions b^h/X and X/b^h are fixed rational constants, so every exact carry and divisibility in prior full-slope residual proofs remains valid with fixed denominators, even if h≥m. In particular d M_t=W X^(2(e−1−t)) V_t(T)+κ^(2t+3) C_t(T), and M_t∼−u_t κ^(t+2)/X^(t+1) as before. M=M_(e−1)=o(W).

For e≥3 use the uniform mixed W quadratic from [the uniform mixed-carry proof](shifted-power-uniform-full-depth-pade-slope.md): t=e−3,
 P=λ' M_t M_(e−1)+μ' M_(e−2)²−(λ'+μ') W M_t,
 where λ'c_t c_(e−1)+μ'c_(e−2)²=0, λ'+μ'≠0. Exact same pure W² zero constant, mixed Wκ, pure C zero constant gives P in (k b^h/C)Z; previous b^h|X step merely loses fixed b^max(h0,0). Archimedean W term dominates because other relative magnitude O(k^(e+1)/(|W|X^e))=o(1). Thus nonzero |P|≪|W|k^(e−1)/X^(e−2), but |P|≳k|W|, forcing k≳X, contradiction.

For e=2 use exactly [the full depth-two residual proof](shifted-power-depth-two-full-slope.md): M0∼−3κ²/X, M∼κ³/(4X²), B∼WX/κ² since k=oX and |W|≍X. q=(W−M)/k nonzero fixed lattice and ≍W/k. Rc=(M0²−64κM)/W fixed lattice since X/b^h is fixed; first gain |q|≪|W|^(3/4)/X^.5. Hc=rqRc+28M=28M²/W+(1−M/W)E with E≍q/X and |M²/W|/|E|≫ X^.5/|W|^.25→∞. Thus Hc nonzero fixed lattice, second gain |q|≪|W|^(5/6)/X^(2/3). Final exact residual L=r q G/X with G∼B² is nonzero, fixed lattice. (All error estimates use k=oX, |W|≳k, B/κ²=o1, and B≫ X/k→∞.) But |L|≪|W|^(13/6)/X^(7/3)=O(X^−1/6)→0, contradiction.

Consequently k≍X in case j=2. Then Q0=O(X²), R2=O(X²), so B is bounded in a fixed rational lattice. Pass to fixed B. Exact fixed polynomial equation in X,k:
 (1+(k/r) X)^e(1−e(k/r)X+B X²)=1+c X^(2e+2).

## Fixed polynomial branch and S-adic Subspace theorem

Both cases reduce to a fixed nonzero polynomial equation F(X,y)=0, y=B in j1 or y=k in j2, with coefficients rational fixed and y in fixed rational lattice. It genuinely has positive y-degree (the leading y coefficients in displayed products nonzero). Standard Newton–Puiseux theorem at X=∞ gives finitely many convergent algebraic Puiseux branches for y, after possibly discarding finitely many exceptional X where degree drops. Pass to one branch; take common exponent denominator D0, fix m mod D0. Writing X=b^j0 T0^D0 with T0=b^floor(m/D0), branch expansion at infinity becomes y=P(T0)+O(T0^−1), where P is polynomial with fixed real algebraic coefficients (take all nonnegative powers after substitution), and degree d0 fixed. Complex conjugate branches that agree with a real y on infinitely many points have real expansion; alternatively take real parts, still algebraic. If d0=0, bounded y with fixed denominator is constant on a subsequence, so same conclusion below directly.

For d0≥1, multiply y by fixed denominator C_y to get integer Y and adjust P accordingly. Apply classical S-adic Subspace theorem to integer vectors (Y,T0^d0,T0^(d0−1),…,1), S={∞,primes|b}. At infinity choose forms Y−C_yP(T0) and remaining coordinate forms; at finite v choose identity coordinate forms. The monomial products at S exactly cancel because T0 is a pure b-power, and |Y|_p≤1. Thus product of all forms is O(T0^−1), while max coordinate ≪T0^d0. Taking any sufficiently small fixed η>0 yields product < height^−η. All forms algebraic, linearly independent at each place, and vector primitive since final coordinate1. Exact zero errors also satisfy the product bound. S-adic ST gives finitely many proper rational subspaces. On infinite subsequence a fixed rational linear relation holds. Its coefficient on Y cannot vanish, since otherwise a nonzero fixed polynomial vanishes at infinitely many distinct T0. Therefore y is exactly a rational polynomial A(T0) on that subsequence. Substituting into F yields an identity of rational polynomials in T0.

In j1 this identity has the e-th power factor (1−A(T0) b^j0 T0^D0/e+α b^(2j0) T0^(2D0))^e; in j2 it has (1+A(T0) b^j0 T0^D0/r)^e. The RHS 1+c b^(j0(2e+2)) T0^(D0(2e+2)) is squarefree over characteristic0 (nonzero constant and leading, derivative monomial). Therefore the factor inside the e-th power must be constant. In j1 its constant term is1, forcing A=eα b^j0 T0^D0; remaining left factor 1+ eα b^(2j0)T0^(2D0) cannot equal RHS of degree D0(2e+2)>2D0. In j2 constancy forces A=0, contradicting k>0. Both impossible.

Hence n−(2e+2)m→∞. Unlike the effective full-slope loss this additive improvement uses classical (fixed-target) S-adic ST; no moving-coefficient theorem is invoked. The gain is on fixed rational residue shape only.
