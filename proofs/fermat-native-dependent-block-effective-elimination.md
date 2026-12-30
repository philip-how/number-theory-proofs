# Effective elimination of dependent blocks in native periodic half-word profiles

AI-assisted proof note, 30 December 2026. Companion to the independently checked [fixed-number-field gcd](fermat-native-periodic-word-effective-algebraic-gcd.md) and [independent multiblock ideal-grid](fermat-native-multiblock-effective-ideal-grid.md) notes. This removes the multiplicative-independence restriction on the expanding eigenvalues at the cost of a smaller absolute logarithmic exponent depending on the fixed number of blocks. No generic high-index closure.

In the same actual native plus-one prime-rank setting, fix arbitrary words \(A_0,\ldots,A_m\) and nonempty blocks \(B_1,\ldots,B_m\). If an actual square owner p has compatible negative-Pell half-word \((A_0,B_1^{k_1},A_1,\ldots,B_m^{k_m},A_m)\), with arbitrary positive repetition exponents and arbitrary dependencies among expanding quadratic units of the blocks, then for a sufficiently small effective \(\epsilon_m>0\) depending only on m,
\[
 \log p\ll_{s_0,\mathrm{template}}
               r\left(\frac{\log_3 r}{\log_2 r}\right)^{\epsilon_m}. \tag{1}
\]
For every fixed template this still improves the general named EffectiveABC ceiling \(O(r/\log_3r)\) at high height. It uses the named Effective Subspace Theorem and the multiblock grid proof from the companion note. It does not rule out lower-height owners within the template or arbitrary unstructured owners.

## 1. Common ideal setup with no independent unit requirement

As in the prior multiblock proof, by diagonalizing the fixed block matrices and fixing their repetition parity patterns (finite choices), the actual p equals a fixed Laurent polynomial of the algebraic units \(y_i=\lambda_i^{k_i}\), where each \(\lambda_i>1\) is the expanding quadratic unit of \(B_i\). Clear Laurent monomials to obtain a polynomial \(f\in K[\mathbf Y]\) over a fixed number field K with actual value nonzero and divisible at any prime ideal \(\mathfrak p\) above p, away from a fixed support set S. All the \(y_i\) are algebraic units, with no independence assumption. Keep the variable \(x=2^{2^{s_0+1}r}\), with \(x\equiv1\bmod\mathfrak p\) by the genuine native order. Set main scale \(N=r\), degree \(D_K=[K:\mathbb Q]\) and normalized ideal log \(g=D_K^{-1}\log N\mathfrak p\ge D_K^{-1}\log p\). Throughout \(h(x)\asymp N,\ h(y_i)=O(N)\) since each \(k_i\ll\log p\ll r\) by the Fibonacci lower bound on the half-word continuant and actual \(p^2\le U^{2r}+1\).

Assume contrary to (1) that \(g>C N W^{-\epsilon_m}\), where \(W=\log_2 N/\log_3 N\). Let \(T_0=2+N/g\); then \(T_0\ll W^{\epsilon_m}\) and \(g=N^{1-o(1)}\) as a lower bound. We shall successively remove block variables while keeping a nonzero polynomial f with coefficients integral outside the original fixed S, actual value nonzero divisible by \(\mathfrak p\), degree bounded by a fixed power of \(T_0\), and coefficient heights \(N^{o(1)}\). Initially f is fixed. The remaining variables are always a subset of the original \(y_i\); x is never removed.

## 2. Grid produces a small relation or formal collision

Suppose j≥1 block variables remain, and f has individual degrees at most d. If f is constant nonzero, then \(g\le h(f)=N^{o(1)}\) is already a contradiction. Otherwise take the companion box ideal basis with \(L=\lceil C_0(d+1)N/g\rceil\) (fixed sufficiently large \(C_0\)), dimensions \(M=(L+1)^{j+1}\), \(R=M-h\), where omitted-column number \(h\le j d(L+1)^{j-1}\). The degree choice \(L\ge2d\) can be enforced by increasing \(C_0\), since \(g\ll N\) from \(x\equiv1\). The basis consists of \((X^i-1)\mathbf Y^\alpha\) and \(f(\mathbf Y)\mathbf Y^\beta\) in the box; its independence and greedy pivot frame proof are exactly those in the companion ideal-grid note (they require no independence of the evaluated units).

We detail the varying-degree costs. Original coefficient heights are \(N^{o(1)}\); row-normalized pivot coefficients have heights \(\operatorname{poly}(M)N^{o(1)}=N^{o(1)}\) by Cramer's rule whenever \(M\) is a fixed power of \(T_0\). The list of frames includes only the R forms at each fixed selected place, so length \(O(R)\). The original evaluation vector height is \(O(LN+N^{o(1)})\) and at least \(h(x)-\log2\asymp N\) by coordinate ratio \(x+1\). The raw selected product log is at most \(D_K O(h L N)+N^{o(1)}\), from omitted monomial norms and coefficient costs. Since \(h=O(jd L^{j-1})\), \(R\asymp L^{j+1}\), choosing \(C_0\) sufficiently large (uniform j≤m) makes the omitted cost at most \(D_K Rg/4\); the coefficient cost and the vector height penalty fit exactly as in the companion grid. All coordinates vanish at \(\mathfrak p\), yielding the normalized exponent \(D_K(R+1/2)\) required by EffectiveSubspace.

The degree recursion below ensures \(d+1\ll T_0^{C_m}\), \(M\ll T_0^{C'_m}\) for constants depending only on m and initial template (exponents can be made to depend only on m, as initial degree is a multiplicative constant). Choose \(\epsilon_m\) so small that \(M=O(W^{1/4})\), hence \(M\log(M+2)=o(\log_2 N)\). Then the named effective threshold multiplier, even times the list height \(N^{o(1)}\), is \(N^{o(1)}\ll h(\mathbf X)\). The relation it returns has coefficients of height \(N^{o(1)}\); expanding into box monomials gives a formally nonzero polynomial relation of that height because the basis is formally independent.

If distinct formal monomials in the box have the same evaluated value, their ratio is already 1, giving a nonzero exponent-difference vector with small ratio. Otherwise the evaluated monomials are distinct S-units; apply the previously audited fixed-number-field pair-ratio descent to the nonzero expanded relation. Since its length at most M has \(M\log(M+2)=o(\log_2 N)\), this yields a pair of distinct monomial evaluations whose ratio has height \(N^{o(1)}\). In either case we obtain
\[
        h\!\left(x^{c_0}\prod_{i=1}^j y_i^{c_i}\right)=N^{o(1)},
          \qquad (c_0,c_1,\ldots,c_j)\ne0,\quad |c_i|\le L.
\]
At any prime of K above 2, all \(y_i\) are units and x has valuation proportional to N. If \(c_0\ne0\), the ratio's height is \(\gg_K N\) from that one valuation, contradiction. Hence \(c_0=0\), leaving a nonzero integer vector c on the block variables. Divide c by the gcd of its entries to make it primitive; the actual value
\[
                         w=\prod_i y_i^{c_i}
\]
still has height \(N^{o(1)}\) by exact height scaling under taking powers. It is an algebraic unit (in particular S-unit).

## 3. Remove one variable by a resultant coefficient, including zero branches

Choose an index, say j after relabeling, with \(c_j\ne0\), and invert the relation if necessary so that \(b=c_j>0\). Then \(1\le b\le L\), and the actual remaining variables satisfy
\[
                     y_j^b=w\prod_{i<j} y_i^{-c_i}.
\]
In the Laurent coefficient ring \(K[Y_1^{\pm1},\ldots,Y_{j-1}^{\pm1}]\), form the monic binomial in Z
\[
             H(Z)= Z^b-w\prod_{i<j}Y_i^{-c_i},
\]
and the polynomial resultant
\[
            \mathcal R(T,\mathbf Y)=
           \operatorname{Res}_Z\bigl(H(Z),\,T-f(\mathbf Y,Z)\bigr).
\]
Since H is monic, \(\mathcal R\) is monic of degree b in T, with Laurent polynomial coefficients over K. This operation does not require irreducibility of H. At the actual remaining values, the roots of H are exactly \(\zeta y_j\), \(\zeta^b=1\), distinct in characteristic zero. Thus
\[
 \mathcal R(T,\mathbf y)=\prod_{\zeta^b=1}(T-f(\mathbf y,\zeta y_j)).
\]
One factor value (at \(\zeta=1\)) is nonzero and divisible by \(\mathfrak p\) by the induction assumptions. Some of the other values could vanish exactly, so the full constant resultant need not work. Instead select the **first nonzero coefficient in increasing T-degree at the actual remaining values**. If z of the b values vanish, this coefficient is the coefficient of \(T^z\), equal up to sign to the product of all nonzero values. It is nonzero and divisible by \(\mathfrak p\) in K: in a splitting extension at any prime over \(\mathfrak p\), all \(\zeta y_j\) are units, f's coefficients are integral, hence all factor values are integral, and the factor at \(\zeta=1\) is divisible by \(\mathfrak p\) with at least its ramification-scaled valuation. The product has that valuation or larger, and the coefficient lies in K, so the valuation descends. This argument works even if the residue characteristic divides b, since the root product is used in characteristic zero.

The selected coefficient is a nonzero Laurent polynomial in j−1 variables. Clear its negative exponents by multiplying by a single monomial, which evaluates to a unit outside S. Denote the resulting ordinary polynomial by \(f_{\rm new}\). Its actual value remains nonzero and divisible by \(\mathfrak p\), and its coefficients remain integral outside the original S because resultant coefficients use only sums/products of f's coefficients and w, all integral there. No moving field or additional denominator primes are introduced.

## 4. Uniform degree/height control and termination

A Sylvester matrix computing \(\mathcal R\) has size at most \(b+d\) (using the Z-degree of \(T-f\)); its entries are Laurent polynomials with individual exponent absolute bounds \(O(\max(L,d))\), and coefficient heights bounded by the old f heights and \(h(w)=N^{o(1)}\), plus constants. Hence each resultant coefficient has individual Laurent exponents \(O((L+d)^2)\). After clearing negative exponents, its polynomial individual degrees satisfy
\[
             d_{\rm new}+1\ll_m (L+d+1)^2
                     \ll_m (d+1)^2 T_0^2 .
\]
This includes the case f independent of Z (then the product is a power of \(T-f\)). A coarse determinant expansion is sufficient for heights: each entry has a polynomial number in \(L+d\) of monomials, the number of determinant terms expanded into monomials is \(\exp((L+d+2)^{O_m(1)})\), and a sum/product height bound gives new coefficient heights still \(N^{o(1)}\) whenever \(L+d\) is a fixed power of \(\log_2 N\). This latter coarse factor is \(N^{o(1)}\) even raised to any fixed power. The coefficients' integrality outside S was already checked.

Initially d is fixed. After at most m removals the recursion implies \(d+1\ll_{\rm template} T_0^{2^{m+2}}\), for example (iterate the exponent update \(e\mapsto2e+2\), beginning with a bounded fixed exponent). Hence \(L+1\ll_{\rm template}T_0^{2^{m+2}+1}\) and all dimensions satisfy \(M\ll_{\rm template}T_0^{(m+1)(2^{m+2}+1)}\). Choose \(\epsilon_m\) smaller than \(1/[4(m+1)(2^{m+2}+1)]\). This ensures \(M=O(W^{1/4})\) throughout, as required in §2; all coefficient heights remain \(N^{o(1)}\) by induction because there are only m removals and every use of EffectiveSubspace/pair descent has double-exponential multiplier \(N^{o(1)}\) at these dimensions. All grids are inside the original fixed K and S, avoiding a growing field-degree loss.

If a resulting polynomial is constant before all variables are removed, or once j=0 is reached after at most m steps, its actual nonzero value is an element of K with height \(N^{o(1)}\) divisible by \(\mathfrak p\). Thus \(g\le h(f_{\rm final})=N^{o(1)}\), since the finite prime valuation contributes to the height of its inverse. This contradicts the assumed \(g\gg N W^{-\epsilon_m}=N^{1-o(1)}\). Equation (1) follows.

## Scope

The proof exploits a fixed finite template of repeated digit blocks and the fact their expanding eigenvalues are algebraic units, whereas the dyadic generator is not a unit at 2. It requires neither mutual independence of those eigenvalues, nor comparable repetition scales. It does not count all possible half-words with growingly many block types or repetition segments, and its tiny effective logarithmic exponent is not a bound on unrestricted owners. The quantitative input is the named checked Effective Subspace Theorem, not an asserted new proof of it. No fixed-shift squarefree-infinitude claim.
