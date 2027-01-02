# Uniform nonlinear factorial perfect-power screens via the full local root alphabet

2 January 2027. AI-assisted proof note. Extends the checked uniform affine perfect-power exclusion to **nonlinear** polynomial profiles, using all local root alphabet sizes in the Gram comparison. The key boundary gain is obtained by permanently fixing labels at a finite tame-prime bank, avoiding any unproved sign of second-order residue masses. This is not an exclusion of generic isolated exterior p² owners.

## The theorem

Fix integer r≥2, and let
   ρ_r = (1/φ(r)) Σ_(a∈(Z/rZ)^×) 1/gcd(r,a−1).
Let D≥1 be an integer with D/r≤ρ_r. Fix coefficient-height exponent V>0. Outside O_{r,D,V}(log^C X) physical rows n∈[X,2X] (some fixed C depending only on the indicated constants), **every** nonconstant degree ≤D polynomial F with rational coefficients of numerator and denominator height ≤X^V satisfies
   F(n!) not an exact rational rth power.
There is no cardinality restriction or fixed coefficient menu. In particular for odd prime r, ρ_r=(r−1)/r, so all degrees up to r−1 occur, including quadratic profiles for cubes.

Consequently fix h≥1, c≠0, A,B>0 and let Z^h|(n!+c), integer 1≤Z≤X^A, with actual cofactor T=(n!+c)/Z^h. The same polylogarithmic exceptional-row count (constants adjusted) excludes **all** F(T) exact rational rth powers with 1≤deg F≤D and rational coefficient heights ≤X^B, simultaneously all these literal erased factors and all moving coefficients. In particular degree two polynomial cofactor profiles cannot be cubes generically at any polynomial owner height. No assumption that an arbitrary cofactor must satisfy any of these profiles.

## 1. Integral clearing and signed candidate kernel

First fix degree d∈[1,D], pass to integer polynomial coefficients by multiplying the entire relation by an appropriate integer rth power of the common coefficient denominator. The exact rational root denominator divides that common denominator (its rth power divides it), so this also clears the root. The resulting coefficients remain polynomial-height (d,r fixed); write
   U^r = Σ_(j=0)^d A_j (n!)^j
with integral A_d≠0 and U integer. For even r the sign of the leading coefficient must be positive for large n since n! dominates every coefficient ratio. For odd r, multiply the relation by −1 if necessary to ensure A_d>0, replacing U by −U. We may take U>0 for large n without changing the relation.

If A_0=0, let m≥1 be the least nonzero exponent. Because ρ_r<1 (the residue a=1 contributes 1/r<1), d<r. Choose a prime q∈(n/2,n] not dividing A_m; only O_V(1) such top primes divide its polynomial-height integer coefficient. The exact valuation of the polynomial value is m: factor (n!)^m, the remaining constant A_m is q-unit and all higher terms are q-divisible. Since 1≤m≤d<r this contradicts an rth power. Hence A_0=Δ≠0.

The earlier checked polynomial-height signed candidate-kernel lemma ([uniform affine theorem](factorial-uniform-affine-exact-power-polylogarithmic.md) §1) applies unchanged: Δ is zero or an rth-power residue modulo every rational prime q≤X, from the exact integer polynomial congruence. Thus writing Δ=σ K v^r with K>0 r-free integer, σ=sgn Δ, v positive integer, there are only polylogarithmically many signed K across all potential witnesses. That lemma uses ordinary Dirichlet or fixed cyclotomic Hecke large sieve with principal split-prime ideal tests; it permits arbitrary small primes in K and Δ. Divide by v^r:
   w^r = K [σ + Σ_(j=1)^d A_j (n!)^j / |Δ|],  w=U/v>0 rational.
For every fixed signed K and degree d, choose one witness per physical row. We bound the union of all such rows without enumerating coefficients.

## 2. Root-label comparison with exact local alphabet sizes

Let N≤n≤N+J and weights W_q=v_q(N!)log q, W=log N!. For each witness i put e_(i,q)=v_q(|Δ_i|); the total weighted normalization budget Σ e_(i,q)log q=O(log X) (integral A_j already). At a prime q and row with v_q(N!)>e_(i,q), the bracket is a q-unit congruent to σ modulo q^(v_q(N!)−e_(i,q)); as K is r-free, K and w_i are q-units. If such good witnesses exist, fix reference of minimum e_(i,q), giving maximal precision. For each good witness, ratio w_i/w_ref has rth power congruent to1 at its own precision.

Let g_q=|μ_r(Q_q)|. For q∤2r this is gcd(r,q−1); at the finitely many q|2r use the exact local torsion root count (q=2: gcd(r,2); odd q: gcd(r,q−1)). Always 1≤g_q≤r. By Teichmuller decomposition and LTE on principal units, every ratio with precision above λ_q:=v_q(r)+2·1_(q|2r) is within q^(v_q(N!)−e_(i,q)−λ_q) of one of these g_q roots. At q∤2r ordinary Hensel gives no depth loss. Assign its root label, or any of these g_q labels if low precision or bad witness. If two witnesses match labels, their rational difference w_i−w_j, after clearing their denominators by v_i v_j, accounts for the full matched weight W_q except at most (e_(i,q)+e_(j,q)+λ_q)log q. In bad/low-precision cases this latter quantity already ≥W_q, so no valuation claim is needed. The total loss is O(log X) per pair.

For distinct w_i,w_j the cleared difference is a nonzero integer, log size ≤(d/r)log((N+J)!)+O(log X), since degree d and all coefficients/normalizers polynomial. Thus total pair matching weight is at most
   H=(d/r)log((N+J)!)+O(log X).
Across t distinct w, total ordered-pair matching weight including diagonals is at least t² Σ_q W_q/g_q by Cauchy at each q, and at most tW+t(t−1)H.

## 3. Weighted average and finite bank at the exact boundary

The following elementary fixed-r estimate holds:
   Σ_q W_q/g_q = ρ_r W+O_r(N).
Indeed v_q(N!)=N/q+O(1+N/q²) for q≤N (sum of higher powers plus first floor error). Multiplying by log q, summing the error is O(N) using ordinary PNT and convergence of Σ log q/q². Fixed-progressions PNT with its usual classical error gives Σ_(q≤N) (log q)/(q g_q)=ρ_r log N+O_r(1) by partial summation; finitely many q|2r change the constant only. Stirling W=N log N−N+O(log N) proves the estimate.

If d/r<ρ_r, choose a sufficiently small constant-relative block J=floor(c_r,d N) so that H≤(d/r+o(1))(1+c_r,d)N log N and the gap ρ_r W−H≫N log N. The Gram inequality then gives t=O_{r,d}(1) distinct w per such block, and O(1) blocks cover a dyad.

If d/r=ρ_r, the O(N) term might have either sign. Select a fixed finite bank B of primes q≡1 mod r (q∤2r). Restrict to the most frequent complete tuple of labels at these primes, losing a factor at most r^#B, a constant independent of X. Then their coordinate agreement becomes exact W_q for every pair instead of average W_q/r, increasing the Gram lower coefficient by
   (1−1/r) Σ_(q∈B) W_q
     = (1−1/r) N Σ_(q∈B) log q/(q−1)+O_B(log N).
Because the positive sum over q≡1 mod r diverges (PNT AP), a sufficiently large fixed bank makes this exceed the absolute constant of the O_r(N) error in the preceding estimate plus, say, 2N. This uses no sign computation for residue masses. On blocks J=floor(.05N/log N), the arch upper coefficient H=(d/r)W+O(.06N+log X), so after the fixed-bank thinning the lower coefficient exceeds H by ≫N. The ordered-pair comparison gives t=O_r,bank(log X). Restore the constant label loss, and O(log X) short blocks cover a dyad. Thus there are O(log² X) distinct w in this boundary case.

Finally a duplicate w shared by two different rows n,n' of fixed degree d and signed K forces equality of the normalized polynomial expression. For large n it is dominated, up to relative o(1), by A_d(n!)^d/|Δ|, whose coefficient is between X^(−C) and X^C uniformly. Equality implies (n'!/n!)^d≤X^(O(1)), hence n'−n=O(1). Every w accounts for only O(1) physical rows, and summing over the polylogarithmic candidate K,σ and finite degrees yields the full theorem. For odd prime r, the r−2 residue classes other than 1 have g=1 and the one remaining class g=r gives ρ_r=(r−2+1/r)/(r−1)=(r−1)/r.

## 4. Actual erased cofactor substitution

For literal Z^h|(n!+c), T=(n!+c)/Z^h, the polynomial F(T) is a nonconstant polynomial in n!, of the same degree as F and rational coefficient numerator/denominator heights polynomial in X, uniformly. This is just binomial expansion and Z≤X^A. The leading coefficient is the nonzero leading coefficient of F divided by Z^(h d). Apply the simultaneous theorem above to the resulting polynomial, with a larger fixed coefficient-height exponent V. This includes the possibility its constant term vanishes, already excluded by the top-prime valuation. No row- or owner-dependent coefficient union is needed.

## 5. Wider height variants

The same proof uses the previously checked multiscale candidate-kernel variants from the [uniform affine theorem](factorial-uniform-affine-exact-power-polylogarithmic.md) §§3–4. In the integral-polynomial version if every coefficient has absolute value ≤ exp(δ(log X)^2/loglog X), 0<δ<1/(2φ(r)), the candidate menu is X^(2φ(r)δ+o(1)); normalization/arch pair loss O(log height)=o(X), so the same finite bank works at equality, and duplicate-w row multiplicity X^o(1). Thus exceptional physical count X^(2φ(r)δ+o(1)). More generally all nonzero coefficient logheights≤X^γ, 0<γ<1, with residual r-free radical of the constant coefficient ≤exp(δ(log X)^2/loglog X), γ+2φ(r)δ<1, give X^(γ+2φ(r)δ+o(1)) exceptions using that radical candidate inventory and duplicate factor X^(γ+o(1)). Constant zero still impossible by a top prime avoiding A_m: its logheight o(X) cannot cover all prime log mass in (n/2,n]. These wider profiles remain partial restrictions. No generic exterior squareowner excluded unless an independently forced polynomial relation of degree within this range exists.

## 6. Large residual radical of every low-degree polynomial evaluation (joint code consequence)

Fix r,D with D/r≤ρ_r, A,B and c,h as above. For each literal cofactor T=(n!+c)/Z^h with 1≤Z≤X^A, take every nonconstant polynomial F of degree ≤D and rational coefficient heights ≤X^B. In density-one rows, all such actual values have canonical r-free radical
   rad d_r(|F(T)|) > exp(δ (log X)^2/loglog X),   0<δ<1/(2φ(r)).
The quantitative physical error is at most X^(2φ(r)δ+o(1)). The same assertion holds with T=n! and no divisor removed. Here the values are nonzero automatically for large n by dominant leading term.

Proof: use integer clearing as in §1, multiplying by an rth power of a common polynomial-size denominator so that the canonical r-class of the value is unchanged. Change sign to make the value positive (allowed since we study absolute value). If the representative C=d_r(|F(T)|)>0 has small radical R0≤exp(δ log²X/loglogX), multiply the cleared polynomial by C^(r−1), so its value is an exact rth power. Replace T by (n!+c)/Z^h and clear the resulting coefficient denominators by an rth power as before. The resulting polynomial in n! is still degree ≤D; its log coefficient heights are O(log R0+log X)=X^{o(1)}. Its constant coefficient Δ is either zero (impossible by the same top-prime valuation argument, since log coefficient height=o(X)) or has r-free radical at most R0 X^O(1), because outside the prime factors of C and the original polynomial constant term after substitution/clearing, every valuation of Δ is zero. More explicitly the radical of the r-class of C^(r−1)Δ_base divides rad(C)·rad(Δ_base); Δ_base polynomial sized. Thus the signed residual-constant candidate inventory has size X^(2φ(r)δ+o(1)) by the multiscale test proof, taking D0=R0 X^O(1) instead of R0 (same asymptotic exponent). The set of primes dividing the actual constant coefficient in the high bins has size X^o(1) because its logheight=X^o(1); contamination remains T_test X^(−1+o(1)) negligible against full test size T_test X^(−2φ(r)δ+o(1)). The Gram comparison loses only X^o(1)=o(X) per pair and duplicate normalized values account for X^o(1) rows. This proves the bound even though C is variable and its representative can exceed its radical by a factor of exponent r−1.

For fixed prime r, this yields a small-relation obstruction among polynomial values on the same actual cofactor. For example choose distinct pairwise coprime nonconstant integer polynomials G_1,...,G_m of degrees ≥1 and polynomial coefficient heights in a fixed range. For a nonzero coefficient vector e∈{0,...,r−1}^m with total weighted degree Σ e_i deg G_i≤r−1, the polynomial product ∏G_i^e_i is nonconstant of degree within the theorem, with polynomial coefficient heights (at most r−1 nonconstant factors). Consequently its actual evaluated r-class has the displayed superpolynomial radical in retained rows, simultaneously every such relation even for growing menus, since the theorem ranges over all coefficient choices. In particular no zero relation of this small weighted degree. Pairwise coprimality is not necessary for this positive-exponent assertion; it is useful when describing distinct classes. The proof offers no guarantee for relations of total degree ≥r. This remains a structured class screen on genuine cofactor evaluations, not generic p² exclusion.
