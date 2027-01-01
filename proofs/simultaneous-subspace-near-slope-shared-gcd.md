# Simultaneous-subspace exclusion of large shared gcds in drifting independent-base neighborhoods

1 January 2027. This strengthens the signed quantitative gcd theorem to a continuum of near-affine exponent slopes and arbitrarily slowly shrinking relative coefficient/offset neighborhoods, without a union bound over all tuples. The key is that all candidate vectors satisfy the SAME fixed system of Subspace Theorem inequalities. Within each resulting fixed rational subspace, a pair of comparable largest monomials forces the common center into one short real interval. It concerns actual shared divisors across independent bases, not individual singleton owners.

Fix \(s\ge2\), multiplicatively independent positive integers \(a_1,\ldots,a_s>1\), and fixed **positive rational** slopes \(\theta_i>0\). Let \(X\to\infty\), \(W\ge0\), and \(B_*\ge1\) satisfy
\[
 \Delta=1+W+B_*=o(X),\qquad g=X/\Delta\to\infty.
\]
Allow simultaneously every tuple of positive integer exponents \(n_i\) with \(|n_i-\theta_i N|\le W\), for integer centers \(N\in[X,2X]\), and every tuple of nonzero signed integer coefficients and targets \(U_i,B_i\) obeying
\[
  1+\sum_i\log(2|U_iB_i|)\le B_* .
\]
Ignore zero shifted integer values (none occur for sufficiently large \(X\) under these bounds). Then on a set of \((1-o(1))X\) integer centers, and on a relative-density-one set of prime centers, simultaneously for ALL the allowed exponent and coefficient tuples,
\[
  \boxed{\quad
  \log\gcd_i |U_i a_i^{n_i}-B_i|
     \ll_{\mathbf a,\boldsymbol\theta,s}
                \frac{N}{(\log(X/\Delta))^{(s-1)/s}} .
  \quad}
\]
In particular for any fixed \(\gamma>0\), \(W+B_*\le X^{1-\gamma}\) gives the full rate \(O(N/(\log X)^{(s-1)/s})\) at almost every center, irrespective of the number of offset and coefficient tuples in the neighborhood. Fixed signed shifts and affine dilations are special cases. Every actual common square owner \(q^2\) across these \(s\) values hence has \(\log q\le O(N/(\log(X/\Delta))^{(s-1)/s})/2\) on these good centers. No upper bound on an individual square owner is asserted.

## 1. The common exponent system for the entire neighborhood

Put \(C=\sum_i\theta_i\log a_i\), choose a sufficiently large fixed constant \(K\), and write
\[
 \tau=K(\log g)^{-(s-1)/s},\qquad
 k=\lceil (4C/\tau)^{1/(s-1)}\rceil+1,\quad
 M=kC,\quad r=(k+1)^s-1.
\]
For large \(X\), \(0<\tau<1\), \(r\tau\ge4M\), \(k=O((\log g)^{1/s})\), \(r=O(K^{-s/(s-1)}\log g)+o(\log g)\). Here \(K\) is fixed before \(X\) tends to infinity.

At any candidate with \(G=\gcd_i|U_i a_i^{n_i}-B_i|\ge e^{\tau N}\) construct the same rational vector \(y\) as in the signed shifted gcd theorem, with multiindices \(0\le j_i\le k,\ \boldsymbol j\ne0\):
\[
 x_{\boldsymbol j}=\frac{\prod_i U_i^{j_i}a_i^{j_i n_i}-\prod_iB_i^{j_i}}G,\qquad
 y_{\boldsymbol j}=\frac{x_{\boldsymbol j}}{\prod_iB_i^{j_i}},\qquad y_{\boldsymbol0}=0.
\]
These \(x_{\boldsymbol j}\) are integers, and \(x\) is primitive because it contains the unit-index coordinates. Finite sup norms of \(y\) are at least 1, equal one outside the target support, and their total log product is \(O(kB_*)\). For each base prime \(p\mid\prod_i a_i\), the valuation of \(G\) is \(O_{\mathbf a,s}(B_*)\) uniformly: choose a base divisible by \(p\), and \(n_i\gg X\) ensures its growing term has larger depth than its target, whose valuation is \(O(B_*)\). Also every individual monomial base quotient \(|U_i|a_i^{n_i}/|B_i|\) exceeds 2 for large \(X\); the maximal-index quotient has strictly largest absolute value. These assertions hold uniformly since \(\Delta=o(X)\).

Use the coordinate forms at infinity and the same unimodular differences \(y_{\boldsymbol j}-y_{\boldsymbol k}\) (where \(\boldsymbol k=(k,\ldots,k)\)), including the zero index, at all base primes. Every evaluated form is nonzero by the strict quotient growth. The normalized ratios are always at most 1 by definition and ultrametricity. The forms, their determinant constants, and the set of places do NOT vary with any of the candidate tuples or centers.

Define \(t_{\boldsymbol j}=\sum_i j_i\theta_i\log a_i\). Since \(|n_i-\theta_iN|\le W\) and each absolute coefficient log ratio is \(O(B_*)\), the preceding signed-vector estimates now give
\[
 \begin{split}
 \log H(y)&\le N(M-\tau)+O(k\Delta),\\
 \log(\text{real normalized ratio at }\boldsymbol j)&\le-N(M-t_{\boldsymbol j})+O(k\Delta),\\
 \log(\text{finite normalized ratio at }p,\boldsymbol j)&
       \le-N\Big(\sum_i j_i\theta_i v_p(a_i)\Big)\log p+O(k\Delta).
 \end{split}
\]
For clarity, the finite inequality follows by bounding the difference of the two monomial quotients before dividing by \(G\) by the smaller actual \(p\)-adic valuation; the index \(\boldsymbol k\) is coordinatewise maximal, and coefficient valuations and offset valuations together cost \(O(k\Delta)\). The denominator finite sup norm is at least 1. The real inequality follows from the maximal quotient's size and the fixed fact \(|z-1|\asymp |z|\) for every nonzero monomial quotient \(|z|>2\). All errors are uniform over the entire permitted neighborhood.

The positive real and finite weights \(w_{iv}\) in these three inequalities have sum \(\mathcal W=(r-1)M\), by the same exact weight cancellation as before. Any nonzero weight has a positive lower bound depending just on the fixed bases and slopes. Since
\[
 \frac{k^2\Delta}{\tau X}=O\left(\frac{(\log g)^{(s+1)/s}}g\right)=o(1),
\]
the error absorption of the signed theorem applies simultaneously. With \(\eta=\tau/(4M)\) one obtains
\[
 \log H(y)\le N(M-3\tau/4),\quad
 \log(\text{normalized ratio})\le-(1-\eta)Nw_{iv}.
\]
Zero weights use the exact ratio bound 1. The same cross multiplication
\((M-\tau/4)(M-\tau/2)\ge M(M-3\tau/4)\)
gives the fixed simultaneous exponent system \(d_{iv}=-(r+1/2)w_{iv}/\mathcal W\), summing to \(-r-1/2\) and dominating every logarithmic normalized ratio divided by \(\log H(y)\). Here \(r\tau\ge4M\) implies \(\mathcal W/(M-\tau/2)\ge r+1\), exactly as in the signed theorem.

All candidates have height above the required threshold \(r^{2r}\): since \(G\le\min_i 2|U_i|a_i^{n_i}\) for sufficiently large \(X\), one has \(\log G\le N\min_i\theta_i\log a_i+O(\Delta)\). The maximal monomial coordinate gives \(\log H(y)\ge NM/2-O(k\Delta)\gg X k\), exceeding \(2r\log r\). The rational normalized vector is valid in the Subspace Theorem (alternatively multiply to a primitive integer vector, which changes neither the height nor normalized ratios).

Apply Evertse–Ferretti, quantitative Subspace Theorem, Theorem 3.1, Ann. Math. 177 (2013), 513–590, DOI 10.4007/annals.2013.177.2.4, as in the preceding one-system proofs. There are at most \(2r\) distinct forms, determinant constants and coefficient heights one, parameter \(1/2\), and the indicated height threshold. Thus all candidate vectors across the entire neighborhood lie in at most \(\exp(O(r))\) fixed proper rational subspaces. This is ONE application at a scale, even though offsets, coefficients, and centers all vary.

## 2. Dominant monomial pair forces a short center interval

Choose a nonzero rational linear relation in each fixed proper subspace, with coefficients \(t'_{\boldsymbol j}\) on the nonzero indices. Multiplying the relation in \(y\) by \(G\) gives
\[
 \sum_{\boldsymbol j} h_{\boldsymbol j}
       \prod_i (U_i/B_i)^{j_i}a_i^{j_i n_i}=0,
 \qquad h_{\boldsymbol j}=t'_{\boldsymbol j}\ (\boldsymbol j\ne0),
 \quad h_{\boldsymbol0}=-\sum_{\boldsymbol j\ne0}t'_{\boldsymbol j}.
\]
The coefficients \(h_{\boldsymbol j}\) of this relation are fixed for the subspace, independent of the candidate. At least one nonzero-index coefficient is nonzero. At an actual solution at least two distinct monomials with nonzero coefficients have magnitudes within a factor \(r\): choose a largest term, then one of the remaining at most \(r\) terms with magnitude at least that largest magnitude divided by \(r\), using the triangle inequality. (A one-term polynomial has no solution.)

For the two chosen distinct indices \(\boldsymbol j,\boldsymbol j'\), write \(\boldsymbol u=\boldsymbol j-\boldsymbol j'\ne0\). Comparing absolute magnitudes yields
\[
 \left|N\Lambda_{\boldsymbol u}
      +\log|h_{\boldsymbol j}/h_{\boldsymbol j'}|\right|
          \le O(k\Delta+\log r),
 \qquad \Lambda_{\boldsymbol u}=\sum_i u_i\theta_i\log a_i.
\]
Indeed the omitted exponent offset terms cost \(O(kW)\) and the omitted varying coefficient/target log terms cost \(O(kB_*)\), so the interval center on the left depends only on the fixed coefficients of the subspace, not on any of those variations. This remains true for \(j_i=0\) and for zero index coefficient treated as the constant term, and arbitrary signed coefficients are allowed because the comparison uses absolute values.

The fixed rational positive slopes and multiplicative independence guarantee every such \(\Lambda_{\boldsymbol u}\ne0\). Clearing a common denominator of the slopes expresses a fixed multiple of it as the logarithm of a positive rational whose numerator and denominator are at most \(\exp(O(k))\) and unequal. The elementary estimate \(|\log(P/Q)|\ge |P-Q|/\max(P,Q)\) thus gives \(|\Lambda_{\boldsymbol u}|\ge\exp(-O(k))\), uniformly over all index differences with \(|u_i|\le k\). For this subspace and index pair, all candidate centers therefore lie in one real interval of length at most
\[
   O((k\Delta+\log r)e^{O(k)})=:L_0.
\]
The bound is independent of the potentially very large rational subspace coefficients. Enlarge each interval to a common length \(L_0\ge\Delta\) using an appropriate absolute-for-fixed-data constant.

The number of index pairs for each subspace is at most \((r+1)^2\), so all bad centers are contained in this many intervals per subspace. Their aggregate length, also counting one for integer endpoint issues, is at most
\[
 \exp(O(r))(r+1)^2 O((k\Delta+\log r)e^{O(k)})
                \le O(\Delta g^{1/4})
\]
for all sufficiently large \(X\), after choosing \(K\) large enough. Indeed \(r=O(K^{-s/(s-1)}\log g)+o(\log g)\) and \(k=O((\log g)^{1/s})=o(\log g)\); all powers of \(r,k\) and the slope-gap inverse are \(g^{o(1)}\). Choosing \(K\) to make the subspace exponent less than \(1/8\) leaves room for all these terms. This bound holds uniformly over the entire drifting neighborhood.

## 3. Integer and prime-center consequences

The integer exceptional count is \(O(\Delta g^{1/4})=O(Xg^{-3/4})=o(X)\). For prime centers there are two cases. If \(g>\sqrt X\), the same integer count is \(O(X^{5/8})=o(X/\log X)\). If \(g\le\sqrt X\), then each enlarged interval has length \(L_0\ge\Delta\ge\sqrt X\). By the standard interval Brun–Titchmarsh upper bound (modulus one), the number of primes in an interval of length \(L_0\) is \(O(L_0/\log L_0)=O(L_0/\log X)\); intervals need only be intersected with the positive range and can be enlarged within it to this length. Summing over the interval collection gives \(O(Xg^{-3/4}/\log X)=o(X/\log X)\). The prime number theorem supplies the total prime-center asymptotic \(X/\log X\), so both cases give relative-density-one prime centers. This proves the stated bound with \(K\) in the implied constant.

The same method works for fixed positive real slopes satisfying the explicitly weaker nonresonance condition
\[
 \left|\sum_i u_i\theta_i\log a_i\right|\ge \exp(-C_1 k^\nu)
 \quad\text{for all }0\ne\boldsymbol u\in\mathbb Z^s,\ |u_i|\le k,\ k\ge k_0
\]
with fixed \(C_1>0,\nu<s\). In that case the gap inverse is \(\exp(O(k^\nu))=g^{o(1)}\), preserving the interval estimates. Rational positive slopes automatically satisfy this with \(\nu=1\). Exact resonance among effective slopes is not covered. No simultaneous control over independent slope choices varying with the center is asserted beyond the allowed fixed-slope width \(W\).