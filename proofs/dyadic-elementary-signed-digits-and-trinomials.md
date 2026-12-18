# An elementary signed-digit obstruction, and sparse trinomials

*AI-assisted proof note. The results concern the joint formats of an actual odd prime-power divisor and its cofactor. They are unconditional elementary refinements and do not imply squarefree infinitude.*

## 1. Same-base elementary localization

Use the Laurent anchoring and localized valuation argument in the [effective repeated-factor note](effective-localized-laurent-repeated-factors.md), but suppose all original unit summands are powers of one integer base \(b\ge2\), and the input units are \(u_i=b^{n_i}\). Allow arbitrary rational \(p\)-integral coefficient digits of logarithmic height at most \(T\), with \(p\nmid b\). Polynomial coefficients are also \(p\)-integral. The repeated exponent \(e\) and the total degree and format of the polynomial are fixed; no theorem about \(S\)-units is needed for this specialization.

Let \(N\) be the **number of variables**, counting one variable per summand in the four presentations and one per input unit. Let \(M\) be the number of expanded terms; \(M\ll_{e,F} (N+1)^{e+1}\). Each expanded coefficient has log height \(O_{e,F}(1+T)\). In any minimal nondegenerate zero block, clear coefficient denominators by their product. The maximal absolute resulting integer coefficient is at most \(\exp(O_{e,F}(M(1+T)))\). Sort the base-\(b\) exponents in that block. At a gap of length \(g\), the upper partial sum is nonzero, by nondegeneracy, and is an integer multiple of its least power \(b^{k_{\rm high}}\) (multiply by a common power of \(b\) first if there are negative exponents). The smaller partial sum has magnitude at most \(M\exp(O_{e,F}(M(1+T)))b^{k_{\rm low}}\). Therefore every gap satisfies
\[
                 g\log b\ll_{e,F} \log(M+2)+M(1+T).
\]
Any exponent difference within a block gives a ratio of height \(O_{e,F}(M\log(M+2)+M^2(1+T))\). Fix these differences, as in the general anchoring proof, now in one integer system on the original exponents. The same determinant construction gives a compatible integer anchor with every exponent bounded by
\[
 (2J+2)^{O(N)}\left(1+\frac{M\log(M+2)+M^2(1+T)}{\log b}\right),       \tag{1}
\]
where \(J=e+1+\deg F\). The crucial dimension is \(N\), not \(M\). Every basis vector of the integer kernel produces a free Laurent coordinate, specialized at an integer power of \(b\). The Laurent identity and \(p\)-local UFD argument need no change. In particular if \(F=X+c\) for fixed \(c\ne0\) and \(H^eQ=b^n+c\) with \(v_p(H)>0\), and the displayed cofactor denominator \(D\) has \(v_p(D)<(e-1)v_p(H)\), a nonconstant formal input would contradict localization. Thus the formal \(X\) is constant and \(n\) itself is bounded by (1). For fixed \(b,c,e\), whenever \(T\le n^{1-\delta}\) with fixed \(\delta>0\), this implies \(N\gg_{b,c,e,\delta}\log n\). In particular an actual odd witness \(p^e\mid 2^n+c\) has
\[
                       w_\pm(p)+w_\pm((2^n+c)/p^e)\gg_{c,e}\log n,
\]
where \(w_\pm\) is least signed binary term count. This applies at all witness heights and also to signed block digits of log height \(T\le n^{1-\delta}\). It strengthens the earlier [bound depending on \(\log\log p\)](dyadic-factorial-square-cofactor-digit-bounds.md#coupled-digit-bounds-for-the-dyadic-product) by reducing the Laurent identity modulo the actual prime, not merely bounding the scalar of the possible Laurent unit.

## 2. Signed trinomials

Let \(b\ge2\), \(n,m>0\), \(\epsilon_i\in\{-1,1\}\), and put \(V=\epsilon_0+\epsilon_1 b^n+\epsilon_2 b^m\ne0\). For any prime \(p\nmid b\) and fixed \(e\ge2\), if \(p^e\mid V\), then the combined signed base-\(b\) weights of \(p\) and \(V/p^e\) are \(\gg_{b,e}\log\max(n,m)\), except when \(e=2\) and \(V\) is in one of the following exact signed-square families:
- \(b=2,\ m=2n-2,\ \epsilon_2=\epsilon_0\), or its \(n,m\) interchange;
- \(b=4,\ m=2n-1,\ \epsilon_2=\epsilon_0\), or its \(n,m\) interchange.

In the first two displayed arrangements the exact form is respectively \(\epsilon_0(1+\epsilon_0\epsilon_1 2^{n-1})^2\) or \(\epsilon_0(1+\epsilon_0\epsilon_1 2^{2n-1})^2\). For \(e\ge3\), even these families obey the joint format bound. The proof also permits block digits \(T\le\max(n,m)^{1-\delta}\) and the localized denominator condition: use \(v_p(D)<(e-1)v_p(H)\) in the squarefree formal cases, and \(v_p(D)<(e-2)v_p(H)\) in the exceptional quadratic formal case at \(e\ge3\). The existing [trinomial field index model](dyadic-trinomial-index-model.md) concerns different prime-degree polynomials recording square factors and does not give this exponent-format bound.

Indeed the elementary anchor lifts the three terms to \(\epsilon_0+\epsilon_1 A \mathbf T^{\mathbf u}+\epsilon_2 B\mathbf T^{\mathbf v}\), where \(A,B\) are positive powers of \(b\). If the support rank is two, the two-variable trinomial \(1+\alpha X+\beta Y\) is squarefree in the Laurent ring, and full-rank monomial pullback preserves multiplicities. If just two exponents coincide, grouping them leaves at most a binomial, hence squarefree up to units, with a singleton \(p\)-unit coefficient even if the grouped coefficient vanishes. If all coincide, both input heights are bounded by (1).

It remains to check rank one with three distinct support points. After a Laurent-unit factor and reordering, the polynomial is \(C_0+C_1T^a+C_2T^d\) with \(0<a<d\), all \(C_i\) signed powers of \(b\). A repeated nonzero root \(z\) satisfies
\[
                C_1 z^a=-\frac{d C_0}{d-a},\qquad
                C_2 z^d=\frac{a C_0}{d-a}.
\]
Equating the absolute values after raising to powers \(d,a\) shows that \(d^d/[a^a(d-a)^{d-a}]\) is a pure integral power (possibly negative exponent) of \(b\). Divide \(a,d\) by their gcd, obtaining coprime \(a',d'\). The numerator \(d'^{d'}\) is at least \(2\) and coprime to the denominator \(a'^{a'}(d'-a')^{d'-a'}\). The ratio to the gcd-th power is a pure \(b\)-power with some positive valuation, so its denominator must be \(1\). Hence \(a'=1,\ d'=2\). The formal polynomial is now a quadratic in \(T^{\gcd(a,d)}\), with repeated root exactly when \(C_1^2=4C_0C_2\); multiplicity is exactly two at each nonzero pullback root. Its extreme coefficients therefore have matching signs, and \(4=b^j\) for some positive integer \(j\), so \(b=2\) or \(4\). Equality of formal exponent characters in the three-term midpoint relation and specialization give \(2E_{\rm mid}=E_{\rm end,1}+E_{\rm end,2}+j\), where the actual exponents are \(0,n,m\). The midpoint cannot be the constant term, and the asserted exceptional families follow. Outside them, localization contradicts a nonconstant formal polynomial when \(e\ge2\); at depth at least three its root multiplicity two is insufficient even on the exception. Thus both input exponents must be bounded by (1).

## 3. An elementary geometric fewnomial test

If a Laurent polynomial \(P\) over characteristic zero has support affine rank \(r\) and \(G^e\mid P\) for a nonunit Laurent factor \(G\) and \(e\ge2\), then
\[
                             \#\operatorname{supp}P \ \ge\ (e+1)r.       \tag{2}
\]
For a univariate Laurent polynomial, multiplicity of a nonzero root is strictly below its term count: at that root, vanishing of the first \(t\) logarithmic derivatives for \(t\) distinct exponents gives an invertible Vandermonde matrix (scale each column by the corresponding nonzero power of the root). Work over an algebraic closure for this argument.

Let \(s\ge1\) be the dimension of \(\operatorname{Newt}(G)\). Shift by a monomial and project the support lattice modulo the saturated span of this polytope. There are at least \(r-s+1\) nonzero fibers of \(P\), each of the form \(G^e H_i\) after monomial normalization, with Newton dimension \(s\) by Minkowski addition. In \(s=1\) each fiber has at least \(e+1\) terms by the univariate observation. For \(s\ge2\), consider any edge of \(\operatorname{Newt}(G)\). A generic exposing normal in the relative interior of its \((s-1)\)-dimensional normal cone exposes in \(\operatorname{Newt}(H_i)\) either a point or an edge parallel to it: avoid the finitely many hyperplanes perpendicular to differences not parallel to the edge. Thus it gives an edge of the fiber Newton polytope. Different original edges give different fiber edges because an exposed Minkowski face determines its two exposed summand faces (if a sum maximizes for another normal, both summands do also). On each such edge the face polynomial contains the \(e\)-th power of the nonmonomial univariate edge polynomial of \(G\), so its support has at least \(e+1\) terms, including \(e-1\) in the edge interior. Interior edge terms are disjoint across edges. Consequently that fiber has at least
\[
 (s+1)+(e-1)\frac{s(s+1)}2\ge(e+1)s
\]
terms, using at least \(s+1\) vertices and at least \(s(s+1)/2\) edges of an \(s\)-dimensional polytope. Multiply the bound by \(r-s+1\) and use \(s(r-s+1)\ge r\). This proves (2), and the bound is sharp: \((1+X_1)^e(1+X_2+\cdots+X_r)\) has support size \((e+1)r\) and affine rank \(r\) (use the second factor \(1\) if \(r=1\)).

In particular any Laurent polynomial with at most five terms and support rank at least two is squarefree, and one with at most eight terms and rank at least three is squarefree. In a same-base sparse presentation of a four- or five-term sum of signed powers of \(b\), if the formal support rank is at least two, at least one group of coinciding monomials is a singleton (with at least three surviving support points after any cancellation and at most five original terms). Its coefficient is a \(p\)-unit for \(p\nmid b\), so localization applies. Consequently any jointly sparse square witness must lie in a formal rank-\(\le1\) branch and hence yields several small integer affine relations between its exponent positions, with quantitative bounds from the projected-kernel argument. This does not itself classify the rank-one four- and five-term cases.

## 4. Ordinary unsigned digits

For fixed \(c>0,e\ge2\), any odd \(p\) with \(p^e\mid 2^n+c\) satisfies, for \(n\) large,
\[
          s_2(p)^e\,s_2((2^n+c)/p^e)\ \ge\ (1-1/e)n-O_{c,e}(1).        \tag{3}
\]
Here \(s_2\) counts ordinary binary ones. For \(c<0\), the stronger \(n-O_c(1)\) follows from the ordinary target weight by bitwise complement. This extends the [earlier positive-c carry bound](dyadic-factorial-square-cofactor-digit-bounds.md#coupled-digit-bounds-for-the-dyadic-product) to arbitrary fixed depth, even shifts and uniform treatment of small odd owners.

To prove (3), expand the nonnegative product into \(M=s_2(p)^e s_2(Q)\) powers of two. A term at exponent \(k>\lfloor\log_2 c\rfloor\) must end at target bit \(n\) after binary carry merges, and its path uses \(n-k\) merges out of at most \(M-1\). Take \(k=\lfloor\log_2 p\rfloor+v_2(c)\), which exists by taking one top \(p\) digit, the remaining least \(p\) digits (zero, since \(p\) is odd) and the least \(Q\) digit. Its exponent is at most \(n/e+O_c(1)\) since \(p^e\le2^n+c\). This covers all \(p\) above a fixed shift threshold. For a remaining fixed odd \(p\), actual divisibility implies \(p\nmid c\). The rational \(c/p^e\) is not an integer and so has some nonzero \(2\)-adic bit \(k(p)>\lfloor\log_2 c\rfloor\); if its expansion were eventually zero then it would be a nonnegative integer. The quotient \(Q\) has the same bit for every sufficiently large \(n\), by the residue modulo \(2^{k(p)+1}\). Choose this term from \(Q\) and least digits from all \(p\)'s; the carry argument gives \(M\ge n-O_{p,c,e}(1)\), uniform over the finitely many small choices. For \(c<0\), \(2^n+c=(2^n-1)-(|c|-1)\), whose ordinary weight is \(n-s_2(|c|-1)\), and carrying can only reduce the input count.

Optionally, the [checked effective abc consequence](effective-sparse-square-cofactors.md) gives \(\log p\ll_c n/\log_3 n\) for all actual odd square witnesses here. Then the same positive-\(c\) proof improves (3) to \(n-O_c(n/\log_3 n)\). This last tightening uses effective abc; (3) does not.
