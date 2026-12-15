# Valuation divisibility at exponential prime factors of \(f(b^n)\)

*Research note related to [Erdős #1102](https://www.erdosproblems.com/1102), December 2026. AI-assisted derivation; no priority claim.*

Let \(K\) be a number field, \(h\) the absolute logarithmic Weil height, and \(v_{\mathfrak p}\) the additive valuation normalized to take value \(1\) on a uniformizer. For a finite set \(S\) of places containing the archimedean places, write \(\mathcal O_{K,S}^{\times}\) for the \(S\)-units. The following is an application of the moving-target gcd theorem of Grieve and Wang.

**Theorem.** Fix an integer \(b>1\), a nonconstant squarefree \(f\in K[X]\) with \(f(0)\ne0\), an integer \(r\ge1\), and real constants \(C,\delta>0\). Assume that \(S\) contains all finite places dividing \(b\). There exist \(\eta>0\) and \(n_0\), depending only on the fixed data, with the following property. Increase \(n_0\) to omit the finitely many indices with \(f(b^n)=0\). For \(n\ge n_0\), let
\[
D=\frac{\sum_{i=1}^r a_i U_i}{\sum_{i=1}^r c_i V_i},
\qquad U_i,V_i\in\mathcal O_{K,S}^{\times},
\qquad a_i,c_i\in K,
\]
where the numerator and denominator are nonzero. Suppose \(h(U_i),h(V_i)\le Cn\), and every nonzero coefficient has height at most \(\eta n\). If \(\mathfrak p\notin S\), \(\log \mathrm N\mathfrak p\ge\delta n\), and \(v_{\mathfrak p}(f(b^n))>0\), then
\[
v_{\mathfrak p}(D)\in v_{\mathfrak p}(f(b^n))\mathbb Z .
\]
A sum with fewer terms can be padded with zero coefficients and \(S\)-unit coordinates equal to \(1\). The conclusion does not assume that the denominator is a \(\mathfrak p\)-unit.

**Input from Grieve–Wang.** We use Theorem 3.1 of Nathan Grieve and Julie Tzu-Yueh Wang, *Greatest common divisors with moving targets and consequences for linear recurrence sequences*, Trans. Amer. Math. Soc. 373 (2020), 8095–8126, [DOI](https://doi.org/10.1090/tran/8220), [author preprint, §3.1](https://arxiv.org/pdf/1902.09109#page=11). Divide their field-relative local logarithms and heights by \([K:\mathbb Q]\) to use absolute normalization; this changes both sides of the gcd inequality by the same factor. Here is the consequence in the form needed. Let \(z_i\in(\mathcal O_{K,S}^{\times})^d\) be a sequence, \(H_i=\max_j h(z_{i,j})\to\infty\), and let \(P_i,Q_i\in K[Z_1,\ldots,Z_d]\) be coprime at each index, each of fixed positive degree, with projective coefficient heights \(o(H_i)\). If the logarithmic gcd outside \(S\) of \(P_i(z_i),Q_i(z_i)\) is at least \(\epsilon H_i\) at every index, then there is a fixed nonzero character \(w\in\mathbb Z^d\) for which \(h(z_i^w)=o(H_i)\) on an infinite subsequence. Indeed, the large gcd rules out their alternative (i) with a smaller constant. Their alternative (ii) puts the points on small-height translates of finitely many proper algebraic subgroups; choose one subgroup along an infinite subsequence and a nontrivial character trivial on it. Equivalently one can use the fixed bounded-degree monomial relation obtained in the proof of their theorem. The theorem is stated for an arbitrary infinite index set, so it applies after all the subsequence choices below.

**Proof.** If the claimed constants do not exist, for each \(j\) choose a counterexample at \(n_j>\max(j,n_{j-1})\) with all coefficient heights at most \(n_j/j\). We therefore have a bad sequence with moving coefficient heights \(o(n)\); restrict all subsequent limits to this sequence or the specified subsequences.

Set \(x=(b^n,U_1,\ldots,U_r,V_1,\ldots,V_r)\). For each character \(w\in\mathbb Z^{1+2r}\), the values \(h(x^w)/n\) are bounded. Diagonal extraction gives a single subsequence on which they converge for every \(w\). Let \(L\) be the set of characters with limit zero. The inequalities \(h(ab)\le h(a)+h(b)\) and \(h(a^k)=|k|h(a)\) show that \(L\) is a saturated sublattice. Extend a basis of \(L\) to a basis of the full character lattice. The \(S\)-unit coordinates corresponding to \(L\) have heights \(o(n)\); call these the slow coordinates. Call the remaining coordinates \(z=(z_1,\ldots,z_d)\). They have heights \(O(n)\), and each nontrivial fixed character in \(z\) has a strictly positive limiting height divided by \(n\).

The projection of the character giving \(b^n\) onto the fast lattice is nonzero, since \(h(b^n)=n\log b\). A further unimodular change among the fast coordinates makes
\[
b^n=W_n z_1^a,\qquad a\ge1,\qquad h(W_n)=o(n),
\]
where \(W_n\) is a monomial in the slow coordinates. In particular \(H_n=\max_j h(z_j)\asymp n\).

Absorb the slow monomials in the numerator and denominator into the coefficients. The resulting Laurent polynomials, evaluated at \(z\), have bounded support and individual coefficient heights \(o(n)\). Multiply numerator and denominator separately by fixed Laurent monomials to obtain ordinary polynomials \(G_n,H'_n\). At \(\mathfrak p\) their ratio retains the valuation of \(D\), because all coordinates are \(S\)-units. Consider
\[
F_n(Z_1)=f(W_n Z_1^a).
\]
It has fixed degree, nonzero constant coefficient and individual coefficient heights \(o(n)\). It is squarefree: a root is nonzero, and by the chain rule it is simple because the corresponding root of \(f\) is simple.

Factor \(F_n\) over \(K\) into its leading coefficient times monic irreducibles in \(K[Z_1]\). The coefficients of each factor have height \(o(n)\). To see this, normalize \(F_n\) to be monic and apply the fixed-degree local root bounds, then the elementary symmetric function bounds for the coefficients of a monic factor. The nonzero resultants of distinct factors also have height \(o(n)\), by the determinant formula of fixed size. For any nonzero \(c\in K\),
\[
|v_{\mathfrak p}(c)|\,\log\mathrm N\mathfrak p\le [K:\mathbb Q]h(c).
\]
Consequently all these nonzero coefficients and resultants, as well as the leading coefficient of \(F_n\), are \(\mathfrak p\)-units for all sufficiently large indices. As \(z_1\) is also a \(\mathfrak p\)-unit, exactly one factor \(A_n\) can vanish modulo \(\mathfrak p\), and
\[
v_{\mathfrak p}(A_n(z_1))=v_{\mathfrak p}(f(b^n))=:e_n.
\]
Existence follows from \(e_n>0\), and uniqueness follows from the pairwise resultants.

Let \(g_n,\ell_n\) be the largest exponents such that \(A_n^{g_n}\mid G_n\) and \(A_n^{\ell_n}\mid H'_n\). Set \(B_n=G_n/A_n^{g_n}\) and \(E_n=H'_n/A_n^{\ell_n}\). These polynomials have bounded degrees and coefficients of height \(o(n)\): monic division in \(Z_1\) takes a bounded number of additions and multiplications on bounded-degree coefficient polynomials. They are coprime to \(A_n\), which stays irreducible on adjoining the other polynomial variables. Both evaluations are nonzero and \(\mathfrak p\)-integral. Now
\[
v_{\mathfrak p}(D)=(g_n-\ell_n)e_n+v_{\mathfrak p}(B_n(z))-v_{\mathfrak p}(E_n(z)).
\]
A counterexample forces at least one of the last two valuations to be positive. After passing to an infinite subsequence choose the same side, say \(B_n\), and fix the degrees of both \(A_n\) and \(B_n\). The chosen quotient cannot be constant on this subsequence after discarding finitely many indices, since a nonzero scalar of height \(o(n)\) is a \(\mathfrak p\)-unit.

The pair \(A_n,B_n\) now satisfies all the hypotheses of the Grieve–Wang input: both degrees are fixed and positive, the polynomials are coprime at every index, and their projective coefficient heights are \(o(H_n)\) by the stronger individual bounds. Since both evaluations vanish modulo \(\mathfrak p\), the gcd outside \(S\) is at least \([K:\mathbb Q]^{-1}\log\mathrm N\mathfrak p\ge \delta n/[K:\mathbb Q]\), using the absolute product-formula normalization of places. This is a fixed positive multiple of \(H_n\). The input gives a nontrivial character in \(z\) of height \(o(H_n)=o(n)\) on an infinite subsequence, contradicting its strictly positive limiting normalized height. This proves the theorem, including the existence of a fixed \(\eta>0\).

**Application to \(2^n+3\).** Fix \(\delta>0\), and suppose \(p\ge e^{\delta n}\) and \(p^2\mid N=2^n+3\). Neither \(p\) nor \(N/p\) admits one of the representations in the theorem for all sufficiently large \(n\): if \(v_p(N)=e\ge2\), they have valuations \(1\) and \(e-1\). This also holds with a fixed auxiliary number field, since a valuation at a prime above \(p\) multiplies all three rational valuations by the same ramification index. In particular:

* **Repeated binary blocks.** For every fixed number \(t\) of blocks there is \(\kappa>0\) such that neither integer can be written in binary as a concatenation of at most \(t\) blocks, each formed by repeating an arbitrary motif of length at most \(\kappa n\). The same follows with the stronger hypothesis that the sum of motif lengths is at most \(\kappa n\). A motif of length \(a_i\) and value \(A_i\), repeated \(m_i\) times, contributes \(A_i(2^{a_i m_i}-1)/(2^{a_i}-1)\), shifted by the total length of the blocks to its right. We may remove all leading all-zero blocks and, if the first nonzero motif has leading zeroes, keep at most one such motif’s worth of leading zeroes. Since each integer is at most \(2^n+3\), all remaining block lengths and shift exponents are \(O(n)\), uniformly for \(\kappa\le1\). Clearing the at most \(t\) geometric denominators gives a bounded number of summands in powers of 2 with coefficients \(\pm A_i\) or \(\pm1\), without needing to collect terms. These coefficients have height at most \(\kappa n\log2\). Choose the theorem’s complexity and \(C\) from \(t\) and the exponent bound first, then choose \(\kappa\log 2\le\eta\). The excluded class includes repeated strings with a linear number of ones and runs.
* **Linear recurrences.** Neither integer can be a fixed rational expression in boundedly many values of fixed algebraic linear recurrences at freely varying indices \(O(n)\), when the expression is defined. In the exponential-polynomial formula for a recurrence, repeated roots produce polynomial-in-index coefficients of height \(O(\log n)\). All nonzero algebraic characteristic roots are \(S\)-units in a suitable fixed splitting field after enlarging \(S\), and their powers have heights \(O(n)\). Clearing the rational expression therefore meets the theorem. If a recurrence also has a zero characteristic root, its zero-root contribution is confined to finitely many initial indices, which can be treated as a finite menu of constants.

The theorem and the proof provide neither an explicit \(\eta\) nor an effective threshold \(n_0\). They impose a complexity restriction on exponential square witnesses; they do not exclude square witnesses with generic digit structure, cover subexponential prime sizes, or prove squarefree infinitude.

