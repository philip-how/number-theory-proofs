# Pell primitivity for same-shift gap-four square transfers

*AI-assisted proof note. Unconditional. These restrictions apply to two rows sharing a prime square. They do not exclude a fundamental Pell candidate or any isolated prime-square owner.*

Let \(S\le s\le2S\) and \(p\) be an odd prime with \(p\ge C S\), for a sufficiently large absolute constant \(C\). Set
\[
 d=2s+5,\qquad y=(d^2-5)/4=s^2+5s+5.
\]
If \(p^2\) divides both \(n!+c\) and \((n+4)!+c\), for fixed \(c\ne0\), put \(s=p-1-(n+4)\). For \(p>|c|\) the ratio of the factorials gives the necessary transfer
\[
             p^2\mid(y-dp+p^2)^2-2.
\]
Indeed reflecting the four factors \(n+1,\dots,n+4\) replaces their product by \(\prod_{j=1}^4(s-p+j)\); this product is \(((s-p)^2+5(s-p)+5)^2-1\). The congruence does not use the individual factorial test, so all the bounds below apply even to transfer candidates that are not actual owners.

Write
\[
 z=dp-y,\qquad k=(2dyp-y^2+2)/p^2,\qquad B=d^2-k.
\]
Then \(z^2-Bp^2=2\), \(z>0\) is even, \(B\equiv2\bmod4\), and \(B\asymp S^2\). Also \(k>0\) is an integer, so \(p\le2dy=O(S^3)\). In a dyad \(P\le p\le2P\), \(\alpha=z+p\sqrt B\asymp SP\).

**Results.**
1. Every such transfer has \(\alpha\) the least real element \(>\sqrt2\) of norm two in \(\mathbb Z[\sqrt B]\). Its square divided by two is the fundamental positive norm-one unit of that order.
2. Write \(B=D W^2\) with \(D\) squarefree and \(W\) odd. In the maximal order \(\mathbb Z[\sqrt D]\), write \(\alpha=\alpha_0^m/2^{(m-1)/2}\), where \(\alpha_0\) is the fundamental norm-two element and \(m\) is odd. If \(p\ge C_3 S^{3/2}\), then \(3\nmid m\); if \(p\ge C_5 S^{23/12}\), then \(5\nmid m\). In particular in the full quadratic band \(p\asymp S^2\), at most \(O(S^{3/7})\) transfers have \(m>1\). If additionally \(W\le B^{2/7-\delta}\) for fixed \(\delta>0\), then \(m=1\).
3. In any such dyad the count with \(m\ge M\) is \(O((SP)^{1/M})\) for fixed \(M\ge3\). Across the three dyadic regimes the available \(M\)'s for \(m>1\) are \(3,5,7\). Counting also \(m=1\), the number with \(D\le Y\) in a fixed dyad is \(O(Y/\sqrt{\log(2Y)})\). In the quadratic band, for example, \(W\ge S^{1/2}/(\log S)^\beta\), \(0\le\beta<1/4\), gives \(o(S)\) transfers.

## Norm-two orbit and exclusion of proper powers

In either order, a norm-two element \(\gamma=X+Y\sqrt L>\sqrt2\) has positive coefficients, \(X\) even, and
\(\gamma^2/2=(X^2-1)+XY\sqrt L\) is an integral norm-one unit. For the fundamental positive norm-one unit \(\varepsilon\), write \(\gamma^2/2=\varepsilon^m\). Then \(m\) is odd: otherwise \(\gamma\varepsilon^{-m/2}=\sqrt2\) would be a norm-two element in the field, whereas \(\sqrt2\) is either not in the field or, for squarefree kernel \(2\), has norm \(-2\). Thus \(\gamma_0=\gamma\varepsilon^{-(m-1)/2}\) is the unique fundamental norm-two element, with \(\gamma_0^2/2=\varepsilon\). Every element in the range is \(\gamma_0^m/2^{(m-1)/2}\). Whenever \(j\mid m\), the square-root coordinate of \(\gamma_j=\gamma_0^j/2^{(j-1)/2}\) divides that of \(\gamma\): multiply \(\gamma_j\) by a power of \(\gamma_j^2/2\), whose square-root coordinate is itself a multiple of that of \(\gamma_j\).

Apply this first in \(\mathbb Z[\sqrt B]\), where the fundamental square-root coordinate divides the prime \(p\). If it is \(p\), monotonicity of the coordinate in the real embedding shows \(m=1\). Otherwise it is \(1\), so \(\gamma_0=x+\sqrt B\), \(B=x^2-2\), and \(\gamma_0\asymp S\). A proper odd power must be the cube because \(\alpha\ll S^4\). Cubing gives \(p=2x^2-1\) and \(z=x(p-2)\). The identity \(y=dp-z\) gives \(K=d-x=O(1)\), and substituting \(d=x+K\) into \(y=(d^2-5)/4\) forces \(8K=1+O(1/x)\), impossible. This proves the first claim.

In the maximal order, suppose \(r\mid m\) for \(r=3\) or \(5\), and put \(\alpha_1=x+Y\sqrt D=\alpha_0^{m/r}/2^{(m/r-1)/2}\). Then \(Y\mid pW\). If \(p\mid Y\), \(\alpha_1\ge p\), and cubing or fifth powering gives \(\alpha\gg P^3\), contrary to \(\alpha\ll SP\). Consequently \(Y\mid W\), and \(G=W/Y\) is odd, with \(B=G^2(x^2-2)\).

For the cube,
\[
 pG=2x^2-1,\qquad z=x(pG-2),\qquad y=Kp+2x,\quad K=d-Gx .
\]
Here \(x\asymp(SP)^{1/3}\), \(G\asymp(S^2/P)^{1/3}\), and \(K=O(G^3)\). Substitution in \(4y=d^2-5\) gives
\[
 (G^3-8K)x^2+2G(GK-4)x+G(K^2-5)+4K=0 .
\]
Thus \(|G^3-8K|\ll G^5/x+G^7/x^2\ll S^3/P^2+S^4/P^3<1\) if the constant at \(S^{3/2}\) is chosen large. This contradicts the oddness of \(G\).

For the fifth power,
\[
 pG=4x^4-6x^2+1,\quad z=x(pG)-4x^3+4x,\quad y=Kp+4x^3-4x .
\]
Now \(x\asymp(SP)^{1/5}\), \(G\asymp(S^4/P)^{1/5}\), and \(K=O(S^2/P+G/x)\). Substituting the formula for \(d=Gx+K\) and reducing modulo \(x\) gives
\[
                  (K^2-5)G\equiv4K\pmod x .
\]
The magnitude of the difference divided by \(x\) is \(O(S^{23/5}/P^{12/5})+o(1)\) for \(P\ge C_5 S^{23/12}\). Make this smaller than one by increasing \(C_5\). Equality would force \(G=4K/(K^2-5)\), bounded as \(K\) runs over the integers, whereas \(G\to\infty\) because \(P=O(S^3)\).

In the quadratic band an imprimitive exponent is therefore at least seven. If \(W\le B^{2/7-\delta}\), then \(\alpha_0\gg\sqrt D=\sqrt B/W\ge B^{3/14+\delta}\). The seventh power is too large for \(\alpha\asymp B^{3/2}\).

## Counting the surviving subclasses

If \(m\ge M\), the fundamental norm-two element is \(O((SP)^{1/M})\), uniformly in \(m\): take the \(m\)-th root of \(\alpha/\sqrt2\). Its positive rational coordinate \(x_0\) uniquely determines \(D,y_0\) from \(x_0^2-2=D y_0^2\), via squarefree decomposition. For each \(\alpha_0\) only \(O(1)\) exponents give \(\alpha\asymp SP\), since the ratio between successive odd exponents is a positive norm-one unit uniformly bounded away from one. Then \(V=pW\), the square-root coordinate of \(\alpha\), is fixed and at most \(O(SP)\). For \(P\ge C S\) it can have at most one prime divisor \(p\in[P,2P]\), by taking \(C\) large. Finally \(z=pd-(d^2-5)/4\) is strictly increasing in \(d\in[2S+5,4S+5]\), so the original \(s\) is unique. This gives the dyadic count and in particular the \(S^{3/7}\) estimate.

The same count with \(D\) as the starting parameter needs no imprimitive assumption. Any odd prime \(\ell\mid B\) has \((2/\ell)=1\) by \(z^2\equiv2\pmod\ell\), so all odd prime factors of \(D\) lie in the classes \(1,7\bmod8\). The [Halberstam–Richert upper bound](https://tenenb.perso.math.cnrs.fr/PPP/Eff-mean-values.pdf), applied to the indicator of squarefree integers supported on these primes and \(2\), together with Mertens' theorem in the classes modulo \(8\), counts \(O(Y/\sqrt{\log(2Y)})\) possibilities for \(D\le Y\). The \(O(1)\) orbit and prime counts per \(D\) give the claimed bound. If \(W\ge S^{1/2}/(\log S)^\beta\), then \(D\ll S(\log S)^{2\beta}\), giving the asserted logarithmic saving for \(\beta<1/4\).

The method does not control large-\(D\) fundamental elements with the particular relation \(z=dp-(d^2-5)/4\). Compare the separate [fixed-rational exclusions](factorial-gap-four-rational-band-fourth-lattice.md) and [prime-averaged square sieve](factorial-endpoint-pair-square-sieve.md); neither supplies that missing bound.


## A norm-factor restriction on the remaining quadratic band

Fix a quadratic band \(p\asymp s^2\) and integers \(A_0,B_0\) with \(N_0=A_0^2-2B_0^2>0\). If a prime in that band has a norm-\(p\) representation \(p=a_0^2-2b_0^2\), then a gap-four transfer is impossible when
\[
                    |A_0b_0-B_0a_0|\le c_{A_0,B_0}\,p^{1/5}
\]
for a sufficiently small constant (also depending on the quadratic band). In particular \(p=a_0^2-2b_0^2\) with \(|b_0|\ll p^{1/5}\) and a small enough constant cannot supply a transfer. This is a cone in the norm representation, not just a hypothesis about the aspect ratio \(y/p\).

To see this, use \(z^2\equiv2\bmod p^2\) to choose the orientation of \(\pi=a_0+b_0\sqrt2\) for which \(\pi^2\mid z+\sqrt2\) in \(\mathbb Z[\sqrt2]\). This follows because the two norm-\(p\) prime ideals are coprime and only one divides \(z+\sqrt2\), whose norm is a multiple of \(p^2\); if necessary conjugate both \(\pi\) and the fixed ray in the argument below. Set
\[
  a+b\sqrt2=\pi(A_0-B_0\sqrt2),\quad a^2-2b^2=N_0p,\quad
  \lambda=(by+a)/p.
\]
Take \(a>0\) by a simultaneous sign choice. For large \(p\nmid2N_0\), \(b\ne0\) and \(p\nmid b\): otherwise \(p\mid a\), contrary to the norm being exactly \(N_0p\). Since \(\sqrt2\equiv-a/b\bmod\pi\) and \(z=dp-y\), \(\lambda\) is integral. Moreover
\[
 b(z+\sqrt2)=\pi\big[(bd-\lambda)\bar\pi+(A_0-B_0\sqrt2)\big].
\]
Multiply the bracket by \(A_0+B_0\sqrt2\) and reduce modulo \(\pi\) to get \(p\mid N_0+2a(bd-\lambda)\). Put
\[
 j=\frac{N_0+2a(bd-\lambda)}p,\qquad
 \kappa=\frac{2j b^2+N_0^2}{a},\qquad v=\frac{N_0\lambda-\kappa}{N_0 b}.
\]
The norm gives \(\kappa\in\mathbb Z\) and \(ja-\kappa=2N_0(bd-\lambda)\). Modulo \(b\), \(a\lambda\equiv N_0\) (use \(by+a=\lambda p\) and \(a^2\equiv N_0p\)), and \(a\kappa\equiv N_0^2\). Hence \(v\) lies on the fixed lattice \((1/N_0^2)\mathbb Z\), since \(\gcd(a,b)\mid N_0\). Combining the identities gives exactly
\[
                y-vp=\frac{\kappa p/N_0-a}{b}
                      =\frac{4b(bd-\lambda)}{N_0}.
\]
When \(b=o(p^{1/4})\), \(\lambda/b=y/p+a/(bp)=O(1)\), and \(d\asymp\sqrt p\), so the right side is positive and \(O(\sqrt p\,b^2)\). In particular \(v\) is among a fixed finite list of positive rationals. If \(|b|\le c p^{1/5}\), this puts \(y\) inside the [\(s^{9/5}\) rational hole](factorial-gap-four-rational-band-fourth-lattice.md) around each possible \(vp\), for small enough \(c\), with no opposite-sign exception for the same fixed shift. Also, if \(y/p\) stays a fixed positive distance from \((1/N_0^2)\mathbb Z\), the exact identity alone excludes \(|b|\le c' p^{1/4}\) for a suitably small constant \(c'\).

This leaves norm representations outside the fixed small cones, and near-lattice aspect ratios with larger offsets; it does not resolve the general fundamental case.
