# Uniform shared-divisor bound on a product of near-full independent exponent sets

1 January 2027. This turns the quantitative common-gcd method into a rectangular exclusion, without restricting exponents to one affine line. It concerns common divisors across independent bases, not individual squarefree values.

Fix multiplicatively independent positive integers \(a_1,\ldots,a_s>1\), \(s\ge2\), and fixed nonzero signed integers \(u_i,b_i\). For every \(\epsilon>0\) and sufficiently large \(X\), there exist sets \(E_i(X)\subset[X,2X]\cap\mathbb Z\), each of cardinality \(O_{\mathbf a,\mathbf u,\mathbf b,s,\epsilon}(X^\epsilon)\), such that **simultaneously for every tuple** \(n_i\in[X,2X]\cap\mathbb Z\setminus E_i(X)\),
\[
 \log\gcd_{1\le i\le s}|u_i a_i^{n_i}-b_i|
 < C_{\mathbf a,\mathbf u,\mathbf b,s,\epsilon}\,
 X\left(\frac{\log\log X}{\log X}\right)^{(s-1)/(5s)}.
\]
In particular all remaining independent prime-exponent sets have relative density one. The bound includes full common valuations, regardless of individual prime height or wild status.

## 1. A finite menu of exponent systems
Put \(C=\sum_i\log a_i\). For \(0<\tau<1\) choose \(m=\lceil(16C/\tau)^{1/(s-1)}\rceil+1,\ r=(m+1)^s-1\). Thus \(r\tau\ge16mC\). Let \(G\) be the displayed common gcd, and consider an exceptional tuple \((n_i)\) with \(\log G\ge\tau X\). For multiindices \(0\le j_i\le m\) put \(v_{\boldsymbol j}=\prod_i(u_i a_i^{n_i}/b_i)^{j_i}\) and \(y_{\boldsymbol j}=(v_{\boldsymbol j}-1)/G\) for nonzero indices; set \(y_{\boldsymbol0}=0\). As in the signed coefficient companion, \(x_j=(\prod b_i^{j_i})y_j\) is a primitive integer vector: the unit-index coordinates have gcd one and each monomial difference is divisible by \(G\). Finite sup norms of \(y\) lie between one and the inverse target monomial sup norms, with product \(\exp(O_{\mathbf u,\mathbf b}(m))\). For large \(X\), \(q\)-valuations of \(G\) at primes dividing bases are bounded by fixed constants, since \(q\mid a_i\) implies \(v_q(u_i a_i^{n_i}-b_i)=v_q(b_i)\).
 
Use the real coordinate forms and the finite forms \(y_j-y_{\boldsymbol M}\), \(j\ne\boldsymbol M=(m,\ldots,m)\), including zero. All systems have determinant of absolute value one, forms of height and degree one, and at most \(2r\) distinct forms. The evaluated forms do not vanish for large \(X\): each \(|u_i a_i^{n_i}/b_i|>2\) and the largest-index monomial has strictly larger absolute value than every other one. At any place normalized absolute values are at most one.

Partition the box of ratios \((n_i/X)\in[1,2]^s\) into cells of side \(\delta=\tau/(16mC)\), with lower endpoints \(\theta_i\ge1\). There are \(O((m/\tau)^s)\) cells. In a fixed cell define
\[
 M=m\sum_i\theta_i\log a_i,\qquad
 w_{j,\infty}=\sum_i(m-j_i)\theta_i\log a_i,\qquad
 w_{j,q}=\sum_i j_i\theta_i v_q(a_i)\log q.
\]
The real index excludes zero, the finite index excludes \(\boldsymbol M\). Consequently \(M\le2mC\) and \(W=\sum_{j,v}w_{j,v}=(r-1)M\). Every positive weight is at least \(\min(\log2,\min_i\log a_i)\). The height upper bound is
\[
 \log H(y)\le X(M-\tau+\delta mC)+O_{\mathbf a,\mathbf u,\mathbf b}(m+1)
 \le X(M-3\tau/4)
\]
for \(X\gg (m+1)^2/\tau\). Since the real largest-index coordinate controls the denominator and \(n_i\ge X\theta_i\), the log real ratio is bounded by \(-Xw_{j,\infty}+O(m+1)\). The finite difference has numerator \((v_j-v_{\boldsymbol M})/G\) and finite sup norm at least one, giving log ratio \(\le-X w_{j,q}+O(m+1)\). The same threshold (with a larger fixed constant), with \(\eta=\tau/(4M)\), makes each log ratio at most \(-(1-\eta)Xw_{j,v}\) (for zero weights use the exact ultrametric/real bound one). For \(H>1\),
\[
 \log(\text{ratio})/\log H\le -w_{j,v}/(M-\tau/2).
\]
Since \(r\tau\ge8M\), \(W/(M-\tau/2)\ge r+1\). Evertse–Ferretti's quantitative Subspace Theorem (Annals 177 (2013), Theorem 3.1, DOI 10.4007/annals.2013.177.2.4) now applies with fixed exponents \(d_{j,v}=-(r+\tfrac12)w_{j,v}/W\), determinant factors one, \(\varepsilon=1/2,\ R\le2r,\ D=H^*=1\). Per cell at most \(\exp(O(r))\) proper rational linear subspaces contain the tuples of height \(>r^{2r}\). Low heights do not occur at our asymptotic choice of \(m\): indeed \(\log G\le\min_i n_i\log a_i+O(1)\) while the largest-index real coordinate and finite sup norm product give \(\log H(y)\ge(m-\tfrac1s)\sum_i n_i\log a_i-O(m+1)\gg Xm\).

## 2. Nondegenerate subsum: each subspace excludes finitely many coordinate values

A nonzero rational linear form vanishing on one such subspace yields a nonzero polynomial equation
\[
 \sum_{j\in J}c_j\prod_i a_i^{j_i n_i}=0
\]
with distinct multiindices \(J\subset\{0,\ldots,m\}^s\), nonzero rational coefficients (absorb the fixed \(u_i/b_i\)), and at most \(r+1\) terms. There is no identically zero polynomial, because some nonzero-index coefficient survives. At each solution choose a minimal nonempty zero subsum \(I\subset J\). Its size is at least two. Fix \(I\) and a reference \(j_0\in I\), divide by its term; this yields a nondegenerate equation in \(\ell=|I|-1\) variables
\[
 \sum_{j\in I\setminus\{j_0\}}d_j z_j=1,\qquad
 z_j=\prod_i a_i^{(j_i-j_{0,i})n_i}.
\]
Nondegenerate means no nonempty subsum of the left is zero, immediate from minimality. The vector \((z_j)_{j\ne j_0}\) lies in a multiplicative subgroup of \((\mathbb Q^\times)^\ell\) generated by the \(s\) fixed vectors \((a_i^{j_i-j_{0,i}})_{j\ne j_0}\); rank is at most \(s\). Theorem 6.2 of Amoroso–Viada, *Small points on subvarieties of a torus*, Duke Math. J. (2009), DOI 10.1215/00127094-2009-056, bounds the number of nondegenerate solutions by \((8\ell)^{4\ell^4(\ell+s+1)}\) (for \(\ell=1\), there is simply one possible value). This primary theorem is coefficient independent.

For each of these finitely many ratio vectors choose any \(j\ne j_0\), and an index \(i\) with \(j_i-j_{0,i}\ne0\). Multiplicative independence implies this prescribed ratio fixes \(n_i\) uniquely among integer exponent tuples: two tuples producing the ratio satisfy \(\prod_i a_i^{(j_i-j_{0,i})(n_i-n'_i)}=1\), hence every exponent difference is zero on the support, including the chosen index. If no tuple corresponds to a ratio, discard it. Thus every exceptional tuple in the subspace lies in one of at most \(2^{r+1}(8r)^{4r^4(r+s+1)}\) coordinate hyperplanes \(n_i=k\). The hyperplane coordinate need not be the same for every ratio; collect the excluded values separately in the \(s\) sets.

Combining all cells and subspaces gives at most
\[
 O((m/\tau)^s)\exp(O(r^5\log(r+1)))
 =\exp(O_{\mathbf a,s}(\tau^{-5s/(s-1)}\log(2/\tau)))
\]
excluded coordinate values in total. Choose \(\tau=K(\log\log X/\log X)^{(s-1)/(5s)}\) with sufficiently large fixed \(K\) depending on \(\epsilon\) and the bases. Then this count is \(O(X^\epsilon)\), the height/initial thresholds hold for every tuple in the dyadic box, and the desired rectangular conclusion follows. Prime density follows from the prime number theorem for fixed \(\epsilon<1\), while for any larger \(\epsilon\) use a smaller one.

For each tuple in the rectangle, every common actual prime power contributes its minimum valuation times \(\log q\) to the controlled gcd. Taking \(u_i=1,b_i=-c_i\) proves the corresponding statement for arbitrary signed fixed shifts. The result is uniform across completely unrelated comparable exponents, rather than synchronized or bounded-offset rows. It does not give an upper bound for an individual prime-square owner of a single sequence, and it does not claim closure of Erdős #1102.
