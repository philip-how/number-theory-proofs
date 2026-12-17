# Elementary norm-angle and auxiliary-orbit bounds for actual square factors

*AI-assisted proof note, December 2026. These are pointwise restrictions in prescribed prime families, independent of the effective radical theorem. They do not exclude generic primitive Wieferich primes or solve fixed-shift squarefreeness.*

## Gaussian angles in \(2^{2t}+1\)

Put \(X=2^t\) with \(t\ge1\). Suppose \(p^e\mid X^2+1\), \(p\) odd and \(e\ge2\). Write \(p=a^2+b^2\). One of the Gaussian primes over \(p\) divides \(X+i\) to depth at least \(e\), since \(X+i\) and \(X-i\) are coprime away from 2. Choose that orientation and write its \(e\)-th power as \(c+di\). Multiplying \(X+i\) by its conjugate gives
\[
 p^e\mid cX+d,\qquad p^e\mid c-dX .
 \tag{1}
\]
Neither \(c\) nor \(d\) vanishes: otherwise the quotient of the Gaussian prime by its conjugate would be a root of unity, contradicting the distinct prime ideals. Also \(\gcd(c,d)=1\), since a common rational prime would divide \(c+di\) along with its conjugate ideal. If either linear expression in (1) were zero, these facts would imply \(p^e=X^2+1\). For even \(e\) this is impossible between consecutive squares; for odd \(e>1\), the odd factor \(1+p+\cdots+p^{e-1}>1\) would divide \(p^e-1=2^{2t}\). Thus
\[
 X\ge \frac{p^e-\max(|c|,|d|)}{\min(|c|,|d|)}.
\]
For example, if \(\min(|a|,|b|)\le B\) with fixed \(B,e\), one real or imaginary coordinate of \((a+bi)^e\) is \(O_{B,e}(p^{(e-1)/2})\), by expanding in the smaller coordinate. Hence \(p\ll_{B,e} X^{2/(e+1)}\), improving the direct exponent \(2/e\) on these shapes.

For any odd integers \(u,v\), the linear combination
\[
 p^e\mid (uc-vd)X+ud+vc
\]
is nonzero: \(c,d\) have opposite parity, so its constant term is odd while \(X\) is even. This tests fixed rational angles as well as small coordinate legs. In particular, suppose \(e=2\) and \(D^2-2p^2=-1\) for an integer \(D\). The Gaussian integer \((1+iD)/(1+i)\) has norm \(p^2\) and consecutive, hence coprime, coordinates. Therefore it generates one of the two squared prime ideals above \(p\), and its conjugate generates the other. The coordinates have difference 1 and sum \(D\). Choosing \(u,v\in\{1,-1\}\) according to the orientation in (1) gives
\[
 p^2\le X+|D|,\qquad p\le \sqrt X+O(1).
 \tag{2}
\]
This halves the naïve exponent on this Pell family of candidate primes; it assumes no infinitude of primes in that family.

## A corresponding Eisenstein angle for \(2^{2t}+3\)

Suppose \(p\ge5\) is a prime in the family \(4p^2-3D^2=1\) and \(p^2\mid X^2+3\), with \(X=2^t\), \(t\ge1\). Choose the sign of the odd \(D\) so that \(D\equiv1\bmod4\), and put
\[
 c=(3D+1)/4,\qquad d=(D-1)/4 .
\]
Then \(c^2+3d^2=p^2,\ c-3d=1,\ c+d=D\). In the Eisenstein ring \(\mathcal O_{\mathbb Q(\sqrt{-3})}\), the element \(c+d\sqrt{-3}\) generates one of the squared prime ideals above \(p\): the norm is \(p^2\), and \(c-3d=1\) prevents divisibility by the rational prime \(p\) (integrality of half-coordinates does not affect that test at odd \(p\)). In particular \(p\) cannot be inert here. Since \(X+\sqrt{-3}\) and \(X-\sqrt{-3}\) are coprime away from primes above 2 and 3, one of these two oriented generators divides \(X+\sqrt{-3}\). For its signed coordinate \(d'\in\{d,-d\}\), multiplication by its conjugate gives
\[
 p^2\mid cX+3d',\qquad p^2\mid c-d'X.
\]
Take the first congruence plus or minus three times the second according as \(d'=d\) or \(-d\). The resulting nonzero multiple is \(X\pm3D\), nonzero by parity. Thus
\[
 p^2\le X+3|D|,\qquad p\le\sqrt X+O(1).
\]
The family includes the actual case \(p=13,\ D=15,\ 13^2\mid2^{46}+3\). The inequality remains a restriction on this specified prime shape, not on all split primes.

## A short rational auxiliary point on the orbit

Let \(m\) be odd, \(t\ge1\), and \(A,B\) coprime nonzero integers with \(A\) odd. If \(p\nmid AB\), \(p^2\mid2^{tm}+1\) and \(p\mid B2^t-A\), then
\[
 p^2\ \bigm|\ A(A^m+B^m)-mB^m(B2^t-A).
 \tag{3}
\]
Indeed write \(R=B2^t-A\). Expanding \((A+R)^m+B^m\) modulo \(p^2\) and multiplying by \(A\) gives (3), using \(A^m\equiv-B^m\bmod p\). The integer on the right is odd: if \(B\) is odd the first term is even and the second odd, while if \(B\) is even the first term is odd and the second even. In particular it is nonzero and its height bounds \(p^2\).

For example, at a genuine dyadic prime rank, suppose \(p^2\mid2^{cr}+1\) for \(c\) a power of 2 and \(r\) odd prime. If \(2^t\equiv3\bmod p\) with \(t=cv,\ v\) odd, then \(p^2\mid2^{tr}+1\) and (3) gives
\[
 p^2\le\left|3(3^r+1)-r(2^t-3)\right|.
\]
Here a genuinely short auxiliary orbit point can improve a permitted height range without a hypothesis on \(v_2(p-1)\). No assertion is made that such a point exists for a generic provider. These elementary ceilings are independent of, and asymptotically weaker in fixed color than, the global subexponential ceiling obtained from the checked effective radical theorem.
