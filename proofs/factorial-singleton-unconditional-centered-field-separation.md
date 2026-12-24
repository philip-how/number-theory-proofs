# Unconditional separation of an actual singleton near-square field from all centered factorial Pell fields

*AI-assisted partial result, 24 December 2026.* This applies the [exact oriented near-square regulator theorem](near-square-quadratic-regulator-and-actual-quotient-norm.md#4-a-sharper-exact-oriented-bound) without abc, using the extra hypothesis of a genuine singleton squarepart. The earlier near-square note derives checked-abc field separation from near-full discriminant height, up to about quadratic row scales for polynomial p. Here squarefree Q implies a different mechanism under hypothetical field equality, giving unconditional separation from every centered factorial field. Large candidate indices beyond O(n log n) are already impossible by field-size comparison; the substantive advance is removing checked abc in the entire potentially coinciding range and allowing moving j. This is an actual-owner structural consequence, not a proof that such a field equality must occur, and not a singleton exclusion.

Fix positive integers c_0,c_1 (normalizing fixed shifts) and signs s_0,s_1=±1. Let F=n!/c_0 for large n, with actual exact singleton factorization
 F+s_0=p² Q,   p>n prime,   Q squarefree, p∤Q.
For sufficiently large n the normalized factorial F is divisible by every prime≤n (the fixed normalization removes only bounded valuations), so Q is n-rough.
For j≥1 define the auxiliary field
 \(K_j=\mathbb Q(\sqrt{Q(Q-4p^{2j})})\).
There is η>0 (depending only on c_0,c_1) such that for all sufficiently large n, uniformly for integers j≥1 satisfying
 j log p≤η n/log n,
 K_j is a genuine real quadratic field distinct from every centered factorial Pell field
 \(L_m=\mathbb Q(\sqrt{G_m(G_m+s_1)})\),  G_m=m!/c_1,
 for every sufficiently large integer m, with no upper bound. Finitely many small m can be included whenever their expressions define a genuine quadratic field, by increasing the n threshold. In particular at j=1 and p≤exp(η n/log n), no centered factorial Pell field coincides with this actual-owner low-class-order field, without abc. For polynomial p≤n^A with A fixed, j≤η n/(A(log n)²) is sufficient. This excludes a potential route to forcing a small unit in K_j by identifying it with such a field; it does not eliminate the underlying genuine owner.

## 1. Exact near-square norm and regulator inequality under hypothetical coincidence

Because j log p=O(n/log n), Q=F^{1-o(1)} and p^{4j}=F^{o(1)} uniformly. Put T=Q−2p^{2j}, P=p^{4j}. Then
 Δ=T²−4P=Q(Q−4p^{2j})>0,
 T≥4P, p∤T. Also Δ lies strictly between (T−1)² and T² for large n, so is nonsquare. The algebraic integer λ=(T+√Δ)/2 has norm P and gives a pure oriented p^4j ideal in K_j. Since normalized F is even for large n, Q is odd; gcd(Q,Q−4p^{2j}) divides 4p^{2j} and thus equals 1. With D_0=sf(Q−4p^{2j}) and Δ=D V², we have D=Q D_0 exactly, V²=(Q−4p^{2j})/D_0. The sharper exact near-square theorem cited above gives for the full positive fundamental log regulator R_j
 R_j > log(λ/P) · log(T/(16V²))/log P.                       (1)
Uniformly log(λ/P)=(1−o(1))log F, and T/(16V²)>D_0/16. In particular when D_0 grows, R_j is bounded below by (1−o(1))log F·(log D_0−log16)/(4j log p).

If K_j=L_m, write d_m=sf(G_m), E_m=sf(G_m+s_1), which are squarefree and coprime, with d_m supported on primes≤m. Their product is the canonical squarefree parameter of L_m and hence equals Q D_0. Thus
 - all primes≤n in d_m divide D_0, since actual Q is n-rough;
 - in general log D_0≥log d_m−log Q.
The field L_m carries the explicit norm-one unit 2G_m+s_1+2√{G_m(G_m+s_1)}, giving
 R_j=R(L_m)≤log(4(G_m+1))≤m log m+O(1).                    (2)
No fundamental-unit identification or checked abc is needed.

## 2. Uniform lower bounds on log D_0 from the factorial squareclass

Recall log d_m=(log2+o(1))m by PNT and Legendre valuations (as in factorial-square-owner-ideal-constraints.md; fixed normalization c_1 changes only a bounded log radical mass). If m≤n and m→∞, d_m divides D_0, hence log D_0≫m.

Fix a sufficiently large constant C>4/log2. If m≥C n log n, equality is already impossible: log d_m≥(log2/2)m>2 n log n+O(1)≥log(Q²), while the canonical squarefree parameter contains d_m and D=Q D_0<Q². The o(1) for d_m holds uniformly as m grows. Thus only m<C nlogn needs regulator analysis.

For the intermediate range n≤m≤C n log n, we claim
 Σ_{n/2≤q≤n, v_q(m!) odd} log q ≫ n                         (3)
uniformly in m. For large n, q²>m throughout the indicated prime interval, so v_q(m!)=floor(m/q), and the normalization c_1 is harmless. Write a=m/n∈[1,C log n], so the real variable u=m/t for n/2≤t≤n ranges over [a,2a] with |dt/du|=m/u²≥n/(4a). The set where floor u is odd has Lebesgue length ≫a on [a,2a], uniformly for a≥1. For a≥4, the complete odd unit cells alone give at least c a length for an absolute c>0 (e.g. use at least floor((a−2)/2), and adjust bounded a); for a∈[1,4], the odd-cell measure is continuous in a and positive because intervals of length>1 cannot lie wholly in an even cell, while a=1 is one odd cell. Compactness gives a positive minimum ratio to a. Thus the union of the odd-floor subintervals of t has total length ≫n and O(a+1)=O(log n) components. The classical prime number theorem with de la Vallée Poussin error θ(t)=t+O(t exp(−c√log t)) on [n/2,n] applies to each interval, including half-open endpoints with O(log n) cost. Summing O(log n) errors gives o(n). This proves (3). Since these primes divide d_m and are ≤n, they all divide D_0 under coincidence, so log D_0≫n uniformly in the intermediate range.

## 3. Contradiction of regulator scales

For m≤n, m sufficiently large, (1) and log D_0≫m give R_j≫n(log n)m/(j log p)≥(c/η)m(log n)², while (2) gives O(m log n). For n≤m≤C n log n, (1) and log D_0≫n yield R_j≫n²(log n)/(j log p)≥(c′/η)n(log n)², whereas (2) is O_C(n(log n)²). The absolute constants in these comparisons are uniform over the specified ranges and j,p. Choose η sufficiently small for the middle contradiction (and the first then follows for large n). Large m were excluded by the size comparison; fixed bounded m have bounded field discriminants while D=Q D_0≥Q→∞. Thus every m is covered. Both signs s_1 are permitted, since only the explicit centered unit upper bound and coprimality d_m,E_m were used.

This exact field separation does not require a principal relation in the prior split-product partial order and does not force one. The pure norm λ gives p-ideal class order dividing 4j in K_j as in the general near-square theorem, while the same actual p's partially saturated split-product branch differences have large order in their own fields. The inability to identify these fields by canonical Pell comparison is precisely a limitation of that forcing route.
