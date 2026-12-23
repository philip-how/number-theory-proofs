# Rough primitive divisors and the small-cofactor side of algebraic owner graphs

*AI-assisted partial result, 23 December 2026. Fixed-graph and ultra-short-program statements below are unconditional; the intermediate uniform root-field screen uses the explicitly specified GRH. These exclude actual structured primitive divisors and cofactors, not the unrestricted native Wieferich obstruction.*

Fix a dyadic color \(s\ge0\), put \(d=2^s\), \(C=2d\), \(F(X)=X^d+1\), and \(\kappa=F(2)=2^d+1\). For odd prime ranks \(r>\kappa\), let
\[
             L_r=\frac{F(2^r)}{\kappa}=\Phi_{Cr}(2).
\]
Every prime factor \(p\) of \(L_r\) has *exact* order \(Cr\) modulo \(p\). Indeed \(2^{dr}\equiv-1\bmod p\) gives order \(C\) or \(Cr\). If it is \(C\), then \(p\mid\kappa\), and LTE gives \(v_p(F(2^r))=v_p(\kappa)+v_p(r)=v_p(\kappa)\) because \(r>\kappa\), impossible for \(p\mid L_r\). Thus each prime factor is \(>Cr\ge2r\) and identifies its unique rank \(r\) in this color. In particular any divisor \(D>1\) of \(L_r\) is composed entirely of primes exceeding \(r\); \(D\) itself need not be prime. This full roughness, not merely the primality of one owner, is the key.

## 1. Rational rank graphs for genuine primitive divisors

All conclusions of the [rational prime-rank graph sieve](fermat-rational-prime-rank-graph-sieve.md) transfer from a true primitive prime \(p\) to an arbitrary **nontrivial primitive divisor** \(D\mid L_r,\ D>1\). In particular:
- Under the stated root-field Dedekind GRH, for any dyad-dependent menu of coprime rational functions \(D=U(r)/V(r)\) with degree and logarithmic height bounded by fixed powers of \(\log R\), the rank count in \(R<r\le2R\) is
\[
    \ll J_R\left(\frac{R(\log\log R)^2}{(\log R)^2}+R^{1/2}\right),
\tag{1}
\]
where \(J_R\) is the menu cardinality.
- The two unconditional graph regimes and the explicit odd-binomial regime of that note retain their bounds, including the fixed-graph consequence that the ranks for any prescribed fixed rational function have summable reciprocals.
- The effective unconditional ultra-short-program rational branch range of the [arithmetic-program sieve](fermat-arithmetic-program-complexity-sieve.md), with root discriminant logarithm \(o(\log\log R)\), normal-closure degree and discriminant subpolylogarithmic as specified there, transfers as well.

Here is the complete reason the transfer is valid. If \(U\) is nonmonomial, select a primitive irreducible numerator factor \(G(T)\) of positive degree with \(G(0)\ne0\), as in the previous rational sieve. At good primes \(\ell\) outside the leading/discriminant/constant/resultant exceptions, if \(\ell\mid G(r)\), then \(\ell\mid D\), since \(\ell\nmid V(r)\) and \(D V(r)=U(r)\). For \(\ell<r\) this is impossible by the actual primitive factor order, even when \(\ell<D\) but \(D\) is composite. The rank \(r\) itself also avoids zero mod each sieve prime. Thus the forbidden residue classes for the two-linear-family Selberg sieve, and all its exact root-field degree/height/error estimates, are unchanged. In the unconditional fixed-degree, odd-factor and ultra-short regimes the exceptional-character root-field arguments are likewise unchanged.

If \(U=aT^j\) is monomial (including \(j=0\)), then \(D\mid U(r)\) and \((D,r)=1\), so \(D\mid a\). As \(D>1\), at least one prime factor of \(a\) above \(R\) must have exact order \(Cr\), and hence determine that one rank. The actual rank count is at most \(\log|a|/\log R\), exactly the monomial bound needed in the prior sieve. This proves the transfer for all the stated regimes with no assumption of primality of \(D\).

For fixed menu functions unconditionally, the bounded-degree regime of the graph note with, say, any fixed \(0<\eta<1\) gives per-graph count \(O(R/(\log R)^{2-\eta}+R^{1/2})\). Its rank reciprocal mass is summable over dyadic \(R\). This is stronger than merely a relative density-zero assertion.

### Actual square cofactors and maximal square-root part

For every actual primitive square owner \(p^2\mid L_r\), put \(Q_r=L_r/p^2\). Outside finitely many ranks, \(Q_r>1\): otherwise \(F(2^r)=\kappa p^2\), which is the fixed algebraic exponential relation \(F(X)-\kappa Y^2=0\), excluded on all sufficiently large actual primitive ranks by the [fixed exponential graph finiteness theorem](fermat-fixed-exponential-algebraic-graph-finiteness.md). Thus both \(Q_r\) and \(p\) are genuine nontrivial primitive divisors for all sufficiently large rows of interest. The whole-row square cofactor is \(q=F(2^r)/p^2=\kappa Q_r\).

The same transfer applies to the maximal square-root part
\[
                      B_r=\prod_\ell\ell^{\lfloor v_\ell(L_r)/2\rfloor}
\]
whenever \(B_r>1\). This integer divides \(L_r\), is a proper divisor, and all its prime factors have the exact rank \(Cr\). Thus any hypothetical cofinite prime-rank square cover must have *arithmetically complex* nontrivial \(B_r\), in the following precise program sense.

The complete short-program exclusion of [arithmetic-program complexity](fermat-arithmetic-program-complexity-sieve.md) under its root-field GRH, and its effective unconditional ultra-short-program variant, transfer now to *every* actual nontrivial divisor of \(L_r\). The nonlinear branches are unchanged because any such divisor is an integer, so the effective integral-root bounds apply; the rank-only linear branches transfer by (1). This includes \(Q_r\) and \(B_r>1\). To treat the full true cofactor \(q=\kappa Q_r\), divide the output by the fixed integer \(\kappa\) using one additional operation and a fixed literal (strict complexity margins absorb that cost). The finitely many \(Q_r=1\) ranks are already removed. Hence even the whole-row true square cofactor cannot be output by those short/ultra-short arithmetic programs on relative density-one prime ranks.

## 2. Rational dependence on the exponential input: divisor or complementary divisor is rank-only

There is a useful stronger pointwise alternative when the genuine primitive divisor itself has a rational graph in both inputs. Let \(U,V\in\mathbb Z[T,X]\) be nonzero, coprime over \(\mathbb Q(T)[X]\), and suppose
\[
               D=\frac{U(r,x)}{V(r,x)}\mid L_r,\qquad
               1<D<L_r,\quad V(r,x)\ne0,\qquad x=2^r.
\]
The complementary primitive divisor is \(D'=L_r/D>1\). Assume common degree bounds \(D_T,D_X\) and coefficient bound \(A\ge2\), with
\[
 h_R=\log A+D_T\log(2R)+\log((D_T+1)(D_X+1))=o(R).
\tag{2}
\]
The following alternative holds outside \(O_s(D_T)\) ranks for all sufficiently large \(R\) with uniform (2): **either the rational function giving \(D\) is independent of the exponential input over \(\mathbb Q(T)\), or the rational function giving \(D'\) is independent of that input.** In the first case \(D\) equals its leading-coefficient rank ratio; in the second case the same is true for \(D'\). The rank ratios are rational graphs of coefficient heights bounded by the original complexity (up to fixed factors).

If \(F\nmid U\) over \(\mathbb Q(T)[X]\), then the integer \(D\) divides both \(U(r,x)\) and \(F(x)\). The resultant \(R_U(T)=\operatorname{Res}_X(F,U)\ne0\) thus gives \(D\mid R_U(r)\). Its degree is at most \(dD_T\), and \(|R_U(r)|\le e^{d h_R}\) by the cyclotomic unit-circle product bound. Outside the \(\le dD_T\) rank roots of this polynomial, \(D\le e^{d h_R}\), so the rational leading-domination argument from the [exponential depth compatibility theorem, §2](fermat-exponential-input-depth-compatibility.md) applies verbatim: outside the rank roots of the two leading coefficients, generic \(X\)-degrees must agree, and the small difference from their leading rank ratio is \(O(e^{2h_R}/x)\). Integrality of \(D\) and its rational denominator of magnitude \(\le e^{h_R}\) force exact equality. Unless \(U/V\) is rank-only, the resulting cross polynomial has a nonzero leading coefficient with only \(O(D_T)\) rank roots and cannot vanish at \(x=2^r\) by leading domination. No \(X\)-dependent graph survives on this case outside the stated bound.

Otherwise \(U=F U_1\) with \(U_1\in\mathbb Z[T,X]\) by monic division. Then
\[
                             D'=\frac{V(r,x)}{\kappa U_1(r,x)} .
\]
Since \(V(r,x)\ne0\) and \(D>1\), \(U_1(r,x)\ne0\), and \(D'\mid V(r,x)\) and \(D'\mid F(x)\). Coprimality of \(U,V\) gives \(F\nmid V\) and ensures the new numerator and denominator are coprime over \(\mathbb Q(T)[X]\). The same resultant and leading-domination proof applies to \(D'\), now with \(V,\kappa U_1\) in place of \(U,V\). Their degrees in \(T\) do not grow, and the coefficient maximum of \(U_1\) is at most \((D_X+1)A\) by division by \(X^d+1\) (each quotient coefficient is an alternating sum of original coefficients spaced by \(d\)); hence (2) remains valid. This proves the alternative.

In particular the previous short and ultra-short *rational-operation* arithmetic-program screens with \(r,2^r\) provided as free inputs now exclude **any proper nontrivial divisor** \(1<D<L_r\) on density-one prime ranks. If a program is rational-only, its relation gives a rational function over \(\mathbb Q(T,X)\) outside exceptional specialization ranks. Cancelling common primitive factors gives rational numerator/denominator polynomials within the previous uniform complexity bounds. Apply the alternative to \(D\); one of the divisor or complementary divisor is rank-only with polynomial-size resultant exceptions and rank-ratio branch height bounded as in the one-input rational factors. The rank-only rough-divisor sieve in §1 removes either branch. For the effective ultra-short budget, the rank-only polynomial coefficient bound is unchanged even on the complementary branch: reduce the program's linear factor; when the complement is rank-only, it has the form \(V(T)Y-F(X)U_1(T)\) up to a nonzero integer scalar, with coprime \(V,U_1\) in \(\mathbb Q[T]\). Taking the first nonzero \(X\)-coefficient of the full program polynomial shows that the primitive part of \(V(T)Y-U_1(T)\) is a bivariate factor of that coefficient, since \(F(0)=1\). The bivariate factor-height estimate then controls the unchanged rank graph \(V/(\kappa U_1)\) at precisely the one-input budget. If the original divisor graph is rank-only, choose any nonzero \(X\)-coefficient as previously. This includes ordinary primitive primes \(p<L_r\), true square owners, \(Q_r\) outside its finitely many trivial values, and maximal square-root parts \(B_r>1\). It correctly does not exclude the trivial formula \(D=L_r=F(2^r)/\kappa\), whose complementary divisor is 1.

## 3. Unconditional fixed algebraic graph exclusion at the small-cofactor end

Let \(P(T,X,Y)\in\mathbb Z[T,X,Y]\) be any fixed nonzero polynomial of positive \(Y\)-degree, and fix an integer \(E\ge2\). Consider actual primitive prime owners in the plus row with \(p^E\mid F(2^r)\), satisfying
\[
                  P(r,2^r,p)=0,\qquad q=\frac{F(2^r)}{p^E}.
\tag{3}
\]
Restrict to a prescribed family of such owners with \(\log q=o(r)\) (uniformly on the family as \(r\to\infty\)); thus this concerns the near-root owner scale \(p^E=F(2^r)\exp(-o(r))\). Then the prime ranks admitting any such owner form a summable reciprocal rank family, unconditionally, **even if \(P\) is cyclotomic depth-compatible** in the sense of the preceding theorem. In particular no such near-root graph owner occurs on relative density-one prime ranks.

To prove this, take the nonzero polynomial
\[
             H(T,X,W)=
                \operatorname{Res}_Y(P(T,X,Y),\,W Y^E-F(X))
                       \in\mathbb Z[T,X,W].
\tag{4}
\]
Why nonzero? Over the fraction field \(\mathbb Q(T,X)\), every root \(\alpha\) of the first polynomial is algebraic over that field. If \(\alpha=0\), the second has value \(-F(X)\ne0\). If \(\alpha\ne0\), a common root would require the independent indeterminate \(W=F(X)/\alpha^E\) to be algebraic over \(\mathbb Q(T,X)\), impossible. Thus there is no common root over an algebraic closure of \(\mathbb Q(T,X,W)\). No irreducibility hypothesis on \(P\) is necessary. Specializing the integer resultant, the actual equations (3) give \(H(r,x,q)=0\).

Write \(H(T,X,W)=\sum_i A_i(T,W)X^i\). Since \(P,E,F\) are fixed, so are all coefficients and degrees of \(H\). With \(\log q=o(r)\), the absolute values of the evaluated integer coefficients \(A_i(r,q)\) are \(\exp(o(r))\), uniformly on the prescribed family, as polynomial growth in \(r,q\) has fixed exponents. Therefore the nonzero integer polynomial leading-domination bound implies
\[
                             A_i(r,q)=0\quad\text{for every }i
\tag{5}
\]
when \(r\) is large. Choose just one nonzero coefficient \(A_i(T,W)\), which is fixed. If it is a nonzero constant, (5) is impossible. Otherwise factor over \(\mathbb Q[T,W]\).
- Factors of \(W\)-degree zero give only finitely many \(r\).
- Irreducible factors of \(W\)-degree at least two give \(O(R^{1/2})\) rank exceptions per dyad by the [nonlinear algebraic graph sieve](fermat-nonlinear-algebraic-graph-sieve.md) (integer \(q\), fixed coefficient heights/degrees), hence summable reciprocals.
- A primitive linear factor \(V(T)W-U(T)\) gives a fixed rational graph for \(q\) (at actual roots where \(V(r)\ne0\); the other failures are finitely many rank roots). But \(q=\kappa Q\) with \(Q=L_r/p^E\) a genuine primitive divisor or 1. If \(Q>1\), the fixed rational graph \(Q=U(r)/(\kappa V(r))\) after reducing integer factors has summable primitive rank exceptions by §1. If \(Q=1\), the actual equation \(F(2^r)=\kappa p^E\) is a fixed algebraic exponential graph, and the [fixed exponential graph finiteness theorem](fermat-fixed-exponential-algebraic-graph-finiteness.md) implies finitely many primitive ranks since \(E\ge2\).

Taking the finite union proves the unconditional assertion. This is the dual of the earlier depth-incompatible theorem: small owners (\(\log p=o(r)\)) can collapse to rank-only graphs from direct leading domination, whereas here the *actual small cofactor* collapses to rank-only graphs after eliminating \(p\). It does not restrict generic intermediate prime heights.

### Uniform moving-menu form

For completeness the resultant argument permits moving polynomials even though the unconditional fixed-function graph count cannot be freely turned into a uniform one. Take fixed \(E\), a finite menu \(P_R\), and bounds \(D_T,D_X,n=\deg_Y P_R\), coefficient height \(h\). The determinant formula for (4) gives degree bounds
\[
 D_T(H)\le(n+E)D_T,\quad
 D_X(H)\le(n+E)\max(D_X,d),\quad
 D_W(H)\le n+E,
\]
and log coefficient height \(O((n+E)(h+\log(2+n+E)+\log(2+D_T)+\log(2+D_X+d)))\), by the Sylvester determinant sum and polynomial 1-norm multiplication. Define \(H^{\rm eval}_R\) as the sum of this log-height bound, \(D_T(H)\log(2R)\), the logarithm of the number of monomials, and \(D_W(H)\log q_{\max}\). If \(H^{\rm eval}_R=o(R)\) uniformly over a prescribed menu and cofactor ceiling \(q\le q_{\max}\), (5) follows uniformly outside no additional rank exceptions. One nonzero \(X\)-coefficient per resultant is enough. Its nonlinear factors are bounded by the explicit integer-root menu budget of the nonlinear graph theorem (factor heights via the bivariate Kronecker estimate); its linear factors are rank-only cofactor graphs governed by §1 and the appropriate uniform GRH or effective unconditional rational screen. A constant branch \(Q=1\) remains one common finite exceptional set by fixed \(E\)'s graph finiteness theorem. This separates uniform nonlinear and linear costs transparently; no unconditional uniform rational sieve beyond those proven regimes is asserted.

For example if (3) arises from a low-complexity arithmetic program incorporating the exponential input, and all the resultant degrees and log heights are \((\log R)^{o(1)}\) while \(\log q\le R^{1-\epsilon}\) for some fixed \(\epsilon>0\), then the uniform domination hypothesis holds. All such depth-compatible small-cofactor branches are removed under the short-program GRH menu budgets, and under the ultra-short unconditional budgets with the following explicit extra strict margin. Put \(t_2=\log\log R\), \(L\le c\log\log\log R\), bit budget \(t_2^\beta\), \(u=c\log M\), \(a=c(\log M+\log\max(3,M))\). The output relation's primitive trivariate factors have degrees \(D_T,D_X\le t_2^{a+o(1)}\), \(n\le t_2^{u+o(1)}\), and log height at most \(t_2^{\max(3a,a+\beta)+o(1)}\), by the trivariate Kronecker bound. The resulting coefficient factors of (4) have rank degree at most \(t_2^{a+u+o(1)}\), and log height at most \(t_2^{u+\max(3a,a+\beta)+o(1)}\) by the resultant and bivariate factor bounds. Thus their rational graph numerator root-field log root discriminants are \(o(t_2)\) provided \(\max(4a+2u,2a+2u+\beta)<1\). Their normal-closure degree and log discriminant are \((\log R)^{o(1)}\) by the same factorial-degree bounds in the circuit appendix, and the effective exceptional quadratic suppression applies. This explicit strict margin suffices for complete small-cofactor branch exclusion at these ultra-short budgets. The fixed-graph theorem itself needs neither budget nor GRH.

This direct rough-divisor extension controls actual divisors of every prime-rank primitive layer and shifts the near-root exponential-graph problem to genuine cofactor arithmetic. It leaves entirely unrestricted intermediate-height square owners and the fixed-shift squarefree-infinitude question open.
