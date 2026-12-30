# Uniform high-owner ceiling for compressed block-length vocabularies

AI-assisted proof note, 30 December 2026; independently checked extension of the [growing-run theorem](fermat-native-growing-run-high-owner-ceiling.md) and [dependent-block elimination](fermat-native-dependent-block-effective-elimination.md). Actual native square owners only, using the named [Effective Subspace Theorem](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean) via the [ideal-grid proof](fermat-native-multiblock-effective-ideal-grid.md). Not a generic fixed-shift resolution.

## Claim

Fix a color \(s\ge1\), \(U=2^{2^{s-1}}\), and a finite repertoire \(\mathcal B\) of nonempty positive continued-fraction digit words. For prime rank \(r\), consider an actual native square owner \(p^2\mid U^{2r}+1\) with \(\operatorname{ord}_p 2=2^{s+1}r\) and its least compatible negative-Pell half-word \(W\), whose matrix first row has Gaussian norm \(p\). Suppose \(W\) admits a decomposition
\[
 W=B_{i_1}^{k_1}\cdots B_{i_T}^{k_T},\quad
 B_{i_j}\in\mathcal B,\quad k_j\ge1,
\]
having at most \(m\) distinct ordered pairs \((B_{i_j},k_j)\) among its \(T\) segments. No restriction on their order, equality or unequal repetition scales. Write \(E=\log_3 r\), \(Q=(m+1)2^m\), and \(K_0=\log(T+2)+\log(m+2)\). There exists an effective constant \(\kappa>0\), depending only on \(s,\mathcal B\), such that, uniformly for such decompositions with
\[
 QK_0\le \kappa E/2,
\]
one has
\[
 \log p\ll_{s,\mathcal B} r \exp\!\left(-\frac{\kappa E}{2Q}\right).
\tag{1}
\]
All iterated logarithms may be truncated below a fixed constant for bounded ranks. In particular for fixed \(m\), there exist \(\rho_m,\epsilon_m>0\) such that the conclusion \(\log p\ll r(\log_2 r)^{-\epsilon_m}\) holds for arbitrary orderings of up to \(T\le(\log_2 r)^{\rho_m}\) repeated-block segments selected from only \(m\) block-length types. The bound also sharpens the previously checked growing-run estimate: for \(T=m\le\log_4 r/20\) and fixed digit alphabet, \(\log p\ll r\exp[-\kappa\log_3 r/(2(m+1)2^m)]\), which beats \(r\exp(-\sqrt{\log_3 r})\) for large r. These are compression restrictions, not an exclusion of arbitrary words.

## Proof

Label the distinct pairs by \(j=1,\ldots,m\) (or decrease m to the actual number, which improves the condition and estimate) and set \(y_j=\lambda_{B_j}^{k_j}\), where the expanding eigenvalues of the fixed block matrices lie in a fixed finite compositum \(K\) and are algebraic units. Fix the actual repetition parities. The matrix of each repeated segment is a Laurent polynomial matrix of degree exponents \([-1,1]\) in its corresponding variable with coefficients from a finite fixed set, using diagonalization of the block matrix of determinant ±1. The product has entries with exponents in variable j between minus and plus its occurrence count, hence \(p=P(\mathbf y)\) from the Gaussian norm of the first row. Clear Laurent monomials to obtain a polynomial \(f\), nonzero at the actual units, degree in each variable at most \(4T\). All coefficients are integral outside one fixed support S including places over 2 and all diagonalization denominators.

We can use a uniform linear logarithmic coefficient-height bound instead of exponential in T. At each archimedean place, take for each matrix entry the sum of absolute values of all Laurent coefficients; at a finite place take their maximum. These polynomial norms are submultiplicative and satisfy respectively triangle/max bounds under addition. Multiplying two 2-by-2 matrices costs at most a factor 2 at an archimedean place and no extra factor at a finite place. Every initial matrix factor has norms bounded over a fixed finite list of coefficient matrices, with all finite norms at most 1 outside S. Thus the log-plus product-entry norms summed over places, and those of its squared first-row norm (with a final factor 2 archimedean), are \(O_{K,\mathcal B}(T+1)\). The height of each coefficient is bounded by that log-plus norm sum. Laurent shifts do not change coefficient norms. So the individual logarithmic coefficient-height bound \(H_0=O(T+1)\) is valid.

Set \(N=r\), \(\mathfrak p\mid p\) outside fixed S, \(g=[K:\mathbb Q]^{-1}\log N\mathfrak p\), \(x=2^{2^{s+1}r}\equiv1\bmod\mathfrak p\). Then \(\mathfrak p\mid f(\mathbf y)\ne0\). Total expanded word length \(\ll\log p\ll_s N\) by the Fibonacci continuant lower bound and actual square divisibility, so \(h(y_j)\ll_{s,\mathcal B}N\) uniformly. In particular \(g\ll_s N\). Suppose \(g\ge Ne^{-u}\), where \(u=\kappa E/(2Q)\). Put \(T_0=2+N/g\ll e^u\).

Apply the audited uniform dependent-block elimination grid, now with initial degree \(d_0\le4T\) and height \(H_0=O(T+1)\). At j remaining variables and degree d choose \(L=\lceil C m^2(d+1)N/g\rceil\), \(M=(L+1)^{j+1}\); increase C (depending only on the fixed field/repertoire/color) to ensure \(L\ge\max(2d,2)\). The previous omitted-column count \(h\le jd(L+1)^{j-1}\), dimension \(R\ge L(L+1)^j\), selected places, and coefficient bounds apply as before. If coefficient heights are \(H=N^{o(1)}\), the raw omitted-log cost and coordinate height penalty each fit within \(Rg/4\), since the former is \(O(h L(j+1)N)\) and the latter is \(O(L(j+1)N+H)\). Cramer's coefficient and form-list heights and costs are polynomial in M times \(1+H\) with absolute exponents for fixed K. The outside-support saving is \(-[K:\mathbb Q] Rg\). The theorem and pair-ratio descent return either a formal monomial collision or an exponent difference bounded by L giving a ratio of height \(\le (1+H)\exp(\exp(O_K(M\log(M+2))))\). Its x exponent must vanish if this is \(N^{o(1)}\), by the valuation at 2. This yields the exact small-height unit relation on block variables as in the checked growing-run proof (divide exponent gcd), and its monic-binomial resultant-coefficient elimination removes one variable. It preserves a nonzero evaluated coefficient divisible at \(\mathfrak p\), and integral coefficients outside S. The degree bound is \(d_{\rm new}+1\le C' m^4 T_0^2(d+1)^2\) and each height bound grows by at most \(\operatorname{poly}(M)\) times the same double-exponential multiplier. These proofs are independent of how many occurrences represented a given variable; the only initial changes are \(d_0,H_0\).

For precision, the degree recurrence gives, for all stages,
\[
 \log(d+1)\le 2^m\big[\log(d_0+1)+C_1(\log(m+2)+\log T_0)\big].
\]
Consequently, for a uniform effective \(C_2\) depending only on the fixed color/repertoire,
\[
 \log M\le C_2 Q\,[K_0+u].
\]
This follows from \(\log(L+1)\le C+\log(d+1)+2\log(m+2)+\log T_0\), with the harmless additive constants absorbed by \(K_0\). Choose \(\kappa>0\) sufficiently small, in particular \(C_2\kappa<1/2\). By the asserted compression condition and choice of u, \(\log M\le E/2\), so \(M\log(M+2)=o(\log_2 N)\) uniformly at every stage. Each double-exponential multiplier has logarithm \(\exp(O_K(M\log(M+2)))=(\log N)^{o(1)}\). Also the same condition implies \(\log(T+2)=O(E)\), hence \(H_0\le(\log_2 N)^{O(1)}=N^{o(1)}\), and \(m=O(\log_4 N)\). Across at most m elimination steps the product of all height multipliers still has logarithm \(O(m)(\log N)^{o(1)}=o(\log N)\), inductively validating all the height hypotheses above. The threshold of the effective theorem is \(N^{o(1)}\) while the coordinate vector height is \(\gg N\); all coefficient costs are negligible relative to \(Rg\). On the other hand \(g\ge Ne^{-u}=N^{1-o(1)}\), uniformly.

At termination the evaluated surviving constant is nonzero, of height \(N^{o(1)}\), and divisible at the same prime ideal, so \(g\le h(f_{\rm final})=N^{o(1)}\), contradiction. Thus \(g<Ne^{-u}\), and \(\log p\le[K:\mathbb Q]g\) yields (1); bounded p in S is absorbed by the implied constant. For fixed m, select \(\rho_m<\kappa/(4Q)\) to satisfy the condition for sufficiently large r and \(\epsilon_m=\kappa/(2Q)>0\). For \(m=T\le\log_4 r/20\), \(QK_0=o(E)\) and \(E/Q\gg\sqrt E\), giving the stated improvement.

Scope: fixed repertoire means fixed field/support; no claim for a growing dictionary containing arbitrary long words. A high owner can evade the restriction by using too many distinct pairs or too many segments. The quantitative ingredient is the named checked EffectiveSubspace theorem and its audited pair-ratio descent, not a new proof of it. No isolated-square or fixed-shift infinitude conclusion.