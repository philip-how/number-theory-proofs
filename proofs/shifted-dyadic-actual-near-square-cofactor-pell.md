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

## 7. Negative odd dyadic shifts: exact half-index transfer as the only exception

The same elementary reduction gives a complete description of the surviving branch for negative odd shifts. Fix a positive odd integer \(c_0\) and suppose
\[
 2^n-c_0=z^2(2^e t^2+d)>0,\qquad e=n\bmod 2,\quad z,t\ge1,\quad z>1 .
\]
Use the notation of §1 but with \(N=2^e c_0>0\). Assume \(d\ne0\), \(b\le u^2/2\), and the strict denominator condition \(u>20b|N|Q^2\), with either of the admissible choices of \(Q\) from §1. Then necessarily \(e=0\), \(c_0=s^2\) for a positive odd integer \(s\), and
\[
 X-\sigma s=u z,\qquad b=\frac{2su}{z},\qquad \sigma=\operatorname{sgn}d.
\tag{13}
\]
In particular the entire square divisor \(z^2\) already divides the half-index limb \(2^{n/2}-\sigma s\). For nonsquare \(c_0\), or for odd \(n\), there are no such solutions. The zero residual is again excluded for large \(n\) by the difference of squares.

Indeed the two forms (8) remain the only reduced possibilities. The second, \(\alpha_*=Z_*\lambda\), has normalized embedding exactly \(L\) and is impossible in the half-open interval (6). Hence \(Z_*=0\) and \(N_*>0\) is a rational square.

First suppose \(q\) is odd. Then necessarily \(B=-b<0\) and \(bN\) is a square. Put \(s_0=\sqrt{N/b}\in\mathbb Q_{>0}\) and \(k=(q-1)/2\). The inverse transformation gives \(\alpha=s_0\lambda E^k\), just as in (9) with \(b\) instead of \(B\). If \(k=0\) then \(z=s_0\) is a positive integer, \(X=u z\) and \(c_0=|d|z^2\); since \(c_0\) is odd and \(X\) is a power of two, \(z=1\), excluded.

For \(k\ge1\), put \(m=2k+1\). The argument of (10) applies with \(b=2^e|d|\), because modulo an odd prime of \(c_0\) dividing \(b\), \(D\equiv u^2\), and the norm equation again makes \(u\) a unit. Explicitly a prime \(\ell\mid c_0\) must have \(\beta_\ell=v_\ell(|d|)>0\) or else \(s_0\) has positive valuation and \(X\) would too. The rational binomial numerator is congruent to \(2^{m-1}u^m\) modulo \(\ell\), so \(v_\ell(c_0)=m\beta_\ell\). Together with \(c_0/|d|=s_0^2\), this gives \(c_0=C^m\) and \(|d|=C R^2\) for positive integers \(C,R\), with \(C\) odd, including \(C=1\). Set \(T=u/R\). We obtain the analogue of (11),
\[
 \alpha=2^{-ek}\big(T+\sqrt{T^2-2^e C}\big)^m,
 \quad
 2^{ek}X=\sum_{j=0}^k\binom m{2j}T^{m-2j}(T^2-2^e C)^j.
\tag{14}
\]
The rational root theorem again gives \(T=2^r\), \(r\in\mathbb Z\), and \(b/u^2=2^e C/T^2\le1/2\) gives \(r\ge1\). The radicand \(T^2-2^e C\) is positive and has exact 2-adic valuation \(e\). The term \(j=k\) has uniquely smallest valuation \(r+ek\), exactly as in §4. Consequently \(X=T\). But the same term after division by \(2^{ek}\) is at least \(mT\), since \(T^2-2^e C\ge2^e C\ge2^e\). All the terms in the displayed binomial sum are positive. This contradicts \(m\ge3\). The entire odd-\(q\) branch is thus excluded.

Now suppose \(q\) is even. Necessarily \(N=s^2\) is a positive rational square; since \(c_0\) is odd, this means \(e=0\), \(c_0=s^2\) with \(s\) a positive odd integer. The inverse transformation yields \(\alpha=s E^k\), with \(k=q/2\ge1\) because \(z>0\). Put
\[
 Y=\tfrac12\operatorname{Tr}E=2u^2/b+\sigma\ge3.
\]
Let \(C_j(Y)\) be the integer trace polynomial defined by \(C_0=1,C_1=Y,C_{j+1}=2Y C_j-C_{j-1}\); equivalently it is the rational part of \((Y+\sqrt{Y^2-1})^j\). The original equation gives \(X=s C_k(Y)\). If \(k\) is even, \(C_k(Y)=2C_{k/2}(Y)^2-1\), hence \(X/s+1=2 C_{k/2}(Y)^2\). The left has 2-adic valuation zero since \(X\) is even and \(s\) odd; the right has odd valuation. This is impossible.

If \(k\) is odd, \(C_k\) has leading coefficient \(2^{k-1}\) and zero constant term. The rational root theorem for \(s C_k(Y)-X=0\) gives \(Y=2^r/S\), with \(S\) a positive odd divisor of \(s\) and \(r\in\mathbb Z\). For each odd prime \(\ell\mid s\), \(v_\ell(C_k(Y))=-v_\ell(s)<0\), so \(v_\ell(Y)<0\). Its leading term then has uniquely smallest valuation (its coefficient is an \(\ell\)-unit), and hence \(v_\ell(s)=-k v_\ell(Y)\). Consequently \(s=S^k\). Thus
\[
 X=\sum_{j=0}^{(k-1)/2}\binom k{2j}2^{r(k-2j)}(2^{2r}-S^2)^j .
\tag{15}
\]
Since \(Y\ge3\), \(2^r\ge3S\) and \(r\ge2\). The radicand in (15) is a positive odd integer. Again its final term uniquely minimizes the 2-adic valuation to \(r\), so \(X=2^r\). For \(k>1\) that final term alone exceeds \(2^r\). Hence \(k=1\), and writing the rational and irrational coefficients of \(\alpha=s E\) gives precisely (13).

Finally \(z^2\mid X^2-s^2\) implies \(z\) is odd and coprime to \(s\), as \(X\) is a power of two and \(s\) odd. By (13), \(z\mid X-\sigma s\), so no prime dividing \(z\) can divide the other limb: their gcd divides \(2s\). Thus \(z^2\mid X-\sigma s\), as asserted. Conversely every such inherited divisor with \(z^2\mid X-\sigma s\) yields the identity \(u=(X-\sigma s)/z\), \(b=2s(X-\sigma s)/z^2\) and cofactor \(u^2+\sigma b\); this converse identity does not assert that every inherited divisor meets the denominator condition. For the subexponential-residual range \(\log b=o(n)\) the exceptional solution has
\[
 \log u=\tfrac14 n\log2+o(n),\qquad
 \log z=\tfrac14 n\log2+o(n)
\]
from (13) and \(X=2^{n/2}\). The near-square profile in that branch corresponds exactly to a balanced inherited half-index divisor. In all other cases, the power-size assumptions of §5 imply the strict denominator condition and yield the same exclusion as for positive shifts.

## 8. General positive bases when the normalization count is bounded (optional classical S-unit extension)

For any fixed integer base \(a\ge2\) and fixed positive integer \(c\) (not necessarily odd or coprime to \(a\)), assume an infinite sequence of actual cofactor equations (1) with base \(a\), unbounded \(n\), the strict denominator condition of §2, and a bounded normalization count \(q\). This includes the power-size conditions (2) with base \(a\) and also \(t\ge\exp(\delta n),\log(2|d|+1)=o(n)\) for fixed \(\delta>0\), by §5. Then the removed integer \(z\) is bounded; if \(\gcd(a,c)=1\), no such infinite sequence with \(z>1\) exists.

Indeed §3 applies unchanged and gives \(B>0\), \(s_0=\sqrt{-N/B}>0\) rational and \(\alpha=s_0\lambda E^k\), \(m=2k+1\). Pass to a fixed parity \(e\) and fixed \(k\) (since \(q\) bounded). If \(k=0\), then \(z=s_0\) is a positive integer, \(X=u z\) and \(c=d z^2\), so \(z\) is bounded, and is 1 when \(\gcd(a,c)=1\). Otherwise let \(T=s_0 u>0\) rational and \(C=-N=a^e c>0\) fixed. Scaling the orbit gives
\[
 \alpha=C^{-k}\big(T+\sqrt{T^2+C}\big)^m,
 \quad
 P_m(T):=\sum_{j=0}^k\binom m{2j}T^{m-2j}(T^2+C)^j=C^k X.
\]
The polynomial \(P_m\) has integer coefficients, all its nonzero coefficients positive, leading \(2^{m-1}\), zero constant, and at least two distinct monomial exponents (since \(m\ge3,C>0\)). The rational root theorem shows \(T\) is a rational unit outside the fixed set of primes dividing \(2ac\). Also \(C^k X\) is a unit outside this set. The displayed equality, after division by \(C^k X\), is a nondegenerate linear equation in elements of a fixed finitely generated multiplicative group: no proper subsum of the positive terms can equal their full sum. The classical finite-rank S-unit equation theorem of [Evertse, Schlickewei and Schmidt, *Linear equations in variables which lie in a multiplicative group*](https://annals.math.princeton.edu/2002/155-3/p04) gives only finitely many ordered tuples of these normalized monomial terms. The ratio of two distinct monomial terms determines a nonzero fixed power of \(T\), so only finitely many positive \(T\) are possible, hence finitely many \(X\). This contradicts \(n\to\infty\). The argument handles positive perfect odd-power and even shifts in arbitrary bases, but unlike §§1–4 uses the classical S-unit theorem, gives no effective cutoff, and requires bounded \(q\).

## 9. Near squares after arbitrary dyadic scaling

The norm criterion is unchanged even if the scale is not the minimal parity scale. Let \(c\ne0\) be a fixed odd integer, suppose \(2^n+c=z^2 M>0\) with \(z>1\), and take any nonnegative integer \(j\equiv n\pmod2\). Write
\[
 2^j M=u^2+B,\quad X=2^{(n+j)/2},\quad N=-2^j c,\quad b=|B|.
\]
Here \(u\) is a positive integer; \(B\) need not be divisible by \(2^j\). If \(0<b\le u^2/2\) and \(u>20b|N|Q^2\) with the normalization parameters of §§1–2, then for \(c>0\) there is no solution. For \(c<0\), the only possibility is that \(n,j\) are even, \(-c=s_0^2\) is an odd square, and the square divisor \(z^2\) is inherited from the half-index limb \(2^{n/2}-\operatorname{sgn}(B)s_0\). Thus the obstruction is valid after any dyadic rescaling, subject to the explicit bound with its actual \(N\).

Indeed \(X^2-(u^2+B)z^2=N\) and \(z\) is odd. First consider the odd-\(q\) orbit. By (8) and (6), \(N_*>0\) and \(N_*=-BN>0\) gives \(Bc>0\). Inverting as in §§3 and 7 gives
\[
 \alpha=s\lambda E^k,\quad s=\sqrt{|N|/b}\in\mathbb Q_{>0},\quad m=2k+1.
\]
If \(k=0\), then \(z=s\) and \(X=uz\), impossible for odd \(z>1\). Otherwise, at every odd prime \(\ell\mid c\), the argument of (10) gives \(v_\ell(|c|)=m v_\ell(b)\): if \(b\) is a unit, positive valuation of \(s\) contradicts \(X\) being a power of two; otherwise the norm equation gives \(u\) a unit and the binomial numerator is an \(\ell\)-unit. Hence \(|c|=C^m\) with \(C\) an odd positive integer. The square condition for \(s\) also gives
\[
 b=2^{j+2w} C R^2
\]
for an integer \(w\) (possibly negative) and an odd positive integer \(R\). Set \(T=u/(2^wR)>0\). Substitution yields
\[
 2^{jk}X=\sum_{i=0}^k\binom m{2i}T^{m-2i}(T^2+\sigma 2^j C)^i,\qquad \sigma=\operatorname{sgn} B.
\]
The polynomial has leading coefficient \(2^{m-1}\) and zero constant. The rational root theorem gives \(T=2^r\) with \(r\in\mathbb Z\). The inequality \(b/u^2\le1/2\) implies \(T^2\ge2^{j+1}C\), so \(2r>j\); the radicand is positive of exact 2-adic valuation \(j\). The final term has uniquely smallest valuation \(r+jk\), forcing \(X=T\); but the final term divided by \(2^{jk}\) is at least \(mT\), and all terms are positive. This excludes every odd-\(q\) orbit.

If \(q\) is even and \(c>0\), the reduced norm is negative and the only possible line in (8) would give normalized embedding exactly \(L\), excluded. If \(q\) is even and \(c<0\), the same line is excluded and the reduced norm \(N=2^j|c|\) must be a square, so \(j,n\) are even and \(|c|=s_0^2\). Put \(s=2^{j/2}s_0\). The orbit is \(\alpha=s E^k\) with \(k=q/2\ge1\), \(Y=2u^2/b+\sigma\ge3\), and \(C_k(Y)=X/s=2^{n/2}/s_0\), where the polynomial \(C_k\) is defined in §7. If \(n\ge2\), the exact Chebyshev argument there excludes even \(k\) and odd \(k>1\), with \(X\) replaced by \(2^{n/2}\) and \(s\) by \(s_0\). Thus \(k=1\), \(X-\sigma s=u z\), \(b=2su/z\). Since \(z\) is odd and coprime to \(s_0\), all of \(z^2\) divides \(2^{n/2}-\sigma s_0\). The only possible even positive \(n\) already satisfies \(n\ge2\). The zero residual is governed directly by \((X-uz)(X+uz)=N\).

If the scaling exponent is fixed, the same estimates as §5 apply whenever \(u\ge2^{\delta n}\), \(|B|\le u^{\delta/2}\), with any fixed \(0<\delta\le1/2\). For growing scaling exponents the quantitative norm condition, rather than a uniform power-size range, is the precise assertion.
