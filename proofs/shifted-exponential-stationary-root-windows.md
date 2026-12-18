# Divisor gaps near exponential roots from a stationary quotient

*AI-assisted proof note. These are actual integer-divisor exclusions, not fixed-shift squarefree infinitude. Irrational root classes use classical Ridout; the integer root classes are elementary.*

Fix an integer base \(B\ge2\), integer \(e\ge2\), and fixed \(\epsilon,\eta>0\). Let \(x=(B^n)^{1/(e+1)}\), with \(n\to\infty\). Let \(\lambda=a/b>0\) be a reduced rational possibly depending on \(n\), with \(\log\max(a,b)=o(\log x)\). Let \(t\ne0\) be an integer with \(|t|\le x^{e-1-\eta}\). Then eventually **no integer \(p>0\) satisfying**
\[
                    |p-\lambda x|\le x^{1/2-\epsilon}
\]
has \(p^e\mid B^n+t\). In particular at \(e=2\) these are true exponential-size half-power-width square-divisor gaps around the cube-root scale, including irrational residue classes and moving rational scalings. For irrational root classes alone the bound may be enlarged to \(|t|\le x^{e-\eta}\). No primality of \(p\) is needed.

Put \(p=\lambda x+\Delta\) and \(q=(B^n+t)/p^e\in\mathbb Z\). Taylor expansion, valid since \(\lambda=x^{o(1)}\) and \(\Delta/(\lambda x)\to0\), gives
\[
 q=\lambda^{-e}x-e\lambda^{-e-1}\Delta+
 O_e\bigl(\lambda^{-e-2}\Delta^2/x+\lambda^{-e}|t|/x^e\bigr).
\]
Take the integer combination \(L=e b^{e+1}p+a^{e+1}q\), and \(K=(e+1)a b^e\). The first-order term cancels exactly and
\[
 L=Kx+O_e\bigl(x^{o(1)}(\Delta^2/x+|t|/x^e)\bigr).
\]
Write \(n=(e+1)m+r\), \(\alpha=B^{r/(e+1)}\), \(U=B^m\) so \(x=\alpha U\). For fixed \(r\), if \(\alpha\) is irrational, this approximates \(\alpha\) by \(L/(KU)\) with absolute error \(\le U^{-1-\xi}\) for a fixed \(\xi>0\) (take smaller than \(\min(2\epsilon,\eta)\)). After reduction the denominator \(v\) is \(\le U^{1+o(1)}\) and its part supported away from the fixed prime divisors \(S\) of \(B\) is \(\le K=U^{o(1)}\). For the reduced numerator \(u\), \(\prod_{\ell\in S}|uv|_\ell\le U^{o(1)}/v\), so the error times this product is eventually \(<v^{-2-\xi/2}\), using \(v\le U^{1+o(1)}\). The reduced denominators tend to infinity if such approximations occur infinitely often, since \(\alpha\) is irrational. This violates [Ridout's finite-place extension of Roth](https://doi.org/10.1112/S0025579300001182). There are only finitely many residue classes to consider.

If \(\alpha\) is rational, it is an integer (rational root of the monic \(T^{e+1}-B^r\)). The displayed error is \(o(1)\), so \(L=Kx\) exactly and \(q=\lambda^{-e}x-e\lambda^{-e-1}\Delta\). With \(y=\Delta/(\lambda x)\),
\[
 t=x^{e+1}\big((1+y)^e(1-ey)-1\big)
   =-\frac{e(e+1)}{2\lambda^2}x^{e-1}\Delta^2(1+O_e(|y|)).
\]
Here \(\Delta=0\) gives \(t=0\), excluded, and otherwise \(|\Delta|\ge1/b\), implying \(|t|\gg_e x^{e-1}/a^2=x^{e-1-o(1)}\), contrary to the bound. For \(e=1\) the same proof gives ordinary divisor gaps for fixed \(t\ne0\) unless \(t\) is a negative integer square: in the rational-root case the exact relation is \(t=-(\Delta/\lambda)^2\), and a rational square that is an integer is the square of an integer.

Fixed algebraic scales \(\lambda>0\) with \(\lambda^{e+1}\in\mathbb Q\) can also be treated: pick fixed integers \(A,D>0\) with \(A/D=e/\lambda^{e+1}\); \(A p+D q\) approximates \((A\lambda+D\lambda^{-e})\alpha U\) and Ridout applies when this fixed coefficient is irrational. If it is rational, note it is a fixed rational multiple of the actual normalized center \(\lambda\alpha\), so the center is rational with fixed denominator. The linear equality is then exact and the same expansion applies for e≥2; at e=1 the exact relation is still \(t=-(\Delta/\lambda)^2\), with no general claim that \(\Delta/\lambda\) is rational in this algebraic-scale variant.

## Other integer root powers (elementary)

Fix integers \(e\ge2,j\ge1\), and suppose now \(x=(B^n)^{1/(e+j)}\) is integer, e.g. \(e+j\mid n\). For nonzero \(|t|\le x^{e-1-\eta}\), no integer \(|p-x|\le x^{1/(j+1)-\epsilon}\) can have \(p^e\mid B^n+t\) for large \(n\). Write \(p=x+\Delta\) and set
\[
 T_j(x,\Delta)=\sum_{k=0}^j(-1)^k\binom{e+k-1}{k}x^{j-k}\Delta^k\in\mathbb Z.
\]
The actual integer quotient \(q=(x^{e+j}+t)/p^e\) differs from \(T_j\) by \(O_{e,j}(|\Delta|^{j+1}/x+|t|/x^e)=o(1)\), so equality is exact. Multiplying by \(p^e\) shows
\[
 t=-(-1)^{j+1}\binom{e+j}{j+1}x^{e-1}\Delta^{j+1}
   +O_{e,j}(x^{e-2}|\Delta|^{j+2}).
\]
This is impossible for nonzero integer \(\Delta\) and the target size; \(\Delta=0\) would give \(t=0\). For \(e=1\) and fixed nonzero shift, the expansion is exact with no higher term: an ordinary divisor forces \(t=(-1)^j\Delta^{j+1}\). These are integer centers; no claim of the same width in all irrational classes for \(j>1\).

## Exact half-power width on infinitely many rows

For every fixed finite list of rational scales, there is a constant \(c_0>0\) such that the \(x^{1/2-\epsilon}\) width may be replaced by \(c_0\sqrt x\) on infinitely many \(n\) in **each** residue class modulo \(e+1\), simultaneously for the whole list. The shift range \(|t|\le x^{e-1-\eta}\) is unchanged. In the integer-center classes of the higher Taylor theorem, \(x^{1/(j+1)-\epsilon}\) may likewise be replaced by \(c_j x^{1/(j+1)}\) at every sufficiently large row, taking \(c_j\) small enough that the remainder in the integer quotient has absolute value less than 1.

For the half-power claim, let \(K_*\) be a positive common multiple of the finitely many integers \(K\) from the stationary linear combinations. In irrational classes set \(\beta=K_*\alpha\), \(x=\alpha B^m\). Choose \(0<\delta<1/(B+1)\). If a divisor of the stated depth were present at any listed scale, the stationary bound, multiplied by \(K_*/K\), would imply \(\|\beta B^m\|<\delta\) for sufficiently small \(c_0\) and large \(m\). But there are infinitely many \(m\) with \(\|\beta B^m\|\ge\delta\). Otherwise, writing \(a_m\) for the nearest integer to \(\beta B^m\), the integer \(a_{m+1}-Ba_m\) has absolute value less than \((B+1)\delta<1\) eventually. Thus the errors would multiply by \(B\) at every step while remaining bounded, which is possible only if they vanish. This contradicts irrationality. In fact the gaps between indices with \(\|\beta B^m\|\ge\delta\) are \(o(m)\): a run of \(h+1\) indices below \(\delta\) yields \(|\beta-a_m/B^m|\le\delta B^{-m-h}\), and Ridout forbids infinitely many such runs with \(h\ge\epsilon m\) for any fixed \(\epsilon>0\). In rational classes choose \(c_0\) so small that the stationary bound is less than 1, forcing \(L=Kx\) and the same contradiction as before. No density claim for the irrational half-power-width rows is needed.
