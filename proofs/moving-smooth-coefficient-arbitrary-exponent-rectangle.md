# Arbitrary exponent rectangles with moving finite-support coefficients

1 January 2027. Extension of the arbitrary-exponent rectangle theorem via the same Amoroso–Viada nondegenerate-subsums input. Coefficients and targets may now vary freely in a fixed finite multiplicative support, with arbitrarily slowly shrinking relative log height. Exact resonance and unrelated exponents are allowed. The exclusions on each exponent axis are short intervals instead of individual fixed coordinate values. This is an actual shared-divisor restriction, not a bound on singleton owners.

Fix multiplicatively independent positive integers \(a_1,\ldots,a_s>1\), \(s\ge2\), and a fixed finite set \(S\) of rational primes. Let \(B_*\ge1\), \(B_*=o(X)\), \(g=X/B_*\to\infty\). Allow every tuple of positive integer exponents \(1\le n_i\le X\), and every tuple of nonzero signed integers \(U_i,B_i\) supported on \(S\), satisfying
\[
       1+\sum_i\log(2|U_iB_i|)\le B_* .
\]
Exclude zero shifted integer values from the gcd under discussion. Then there exist sets \(E_i(X)\subset[1,X]\cap\mathbb Z\), each of size \(o(X)\) and with \(o(X/\log X)\) prime members, such that simultaneously for ALL allowed tuples with \(n_i\notin E_i(X)\) for every \(i\),
\[
 \boxed{\quad
 \log\gcd_i |U_i a_i^{n_i}-B_i|
     \ll_{\mathbf a,S,s}
          X\left(\frac{\log\log g}{\log g}\right)^{(s-1)/(5s)} .
 \quad}
\]
In particular fixed-coefficient arbitrary comparable exponent rectangles from the parent theorem are included, while the new statement allows all exponent ratios and moving bounded-support coefficient menus. A common prime power contributes its full common depth times its logarithm to the gcd.

## 1. Fixed menu of Subspace Theorem cells

Set \(\tau=K(\log\log g/\log g)^{(s-1)/(5s)}\) with sufficiently large fixed \(K\), \(C=\sum_i\log a_i\), \(m=\lceil(16C/\tau)^{1/(s-1)}\rceil+1\), and \(r=(m+1)^s-1\). For large \(X\), \(0<\tau<1,\ r\tau\ge16mC\). A candidate tuple with \(G=\gcd_i|U_i a_i^{n_i}-B_i|\ge e^{\tau X}\) automatically has every \(n_i\ge c\tau X\) for a fixed \(c>0\) depending only on the bases. Indeed the log size of each nonzero shifted value is at most \(n_i\log a_i+O(B_*)\), and \(B_*=o(\tau X)\). Thus no small-coordinate tuple can be exceptional.

Partition the possible ratios \(n_i/X\in[c\tau,1]\) into cells of width \(\delta=\tau/(16mC)\), with lower endpoints \(\theta_i\in[c\tau/2,1]\) for sufficiently large \(X\). There are at most \(O((m/\tau)^s)\) cells. Within each cell construct the same primitive \(x\) and rational \(y\) vectors with coordinates
\[
 x_{\boldsymbol j}=\frac{\prod_i U_i^{j_i}a_i^{j_i n_i}-\prod_i B_i^{j_i}}G,\qquad
 y_{\boldsymbol j}=x_{\boldsymbol j}/\prod_iB_i^{j_i},\qquad
 y_{\boldsymbol0}=0.
\]
Here \(0\le j_i\le m,\ \boldsymbol j\ne0\). The fixed prime support is NOT needed yet: every \(x_{\boldsymbol j}\) is integer, the vector is primitive by unit indices, all finite sup norms of \(y\) are at least 1, and their total log product is \(O(mB_*)\). At base primes the valuation of \(G\) is \(O_{\mathbf a,s}(B_*)\) because \(n_i\gg\tau X\gg B_*\) and one base divisible by the prime has higher growing-term depth than its target. For the same reason all \(|U_i|a_i^{n_i}/|B_i|>2\). The largest-index monomial quotient has greatest absolute magnitude.

Let \(M=m\sum_i\theta_i\log a_i\); take the real coordinate and finite unimodular difference forms used in the preceding signed and rectangular theorems. The real weights \(w_{j,\infty}=\sum_i(m-j_i)\theta_i\log a_i\), and finite weights \(w_{j,p}=\sum_i j_i\theta_i v_p(a_i)\log p\), sum to \(W=(r-1)M\). Nonzero weights now have lower bound \(c_2\tau>0\), with \(c_2\) fixed. For tuples in the cell,
\[
 \log H(y)\le X(M-\tau+\delta mC)+O(mB_*),\qquad
 \log(\text{normalized ratio})\le-Xw_{j,v}+O(mB_*).
\]
These are exactly the signed-vector bounds: in the latter inequality use \(n_i\ge X\theta_i\), and in the former use \(n_i\le X(\theta_i+\delta)\). Zero weights use the exact normalized ratio bound one. All constants are uniform over the arbitrary coefficient menus, by the earlier growing-coefficient calculation.

Since \(m^2 B_*/(\tau^2 X)=o(1)\) (a fixed polylogarithm of \(g\) divided by \(g\)), these errors are absorbed with \(\eta=\tau/(4M)\):
\[
 \log H(y)\le X(M-3\tau/4),\qquad
 \log(\text{ratio})\le-(1-\eta)Xw_{j,v}.
\]
The small positive \(\theta_i\) cause no extra loss beyond the just included second power of \(\tau\). Also \(M\gg m\tau\), so \(M-3\tau/4>0\) for large \(X\). As before \((M-\tau/4)(M-\tau/2)\ge M(M-3\tau/4)\), and \(r\tau\ge16M\); hence all candidates in this cell satisfy one fixed exponent system \(d_{j,v}=-(r+1/2)w_{j,v}/W\).

The height threshold is automatic: \(\log G\le\min_i n_i\log a_i+O(B_*)\) and the maximal real coordinate gives \(\log H(y)\ge(m-1/s)\sum_i n_i\log a_i-O(mB_*)\gg m\tau X\). This exceeds \(2r\log r\). Applying Evertse–Ferretti Theorem 3.1 (Ann. Math. 177 (2013), DOI 10.4007/annals.2013.177.2.4), with the same unimodular \(R\le2r,D=H^*=1,\varepsilon=1/2\) systems as before, produces at most \(\exp(O(r))\) fixed proper rational subspaces per cell. Importantly each system covers ALL allowable coefficient choices in that cell, no coefficient enumeration.

## 2. Minimal zero subsum and supported moving-ratio vectors

Choose a nonzero rational relation of each such proper subspace. Multiplying by \(G\) gives an actual monomial relation
\[
     \sum_{\boldsymbol j} h_{\boldsymbol j}
       \prod_i(U_i/B_i)^{j_i} a_i^{j_i n_i}=0
\]
with at most \(r+1\) terms, including the possible constant index zero, and fixed coefficients \(h_{\boldsymbol j}\). At any solution select a minimal nonempty zero subsum \(I\), of size at least two, with reference \(\boldsymbol j_0\in I\) having nonzero coefficient. Dividing by this term gives a nondegenerate equation in \(\ell=|I|-1\) variables, with fixed coefficients and ratio variables
\[
     z_{\boldsymbol j}
       =\prod_i\big((U_i/B_i)a_i^{n_i}\big)^{j_i-j_{0,i}},
            \qquad\boldsymbol j\in I\setminus\{\boldsymbol j_0\}.
\]
No proper left subsum vanishes by minimality. Write \(\mathcal P=S\cup\{p:p\mid\prod_i a_i\}\), a fixed finite set. The ratio vector is in the subgroup generated by the at most \(s|\mathcal P|\) fixed vectors \((p^{j_i-j_{0,i}})_{\boldsymbol j\ne\boldsymbol j_0}\) for \(i=1,\ldots,s,\ p\in\mathcal P\), together with the corresponding sign vectors of finite order. Thus it has fixed rank at most \(s|\mathcal P|\), even though all coefficients and exponents vary.

Amoroso–Viada's quantitative nondegenerate equation theorem, Theorem 6.2, *Small points on subvarieties of a torus*, Duke Math. J. (2009), DOI 10.1215/00127094-2009-056, bounds the number of possible ratio vectors by \((8\ell)^{4\ell^4(\ell+s|\mathcal P|+1)}\), with the one-variable case immediate. This bound is independent of the fixed relation coefficients; crucially we did not add the moving coefficient choices to the number of equations.

For each prescribed ratio vector take any one nonreference term, whose distinct multiindex difference \(\boldsymbol u=\boldsymbol j-\boldsymbol j_0\) is nonzero, and the corresponding fixed ratio \(z\). Let \(A\) be the fixed matrix whose \(i\)-th column is \((v_p(a_i))_{p\in\mathcal P}\). It has full column rank over \(\mathbb Q\) by multiplicative independence. Choose once a rational left inverse \(L_0\) of this matrix. Taking all valuations of \(z\) gives the vector equality
\[
   \mathbf v(z)=A(u_i n_i)_{i=1}^s+\sum_i u_i\mathbf v(U_i/B_i).
\]
Multiplying by \(L_0\), and using \(|u_i|\le m\) and \(v_p(U_i/B_i)=O(B_*)\), yields
\[
       u_i n_i=(L_0\mathbf v(z))_i+O_{\mathbf a,S,s}(m B_*) .
\]
Choose one index \(i\) with \(u_i\ne0\); since \(|u_i|\ge1\), all possible \(n_i\) from this ratio and subset lie in a single fixed real interval of length \(O(m B_*)\). Its center depends on the prescribed ratio, not on any candidate tuple. This is the appropriate interval replacement for the former exact coordinate value. Signs of coefficients do not affect the valuation argument.

There are at most \(2^{r+1}\) choices of minimal subsum in each subspace, and the reference can be fixed once for each subset. Hence every exceptional candidate tuple lies in a coordinate slab of this form, with at most
\[
 O((m/\tau)^s)\exp(O_{\mathbf a,S,s}(r^5\log(r+1)))
\]
slabs across all cells and subspaces. Collect their intervals separately on each chosen exponent axis, enlarged to one common length \(L_1\asymp mB_*\ge B_*\), to include endpoints.

## 3. Delete the coordinate intervals, including prime axes

With the selected \(\tau\), \(r=O(K^{-s/(s-1)}(\log g/\log\log g)^{1/5})+o((\log g/\log\log g)^{1/5})\). Thus \(r^5\log(r+1)\ll K^{-5s/(s-1)}\log g+o(\log g)\). Choose \(K\) so large that the total interval count times \(L_1+1\) is \(O(B_*g^{1/4})=O(Xg^{-3/4})=o(X)\). Define \(E_i(X)\) to contain every integer on a deleted interval assigned to axis \(i\), intersected with \([1,X]\).

If \(g>\sqrt X\), the total integer deletion is \(O(X^{5/8})=o(X/\log X)\), also controlling primes. If \(g\le\sqrt X\), each enlarged interval has length at least \(B_*=X/g\ge\sqrt X\). Modulus-one interval Brun–Titchmarsh bounds its prime count by \(O(L_1/\log X)\); after summing, at most \(O(Xg^{-3/4}/\log X)=o(X/\log X)\) prime values are removed. Thus every axis retains relative-density-one primes. A tuple outside all the deleted axis intervals cannot satisfy the exceptional gcd threshold. This proves the desired estimate with the chosen \(K\) in the implied constant.

There is no common exponent center, affine slope, Diophantine nonresonance, or menu count in this argument. Fixed finite support of the moving coefficients is essential to the presently proven rank bound. It controls actual shared prime powers across several independent shifted-power families, not all individual square divisors or any fixed-shift squarefree infinitude.