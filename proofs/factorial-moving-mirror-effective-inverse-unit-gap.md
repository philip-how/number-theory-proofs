# Effective moving-factorial mirror inverse-unit gap

AI-assisted partial theorem, 29 December 2026. This combines the five-coordinate inverse-unit argument in [the fixed-shift mirror unit theorem](dyadic-mirror-inverse-unit-gap.md) and the effective number-field Subspace Theorem input in [the moving factorial mirror low-index theorem](factorial-moving-mirror-cubic-effective-index-gap.md). The named input is the comparator-verified Sernau version of the Alpöge–Anonymous–Claude Lean result `schmidt_subspace_effective`, Theorems/Subspace.lean; see [statement and verification](https://math.mit.edu/~drew/abc-lean/index.html). The deductions here are not themselves Lean-formalized. The verification report checks the formal comparator; the identification of its formal height and local-norm definitions with the usual mathematical ones is a separate interpretation and has not been independently formalized here. In particular this is not an application of the ordinary fixed-place Subspace Theorem to varying places.

## 1. Setup and claim

Fix a positive integer \(c\) and sign \(\sigma\in\{1,-1\}\). For each sufficiently large \(n\) put
\[
 n!=S U_0^2,\quad S\text{ squarefree},\quad
 X=S U_0,\quad D=cS,\quad F(Z)=Z^3+3\sigma D Z-2DX,\quad
 2DX=L M^3
\]
with \(L\) positive cube-free and \(M\) a positive integer. As in the moving factorial mirror theorem, \(F\) is irreducible, has one real root \(\theta_0\), and if \(E=\mathbb Q(\theta)\) for a root of \(F\), then \(J=[\mathcal O_E:\mathbb Z[\theta]]\). Also
\[
 \log D,\log L=O_c(n),\qquad
 \log M=(1/3)\log X+O_c(n),\qquad
 \log X=(1/2)n\log n+O_c(n).
\]
All prime factors of \(M\) are at most \(n\), and \(\alpha=L^{1/3}\) has degree three by the same Bertrand prime argument. Write \(K=\mathbb Q(\alpha,\zeta_3)\), degree six, with \(\log|\operatorname{disc}K|=O_c(n)\). We use uniform subpower factors \(M^{o(1)}=\exp(O_c(n))\) in estimates below (the constants may also depend on fixed losses).

For every fixed \(\gamma>0\), for all sufficiently large \(n\) every unit \(\epsilon\in\mathcal O_E^\times\) with real absolute value \(R>1\) satisfies
\[
 \boxed{R>X^{-\gamma}\min\{X^2/J^5,\ X^{8/5}/J^2\}.}           \tag{1}
\]
For exactly one exterior square prime \(p\) of depth two, all other exterior primes of depth at most one, the moving mirror theorem gives \(J=p\exp(O_c(n))\); hence with any arbitrarily small extra power loss one can replace \(J\) in (1) by \(p\). The statement applies to arbitrary exterior repeated parts, using the actual index \(J\). It is meaningful when the right hand side exceeds one, and entails the corresponding lower bound for the regulator in signature \((1,1)\). It gives neither an upper bound on the regulator nor a generic square-owner exclusion.

## 2. Uniform small-relation consequence of the effective theorem

We first record the precise common consequence needed at the three approximation stages. Let \(k\in\{2,3,5\}\), let \(x\neq0\) be an integer vector of dimension \(k\) and max norm at most \(M^{O(1)}\). At the real place use \(k\) independent algebraic forms in \(K\) whose coefficients have absolute logarithmic heights \(O_c(n)\); at every rational prime \(\ell\le n\) use the coordinate forms. Suppose their unnormalized real-and-finite product has absolute value at most \(M^{-\delta}\) for some fixed \(\delta>0\). The same field and inventory argument as in the parent factorial mirror theorem gives a nonzero integer relation
\[
 \sum_i c_i x_i=0,\qquad |c_i|\le \exp(O_c(n)).                \tag{2}
\]
Here is why this conclusion does not need an independent lower bound on the primitive vector height. Divide by the positive integer gcd \(g\); the unnormalized product is multiplied by \((g_{\le n}/g)^k\le1\). Let \(H_0\) be the max norm of the resulting primitive integer vector. At every infinite place of \(K\), choose conjugates of the displayed forms that map to the same real form coefficients under that place's chosen embedding. This is possible since \(K/\mathbb Q\) is normal. Their union and the coordinate forms are a bounded-size inventory of heights \(O_c(n)\) (include the initial coefficient 1 as in the named theorem). At all places of \(K\) above \(\ell\le n\) use the coordinates. The normalized product on this vector is at most \(H_K^{-k}M^{-6\delta}\), with \(H_K=H_0^6\), by the same local multiplicity and primitive-vector normalization calculation as in the parent theorem. Since \(H_0\le M^{O(1)}\), choose the parameter in \(\texttt{schmidt_subspace_effective}\) fixed sufficiently large so that this product is at most \(H_K^{-k-1/(t+1)}\). All theorem-threshold terms divided by the field degree are \(O_c(n)\), as the field discriminant, inventory heights, and sum of log norms of finite places have these bounds.

If \(\log H_0\) exceeds the required threshold, the effective theorem supplies a nonzero \(K\)-linear relation of projective logarithmic height \(O_c(n)\). Normalize one nonzero coordinate to 1, then take field traces and clear the bounded-height rational denominators exactly as in the parent theorem, giving (2). If \(\log H_0\) does not exceed the threshold, all primitive integer coordinates are already bounded by \(\exp(O_c(n))\), and two coordinates give an elementary nonzero orthogonal integer vector of this size (if only one coordinate is nonzero, use another coordinate axis). Thus (2) holds in either case. This also covers a zero product; alternatively a vanishing coordinate directly supplies a small relation.

We will use also the elementary separation fact that if \(u\) is an irrational algebraic number of bounded degree and logarithmic height \(O_c(n)\), and \(v\) is rational of logarithmic height \(O_c(n)\), then
\[
 |u-v|\ge\exp(-O_c(n))=M^{-o(1)}.                            \tag{3}
\]
This follows from the nonzero difference, its bounded degree, the height inequality \(h(u-v)\le h(u)+h(v)+\log2\), and the product formula bound for a nonzero algebraic number at an individual absolute value. All moving irrational expressions below have degree at most three and height \(O_c(n)\) by the elementary height inequalities, even when rational coefficients in (2) vary with \(n\).

## 3. Main inverse-unit approximation

Assume the reverse of (1) for arbitrarily large \(n\). By sign adjustment make the real embedding of \(\epsilon\) positive. Its inverse \(\psi=\epsilon^{-1}\) has real value \(1/R\), and conjugate complex moduli \(\sqrt R\), by the absolute norm-one identity. Write
\[
 \psi=(A+B\theta+C\theta^2)/J,\qquad
 A,B,C\in\mathbb Z,\qquad V=J\sqrt R .
\]
The roots scaled by \(\alpha M\) tend to the distinct cube roots of unity; their mutual differences are comparable to \(\alpha M\). Hence Vandermonde interpolation gives
\[
 |A|\le V M^{o(1)},\quad |B|\le V M^{-1+o(1)},\quad
 |C|\le V M^{-2+o(1)}.
\]
The assumed bound gives
\[
 J^5R\le M^{6-3\gamma+o(1)},\quad
 J^2R\le M^{24/5-3\gamma+o(1)},\quad
 J\le M^{6/5+o(1)},\quad V\le M^{12/5-3\gamma/2+o(1)},\quad
 |C|\le M^{2/5-3\gamma/2+o(1)}.                              \tag{4}
\]
The bound for \(J\) uses \(R>1\).

If \(C=0\), at each exterior prime \(p>n\) with \(j_p=v_p(J)>0\), the simple/double-root decomposition from the parent theorem supplies a pair of roots with unit difference at \(p\). The integrality of their two values of \((A+B\theta)/J\) forces \(v_p(B),v_p(A)\ge j_p\). Divide \(A,B,J\) by the full exterior part of \(J\). The remaining denominator \(J_{\rm int}\) is \(\exp(O_c(n))\): the internal part of the row \(n!+\sigma c\) is exactly \(c\) for sufficiently large \(n\), and the internal part of the polynomial discriminant is at most \(108c^3S^3\), as in the parent theorem. Thus \(\psi=(a+b\theta)/J_{\rm int}\) with integers \(a,b\), \(b\neq0\) since it is a nonrational unit. Its norm implies \(|F_h(a,-b)|=J_{\rm int}^3=M^{o(1)}\), where \(F_h\) is the binary homogenization. The effective moving binary cubic bound of the parent theorem gives \(|b|>X^{5/9-\gamma'}=M^{5/3-3\gamma'+o(1)}\) with any fixed small \(\gamma'>0\). But interpolation gives \(|b|\le J_{\rm int}\sqrt R\,M^{-1+o(1)}\le M^{7/5+o(1)}\) by (4), a contradiction. This removes \(C=0\).

For \(C\neq0\) put \(A_0=A-2\sigma D C\). It obeys the same bound \(VM^{o(1)}\) since \(D=M^{o(1)}\). The expansions
\[
 \theta_0=\alpha M-\frac{\sigma D}{\alpha M}+O(M^{-5+o(1)}),\qquad
 \theta_0^2+2\sigma D
 =\alpha^2M^2+\frac{D^2}{\alpha^2 M^2}+O(M^{-4+o(1)})
 \tag{5}
\]
follow from the root estimate in the parent theorem, then squaring. The real identity is
\[
 A_0+B\theta_0+C(\theta_0^2+2\sigma D)=J/R.                  \tag{6}
\]
Use the five integer coordinates
\[
 x=(M^2 A_0,M^3 B,M^4 C,MB,C).
\]
The first archimedean form
\[
 x_1+\alpha x_2+\alpha^2 x_3-(\sigma D/\alpha)x_4+
                 (D^2/\alpha^2)x_5
\]
is bounded by \(M^{o(1)}(JM^2/R+V M^{-4})\), by (5)–(6); the other four forms are the coordinates \(x_2,x_3,x_4,x_5\). Their archimedean product is at most \(V^4 M^{2+o(1)}\), and the full finite coordinate product at primes \(\ell\le n\) is at most \(M^{-10}\), since \(M\) is supported there. The complete product is therefore
\[
 M^{o(1)}(J^5 R M^{-6}+J^5R^{5/2}M^{-12})\le M^{-\delta}
\]
for fixed \(\delta>0\) by (4). The vector norm is polynomial in \(M\). Applying (2) yields a nonzero integer relation
\[
 c_1M^2 A_0+c_2M^3 B+c_3 M^4 C+c_4MB+c_5C=0,\qquad
 |c_i|\le M^{o(1)}.                                        \tag{7}
\]
Unlike the fixed-shift proof, these coefficients need not be constant along rows. The following two further applications of (2)–(3) deal with this.

## 4. Removing all moving small relations

First suppose, on any subsequence, that
\[
 B/C=\rho M+\rho'/M+O(M^{-3+o(1)}),                         \tag{8}
\]
for rationals \(\rho,\rho'\) of logarithmic heights \(O_c(n)\), not necessarily fixed. Equations (5)–(6) give
\[
 A_0/C=\lambda M^2+\mu+O(M^{-2+o(1)})+J/(RC),
 \quad
 \lambda=-\alpha\rho-\alpha^2,\quad
 \mu=-\alpha\rho'+(\sigma D/\alpha)\rho .
\]
The coefficient \(\lambda\) is irrational (a rational value would give a quadratic equation over \(\mathbb Q\) for \(\alpha\)). Use the three coordinates \((A_0,M^2 C,C)\), their last two as archimedean forms and the form \(A_0-\lambda M^2 C-\mu C\); use all coordinate forms at \(\ell\le n\) as before. Their product is
\[
 M^{o(1)}(|C|^3 M^{-2}+J|C|^2/R)
 \le M^{o(1)}(|C|^3 M^{-2}+J^3 M^{-4}).
\]
By (4) this is a negative fixed power of \(M\). Apply (2), giving \(a_1A_0+a_2M^2 C+a_3 C=0\) with coefficients \(M^{o(1)}\), not all zero. If \(a_1=0\), \(a_2M^2+a_3=0\) is impossible for sufficiently large \(M\) except when both zero. Otherwise
\[
 |\lambda+a_2/a_1|
 \le M^{-2+o(1)}+J/(R|C|M^2)
 \le M^{-4/5+o(1)}
\]
using \(R>1,|C|\ge1\) and (4). This violates (3). Thus (8) is impossible for all sufficiently large \(n\), including \(B=0\).

Now suppose \(c_1\ne0\) in (7). Divide (7) by \(c_1M^2\) and eliminate \(A_0\) in (6), writing \(r_i=c_i/c_1\):
\[
 B(\theta_0-r_2M-r_4/M)+C(\theta_0^2+2\sigma D-r_3 M^2-r_5/M^2)=J/R .
\]
The leading coefficient \(\alpha-r_2\) of the first parenthesis has magnitude at least \(M^{-o(1)}\) by (3). Dividing and using (5) yields
\[
 B/C=\kappa M+O(M^{-1+o(1)})+
                     O(J M^{-1+o(1)}/(R|C|)),\qquad
 \kappa=(r_3-\alpha^2)/(\alpha-r_2).
\]
The coefficient \(\kappa\) is irrational (a rational value again gives a quadratic equation for \(\alpha\)). Apply (2) with two coordinates \((B,MC)\), archimedean forms \(B-\kappa MC,MC\), and coordinate forms at all \(\ell\le n\). Their product is at most
\[
 M^{o(1)}(|C|^2/M + J|C|/(RM))
 \le M^{o(1)}(|C|^2/M+J^2/(\sqrt R\, M^3)),
\]
a negative fixed power by (4). We obtain a nonzero relation \(b_1B+b_2MC=0\) with \(b_i=M^{o(1)}\). Since \(C\neq0\), \(b_1\neq0\). The ratio \(B/(MC)\) is thus a rational of logarithmic height \(O_c(n)\), at distance from \(\kappa\) at most
\[
 M^{-2+o(1)}+J M^{-2+o(1)}/(R|C|)
 \le M^{-4/5+o(1)}
\]
by (4), contradicting (3).

Finally if \(c_1=0\), (7) becomes
\[
 (c_2 M^3+c_4 M) B+(c_3 M^4+c_5) C=0.
\]
If \(c_2\neq0\), division and rational expansion of the denominator (the coefficients and their nonzero reciprocals have size \(M^{o(1)}\)) give exactly (8) with rational coefficients of logarithmic heights \(O_c(n)\). If \(c_2=0,c_4\neq0\), then \(B/C=-(c_3/c_4)M^3-(c_5/c_4)M^{-1}\). Nonzero \(c_3\) is impossible for large \(M\) by the coefficient sizes and \(|B/C|\le |B|\le M^{7/5+o(1)}\); otherwise (8) holds. If \(c_2=c_4=0\), \(c_3M^4+c_5=0\) contradicts the coefficient-size bound and the nontriviality of (7) because \(C\neq0\).

All possibilities contradict the reverse of (1). This proves the uniform factorial unit gap using the stated effective theorem. It gives no guarantee of a unit small enough to contradict the actual square-owner equation.
