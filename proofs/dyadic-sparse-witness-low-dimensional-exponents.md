# Low-dimensional exponent patterns for jointly sparse prime-power witnesses

*AI-assisted proof note. Unconditional elementary result about actual witnesses whose divisor and quotient are jointly digit-sparse; not an exclusion for unrestricted square factors.*

Fix \(b\ge2\), \(k\ge1\), \(e\ge2\), and signs \(\epsilon_0,\dots,\epsilon_k\). Let \(t=k+1\), and consider pairwise distinct positive integers \(n_i\le X\). Write
\[
 V(\mathbf n)=\epsilon_0+\sum_{i=1}^k\epsilon_i b^{n_i},\qquad
 r_*=\max\left\{\left\lfloor\frac{t}{e+1}\right\rfloor,\ 
                         \left\lfloor\frac t2\right\rfloor-1\right\}.
\]
Use the least signed base-\(b\) weight, allowing signed powers with unit coefficients and repeated positions. For every \(\eta>0\), there is \(\kappa>0\) such that only \(O_{b,k,e,\eta}(X^{r_*+\eta})\) such tuples with \(V(\mathbf n)\ne0\) admit any prime \(p\nmid b\) with
\[
         p^e\mid V(\mathbf n),\qquad
         w_\pm(p)+w_\pm\!\left(V(\mathbf n)/p^e\right)\le\kappa\log X.
\]
For \(e=2\) and four or five terms this is \(O(X^{1+\eta})\), even though there are respectively order \(X^3\) or \(X^4\) possible tuples. In the restricted branch \(p>\exp(X^\gamma)\) for any fixed \(\gamma>0\), one may replace \(r_*\) by \(\lfloor t/(e+1)\rfloor\) by choosing \(\kappa\) smaller.

## Elementary affine anchors

Use the [same-base elementary exponent anchoring](dyadic-elementary-signed-digits-and-trinomials.md) on the expansion of
\[
       (\text{signed sum for }p)^e(\text{signed sum for }V/p^e)
          =\epsilon_0+\sum_i\epsilon_i b^{n_i}.
\]
If the total signed format has \(w\) terms, the dimension of the exponent system is \(N=w+k\). There are \(O_{e,k}((w+1)^{e+1})\) expanded monomials; coefficients are signed unit digits. Every exponent difference in a minimal zero block is polynomially bounded in \(w+1\) by the base-gap argument. The row Euclidean norms of the exponent-difference matrix are bounded by a fixed constant depending on \(e\). Hence the integer anchor has coordinate magnitudes at most \(\exp(O_{e,k}(w+1))\). Also choose the explicit rational kernel spanning vectors from a maximal minor: set one free coordinate to its positive absolute determinant, all other free coordinates to zero, and solve the pivot rows by the adjugate. Their coordinates have the same bound. (An actual integral kernel basis for the Laurent identity need not satisfy this bound.) Consequently the actual input tuple lies on an affine space with integer origin and integer rational-spanning vectors of sup norm bounded by \(\exp(O_{e,k}(w+1))\); its dimension equals the formal rank of the \(k\) input characters.

## Bounding the formal rank

The lifted polynomial consists of the original \(t\) signed monomials, whose coefficients are powers of \(b\) times signs. A group of coinciding formal characters cannot cancel completely: all anchor exponents in one group differ exactly as their actual exponents \(0,n_1,\dots,n_k\), since all homogeneous variations act in the same way on that group. These exponents are distinct, and the largest of finitely many distinct integral base-\(b\) powers strictly dominates the sum of all smaller ones. This also holds for negative anchor exponents after scaling. Thus every character group survives. In particular the group containing the constant term retains character \(0\), and the affine rank of the support equals the formal input rank.

If every character group's coefficient is zero modulo \(p\), each group must have contained at least two original terms since a singleton coefficient is a \(p\)-unit. There are at most \(\lfloor t/2\rfloor\) groups, so the formal rank is at most \(\lfloor t/2\rfloor-1\). For the large-\(p\) branch this case cannot happen: after clearing a power of \(b\), each nonzero coefficient is at most \(t b^{2\exp(O_{e,k}(w+1))}\) in absolute value, smaller than \(p>\exp(X^\gamma)\) if \(\kappa\) is sufficiently small.

Otherwise the lifted polynomial is primitive at \(p\). In the localized Laurent UFD \(\mathbb Z_{(p)}[\mathbf T^{\pm1}]\), the lifted signed polynomial for \(p\) specializes to a positive \(p\)-adic valuation, so at least one of its irreducible factors does too. It cannot be associated to the constant \(p\), by primitivity of the full lifted polynomial on the right. As it remains irreducible over the characteristic-zero Laurent ring, the exact formal product identity forces an irreducible \(e\)-fold factor there. The [Newton-polytope term bound](dyadic-elementary-signed-digits-and-trinomials.md#3-an-elementary-geometric-fewnomial-test) says the formal rank is at most \(\lfloor t/(e+1)\rfloor\). This holds also if the original tuple contains actual high \(p\)-power valuation beyond the designated \(e\).

## Counting the affine spaces

For \(w\le\kappa\log X\), the integer origin and all the projected spanning vectors lie in a box of sup norm at most \(X^\delta\), where \(\delta>0\) can be chosen in advance by reducing \(\kappa\). Pick at most \(r_*\) independent projected vectors and pad the tuple of vectors with zeros. There are at most \((2\lfloor X^\delta\rfloor+1)^{k(r_*+1)}\) such descriptions. Each affine space of dimension at most \(r_*\) contains \(O_k(X^{r_*})\) integer tuples in the input box: project injectively onto a subset of independent coordinate positions. Taking \(\delta<\eta/[2k(r_*+1)]\) proves the claim. In the large-\(p\) branch also take \(\delta<\gamma/2\).

## Deterministic polynomial-exponent families

There is a direct deterministic consequence. Suppose \(n_i(y)=a_i+\sum_{j=1}^s A_{ij}y^j\), with fixed integer coefficients, eventually positive and pairwise distinct, and the \(k\times s\) nonconstant coefficient matrix has rank \(s>r_*\). Then for every actual \(p^e\) witness on such a row the joint signed digit weight is \(\gg\log y\). If it were smaller than \(\kappa\log y\), the small projected spanning matrix would have rank at most \(r_*<s\). Using a pivot minor as before, its left kernel has a rational spanning family of integer vectors of sup norm \(O(y^{\delta'})\), where \(\delta'>0\) can be made as small as desired by reducing \(\kappa\) (dimension \(k\) fixed). Since its rank exceeds the dimension of the left kernel of \(A\), one such vector \(\mathbf a\) has \(\mathbf a A\ne0\). Then \(\mathbf a\cdot\mathbf n(y)\) is an integral polynomial in \(y\) with a nonzero leading coefficient and lower coefficients \(O(y^{\delta'})\); for \(\delta'<1/2\) it has magnitude \(\gg y\). But the formal kernel relation identifies this value with the anchor value \(O(y^{\delta+\delta'})=o(y)\), contradiction. A simple example at depth two is the four-term row \(1+2^y+2^{y^2}+2^{y^2+y}\); it is not claimed squarefree and indeed factors as two binomials.


## Composite square divisors and the comparable-exponent box

The original estimate continues to hold for every integer \(D>1\) in place of \(p\), with \(D^e\mid V\). Indeed \(V\equiv\epsilon_0\bmod\ell\) for each prime \(\ell\mid b\), so every prime factor \(p\mid D\) lies outside the base support, and localization uses \(v_p(D)>0\), not irreducibility of \(D\) as an integer.

There is a stronger unconditional count for the natural boxes with \(\min_i n_i\ge X^\theta\), \(0<\theta\le 1\) fixed: in that box, for any composite or prime \(D\), the exceptional count is
\[
                   O_{b,k,e,\eta,\theta}\!\left(X^{\lfloor t/(e+1)\rfloor+\eta}\right).
\]
Thus the nonprimitive alternative disappears without any additional Wieferich assumption. Let \(N_0=\min_i n_i\), \(Q=V/D^e\), so \(D^eQ\equiv\epsilon_0\bmod b^{N_0}\). In a signed \(b\)-ary expansion of \(Q\), cancel opposite terms at like positions and carry any \(b\) equal-sign terms at one position into a term at the next position. The term count does not increase, all occupied coefficient magnitudes are now \(<b\), and positions are nonnegative (a smallest negative exponent would leave a nonzero residue mod \(b\) after clearing it, contradicting integrality). Position 0 must be present because \(Q\) is coprime to \(b\). If \(j<j'\) are consecutive occupied positions before \(N_0\), using \(N_0\) as a final sentinel, the prefix \(Q_{\le j}\) satisfies
\[
 0\ne D^eQ_{\le j}-\epsilon_0\equiv0\bmod b^{j'},\qquad
 |D^eQ_{\le j}-\epsilon_0|\le D^e b^{j+1}+1 .
\]
The nonzero assertion holds because \(Q_{\le j}\) is integral and \(D>1\). Hence each gap is \(O_{b,e}(1+\log D)\) and \(w_\pm(Q)\gg_{b,e}N_0/(1+\log D)\). A jointly sparse presentation of total weight \(\le\kappa\log X\) therefore has \(\log D\gg X^\theta/\log X\).

On the other hand, if the formal rank exceeds \(\lfloor t/(e+1)\rfloor\), then the Newton bound rules out an irreducible \(e\)-fold factor in the Laurent polynomial over \(\mathbb Q\), regardless of primitivity at any \(p\). The lifted divisor must then be a Laurent unit \(C\mathbf T^{\boldsymbol u}\), and its evaluation yields \(C=D\) times a unit in \(\mathbb Z[1/b]\). Because the lifted quotient coefficients belong to \(\mathbb Z[1/b]\), its formal product with the \(e\)-th power of this unit implies that \(D^e\) divides every grouped coefficient numerator after clearing only powers of \(b\). Those integers have magnitudes at most \(t b^{2E}\), where \(E\le X^\delta\) is the elementary anchor bound, and at least one is nonzero. This forces \(\log D\ll X^\delta\), impossible for \(\delta<\theta/2\). The affine-space count now uses the lower rank bound.

Likewise, whenever there is a group of exactly two terms in this Laurent-unit branch, actual divisibility by an ordinary odd prime square \(p^2\) with \(p\nmid b\) forces \(p\mid(n_i-n_j)\): cancel the power of \(b\) and use \(p\operatorname{ord}_p(b)=\operatorname{ord}_{p^2}(b)\), regardless of the binary sign. The character coincidence fixes that nonzero difference at its anchor value of absolute size at most \(2E\). This separately excludes ordinary square primes above \(2X^\delta\) from such a branch even without comparable inputs.
