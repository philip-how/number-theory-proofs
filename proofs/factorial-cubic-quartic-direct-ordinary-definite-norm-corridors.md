# Direct ordinary cubic and quartic factorial anchor counts by definite quadratic norms

AI-assisted partial theorem, 1 January 2027. This provides actual unpaired owner bounds for all split cubic/quartic anchor primes, not just their stationary square contacts. It uses the Gross–Koblitz Gauss normalization in [the stationary rational-anchor note](factorial-stationary-rational-anchor-general-shifts.md). No conjecture, priority claim or unrestricted factorial closure.

Fix a nonzero rational shift c and d∈{3,4}. Let p≡1 mod d, m=(p−1)/d, and n=m+t lower or n=(d−1)m+t upper, 0≤n<p. Suppose genuine ordinary contact n!≡−c modp; then actual p² owners are a subfamily. For x=1/d or 1−1/d, define Ψ_t(x) as in preceding note, R=A/B reduced rational with B>0 from R=Ψ_t(x)/(−c) lower, and signed reciprocal R=±(−c)/Ψ_t(x) upper (sign from gamma reflection; at most two possibilities). At any true contact p∤AB. Write H=max(2,|A|,B). For X≤p≤2X:

- Cubic nondegenerate count per displacement and sign:
  O_ε((1+B³/√X+|A|³/X)H^ε).
  The only degenerate alternative is B=1 and T=A³≡1 mod3 fixed, p=(T²+27M²)/4.
- Quartic nondegenerate count per displacement and sign:
  O_ε((1+B²/√X+|A|²/X)H^ε).
  The only degenerate alternative is B=1, A even, v=±A²/2 fixed, p=u²+v².

For either d fixed c,t, all sufficiently large ordinary contacts must lie in the degenerate alternative (not just stationary). In both cases, for lower integer nonzero c at positive displacement t≥1 there is NO degeneracy since B>1. For lower cubic integer c, possible degenerate (t,c) are ONLY (0,−1) and (−1,+3). For lower quartic they are ONLY (−1,c) with |c|=1 or2. These are merely candidate arithmetic forms, not assertion of actual contacts or infinitely many primes.

Write L_X=log X/loglog X. Summing lower positive displacements 1≤t≤C L_X for fixed C>0 and fixed nonzero integer c, direct ordinary-contact pair count over X≤p≤2X is respectively
   cubic  O_(c,C,η)(X^(max(0,3C−1)+η)),
   quartic O_(c,C,η)(X^(max(0,2C−1)+η))
for every η>0. The cubic subpower window reaches C=1/3 inclusively, quartic C=1/2 inclusively; these counts are density-saving for C<2/3 and C<1 respectively (a separate old trace count may be better at high C). For lower negative t with |t|≤C L_X outside the fixed degenerate offsets, bounds become cubic O(X^(max(0,3C−1/2)+η)) and quartic O(X^(max(0,2C−1/2)+η)). Upper swaps the two offset directions; fixed rational c may have finitely many equivalent degenerate offsets, which are removed and separately counted by free quadratic coordinate O(sqrt X). At small margins some stronger POINTWISE exclusions hold: lower cubic nondegenerate impossible for t_+≤(1/3−δ)L_X and t_−≤(1/6−δ)L_X, quartic nondegenerate impossible for t_+≤(1/2−δ)L_X and t_−≤(1/4−δ)L_X, upper reverses constants. These pointwise windows are consistent with prior cubic/quartic narrow exclusions; the new norm count extends beyond them.

## Common normalization and unit hypothesis

As established in the linked stationary rational-anchor note, Morita reflection and the factorial ratio Ψ_t(x−xp)≡Ψ_t(x) modp give at any actual ordinary contact U=Γ_p(1/d)≡R modp (sign adjusted upper). This uses no stationary condition and only modulus p. Gross–Koblitz with g(ω^{-j})=−π^jΓ_p(j/(p−1)), π^(p−1)=−p, gives cubic U³=J and quartic U⁴=−J² in the same Jacobi conventions. For cubic J in Z[ζ3] norm p, p-unit at chosen place, trace T≡1 mod3 and 4p=T²+27M². For quartic J=u+iv in Z[i], p-unit at chosen place, norm p=u²+v². At chosen place J≡trace J modulo p in either case because conjugate J is divisible by p. Exact identity proofs and primary Gross–Koblitz and Evans–Greene citations appear in preceding GREEN pin. No new deep arithmetic input in this count.

## Cubic definite norm

From U³=J and trace reduction we get B³T≡A³ modp. Thus integer k with
    B³T−A³=k p,   |k|≤2B³/√p+|A|³/p.
If k=0, B³T=A³ and gcd(A,B)=1 imply B=1,T=A³. This is the sole degenerate case (trace congruence T≡1 mod3 retained). If k≠0, substitute 4p=T²+27M² and complete the square:
    (kT−2B³)²+27(kM)²=4B⁶−4k A³=:N.
As k ranges over its possible nonzero integers, count O(1+B³/√X+|A|³/X). We have |k|=O(H³) and |N|=O(H⁶). If N<0 no solutions; N=0 unique values because sum of two squares with positive coefficient vanishes. If N>0, each integral solution gives algebraic integer (kT−2B³)+3kM√−3 of norm N in Q√−3. There are at most τ(N) possible integral ideals of norm N (local choices ≤exponent+1 at split primes, ≤1 at inert or ramified), and at most six generators per ideal because the imaginary quadratic unit group is finite. Thus O(τ(N)) pairs T,M. No UFD/element factorization assumption. For each nonzero k, pair determines a unique p, and τ(N)≪_ε H^ε by the usual divisor estimate (use exponent ε/6). Summing proves cubic bound. For k=0 degenerate fixed A the at most O(sqrt X) free M trace family, no assertion of actual contacts at those candidates.

Lower integer c: t≥1 gives B>1 because Ψ_t(1/3)=∏(3i−1)/3^t. t≤−2 denominator ∏(3i+1) contains4 coprime to numerator 3^u, so R nonintegral. t=0 only |c|=1 makes R integer, T=A³≡1 mod3 then c=−1. t=−1 Ψ=−3, R=3/c, integral only |c|=1 or3, trace condition allows only A=1 (c=3). These are the claimed two lower degenerate possibilities.

## Quartic definite norm

From U⁴=−J² and J≡2u modp, we get A⁴≡−4B⁴u²≡4B⁴v² modp because p=u²+v². Factor difference of squares: 2B²v≡±A² modp. Thus integer k with
    2 B² v ± A² = k p,   |k|≤2 B²/√p+|A|²/p.
(The sign absorbs the choice above.) If k=0, 2B²v=∓A² forces B=1 and A even, v=∓A²/2. If k≠0, multiply by k and substitute p=u²+v², giving
    (ku)²+(kv−B²)²=B⁴±kA²=:N
with corresponding sign. Again possible k count O(1+B²/√X+|A|²/X), |k|=O(H²), |N|=O(H⁴). For N<0 no solutions, N=0 at most one; for N>0 use Gaussian integer (ku)+i(kv−B²) of norm N, at most τ(N) ideals and four unit multiples. Thus O_ε(H^ε) pairs per k,sign. Summing proves quartic bound. For degenerate fixed A, count O(sqrt X) of free u.

For lower integer c, t≥1 has B>1 and t≤−2 denominator includes5 prime to numerator 4^u. t=0 integral only |c|=1 yields A odd so no degeneracy. t=−1 gives R=4/c, integral only |c| in {1,2,4}, of which A even occurs only |c|=1 or2. Degenerate v=±8 or±2 respectively.

## Uniform displacement sums and pointwise small-margin versions

The common height calculation from the linked note: for lower positive t≤C L_X, B=X^o(1), |A|≤X^(C+o(1)), H≤X^(C+o(1)); for lower negative |t|≤C L_X exchange A and B, and upper reflection exchanges roles. Apply these to the respective bounds, choosing fixed small ε for each desired η and summing O(L_X)=X^o(1) offsets. This yields the stated exponents. In the strict small-margin windows the inequality on |k| actually has RHS o(1), forcing k=0 pointwise independent of norm estimates. For fixed rational c (or integral upper c) the degenerate offsets are finite because both Ψ_t and its reciprocal have denominators growing, up to fixed c factors, as |t|→∞ in the respective directions. Their trace/coordinate count O(sqrt X) is separate. Ordinary unpaired owners can still occur in the specified degenerate forms or outside the covered narrow rational windows.

This argument is independent of any higher-depth lifting or W_p; actual p² contacts are included simply because their first-layer congruence holds.
