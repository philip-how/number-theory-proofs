# Effective ideal-grid ceiling for independent multi-block native half-words

AI-assisted proof note, 30 December 2026. Uses the named independently checked Effective Subspace Theorem in fixed number fields and the pair-ratio relation descent of the audited two-scale algebraic gcd theorem. This extends the one repeated-block actual owner height bound to several independently growing periodic blocks. No generic isolated-square exclusion.

Fix a dyadic color \(s_0\ge1,\ U=2^{2^{s_0-1}}\). For prime rank r, fix an actual native owner \(p^2\mid U^{2r}+1\), \(\operatorname{ord}_p(2)=2^{s_0+1}r\). Its negative-Pell cofactor is in the least compatible phase, with positive half-word whose matrix first row \((u_*,v_*)\) satisfies \(p=u_*^2+v_*^2\).

Fix a finite template of surrounding digit words \(A_0,\ldots,A_m\) (possibly empty) and repeated nonempty digit blocks \(B_1,\ldots,B_m\), \(m\ge1\). The actual half-word is
\[
              (A_0,B_1^{k_1},A_1,\ldots,B_m^{k_m},A_m).
\]
Let \(\lambda_j>1\) be the expanding eigenvalue of the digit-matrix product of \(B_j\). Assume \(\lambda_1,\ldots,\lambda_m\) multiplicatively independent. Then for arbitrary positive repetition exponents \(k_1,\ldots,k_m\), effectively
\[
                  \log p\ll_{s_0,\mathrm{template}}
                  r\left(\frac{\log_3 r}{\log_2 r}\right)^{1/(m+1)}. \tag{1}
\]
For every fixed m this is stronger than the general named EffectiveABC ceiling \(O(r/\log_3 r)\) in this specified actual profile. Sections 1–5 first prove the bound when all repetition exponents exceed a fixed positive power of r, and §6 removes that scale restriction. The theorem does not address multiplicatively dependent expanding block eigenvalues.

## 1. Effective common ideal of a power and a fixed algebraic polynomial

Let K be a fixed number field of degree D, S a fixed finite set of finite places, and \(a_0,\ldots,a_m\) fixed multiplicatively independent nonzero S-units. Let \(f\in K[Y_1,\ldots,Y_m]\) be a fixed nonzero polynomial, with coefficients integral outside S (enlarge S if needed). For positive integers \(n_0,\ldots,n_m\) set \(x=a_0^{n_0}\), \(y_j=a_j^{n_j}\), \(N=1+\max n_j\), and suppose \(\min n_j\ge c N^\eta\) for fixed \(c,\eta>0\). If a nonzero integral ideal \(\mathfrak Q\), supported outside S, satisfies
\[
                     x\equiv1,\qquad f(\mathbf y)\equiv0\pmod{\mathfrak Q},
          \qquad g=D^{-1}\log N\mathfrak Q ,
\]
then
\[
                  g\ll_{K,S,a_j,f,c,\eta}
                 N\left(\frac{\log_3 N}{\log_2 N}\right)^{1/(m+1)}. \tag{2}
\]
As usual iterated logs can be truncated for small N. This is a multi-variable ideal-grid version of the preceding number-field two-unit gcd theorem. Unlike that two-unit estimate, it assumes a polynomial lower bound on all exponential parameters and does not assert a two-scale product-height rate.

If f is constant nonzero, the common ideal is bounded and the statement trivial, so assume f nonconstant. We use the same [EffectiveSubspace exact statement](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean) as the preceding number-field gcd proof: dimension d, list of L independent-frame choices of forms of bounded height, normalized product at exponent \(D(d+1/2)h(\mathbf X)\), threshold bounded by a double-exponential factor \(\exp(\exp(O_K(d\log(d+L+2))))\) times the sum of fixed field-discriminant, selected prime norm-log mass and list-height terms. The resulting nonzero K-linear relation has projective height at most \(4^d(d+1)^2(1+h_{\rm list})\). We also use the already audited number-field pair-ratio bound: a nontrivial relation among at most M distinct S-unit monomials with coefficient log heights at most T forces two monomials to have ratio height at most
\[
                 \exp(\exp(O_{K,S}(M\log(M+2))))(1+T).
 \tag{3}
\]
This follows by the decreasing-dimension coordinate-and-sum-frame argument from the [companion two-scale proof](fermat-native-periodic-word-effective-algebraic-gcd.md).

## 2. A concrete ideal basis with codimension two

Let L be an integer at least twice every individual degree \(d_j=\deg_{Y_j} f\), and at least 2. Work in the vector space over K of polynomials in \(X,Y_1,\ldots,Y_m\) of individual degrees at most L, with the \((L+1)^{m+1}=:M\) box monomials as columns. Use the following explicit independent polynomials (formal X and Y, not the evaluations):
\[
 \begin{array}{ll}
  (X^i-1)\mathbf Y^{\boldsymbol\alpha},
   &1\le i\le L,\quad 0\le\alpha_j\le L;\\
  f(\mathbf Y)\mathbf Y^{\boldsymbol\beta},
   &0\le\beta_j\le L-d_j .
 \end{array}                                                    \tag{4}
\]
The first family is independent by comparing coefficients of monomials of positive X-degree. The second is independent because multiplication by nonzero f in the polynomial ring is injective on distinct monomials. Their spans intersect trivially by evaluating X=1: the first span vanishes there and the second consists of X-independent polynomials. Thus the total dimension R is
\[
 R=L(L+1)^m+\prod_{j=1}^m(L-d_j+1)=M-h,\quad
 0\le h=(L+1)^m-\prod_j(L-d_j+1)=O_f((L+1)^{m-1}).
\]
Every basis polynomial belongs to the ideal \((X-1,f)\); at \((x,\mathbf y)\), every coordinate of the evaluation vector \(\mathbf X\in K^R\) is integral outside S and divisible by \(\mathfrak Q\). The vector is nonzero since \(x\ne1\). All basis coefficients have bounded height depending only on f.

The projective height of the evaluation vector satisfies
\[
          \max(h(x),h(y_1),\ldots,h(y_m))-\log2
               \ \le h(\mathbf X)\le L\left(h(x)+\sum_j h(y_j)\right)+O_f(1).
 \tag{5}
\]
The lower bound uses ratios \((x^2-1)/(x-1)=x+1\) and \((x-1)y_j/(x-1)=y_j\) among coordinates in the first family. The upper bound follows by taking local maxima over box monomials and the fixed coefficient bounds of (4).

## 3. Place-wise echelon frames and product saving

At each selected place w (all archimedean places and S), sort all M box monomial columns in decreasing order of the absolute value of their evaluations at \((x,\mathbf y)\), breaking ties arbitrarily. Let \(\mathcal B\) be the R-by-M coefficient matrix of (4). Greedily choose linearly independent columns in this order until obtaining R pivot columns J. The square submatrix \(\mathcal B_J\) is invertible. Replace the basis by the normalized rows of \(\mathcal B_J^{-1}\mathcal B\), equivalently use the corresponding R independent K-linear forms in the original coordinates \(\mathbf X\).

Each normalized row has coefficient one in its own pivot column and zero at the other pivots. All its nonzero terms have evaluated monomial norm at most that of its pivot. Indeed any nonpivot column preceding the pivot was discarded because it is in the span of the earlier pivot columns, so its entry in the row of this later pivot is zero. This greedy rank argument proves the needed echelon property without assumptions on ties.

By Cramer's rule and elementary height bounds for determinants (bounded entries, size R), the coefficients of the transforming matrix and normalized rows have heights polynomial in M, with effective constants depending on fixed f,K. In each selected place the absolute value of a normalized-row evaluation is at most the norm of its pivot monomial times a local coefficient bound, and a factor M at archimedean places. Since the selected place set is fixed, the product log cost of these coefficient bounds over all rows and places is \(\operatorname{poly}(M)\). Only the R forms at each of the finitely many selected places need be included in the available list for the theorem. Thus the list length is \(O_{K,S}(R)\), not the number of all possible echelon frames; its height is \(\operatorname{poly}(M)\), uniformly in the row.

For every individual box monomial, its norm product over selected places (with archimedean weights) equals 1 by the product formula for S-units. At every place exactly h nonpivot monomials are omitted. The negative log norm of any omitted monomial is bounded by
\[
 L\left(\log^+|x^{-1}|_w+\sum_j\log^+|y_j^{-1}|_w\right).
\]
Sum over selected places with weights to get \(D L(h(x)+\sum h(y_j))\ll D L N\). Hence the raw product of all R forms over selected places has logarithm at most
\[
                       D\,O_f(h L N)+\operatorname{poly}(M).
\]
At all unselected places the original coordinates are integral and their local max norms have product at most \(\exp(-Dg)\) by the common ideal. Normalization in the checked theorem therefore bounds its left-hand side by
\[
 \exp\left(-D R h(\mathbf X)+D\,O_f(h L N)+\operatorname{poly}(M)-D R g\right). \tag{6}
\]

## 4. Effective threshold and monomial separation

Since \(x\ne1\) and \(\mathfrak Q\mid(x-1)\) outside S, \(g\le h(x)+\log2\ll N\). Assume to the contrary g exceeds a sufficiently large fixed multiple of the RHS of (2). Take \(L=\lceil C_0 N/g\rceil\), with \(C_0\) a sufficiently large fixed constant depending on m,f and the bases. This ensures the degree condition and \(L\ge2\). As \(h=O_f(L^{m-1})\), \(R\asymp_f L^{m+1}\), the omission cost in (6) is at most \(D Rg/4\), after increasing \(C_0\). Equation (5) also gives \(h(\mathbf X)\ll L N\), which can be made at most \(Rg/4\) by the same choice of constant (even for m=1). The polynomial in M coefficient cost is negligible: the contradictory assumption ensures \(M=O((N/g)^{m+1})=O(\log_2 N/\log_3 N)\), so \(\operatorname{poly}(M)=N^{o(1)}\), whereas g is \(N^{1-o(1)}\). Thus (6) is at most \(\exp(-D(R+1/2)h(\mathbf X))\).

By increasing the constant in the contradictory assumption, \(R\log(R+2)\) and \(M\log(M+2)\) are at most an arbitrarily small fixed multiple of \(\log_2 N\). The effective threshold multiplier, including the polynomial list height, is then \(N^{o(1)}\), and the finite-place set S is fixed. From (5), \(h(\mathbf X)\gg N\), so the named theorem applies. The resulting nonzero relation among the original coordinates has projective height at most \(\exp(O(R))\operatorname{poly}(M)=N^{o(1)}\); normalizing a nonzero coefficient and expanding the basis polynomials gives a relation among at most M box monomials with individual coefficient heights \(N^{o(1)}\). As the basis (4) is formally independent, this polynomial relation is nonzero. Apply (3): two distinct monomials have ratio of height \(N^{o(1)}\).

This is impossible by fixed generator independence and the polynomial lower bound on all exponents. More explicitly, the logarithmic embedding of the S-unit group modulo roots of unity is a lattice (Dirichlet's S-unit theorem). The fixed multiplicatively independent generators give real-linearly independent logarithmic vectors in this lattice: an independent list in integer lattice coordinates is independent over the rationals and hence over the reals. Since the height of an S-unit is half the sum of absolute weighted log absolute values divided by D, norm equivalence for this fixed injective linear map gives
\[
 h\!\left(\prod_{j=0}^m a_j^{e_j}\right)\gg_{K,S,a_j}\max_j |e_j|
\]
for integer exponent vectors. Distinct box monomials in \((x,\mathbf y)\) have a ratio with exponents \(e_j=n_j\Delta_j\), some nonzero integer \(\Delta_j\), hence height at least a fixed multiple of \(\min_j n_j\ge cN^\eta\). This contradicts \(N^{o(1)}\), proving (2).

## 5. Application to actual interleaved repeated blocks

The digit matrix \(V(a)=\begin{pmatrix}a&1\\1&0\end{pmatrix}\) is unimodular of determinant -1. For each nonempty block \(B_j\), its fixed product matrix is unimodular, with distinct real eigenvalues \(\lambda_j>1,\delta_j/\lambda_j\), \(\delta_j=\pm1\). As in the preceding periodic-word theorem, \(\lambda_j\) is an irrational quadratic algebraic unit and the matrix is diagonalizable over the fixed real field containing it. Fix a parity pattern of the repetition exponents k_j, from the finite possible patterns. Writing \(v_j=\lambda_j^{k_j}\), every entry of the half-matrix product
\[
        M_{A_0} M_{B_1}^{k_1} M_{A_1}\cdots M_{B_m}^{k_m}M_{A_m}
\]
is a fixed Laurent polynomial in \(\mathbf v\) with algebraic coefficients in the fixed compositum K. Thus \(p=u_*^2+v_*^2=P(\mathbf v)\) is also such a Laurent polynomial. It is nonzero because all actual digits are positive and give a nonzero p. Multiply by a fixed Laurent monomial to obtain a nonzero polynomial \(f(\mathbf v)\) whose coefficients are integral outside a fixed S. Since all v_j are units, at any prime ideal \(\mathfrak p\) above the rational prime p outside that support we have \(f(\mathbf v)\equiv0\bmod\mathfrak p\). If f were constant its value could not vanish modulo such a prime for all large r; that case is trivial.

Set \(x=2^{2^{s_0+1}r}\). Its norm-level congruence \(x\equiv1\bmod\mathfrak p\) follows from the actual native rank. The fixed generators \(2,\lambda_1,\ldots,\lambda_m\) are independent: all \(\lambda_j\) are algebraic units, so valuation at any prime above 2 excludes a nonzero exponent of 2 in a dependence, and their mutual independence is assumed.

The half-word length \(t\) satisfies \(p\ge F_{t+1}^2\gg\phi^{2t}\), hence \(\sum_j k_j\ll_{\rm template}\log p\ll r\) by the actual square target \(p^2\le U^{2r}+1\). Therefore the N of (2) is comparable to r (the exponent of 2 is a fixed multiple of r), and every repetition parameter \(k_j\ge r^\eta\gg N^\eta\) as required. Apply (2) to the common ideal \(\mathfrak p\), whose normalized log norm is at least \(D^{-1}\log p\). This immediately gives (1), uniformly over the finite parity choices.

This establishes (1) in the stated positive-power scale regime. We now remove that regime for actual half-word profiles.

## 6. Arbitrary repetition scales at independent blocks

In the actual application \(N_0=r\) is the fixed main scale and every \(k_j\ll_{\mathrm{template}}N_0\). We prove (1) with no lower bound on any \(k_j\). Suppose the common ideal at \(\mathfrak p|p\) has normalized log norm \(g\) above a sufficiently large multiple of the proposed bound; in particular \(g=N_0^{1-o(1)}\) in the lower-bound sense. Choose fixed exponents
\[
 \alpha_j=\frac{j+1}{2(m+2)},\qquad j=0,1,\ldots,m+1.
\]
There are \(m+1\) disjoint half-open bands
\([N_0^{\alpha_j},N_0^{\alpha_{j+1}})\), \(0\le j\le m\), and only m repetition parameters. Hence one band contains none. For such a j, freeze the variables with \(k_i<N_0^{\alpha_j}\) as coefficient values (inactive variables). Every remaining active exponent is at least \(N_0^{\alpha_{j+1}}\). The exponent of \(x=2^{2^{s_0+1}r}\) is always active. There are finitely many choices of j and subsets.

The polynomial \(f_{\rm act}\) after freezing is still a polynomial of bounded degrees in the active variables, with coefficients in the same fixed K integral outside the original S. Its coefficients have log heights \(O_{\mathrm{template}}(N_0^{\alpha_j})\): each is a sum of a bounded number of fixed coefficients times monomials in the frozen S-units of exponents bounded by constant multiples of the inactive k values. This uses standard sum/product height inequalities; no new finite coefficient denominator support is needed outside S, because all frozen values are S-units and original coefficients integral there. The polynomial cannot vanish identically, since its actual evaluation is the original nonzero \(f(\mathbf v)\). If no active block remains, or the polynomial is a nonzero constant, the common divisor at \(\mathfrak p\) of that constant gives \(g\le h(f_{\rm act})\ll N_0^{\alpha_j}\), which already contradicts \(g=N_0^{1-o(1)}\).

Otherwise let \(m'\in[1,m]\) be the number of active blocks. Repeat the ideal-grid argument of §§2–4 with the active variables, main scale \(N_0\) and the frozen-coefficient polynomial. Use \(L=\lceil C_0N_0/g\rceil\), taking C0 large uniformly in the finitely many subsets and bounded degree ranges. The omitted-column count is \(O((L+1)^{m'-1})\), the dimension \(R\asymp L^{m'+1}\), and under the contrary assumption both M and R log R remain within the same arbitrarily small constant multiple of \(\log_2 N_0/\log_3 N_0\) and \(\log_2 N_0\), respectively: indeed \(m'\le m\) and \(N_0/g\ll (\log_2 N_0/\log_3 N_0)^{1/(m+1)}\). The selected finite places remain S.

The only changes in the previous estimates are coefficient-height terms. In (5) the upper bound for the original coordinate vector becomes \(O(LN_0+N_0^{\alpha_j})\), while the lower bound remains \(\gg N_0\) from the coordinate ratio \(x+1\). The Cramer determinant bound now gives echelon coefficients and list height \(N_0^{\alpha_j}\operatorname{poly}(M)\), and the raw product coefficient cost is at most \(N_0^{\alpha_j}\operatorname{poly}(M)=N_0^{\alpha_j+o(1)}\). This is negligible compared with \(Rg=N_0^{1-o(1)}\) since \(\alpha_j<1/2\). The omitted monomial cost still has the same bound \(O(hLN_0)\) because active variable heights are \(O(N_0)\). Consequently the normalized product inequality for the named theorem remains valid. The explicit threshold, including list height, is \(N_0^{\alpha_j+o(1)}\), smaller than the vector height \(\gg N_0\).

The relation returned by the theorem now has projective height at most \(N_0^{\alpha_j+o(1)}\), because \(4^R(R+1)^2=N_0^{o(1)}\). Expanding it into distinct active box monomials gives a nonzero relation with the same height bound on coefficients (multiply by original coefficients and sum at most R terms). The fixed-field pair-ratio descent (3) applies; the monomials themselves have the original fixed S support, while any new coefficient support is bounded by coefficient heights as in the proof of (3). It yields two distinct monomials with ratio height at most \(N_0^{\alpha_j+o(1)}\). But every active generator has exponent at least a fixed multiple of \(N_0^{\alpha_{j+1}}\), including 2 with exponent proportional to \(N_0\); all active generators remain independent. The same S-unit log-lattice separation gives ratio height \(\gg N_0^{\alpha_{j+1}}\), a contradiction because the gap \(\alpha_{j+1}-\alpha_j\) is fixed and positive. This proves (1) for arbitrary positive repetition exponents in the fixed independent-block template.

No conclusion is claimed for multiplicatively dependent expanding eigenvalues (which may be different powers of one quadratic unit); then monomial collisions can occur at long comparable parameters and must be treated differently. No unrestricted high-index or singleton square-owner exclusion is claimed.
