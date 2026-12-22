# Polynomial cofactor rigidity at genuine shifted-power owners by Ridout approximation

22 December 2026. **Scope.** A direct polynomial-shape exclusion for actual prime-power owners of fixed shifts of powers, including ordinary and common-Wieferich square owners of \(2^n+3\). The first result uses classical Ridout and is unconditional; removal of the finite leading-power-class hypothesis uses the explicitly named independently kernel-checked effective Ridout statement. A separate all-owner-height consequence uses the named checked rational abc theorem. These are restrictions on genuine cofactors, not a fixed-shift squarefree-infinitude theorem.

## Statement

Fix an integer \(A>1\), nonzero integer \(c\), and integers \(r\ge2\), \(d,e\ge r\) with \(r\mid d,e\). Let \(k=d/r\). Fix \(0<\epsilon<r/(e(d+r))\). Consider actual solutions
\[
 B^e f(Y)=A^n+c,\qquad B\in\mathbb Z_{>0},\quad Y\in\mathbb Z,\quad f\in\mathbb Z[T],\quad \deg f=d,
\]
with
\[
 B\le A^{(r/(e(d+r))-\epsilon)n},
 \qquad H=2+\|f\|_\infty\le A^{\eta n}.
 \tag{1}
\]
Here \(\eta>0\) is sufficiently small depending on the fixed parameters; the polynomial may vary with \(n\). Changing \(Y\) to \(-Y\) and replacing \(f(T)\) by \(f(-T)\) if necessary, every sufficiently late solution has \(Y>0\) and positive leading coefficient \(a\).

Assume \(a\) belongs to a fixed finite set of rational \(r\)-power classes. Then for all sufficiently large solutions, necessarily
\[
 f(T)=aG(T)^r+\frac{c}{B^e},\qquad A^n=B^e aG(Y)^r,
 \tag{2}
\]
where \(G\in\mathbb Q[T]\) is the monic degree-\(k\) polynomial part of the expansion of \((f(T)/a)^{1/r}\) at positive infinity. In particular, for every prime \(p\mid B\), \(p\nmid cr\),
\[
 v_p(a)\ge e(r-1)v_p(B).
 \tag{3}
\]
Without the finite \(r\)-power-class hypothesis on \(a\), the same assertions hold using the checked effective Ridout input of Section 4 and a possibly much smaller \(\eta>0\).

For square owners \(e=r=2\), the exponential range \(p=B\le A^{(1/(d+2)-\epsilon)n}\) is covered for each fixed even degree \(d\). If \(p\nmid2c\), the leading coefficient of every such polynomial form for the actual cofactor must be divisible by \(p^2\), besides the exact shape (2). Thus every fixed even-degree polynomial cofactor shape, every such finite-leading-class menu with bounded leading coefficient or leading coefficient supported on fixed primes, and every such finite-leading-class menu with \(H<p^2\), is excluded for unbounded owners in that range. For arbitrary leading classes the latter exclusion uses the named effective input.

## 1. Rational expansion and small error

Write
\[
 \kappa=\frac r{e(d+r)}-\epsilon,\qquad
 \Delta=\epsilon e\left(\frac1r+\frac1d\right)>0,\qquad n=rm+u,\quad 0\le u<r.
\]
Choose \(\eta\) as small as necessary below; all requirements are fixed positive upper bounds on it. In particular \(1-e\kappa>0\), and \(|f(Y)|\ll_d H(1+|Y|)^d\) forces \(|Y|\ge A^{((1-e\kappa-\eta)/d)n-O(1)}\), exponentially larger than \(H^{2d+2}\) for small enough \(\eta\). The positive leading term dominates after the indicated sign normalization.

Put \(F(z)=1+\sum_{j=1}^d(a_{d-j}/a)z^j\), where \(a_i=[T^i]f\). Use the Taylor coefficients \(g_j=[z^j]F(z)^{1/r}\) through \(j=k\), with \(g_0=1\). Define
\[
 G(T)=\sum_{j=0}^k g_jT^{k-j}.
\]
The binomial expansion shows each coefficient has absolute value \(O_{d,r}(H^j)\), and that a common integral denominator divides
\[
 D_0=r^k k! a^k\ll_{d,r}H^k.
\]
Indeed a term of order \(j\) uses \(i\le j\) lower coefficients divided by \(a^i\), with binomial denominator dividing \(r^i i!\). On a disk \(|z|\le\gamma_d/H\) for sufficiently small fixed \(\gamma_d>0\), \(F(z)^{1/r}\) has a bounded analytic branch equal to one at zero. Cauchy's estimate for the remainder gives
\[
 f(Y)^{1/r}=a^{1/r}\left(G(Y)+O_{d,r}(H^{k+1}/Y)\right).
 \tag{4}
\]
Also \(aY^d\asymp A^n/B^e\) by leading-term dominance, so \(Y^{-1}\ll H^{1/d}B^{e/d}A^{-n/d}\).

For the finite leading-class hypothesis write \(a=a_0 b^r\), with \(a_0\) one of finitely many positive integral \(r\)-free representatives and \(b\ge1\) integral. Set
\[
 x=\frac{B^{e/r}bG(Y)}{A^m},\qquad \alpha=(A^u/a_0)^{1/r}.
\]
These are respectively rational and a member of a fixed finite family of positive algebraic numbers. Combining (4) with \((A^n+c)^{1/r}=A^{n/r}+O_{A,c,r}(A^{-(r-1)n/r})\) gives
\[
 |B^{e/r}bG(Y)-A^{n/r}/a_0^{1/r}|
 \ll B^{e/r}bH^{k+1}/Y+A^{-(r-1)n/r}.
\]
Here \(b\le H^{1/r}\), so the exponent of \(H\) in the first bound after substituting \(Y^{-1}\) is at most \(k+2\). The exponent \(e\kappa(1/r+1/d)-1/d\) of \(A^n\) is exactly \(-\Delta\). It follows, since \(\Delta<1/d\le1-1/r\), that
\[
 |x-\alpha|\ll A^{-(1/r+\Delta)n}H^{k+2}.
 \tag{5}
\]
Write \(x=P/Q\) in lowest terms, \(Q>0\). The denominator divides \(D_0A^m\), hence
\[
 Q\ll H^k A^{n/r},\qquad Q_{\rm out}\ll H^k,
 \tag{6}
\]
where \(Q_{\rm out}\) is the largest divisor of \(Q\) coprime to \(A\). The denominator need not be supported on fixed primes.

## 2. Classical Ridout, even with the moving denominator part

Let \(S\) be the fixed primes dividing \(A\), with \(|x|_\ell=\ell^{-v_\ell(x)}\). Classical [Ridout approximation](https://doi.org/10.1112/S0025579300001182) says that for fixed irrational algebraic \(\alpha\) and fixed \(\xi>0\), only finitely many reduced rational \(x=P/Q\) satisfy
\[
 |\alpha-x|\prod_{\ell\in S}|P|_\ell|Q|_\ell
      < \max(|P|,Q)^{-2-\xi}.
 \tag{7}
\]
Since \(x\) remains bounded, its height is comparable to \(Q\). The product in (7) is at most \(Q_{\rm out}/Q\). Consequently the left side of (7), multiplied by \(\max(|P|,Q)^{2+\xi}\), is bounded using (5)–(6) by
\[
 O\left(A^{(-\Delta+\xi/r)n}H^{3k+2+k\xi}\right).
\]
Choose \(0<\xi<\min(1,r\Delta/4)\), then \(\eta>0\) so small that this tends to zero exponentially. As (5) tends to zero while \(\alpha\) is fixed irrational, \(x\) cannot stay within any finite set of rationals. This contradicts (7) on sufficiently late rows.

If \(\alpha\) is rational, unequal rationals have \(|x-\alpha|\ge1/(Q\,\operatorname{den}\alpha)\). Equations (5)–(6) violate this for large \(n\), so equality is forced. Taking all the finitely many possibilities for \(\alpha\) in turn, only \(x=\alpha\) survives at late rows. Thus \(B^e aG(Y)^r=A^n\). Subtracting this from the actual equation gives \(f(Y)-aG(Y)^r=c/B^e\).

The residual polynomial \(R(T)=f(T)-aG(T)^r\) has fixed degree at most \(d-k-1\), and coefficients of absolute value \(O_{d,r}(H^{d+1})\) with common denominator dividing \(D_0^r\ll H^d\). If it is nonconstant, its nonzero leading coefficient has absolute value \(\gg H^{-d}\). Since \(Y\) is exponentially larger than \(H^{2d+2}\), that coefficient dominates all lower terms and \(|R(Y)|\gg Y/H^d\to\infty\). This contradicts \(|c/B^e|\le |c|\). So \(R(T)\equiv c/B^e\), proving (2).

## 3. Exact leading coefficient cost at a true owner

Fix \(p\mid B\), \(p\nmid cr\), and put \(M=e v_p(B)>0\). The constant coefficient of (2) is integral, and \(v_p(c/B^e)=-M\). Writing \(g=G(0)\), we therefore have \(g\ne0\) and \(v_p(a)+r v_p(g)=-M\).

The polynomial \(U(T)=G(T)/g\) has constant coefficient one. Because all positive-degree coefficients of \(aG(T)^r\) are integral, all positive-degree coefficients of \(U(T)^r\) have valuations at least \(M\). In particular \(U^r\in\mathbb Z_p[T]\). Multiplicativity of the polynomial Gauss norm implies \(U\in\mathbb Z_p[T]\). Since \(p\nmid r\), induction on the coefficient index in \(U^r\) gives \(U(T)\equiv1\bmod p^M\): at each positive index \(j\), the coefficient is \(r[T^j]U\) plus terms involving lower positive coefficients, already divisible by \(p^M\). As \(G\) is monic, the leading coefficient of \(U\) is \(1/g\), hence \(v_p(g)\le-M\). This proves \(v_p(a)\ge(r-1)M\), as asserted.

The other identity in (2), together with \(r\mid e\), also implies \(v_\ell(a)\equiv n\,v_\ell(A)\bmod r\) at every prime \(\ell\); thus the canonical \(r\)-free kernel of \(a\) must coincide with that of \(A^n\).

The leading coefficient bound is attained at degree \(d=r\), given an actual owner \(p^e\mid A^n+c\) with \(p\nmid Acr\). Let \(k_0\) be the canonical \(r\)-free kernel of \(A^n\), \(X_0=(A^n/k_0)^{1/r}\in\mathbb Z\), and choose \(0\le w<p^e\) congruent to \(X_0\) modulo \(p^e\). Set
\[
 f(T)=k_0p^{e(r-1)}(T+w/p^e)^r+c/p^e,\qquad Y=(X_0-w)/p^e.
\]
The coefficients are integers by the binomial theorem and \(k_0w^r+c\equiv0\bmod p^e\). One has \(p^e f(Y)=A^n+c\), exact leading \(p\)-valuation \(e(r-1)\), and coefficient height \(O_{A,c,r}(p^{e(r-1)})\). For owners with \(\log p=o(n)\), this construction lies in the height regime (1) for every fixed positive \(\eta\). It presupposes an actual owner and does not create one; nor do we assert sharpness at each higher degree \(d>r\).

## 4. Removing the finite leading-class hypothesis with the named checked effective Ridout statement

We use the theorem ridout_effective in Luke Sernau's standard-form rewriting of the Alpöge–Anonymous–Claude developments, commit 6b1a33c1a329, [independently kernel-checked by Andrew Sutherland](https://math.mit.edu/~drew/abc-lean/) (the displayed statements src/Theorems/Roth.lean, lines 811–824). For a root of a degree-\(j\ge2\) irreducible integer polynomial of coefficient sum \(L\), and fixed integer \(t\ge0\), the checked assertion gives a constant \(C(j,t)\) such that
\[
 \log y\ge C(j,t)\left(1+\log L+\sum_{\ell\in S}\log\ell\right),\quad
 x=P/Q\ne0,\ Q\le y
 \quad\Longrightarrow\quad
 |\alpha-x|\prod_{\ell\in S}|P|_\ell |Q|_\ell>y^{-2-1/(t+1)} .
 \tag{8}
\]
The verification is for the precise formal statement; the deductions here are not themselves formalized.

Now let \(a\) vary arbitrarily among positive integral leading coefficients \(\le H\). Do not factor \(a\); take
\[
 x=B^{e/r}G(Y)/A^m,\qquad \alpha=(A^u/a)^{1/r}.
\]
The same estimates (5)–(6) hold (the factor \(b\) is absent). If \(\alpha\) is rational, its denominator is at most \(a\le H\), by the rational root theorem. Rational spacing and (5)–(6) still force equality for small enough \(\eta\).

If \(\alpha\) is irrational, a minimal primitive integer polynomial for \(\alpha\) is a factor of \(aT^r-A^u\) of degree in \(2,\ldots,r\). Its coefficient sum is \(O_{A,r}(H)\), by the polynomial factor height bound (or multiplicativity of Mahler measure and the coefficient bound in terms of it). To check the threshold of (8), use the integer polynomial \(aT^r-A^u\) itself: it is nonzero at rational \(x\), has value of absolute magnitude at least \(Q^{-r}\), and, since \(x,\alpha\) stay bounded, its derivative between them is \(O_{A,r}(H)\). Hence
\[
 Q^{-r}\ll H|x-\alpha|\ll A^{-(1/r+\Delta)n}H^{k+3}.
\]
For sufficiently small \(\eta\) and sufficiently large \(n\), this gives \(\log Q\ge n\log A/(2r^2)\). Choose a fixed \(t\) with \(1/(t+1)<\min(1,r\Delta/4)\), and take \(\eta<1/(4r^2\max_{2\le j\le r}C(j,t))\). Formula (8) is then applicable at \(y=Q\), since \(\log L\le\eta n\log A+O(1)\) and \(S\) is fixed. But (5)–(6) imply
\[
 |x-\alpha|\prod_{\ell\in S}|P|_\ell|Q|_\ell\cdot Q^{2+1/(t+1)}
 \ll A^{(-\Delta+1/(r(t+1)))n}\,H^{3k+2+k/(t+1)}=o(1),
\]
by the same further reduction of \(\eta\) as in Section 2. This contradicts (8). Therefore only rational exact equality survives. Sections 2–3 then give (2)–(3) for arbitrary integral leading coefficient.

Finally the separately named [checked classical rational abc inequality](https://math.mit.edu/~drew/abc/) gives \(\log p=o(n)\) for every actual \(p^2\mid A^n+c\) with fixed \(A,c\): the radical of \(A^n+c\) is at least \((A^n+c)^{1-o(1)}\), since the other two terms have fixed prime supports (divide their bounded gcd first), whereas that radical is at most \((A^n+c)/p\). With this input all actual square-owner heights lie in the exponential range (1) eventually. Thus, for example, on actual \(2^n+3\) square owners \(p>n\), any fixed-degree even polynomial cofactor with arbitrary integral coefficient height \(O(n^{2-\zeta})\), \(\zeta>0\), is excluded using both named inputs, because (3) requires \(p^2\mid a\). Without those inputs the classical finite-class result already covers the specified exponential range and corresponding finite-leading-class menus.

### Comparison and remaining gap

The [shifted-power sparse-torus theorem](dyadic-square-owners-sparse-factor-torus.md) imposes a bounded S-unit expression for the quotient, rather than a polynomial in an unrestricted integer \(Y\). The [root-window exclusions](shifted-power-root-window-exclusion.md) impose a direct root-scale window on the owner; our restriction is on a full moving polynomial quotient. The [factorial all-size polynomial classification](factorial-all-size-cofactor-classification-abc.md) uses checked abc and a depressed polynomial at factorial scale. The present classical argument is specific to an exponential base and uses the fixed-prime almost-smooth denominator in Ridout, with the cofactor degree divisible by a divisor of the actual owner depth. It does not force an unrestricted cofactor to lie in such a family, and does not settle any fixed-shift squarefree-infinitude question.
