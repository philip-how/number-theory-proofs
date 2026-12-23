# Effective nonlinear algebraic rank-graph exclusion for actual dyadic owners

*AI-assisted partial result. No GRH or abc is used for the nonlinear algebraic part. This transfers an effective integral-point theorem into direct actual-owner rank exclusions; it is not a new determinant-method theorem and does not cover unrestricted owners.*

Fix a dyadic color \(s\), \(C=2^{s+1}\), and prime ranks \(R<r\le2R\). An actual primitive prime factor \(p\) of \(2^{2^s r}+1\) has \(\operatorname{ord}_p(2)=Cr\) and integer residual index \(k=(p-1)/(Cr)\). For actual square owners one may also use the genuine integer \(q=(2^{2^s r}+1)/p^2\) (or the exact-depth cofactor at any true depth \(E\)).

**Integer algebraic-graph theorem.** Let \(\mathcal P_R\) be any finite dyad-dependent collection of primitive irreducible \(P(T,Y)\in\mathbb Z[T,Y]\), irreducible over \(\mathbb Q\), with
\[
 n_P=\deg_Y P\ge2,\qquad d_P=\deg_T P\ge1,\qquad
 h_P=\log\max(2,\max|\operatorname{coeff}P|).
\]
Define the menu budget
\[
 \mathscr B_R=\sum_{P\in\mathcal P_R} n_P^{12}d_P^5(h_P+1)^6 R^{1/n_P}.
\tag{1}
\]
The number of prime ranks \(r\in(R,2R]\) with even one actual owner satisfying \(P(r,p)=0\), \(P(r,k)=0\), or (for square owners) \(P(r,q)=0\) for any proposed menu relation is \(O(\mathscr B_R)\). The same bound applies at once even if any or all of these variables are allowed: a permissible rank must lie in the same integer-specialization exception set.

Consequently if \(\mathscr B_R=o(R/\log R)\), every specified nonlinear graph is cleared simultaneously on relative density-one prime ranks. If throughout the dyadic blocks \(R=2^j\) we have \(\mathscr B_R\ll R^{1-\delta}\) for fixed \(\delta>0\), the actual bad ranks have summable reciprocals, with tail \(O(T^{-\delta})\) above \(T\). No bound on the height of the actual root \(p,k,q\) is necessary.

**Rational algebraic-graph variant.** The same conclusions hold for relations \(P(r,y)=0\) with any genuine rational variable \(y\), with cost
\[
 \mathscr B'_R=\sum_{P\in\mathcal P_R}\left(
 n_P^{23}d_P^5(h_P+\log(2d_P)+1)^6 R^{1/n_P}+d_P\right).
\tag{2}
\]
The extra \(d_P\) is understood inside the sum. For instance \(y\) can be a rational ratio of actual prime factors or cofactors.

The nonlinear theorem and its applications permit polynomial-size menus, and large moving degrees or coefficient heights, in sharp contrast to the logarithmic-size rational-function graph menus of the [rational rank graph sieve](fermat-rational-prime-rank-graph-sieve.md).

## 1. Proof from the effective integral-root theorem

The needed primary estimate is Paredes and Sasyk, [*Effective Hilbert's Irreducibility Theorem for Global Fields*, Theorem 1.2, arXiv:2202.10420v2](https://arxiv.org/abs/2202.10420). In their characteristic-zero specialization \(K=\mathbb Q\), the number of integer \(t\) of height at most \(X\) for which irreducible \(P(t,Y)\) has an integer root (of unrestricted size) is
\[
 \ll_{\mathbb Q} n^{12}d^5(\log H_{\mathbb Q}(P)+1)^6 X^{1/n},
\tag{3}
\]
where \(n=\deg_Y P\), \(d=\deg_T P\). Their height is the projective coefficient height, at most the affine coefficient maximum for integral \(P\). The implicit constant depends only on the global field, not on the polynomial. Crucially the theorem counts integer *parameters \(t\)* admitting an integral root, with exponent \(1/n\), and imposes no bound on that root. The actual integer variables \(p,k,q\) are such roots by the hypothesized relation, so the admissible prime ranks are a subset of these integer \(t\). Apply (3) with \(X=2R\), absorbing \(2^{1/n}\le2\), and take the union over the menu. Prime number theory and dyadic summation prove the stated consequences. For a constant-in-\(T\) irreducible polynomial of \(Y\)-degree at least two there is no integer or rational root, so the restriction \(d\ge1\) is harmless.

For a rational root, write
\[
 P(T,Y)=a_n(T)Y^n+\cdots+a_0(T),\qquad
 Q(T,Z)=a_n(T)^{\,n-1}P(T,Z/a_n(T)).
\]
Exclude the at most \(d\) integer roots of \(a_n(T)\). The rational-root theorem says \(a_n(r)y\in\mathbb Z\) whenever \(P(r,y)=0\) for a rational root \(y\). The polynomial \(Q\) is monic integral in \(Z\), irreducible over \(\mathbb Q(T)\) by the invertible substitution over that field, and primitive and irreducible in \(\mathbb Q[T,Z]\) by monicity and Gauss's lemma. Its \(Z\)-degree is \(n\) and its \(T\)-degree is at most \(nd\). Its logarithmic coefficient height is \(O(n(h+\log(2d)+1))\): each coefficient is a product of one \(a_i(T)\) and at most \(n-1\) copies of \(a_n(T)\), and the polynomial 1-norm is submultiplicative, with each \(a_i\) norm at most \((d+1)e^h\). Thus (3) on \(Q\) gives the summand in (2), with exponent \(12+5+6=23\) in \(n\), plus the excluded degree-drop parameters. Again constant-in-\(T\) transformed irreducibles of degree \(n\ge2\) cannot have rational roots and can be omitted.

## 2. Arbitrary sparse menus of rank-polynomial powers

A concrete example already covers graph menus far larger than in a two-prime sieve. Fix an integer \(j\ge2\), a support cap \(S\ge1\), and fixed \(a,b\ge0\). Let \(F\) range over all nonconstant squarefree integer polynomials of degree at most \(R^a\), with at most \(S\) nonzero coefficients, each magnitude at most \(R^b\). Their number is \(O_S(R^{S(a+b)})\), from choosing locations and coefficient values, with harmless treatment of the bounded cases. Then \(P(T,Y)=Y^j-F(T)\) is irreducible over \(\mathbb Q(T)\), hence in \(\mathbb Q[T,Y]\): use Eisenstein at an irreducible polynomial factor of squarefree \(F\), whose valuation in \(F\) is exactly one, and monicity. Its coefficient log height is \(O(\log R)\). Thus (1) gives
\[
 \#\{\text{prime ranks in dyad admitting an actual }p,k,\text{ or }q
                         \text{ with its }j\text{-th power }F(r)\}
 \ll_{j,S,a,b}
 R^{1/j+5a+S(a+b)}(\log R)^6 .
\tag{4}
\]
In particular whenever
\[
                       1/j+5a+S(a+b)<1,
\tag{5}
\]
all these actual rank exceptions are summable in reciprocal mass, unconditionally. A polynomial-height bound on the coefficient values is allowed even though the menu itself contains a fixed power of \(R\), and its degree can grow as a fixed power of \(R\). For the integer root \(k\), these graph values could be very large indeed; (3) needs no starting owner-height cap.

A sharper concrete menu for every fixed \(j\ge2\) consists of
\[
                  y^j=r^m\pm r^u\pm1,\qquad
                  0<u<m\le R^a,
\tag{6}
\]
where \(y\) is any of \(p,k,q\) above. Every corresponding trinomial is squarefree: if \(x\ne0\) were a common complex zero with its derivative for \(T^m+\varepsilon T^u+\eta\), then
\[
 |x|^{m-u}=u/m<1,\qquad |x|^u=m/(m-u)>1,
\]
contradiction. The constant term is nonzero, so zero is not a root either. There are \(O(R^{2a})\) polynomials with constant bounded heights. Using (3) at degree \(n=j\) gives the stronger rank bound
\[
                         O_j(R^{1/j+7a});
\tag{7}
\]
all their true algebraic-graph owner ranks are summable when \(a<(1-1/j)/7\). For \(j=2\) this permits any fixed \(a<1/14\). This rules out simultaneously many moving nonrational algebraic graphs on prime ranks, even for huge hypothetical integer owner or index values.

The \(Y\)-degree need not be fixed if the total menu obeys (1). For example (6) with a growing \(j\)-menu \(2\le j\le R^c\) gives the conservative cost \(O(R^{1/2+7a+13c})\), using \(j^{12}\le R^{12c}\) and at most \(R^c\) possible exponents. If the smallest exponent is instead a fixed \(j_0>2\), replace \(1/2\) by \(1/j_0\). The strict bound below 1 again yields summable true prime-rank exceptions.

## 3. Hybrid elimination of algebraic owner relations with rational branches separated

One can formulate a robust extension covering equations involving both the actual prime and index, not only prescribed graphs in one variable. Given an integral polynomial constraint \(F(T,X,Y)\) on \((r,p,k)\), substitute the exact primitive-order relation \(p=CTk+1\):
\[
                  \widetilde F(T,Y)=F(T,CTY+1,Y).
\]
If this polynomial vanishes identically the original constraint is tautological on the order line and contributes no exclusion. Otherwise factor \(\widetilde F\) over \(\mathbb Q[T,Y]\); factors of \(Y\)-degree zero vanish at only finitely many parameter values bounded by their degrees. Every remaining irreducible factor of \(Y\)-degree at least two is handled by (1). Every factor linear in \(Y\) is exactly a rational graph \(k=U(r)/V(r)\), except for the finitely many zeros of its leading coefficient, and is handled by the prior [rational graph sieve](fermat-rational-prime-rank-graph-sieve.md) under its separate hypotheses: unrestricted rational menus of logarithmic cardinality under root-field GRH, or its stated unconditional bounded-degree and odd-factor regimes. With arbitrary multiple factors the count is simply the union of these branch bounds, no assertion about cancellation between branches. The same construction works for any prescribed algebraic constraint on an exact rational function of \(r,p,k\) after clearing denominators at ranks where those denominators are nonzero.

Uniform polynomial size of the resulting factors can be controlled when the input degrees and heights are small enough. For a nonzero integral bivariate \(P(T,Y)\), substitute \(T=X,\ Y=X^N\) with \(N=1+\deg_T P\). Distinct monomials remain distinct and the coefficient list is preserved up to inserted zeros, both for \(P\) and for every primitive factor, whose degrees in \(T,Y\) separately do not exceed those of \(P\). The substitution turns each factor into a nonzero integral univariate polynomial factor of the substituted \(P\). Multiplicativity of Mahler measure, \(M(H)\ge1\) for nonzero integral \(H\), \(M(P(X,X^N))\le\|P(X,X^N)\|_2\), and the usual root symmetric-function coefficient bound give
\[
 \log\max|\operatorname{coeff}G|
 \ll \deg_T P+(\deg_T P+1)\deg_Y P
               +h_P+\log((\deg_T P+1)(\deg_Y P+1))
\]
for every primitive factor \(G\). This is a crude but uniform polynomial-complexity bound that allows the factor costs in (1) and prior rational branch counts to be estimated directly from input budgets.

In particular the fixed-shift obstruction cannot generally be supported on any sufficiently small menu of such preassigned algebraic graphs unless it uses genuine rational branches escaping their separate screens, or tautological constraints. The results are still *structured-owner exclusions*: no claim is made that all actual primitive depth-two Wieferich owners must satisfy any menu relation. The unrestricted fixed-shift squarefree-infinitude problem remains open.
