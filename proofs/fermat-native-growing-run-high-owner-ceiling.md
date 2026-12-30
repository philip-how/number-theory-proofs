# Uniform high-owner ceiling for slowly growing run patterns

AI-assisted proof note, 30 December 2026. Companion to the independently checked [dependent-block elimination theorem](fermat-native-dependent-block-effective-elimination.md), with explicitly uniform degree and height bookkeeping. The sole quantitative input is the named [Effective Subspace Theorem](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean), as in the [multiblock ideal-grid note](fermat-native-multiblock-effective-ideal-grid.md). The uniform extension has passed an internal independent proof check. No arbitrary half-word or fixed-shift closure.

Fix a dyadic color \(s_0\ge1\) and a finite digit alphabet \(\{1,\ldots,A\}\). Put \(U=2^{2^{s_0-1}}\). Consider an actual native square owner \(p^2\mid U^{2r}+1\) at prime rank r with \(\operatorname{ord}_p(2)=2^{s_0+1}r\), and its least compatible negative-Pell half-word whose matrix first row has Gaussian norm p. The native setup is recalled in the [multiblock note](fermat-native-multiblock-effective-ideal-grid.md). Suppose all its digits are in this alphabet and it has at most
\[
 m\le \tfrac1{20}\log_4 r
\]
maximal constant-digit runs (m is an integer; only large r matter). Then effectively
\[
                       \log p\ll_{s_0,A}
                   r\,\exp(-\sqrt{\log_3 r}). \tag{1}
\]
In particular this is a strong restriction on actual owners close to the general named EffectiveABC ceiling \(O(r/\log_3r)\), allowing a slowly growing number of run segments and arbitrary run lengths. It does not count all long words or show density-zero owners at lower heights.

## Uniform initial data

Write the half-word as \(V(d_1)^{k_1}\cdots V(d_m)^{k_m}\), \(1\le d_j\le A\), each \(k_j\ge1\), with the usual digit matrices. Their expanding eigenvalues \(\lambda_{d_j}\) lie in the fixed compositum K of the finitely many quadratic fields for digits up to A, are algebraic units, and the contracting eigenvalues are \(-1/\lambda_{d_j}\). All coefficient denominators from diagonalizing these fixed matrices lie in a fixed finite support S, enlarged to include 2. Set \(y_j=\lambda_{d_j}^{k_j}\); no independence across runs is required. After fixing the actual parity of each \(k_j\), the matrix entries are Laurent polynomials of individual exponents between -1 and 1 in each \(y_j\). The Gaussian norm of its first row is \(p=P(\mathbf y)\), hence clearing Laurent monomials in P yields f of individual degrees at most 4. Its coefficient logarithmic heights are \(\exp(O_{K,A}(m))=N^{o(1)}\), \(N=r\), by iterated matrix multiplication with bounded fixed coefficients (even a crude exponential bound is sufficient). Outside S they are integral. At any chosen prime \(\mathfrak p|p\) away from S, \(f(\mathbf y)\) is nonzero and divisible by \(\mathfrak p\). Put \(x=2^{2^{s_0+1}r}\), so \(x\equiv1\bmod\mathfrak p\) by native order. Each \(h(y_j)\ll_A r\), since the total word length is at most a constant times \(\log p=O(r)\) from \(p\ge F_{t+1}^2\) and the actual square target.

Let \(g=[K:\mathbb Q]^{-1}\log N\mathfrak p\ge [K:\mathbb Q]^{-1}\log p\). Suppose \(g\ge N\exp(-\sqrt{\log_3 N})\); disproving this implies (1) with a fixed field-degree multiplier. Put \(T_0=2+N/g\), so \(\log T_0=O(\sqrt{\log_3 N})\).

## Uniform ideal-grid dimensions and costs

Apply the audited dependent-block elimination at each stage, with j≤m block variables remaining and polynomial degree bound d. The box size parameter can be chosen
\[
 L=\lceil C_A m^2(d+1)N/g\rceil,\quad
 M=(L+1)^{j+1},\quad R=L(L+1)^j+\prod_{i=1}^j(L-d_i+1).
\]
Here C_A is a sufficiently large fixed constant (enlarge by an absolute amount to ensure L≥2d). The omitted column count \(h=M-R\le j d(L+1)^{j-1}\) by telescoping the products; raw selected place omitted-log cost at most \(O_A(h L (j+1)N)\le Rg/4\) with this L, uniformly in j. The evaluation vector height is \(O_A(L(j+1)N+H)\) and ≥cN, where H bounds the coefficient log heights. The former also fits within \(Rg/4\) for large N if \(H=N^{o(1)}\). The normalized outside-support saving is \(-D_K Rg\). Enumerate only the actual greedy pivot frames at finitely many fixed places, hence form-list size O_K(R). By Cramer coefficients have heights \(\operatorname{poly}(M)(1+H)\), with absolute polynomial exponents (the field is fixed), and the raw coefficient log cost is of the same form. This is negligible if \(M,H=N^{o(1)}\).

The resultant elimination of one variable, as in the companion proof, uses a primitive exponent relation with coefficients bounded by L, a unit target w of small height, a monic degree≤L binomial H(Z), and the first nonzero specialized T-coefficient of \(\operatorname{Res}_Z(H,T-f)\). It preserves a nonzero value divisible by the same \(\mathfrak p\). The new degrees have bound \(d_{\rm new}+1\ll(d+L+1)^2\) with absolute implied constant: the Sylvester determinant has size at most d+L, and each individual Laurent exponent of an entry is bounded by d+L; clearing negative exponents doubles that bound. Thus
\[
 d_{\rm new}+1\le C'_A m^4 T_0^2(d+1)^2 .
\]
Starting with d≤4, after at most m eliminations it follows that \(d+1\le(C''_A(m+1)^2 T_0)^{C 2^m}\) with absolute C, and all grids satisfy
\[
 \log M\ll_A (m+1)2^m[\log(m+2)+\log T_0]
    =o(\log_3 N).
\]
Indeed \(2^m\le(\log_3 N)^{(\log2)/20}\), so the \(\sqrt{\log_3 N}\) factor and \(\log_4 N\) losses are harmless. Consequently \(M=(\log_2 N)^{o(1)}\), \(M\log(M+2)=o(\log_2 N)\), uniformly through all stages.

## Uniform coefficient-height propagation

For completeness, use local coefficient norms of Laurent polynomials: their archimedean norm is the sum of absolute values of all coefficients, and finite-place norm is their maximum. Under multiplication these norms are submultiplicative; under addition they satisfy the triangle inequality archimedean and max inequality finite. The log-plus norm of an entire polynomial, normalized over places, is at most the sum of the individual coefficient heights plus the logarithm of its number of monomials; each coefficient height is bounded by this log-plus polynomial norm. For a determinant of size n, its polynomial norm is at most n! times the maximum entry polynomial norm to the n at archimedean places, and the same without n! at finite places. Thus the new resultant-coefficient height is bounded by \(\operatorname{poly}(M)(1+H+h(w))\) with absolute polynomial exponents: each matrix entry has at most M monomials, determinant size n≤L+d≤O(M), and its coefficients come from f and w. Selecting a T-coefficient and shifting Laurent monomials do not enlarge this bound. This avoids a factorial term multiplying heights.

The named EffectiveSubspace threshold multiplier and the pair-ratio multiplier at each grid are at most \(\exp(\exp(O_K(M\log(M+2))))\). Their logarithms are \((\log N)^{o(1)}\) uniformly by the dimension bound. Assuming \(H=N^{o(1)}\), list height and raw coefficient costs have the same form, the vector height is \(\gg N\), and all threshold and product hypotheses hold. The low relation gives either an exact collision of distinct formal monomial evaluations, or by pair-ratio descent a nonzero exponent difference with ratio height at most
\[
      (1+H)\exp(\exp(O_K(M\log(M+2)))).
\]
The x exponent vanishes (valuation at 2 would otherwise force height \(\gg N\), since all y are algebraic units). Divide the block exponent vector by its gcd and obtain the exact unit w of no larger height. The audited resultant-coefficient elimination therefore applies, removes one variable and multiplies \(1+H\) by at most the same double-exponential bound times a polynomial in M. Across at most \(m\ll\log_4 N\) stages, the logarithm of the product of these multipliers is
\[
           O(m)(\log N)^{o(1)}=o(\log N),
\]
uniformly. Starting from \(H=\exp(O_A(m))\), this proves the required \(H=N^{o(1)}\) inductively, not merely at a fixed number of stages. The coefficient integrality outside the original S is preserved by the monic binomial resultants, and all exact nonzero evaluated coefficients continue to be divisible at the same \(\mathfrak p\).

After at most m removals f is constant and nonzero (or becomes so earlier), of height \(N^{o(1)}\), still divisible by \(\mathfrak p\). Thus \(g\le h(f)=N^{o(1)}\), contradicting the proposed high g. This proves (1). No use of EffectiveABC is needed in the argument itself; its general ceiling is only a comparison.
