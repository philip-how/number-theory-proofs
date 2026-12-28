# Uniform signed depth-two slope 13/2 for arbitrary moving base and residue

*AI-assisted proof note. An unconditional shape-specific divisor obstruction, not fixed-shift squarefree infinitude.*

There is an absolute constant C such that for integers b≥2, a,s≥1, r≠0, ε=±1, positive D,k,m,n, X=b^m, with
    sD=kX+r,   D² | b^n+εa>0,
one has
    b^n ≥ X^(13/2)/(2a|r|s)^C.
The constant in this moving-base proof is not asserted effective (the fixed elliptic-curve height lemma uses Roth). In particular for arbitrary moving base and parameters with log(a|r|s)=o(log X), the full signed slope 13/2 persists. The separate elementary fixed-base version gives an effectively computable C_b. Arbitrary residues remain unrestricted.

## 1. Carry admission and uniform bookkeeping

Use H=2a|r|s, κ=k/r, t=κX, c=ε b^(n−6m)/a, W=cX, Q=(b^n+εa)/D², Q0=ε r²Q/(a s²). Then d0 Q0=1+cX⁶ with d0=(1+t)². We use the exact inverse and Padé carry lattices in [effective full slope](shifted-power-effective-full-depth-slope-height-loss.md) and [positive full-depth margin](shifted-power-elementary-positive-full-depth-slope-gap.md). H^O denotes a power of H bounded by absolute computable constants, including denominator clearing of finitely many carries. All exact carry identities below are those earlier identities, specialized at e=2.

Suppose b^n<X^(13/2)/H^K with K large. The effective full slope lower bound gives |c|≥H^−O and |c|≤ρ=X^(1/2)/H^K (absorbing harmless a factors). Therefore ρ≥H^−O, X exceeds every required fixed H power, and the denominator of c is H^O. All previous carries with admission exponent ≤5 are admitted exactly. Choose partition λ=H^−A, with fixed A sufficiently large and K chosen afterwards; j is the largest j=1 or k^(j−1)≤λX, capped at J>5. The offdiagonal/baseline alternatives in the earlier notes dispose of j≥5, and j=4 has baseline exponent 6.5 with H^O loss, so K large disposes of it at the exact endpoint. For j=3, [0/1] gives k³≥X²/H^O (impossible by partition) or b^n≥kX⁶/H^O, hence k≤H^Oρ and k≥X^(1/3)/H^O. Its exact carry M' obeys
 d0 M'=cX(1+5κX/4)+κ⁵/4.
Then 4κM'−5c=O(H^O(ρ/(kX)+k⁴/X²)), which is smaller than its lattice spacing by the H^−K factor at exponent 1/2. Thus 4κM'=5c exactly and M'=5k⁵/[4r⁴(6kX+5r)], impossible: the integer 6kX+5r divides H^O times k⁵ and gcd(6kX+5r,k)|5r, so is H^O, contrary to X≫H^O.

## 2. A rational conic eliminates j=1 uniformly

Write B=(Q0−1)/X, α=(B+2κ)/(2X). The earlier j1 low carry C=((2α−3B²/4)/X+5αB/3)/X is in a bounded lattice. The proof of the earlier positive margin gives |α|≤H^Oρ, |B|/X≤H^Oρ, |C|≤H^Oρ² (same proof with bounded lattice spacing and |c|≤ρ). The exact linear reduction of that proof is
 (α²−27C) B X=(81c−48αC) X²−(81C−15α²).
Thus V'=81C−15α² is in X times a bounded lattice. Since |V'|≤H^Oρ²=X/H^(2K−O), V'=0 and C=5α²/27. Also α≠0 by the nonzero inverse carry argument.

Put A=αX² and t=κX; BX=2(A−t). The low carry identity becomes
    3(BX)²/4−5A(BX)/3+5A²/27=2A,
hence A(−4A−72t−54)+81t²=0.
Let z=9t/A+1=P/R in lowest terms, R>0. With L=P²−10PR+5R², this conic gives
 A=54R²/L,  t=6R(P−R)/L.
Here L≠0 (indeed A≠0). Direct substitution into the exact integer equation gives
 u:=cX⁶=ε b^n/a=(1+t)²(1+2A−2t)−1=1728 P R⁵/L³,
so P≠0. Since gcd(L,R)=1 and gcd(L,P)|5 (if 5|P, then v_5(L)=1), the reduced denominator of u bounds |L|³ by 5³·1728 a. Thus |L|≤H^O.

Write M>0 for a common denominator of α, with M≤H^O. For every prime ℓ|P∩b, R is a unit and
 2v_ℓ(X)−v_ℓ(M)≤v_ℓ(A)=v_ℓ(54)−v_ℓ(L)≤v_ℓ(54).
On these primes v_ℓ(b^n)≤(13/2)v_ℓ(X), so their total contribution to b^n is H^O. At primes outside b the numerator valuation of ε b^n/a is nonpositive. The formula u=1728 P R⁵/L³ and the bound on L now imply |P|≤H^O, by summing valuations at primes dividing P (using gcd(P,R)=1). The quadratic definition of L then bounds R by H^O as well. Hence |A|≤H^O, in contradiction to |A|=|α|X²≥X²/H^O. This argument is elementary and uniform even when b moves and m is small.

## 3. A fixed elliptic curve eliminates j=2 uniformly

Use B=(Q0−1+2κX)/X², M0=(B−3κ²)/X and the maximal carry M. The exact identities are
 d0 B=cX⁴+κ²(3+2t),
 d0 M=cX(1+5t/4)+κ⁵/4.
The maximal diagonal second alternative gives slope 6.5 with H^O loss, excluded by the strict H^−K assumption. Its first alternative gives k≥X^(2/3)/H^O and |B/κ²|≤H^O X^(−1/6)H^−K. The earlier first residual bound with denominators B0=b^max(0,n−6m)≤H^O|c| gives k≥X^(3/4)/H^O; also B is comparable to cX²/κ², M to κ³/(4X²), with errors made small by λ. Put q=(W−M)/κ, in a bounded lattice. Then V=3B²+108q=vX with v in a bounded lattice by the earlier exact linear elimination:
 (4B²+72q)t=(4Bq+81c)X²−V.
It implies
 [4Bq+81c−(4/3)vκ+72c]X=v+72M.
The bracket is in a bounded lattice, while |v|/X≤H^Oρ²/X and |M|/X≤H^Oλ³. Choose A large enough for the second term and K for the first term; the bracket vanishes. In particular v=−72M and the exact identity
    4Bq+153c+96κ M=0
holds.

Set u=cX⁶. Substitute B,M and q=(cX−M)/κ, multiply by d0², and clear X⁶. Exact polynomial factorization gives
 (4t+3)[u²+u(70t³+189t²+168t+51)+t⁶(6t+7)]=0.
Since |t|≫X^(7/4)/H^O, 4t+3≠0 and t≠−1. The discriminant in u is
   −3(t+1)^4 (8t³−1656t²−2244t−867).
Thus a rational point on the fixed nonsingular curve
   y²=−3(8t³−1656t²−2244t−867)
exists, taking y=(2u+70t³+189t²+168t+51)/(t+1)². In short Weierstrass coordinates x=414−6t, y'=3y this is
    E: y'²=x³−524286x+146119869.
Its discriminant is nonzero. Because t=kX/r, the reduced denominator of x is at most |r|.

We use the following classical consequence of Mordell–Weil and Roth: on any fixed elliptic curve over Q, for every η>0,
 log^+|x(P)|≤η h(x(P))+O_{E,η}(1) for rational P≠O,
where h is the logarithmic rational height. For completeness, choose a fixed large integer N and the finitely many representatives R for E(Q)/N E(Q), writing P=[N]Q+R. If |x(P)| is unbounded then P tends toward O in the complex curve, and Q tends toward one of the finitely many algebraic division points T satisfying [N]T=−R. The multiplication map is locally unramified in characteristic zero. At finite T, in a local parameter z, |x(P)| is comparable to |z(Q)−z(T)|^−2. The finite algebraic coordinate x(T) satisfies |x(Q)−x(T)|≲|z(Q)−z(T)|, also at a ramification point of x. Roth for rational x(Q) and fixed irrational algebraic x(T) gives |x(Q)−x(T)|≥C H(x(Q))^(−3); for rational x(T) the elementary denominator bound suffices. Exceptional exact x coordinates are a finite set and can be removed. Thus log^+|x(P)|≤6 h(x(Q))+O_{E,N}(1). At T=O the analogous bound is immediate from the local pole of x and unramified multiplication. Canonical height comparison and its quadratic form give h(x(Q))≤(1+o(1))h(x(P))/N² as h(x(P)) grows, because R ranges over a fixed finite set. Taking N large and enlarging the constant for bounded heights proves the lemma. Roth is ineffective; the classical effective lower bounds for nonzero forms in elliptic logarithms (S. David, *Minorations de formes linéaires de logarithmes elliptiques*, Mém. SMF 62 (1995), Théorème 2.1, https://www.numdam.org/issues/MSMF_1995_2_62__1_0/) give the same statement with constants effective relative to a certified basis of E(Q). No such basis computation is needed for this proof or claimed here.

Taking η=1/2 and using h(x)=log^+|x|+log denom(x) when |x|≥1 gives |x|≪_E denom(x), hence |t|≪_E |r|. This contradicts |t|≥X^(7/4)/H^O and X≫H^O, choosing the absolute K to absorb the fixed elliptic-curve constant. Therefore every partition branch is excluded and the theorem follows.

The new j1 conic is an elementary strengthening specific to the exact carry. The fixed elliptic-curve estimate is a uniform moving-denominator argument, separate from the elementary fixed-base p-adic proof. None of these arguments puts a general actual square-divisor owner in the low-height rational residue shape.
