# One-owner windows at factorial matching roots

*AI-assisted proof note. Unconditional. The window is large, but the conclusion limits multiplicity, not the existence of a single square divisor.*

Fix positive integers \(a,b\), an integer \(r\ge2\), and a finite set \(\mathcal C\) of nonzero integer shifts. Set
\[
                       R=(a n!/b)^{1/(r+1)}.
\]
There is a fixed \(\eta>0\) such that, for all sufficiently large \(n\), the following holds in the window \(|p-R|\le \eta\sqrt R\), with \(p\) any positive integer satisfying \(p^r\mid n!+c\) for some \(c\in\mathcal C\).

* For \(r\ge3\) there is at most one owner pair \((p,c)\) across the entire shift set.
* For \(r=2\) there is at most one owner pair for each shift. Two distinct shifts \(c,c'\) can share the window only if there is a fixed nonzero integer \(h\) with \(2a(c'-c)=-b h^3\), the explicit cubic
\[
             Z^3-3h^2Z-\frac{4a}{b}(c+c')
\]
splits completely over \(\mathbb Q\), and \(Z=2p+h\) satisfies
\[
                       8a n!=bZ(Z^2-3h^2)-4a(c+c').
\]
In particular no such pair of distinct shifts can share the window if they have the same sign, or if \(-3cc'\) is not a rational square. This includes \(\mathcal C=\{c,-c\}\). Even in the completely split exceptions there are only \(O_{\mathcal C,a,b}((\log X)^2)\) exceptional rows in \(X\le n\le2X\).

Thus at square depth the one-owner window has radius a constant times \((n!)^{1/6}\). It complements the [larger-sieve zero-owner windows](factorial-matching-root-larger-sieve.md), which are narrower and usually empty.

## An integer coefficient comparison

Suppose both \(p\) for \(c\) and \(p'=p+h\) for \(c'\) lie in the window. If \(h=0\), then \(p^r\mid c'-c\); this implies the pairs coincide for large \(n\), so assume \(h\ne0\). Write
\[
 B=a(n!+c)/p^r-bp,\qquad
 B'=a(n!+c')/(p+h)^r-b(p+h).
\]
The mean-value theorem on the two intervals gives
\[
       |B|+|B'|\ll_r b\eta\sqrt R+o(1),\qquad
                         |h|\le2\eta\sqrt R.
\]
Indeed the derivative of \(a(n!+c)t^{-r}-bt\) is \(O_r(b)\) uniformly, and its value at \(R\) is \(acR^{-r}\). We also have \(p\sim R\).

Subtract the two exact equations:
\[
 a(c'-c)=b((p+h)^{r+1}-p^{r+1})+B'(p+h)^r-Bp^r.
\]
On division by \(p^r\), the leading integer \(m=b(r+1)h+B'-B\) differs from zero by \(O_r((b h^2+|B'h|)/p)+o(1)\); summing the finitely many further terms only changes the constant since \(|h|/p=o(1)\). Choosing \(\eta\) small enough in terms of \(b,r\) makes this less than 1, so \(m=0\). Now divide the remaining equation by \(h p^{r-1}\). The new leading integer is \(r[b(r+1)h/2+B']\), integral because \(r(r+1)\) is even. The identical type of error \(O_r((b h^2+|B'h|)/p)+o(1)\) forces it to vanish too. Consequently
\[
               B=\tfrac12 b(r+1)h,\qquad
               B'=-\tfrac12 b(r+1)h .
\]
After substitution the highest remaining term is
\[
         -\frac{b r(r-1)(r+1)}{12}\,h^3 p^{r-2}.
\]
The further terms have magnitude \(O_r(|h|/p)\) times this term, since \(B'\) is now proportional to \(h\). For \(r\ge3\) this cannot equal the fixed \(a(c'-c)\), even when \(|h|=1\). For \(r=2\) it is the entire remaining expression, equal to \(-b h^3/2\), proving the asserted relation. Writing \(Z=2p+h\) in the first equation gives the stated cubic factorial identity.

## The cubic exceptions

Since both shifts are nonzero and distinct, the cubic is separable: its discriminant is
\[
                     -432h^6cc'/(c'-c)^2.
\]
An irreducible cubic has a fixed auxiliary prime where it has no root modulo that prime, by the derangement argument (ignore the finitely many denominator and discriminant primes). This contradicts the factorial identity for all sufficiently large \(n\). If the cubic is a linear factor times an irreducible quadratic, every inert prime away from the fixed bad primes forces its entire valuation of \(n!\) into the linear factor at \(Z\). The total logarithm of this mass is \((1/2+o(1))\log n!\), whereas the linear factor has log size \((1/3+o(1))\log n!\). This uses the same elementary factorial-mass argument as the [fixed-centre cubic exclusion](factorial-cube-root-square-exclusion.md#apply-to-the-genuine-cubic-equation). Thus the cubic splits entirely over \(\mathbb Q\). Its discriminant must be a rational square, which forces \(-3cc'\) to be a rational square. The dyadic count for the resulting fixed polynomial(s) follows from the [uniform polynomial-factorial bound](factorial-polynomial-uniform-count-and-multiplicities.md#a-uniform-dyadic-count).

The proof does not impose any restriction on a single isolated \(p\) in this window. In particular, it does not upgrade these broad one-owner windows to zero-owner windows.
