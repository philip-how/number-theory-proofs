# An elementary near-square cofactor exclusion at actual shifted dyadic square divisors

AI-assisted partial theorem, 29 December 2026. Unconditional. The argument is an exact Pell reduction in a possibly varying quadratic field, with explicit control of denominators; it uses no conjectural height bound or Subspace Theorem. The cofactor must have the specified near-square shape. Arbitrary isolated square owners and fixed-shift squarefree infinitude remain open.

## 1. Statement

Let \(c\) be any fixed positive odd integer, \(n\ge1\), \(e=n\bmod2\in\{0,1\}\). Suppose
\[
  2^n+c=z^2(2^e t^2+d),\qquad z,t\ge1,\quad d\in\mathbb Z.
\tag{1}
\]
For any fixed \(0<\delta\le1/2\), all sufficiently large \(n\) have **no** such solution with
\[
 z>1,\qquad t\ge 2^{\delta n},\qquad |d|\le t^{\delta/2}.
\tag{2}
\]
There is no sign, coprimality, primality, or restricted digit hypothesis on \(d\) or \(t\). In particular the result covers every fixed shift \(c=1,3,\ldots\), both exponent parities, and all heights of the actual removed square divisor subject to the indicated cofactor size. It excludes a positive-power neighborhood of the parity-compatible square \(2^e t^2\), even for moving residuals involving the primes of \(c\).

The following quantitative criterion gives a wider range, including subexponential-height cofactors. Put
\[
 X=2^{(n+e)/2},\quad u=2^e t,\quad B=2^e d,\quad b=|B|,\quad N=-2^e c,\quad D=u^2+B.
\]
If \(b>0,\ b\le u^2/2\) and \(D>0\), define
\[
 L=\frac{u+\sqrt D}{\sqrt b},\quad
 q=\left\lfloor\frac{\log((X+z\sqrt D)/\sqrt{|N|})}{\log L}\right\rfloor,\quad
 J=\lceil q/2\rceil.
\tag{3}
\]
Then every solution with \(z>1\) must satisfy
\[
 \boxed{\quad u\le20\,b|N|Q^2,\qquad Q=b^J .\quad}
\tag{4}
\]
If \(b\mid4u^2\), the same conclusion holds with \(Q=b/\gcd(b,2u)\) in place of \(b^J\). Thus when \(b\mid2u\) the bound simplifies to \(u\le20b|N|\), without any comparison of \(u\)'s height to \(n\). In particular fixed residuals \(\pm1\) in the actual cofactor equation have an explicit bounded \(t\) restriction. If \(d=0\), the equation is already a difference of integer squares after multiplication by \(2^e\), so has no large \(n\) solutions.

For any integer base \(a\ge2\) with \(\gcd(a,c)=1\), the same quantitative criterion applies with \(2\) replaced by \(a\) in \(X,u,B,N,D\), provided \(c>1\) is odd and is not a perfect odd power of exponent at least 3. The proof in that case requires no analysis of \(a\)-adic unit coefficients. The base-two result has no such perfect-power exception.

## 2. A norm reduction with controlled denominators

More generally, start with positive integers \(X,Z,u\), nonzero integers \(N,B\), \(D=u^2+B>0\), \(b=|B|\le u^2/2\), and
\[
 X^2-D Z^2=N.
\tag{5}
\]
When \(D\) is square, factor the left side in integers. Since the two nonzero factors have product \(N\), each has absolute value at most \(|N|\), so \(\sqrt D\le |N|\), and \(u\le\sqrt2|N|\). We may assume \(D\) nonsquare.

Put \(\lambda=u+\sqrt D\), \(E=\lambda^2/b\). Then \(\mathrm{Norm}(\lambda)=-B,\ \mathrm{Norm}(E)=1\), and \(L=\lambda/\sqrt b>1\). The positive number \(\alpha=X+Z\sqrt D\) satisfies \(\alpha/\sqrt{|N|}>1\), because \(X,Z>0\). Let \(q,J\) be as in (3) with \(z\) replaced by \(Z\). If \(q=2j\), multiply \(\alpha\) by \(E^{-j}\). If \(q=2j+1\), multiply it by \(\lambda E^{-(j+1)}\). The resulting
\[
 \alpha_* = X_*+Z_*\sqrt D,\qquad
 N_*=\begin{cases}N,&q\text{ even},\\-BN,&q\text{ odd},\end{cases}
\]
has normalized positive real embedding
\[
 1\le\frac{\alpha_*}{\sqrt{|N_*|}}<L.
\tag{6}
\]
Since the second embedding is \(N_*/\alpha_*\), both \(X_*,Z_*\) are nonnegative. Also
\[
 |\alpha_*|\le \sqrt{b|N|}\,L=(u+\sqrt D)\sqrt{|N|},\qquad
 |N_*/\alpha_*|\le\sqrt{b|N|},
\]
so as \(\sqrt D\ge u/\sqrt2\), \(|Z_*|<3\sqrt{|N|}\).

The coefficients of \(E^{-1}=\bar E=(2u^2+B-2u\sqrt D)/b\) have denominators dividing \(b\). Thus \(Q X_*,Q Z_*\in\mathbb Z\) for \(Q=b^J\). If \(b\mid4u^2\), the trace of \(E\) is the integer \(4u^2/b+2\operatorname{sgn}B\). Its monic quadratic relation and its inverse \(E^{-1}=\operatorname{Tr}(E)-E\) imply \(E^j\in\mathbb Z+\mathbb Z E\) for every integer \(j\). Both basis coefficients of \(E\) have denominator dividing \(b/\gcd(b,2u)\), so we may instead take this smaller \(Q\). This includes \(Q=1\) for \(b\mid2u\).

Exactly
\[
 (QX_*)^2-(uQ Z_*)^2=Q^2(B Z_*^2+N_*),\qquad
 |Q^2(B Z_*^2+N_*)|\le10 b Q^2 |N|.
\tag{7}
\]
Suppose \(u>20bQ^2|N|\). If \(Z_*\ne0\), then \(u Q Z_*\) is a positive integer at least \(u\). The distance to every distinct nonnegative integer square is at least \(2u-1\). Therefore (7) forces \(X_*=u Z_*\). If \(Z_*=0\), the form is rational. So the only possible reduced elements are:
\[
 \alpha_*=X_*,\quad N_*=X_*^2>0;\qquad\text{or}\qquad
 \alpha_*=Z_*\lambda,\quad N_*=-B Z_*^2.
\tag{8}
\]
This holds regardless of whether the original basis is a maximal order or whether \(B\) has primes in common with \(u,N\).

For reference, a direct variant is available when a rational prime \(\ell\mid N\) satisfies \(\ell\nmid B X\). Both forms in (8) force both reduced coordinates to be zero modulo \(\ell\) in \(\mathbb Z_{(\ell)}\); their norm has positive \(\ell\)-valuation, and \(B\) is a unit there. But \(\lambda,E\), their rational inverses, and their change-of-coordinate matrices are defined and invertible over \(\mathbb Z_{(\ell)}\), since their norms are \(\ell\)-units. This is inconsistent with \(\ell\nmid X\). The subsequent proof for positive odd \(c\) in base two does not need this coprimality restriction.

## 3. Exact orbit for negative norm

Now let \(N<0\) and suppose (7) forces (8). In the even-\(q\) state \(N_*=N<0\), so the first form in (8) is impossible; the second would require \(B>0\) and its normalized real embedding would be exactly \(L\), contrary to (6). In the odd-\(q\) state, if \(B<0\), then \(N_*=-BN<0\), so neither form is possible (the second would have positive norm). Thus necessarily \(B=b>0\), \(q\) is odd, and the positive rational element \(\alpha_*=\sqrt{-BN}\) is the only remaining form. Indeed the second form would have negative norm whereas \(N_*>0\). Writing \(s=\sqrt{-N/B}\in\mathbb Q_{>0}\), we have \(\alpha_*=sB\) and invert the normalization:
\[
 \alpha=sB\,E^{(q+1)/2}/\lambda=s\,\lambda E^k,\qquad
 k=(q-1)/2\ge0 .
\tag{9}
\]
In particular the residual is positive and \(-BN\) is an integer square. This orbit conclusion is exact, not an approximation.

## 4. Eliminating the orbit for the actual shifted powers

For an integer base \(a\ge2\), put \(n=2\lfloor n/2\rfloor+e\) and take
\[
 X=a^{(n+e)/2},\quad Z=z,\quad u=a^e t,\quad
 D=a^e(a^e t^2+d),\quad B=a^e d,\quad N=-a^e c .
\]
Then (5) is precisely (1) with base \(a\). Assume \(c>0\) odd, \(\gcd(a,c)=1\), and the strict reverse of (4). We may use (9). It gives \(d>0\), \(c/d=s^2\) rational square. If \(k=0\) then \(X=us,\ z=s\). Thus \(s\in\mathbb Z_{>0}\), \(c=d z^2\), and \(z\mid X,c\). As \(X\) is a power of \(a\), this forces \(z=1\).

If \(k\ge1\), set \(m=2k+1\). For any odd rational prime \(\ell\mid c\), write \(A_\ell=v_\ell(c)>0,\ B_\ell=v_\ell(d)\ge0\). The rational component of (9) is
\[
 X=\frac{s}{B^k}
 \sum_{j=0}^{k}\binom{m}{2j}u^{m-2j}D^j.
\tag{10}
\]
If \(B_\ell=0\), then \(v_\ell(s)=A_\ell/2>0\) and every summand in (10) is integral, yielding \(\ell\mid X\), impossible. If \(B_\ell>0\), (5) gives \(D Z^2\equiv X^2\not\equiv0\bmod\ell\), so \(D\) and \(u\) are units modulo \(\ell\) (as \(D=u^2+B\equiv u^2\)). The sum in (10) is congruent to
\[
 u^m\sum_{j=0}^k\binom m{2j}=2^{m-1}u^m\not\equiv0\bmod\ell .
\]
Thus \(v_\ell(X)=0\) yields \(A_\ell=m B_\ell\). This holds for every prime of the odd \(c\). Therefore \(c=C^m\) for a positive odd integer \(C\), and \(d=C R^2\) for a positive integer \(R\): at primes dividing \(c\) the exponent in \(d\) is precisely the exponent in \(C\), and outside \(c\) the exponent in \(d\) is even from \(c/d=s^2\). When \(c=1\) the same conclusion holds with \(C=1\) directly. In particular for arbitrary \(a\) and an odd nonunit shift \(c\) not a perfect odd power this is already a contradiction.

For base \(a=2\) we can eliminate every residual perfect-power case. In fact \(s=C^k/R,\ B=2^e C R^2\). Set \(T=u/R>0\) rational and substitute in (9) to obtain
\[
 \alpha=2^{-ek}\big(T+\sqrt{T^2+2^e C}\big)^m,\qquad
 2^{ek}X=P_m(T):=\sum_{j=0}^k\binom m{2j}T^{m-2j}(T^2+2^e C)^j .
\tag{11}
\]
The integer polynomial \(P_m\) has leading coefficient \(2^{m-1}\) and constant term zero. Thus \(P_m(T)-2^{ek}X=0\) has leading and nonzero constant coefficients both signed powers of two. The rational root theorem gives \(T=2^r\) for some \(r\in\mathbb Z\). As \(B/u^2=2^e C/T^2\le1/2\), we have \(T>1\) and \(r\ge1\).

Because \(C\) is odd and \(e\in\{0,1\}\), \(v_2(T^2+2^e C)=e\). In (11) the term \(j=k\) has valuation \(r+ek\) (its binomial coefficient is \(m\), odd); each term with \(j=k-l,\ l\ge1\) has valuation at least \(r+ek+l(2r-e)>r+ek\). Hence \(v_2(X)=r\), forcing \(X=2^r=T\). But all terms of (11) are positive, and the term \(j=k\) alone gives
\[
 X\ge 2^{-ek}m T(T^2+2^e C)^k>T
\]
for \(k\ge1\). This is the required contradiction, including \(c=1\). It proves the quantitative criterion (4) for all positive odd dyadic shifts.

The zero residual \(d=0\) gives \(X^2-(u z)^2=N\), so \(X+u z\le |N|\) by factorization into nonzero integer factors. It cannot persist as \(n\to\infty\).

## 5. A power-size exclusion without any residual divisibility

Assume (2), \(d\ne0\). With \(u=2^e t,b=2^e|d|\), write natural logarithms, \(\beta=\delta/2\); then
\[
 \log u\ge\delta n\log2,\qquad
 \frac{\log b}{\log u}\le\beta+o(1),\qquad b\le u^2/2
\]
for large \(n\). Also \(z\sqrt D=\sqrt{X^2-N}\le X+\sqrt{|N|}\), so \(\alpha\le2X+\sqrt{|N|}\); and \(L\ge u/\sqrt b\). Therefore
\[
 q\le \frac{1}{2\delta(1-\beta/2)}+o(1),\qquad 2J\le q+1.
\]
Here all \(o(1)\) are uniform under (2) with \(c,\delta\) fixed. Hence
\[
 \frac{\log(b Q^2)}{\log u}
 \le(\beta+o(1))(q+2)
 \le \frac{1}{4(1-\delta/4)}+\delta+o(1)<1
\]
uniformly for \(0<\delta\le1/2\) fixed. This proves \(u>20 b|N|Q^2\) eventually, contradicting (4). For the general-base shifts from §1 exactly the same estimates hold replacing base two by \(a\).

A useful effective sufficient version of the denominator condition, in the general norm notation (5), is
\[
 \log u>\log(20|N|)+2\log b+
 \frac{\log((2X+\sqrt{|N|})/\sqrt{|N|})\log b}{\log u-\tfrac12\log b}.
\tag{12}
\]
Indeed \(2J\le q+1,\ q\le\log(\alpha/\sqrt{|N|})/\log L\). For fixed \(b>1\) this applies already when \((\log u)^2\) exceeds a suitable fixed multiple of \(\log X\); it is not restricted to cofactor size exponential in \(n\). When \(b\mid4u^2\), the separately stated denominator \(Q=b/\gcd(b,2u)\le\sqrt b\) gives the explicit condition \(u>20b^2|N|\), and if \(b\mid2u\) the sharper \(u>20b|N|\).

## 6. Scope

This is a direct exclusion of an actual entire-cofactor shape, including moving residuals of either sign, and all actual square divisor bases, not merely a restriction on shared owners, prime orders, or fixed geometric cofactor menus. Nevertheless an arbitrary cofactor need not be anywhere near a parity-compatible square with the required relative error. The nearest-square gap is generally of order \(t\), well beyond the guaranteed example \(t^{\delta/2}\). Nothing here establishes any fixed translating constant with infinitely many wholly squarefree values.
