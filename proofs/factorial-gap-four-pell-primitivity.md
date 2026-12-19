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
                    |A_0b_0-B_0a_0|\le c_{A_0,B_0}\,p^{1/4}
\]
for a sufficiently small constant (also depending on the quadratic band). In particular \(p=a_0^2-2b_0^2\) with \(|b_0|\ll p^{1/4}\) and a small enough constant cannot supply a transfer. This is a cone in the norm representation, not just a hypothesis about the aspect ratio \(y/p\).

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
The norm gives \(\kappa\in\mathbb Z\) and \(ja-\kappa=2N_0(bd-\lambda)\). Modulo \(b\), \(a(a\lambda-N_0)\equiv0\) (multiply \(\lambda p\equiv a\) by \(N_0\)), and \(a\kappa\equiv N_0^2\). Hence \(a^2(N_0\lambda-\kappa)\equiv0\). No cancellation of \(a\bmod b\) is needed: \(\gcd(a^2,b)\) divides \(\gcd(a,b)^2\), which divides \(N_0\) since its square-divisibility in \(N_0p\) does not involve \(p\). Thus \(v\) lies on the fixed lattice \((1/N_0^2)\mathbb Z\). Combining the identities gives exactly
\[
                y-vp=\frac{\kappa p/N_0-a}{b}
                      =\frac{4b(bd-\lambda)}{N_0}.
\]
While this identity alone excludes sufficiently small offsets when \(y/p\) is bounded away from the lattice, a second exact rounding removes that condition. Assume \(|b|\le c\sqrt a\) for sufficiently small fixed \(c>0\). Then \(a\asymp \sqrt p\), \(j/b\asymp1\) is positive, \(\kappa/b=O_{N_0}(b^2/a+1/a)\), and \(v\) is bounded above and below by positive constants. Indeed \(\lambda/b=y/p+a/(bp)=O(1)\), \(j/b=(N_0/b+2a(d-\lambda/b))/p\), and \(v=\lambda/b-\kappa/(N_0b)\). Put \(u=v+\kappa/(2N_0b)\), also bounded and positive. We have the exact substitutions
\[
 d=u+\frac{ja}{2N_0b},\qquad y=\left(v+\frac{\kappa}{N_0 b}\right)p-\frac ab .
\]
Substitute in \(4y=d^2-5\) and divide by \(a^2\):
\[
 \frac{j^2}{4N_0^2 b^2}+\frac{ju}{N_0ba}+\frac{u^2-5}{a^2}
 =\left(\frac{4v}{N_0}+\frac{4\kappa}{N_0^2b}\right)
            \left(1-\frac{2b^2}{a^2}\right)-\frac4{ab}.
\]
Consequently
\[
 j^2-16N_0 v b^2-16\kappa b
       =O_{N_0}(b^2/a+b^4/a^2+|b|/a).
\]
The expression on the left lies on a fixed lattice of spacing at least \(1/N_0\). Choose \(c\) small enough to force equality to zero. The remaining terms then impose
\[
 \frac{ju}{N_0b}+\frac{u^2-5}{a}
 +\left(\frac{8v}{N_0}+\frac{8\kappa}{N_0^2b}\right)\frac{b^2}{a}
 +\frac4b=0.
\]
If \(|b|\to\infty\), the first term is positive bounded away from zero and the coefficient of \(b^2/a\) is \(8\lambda/(N_0 b)>0\). The other terms tend to zero, impossible. If \(b\) is bounded along an infinite sequence, fix \(b\) and the bounded grid value \(v\). Then \(\kappa=0\) for large \(a\), \(j=-N_0^2/(2b^2)\), and comparison of constant and \(1/a\) terms gives \(vj=-4N_0\) and \(v^2-5=-8v b^2/N_0\). This forces \(v=8b^2/N_0\) and \(2v^2=5\), impossible for rational \(v\).

The full \(p^{1/4}\) cone therefore holds no matter how close \(y/p\) is to a lattice point; this proof does not rely on the earlier fourth-lattice rational-hole calculation. Norm representations outside the fixed small cones remain uncontrolled.


The same rounding also gives an endpoint-wide scaling statement. For \(s\asymp S\) and \(p\asymp P\ge C S\), a fixed rational generator direction is excluded whenever
\[
              |b|\le c\min\{\sqrt S,\ P/S^{3/2}\},
\]
for small enough \(c\) depending on the direction. When \(P\) is much larger than \(S^2\), the fixed-lattice \(v\) is \(O(S^2/P+P^{-1/2})\), by the first exact identity and the cap on \(b\). It must vanish if \(P/S^2\) is larger than a fixed constant. Then \(y=4b^2(d-\lambda/b)/N_0=O(Sb^2)\), contradicting \(y\asymp S^2\) for small \(c\). In the opposite regime \(P=o(S^2)\), one has \(a\asymp\sqrt P\), \(j/b\asymp S/\sqrt P\), and \(v,u\asymp S^2/P\), all with positive lower bounds at their stated scales; here \(\kappa/b=O(S b^2/P+P^{-1/2})\). The difference \(j^2-16N_0v b^2-16\kappa b\) is
\[
 O_{N_0}\!\left(S^3 b^2/P^2+S^4 b^2/P^3+S^2b^4/P^2+|b|/\sqrt P\right).
\]
These terms are small under the displayed cap and \(P\ge C S\), so the fixed-lattice rounding still holds. In the remaining equation the first term now tends to \(+\infty\), the third is positive, and the second is bounded below by \(-5/a\), while \(|4/b|\le4\). This is again impossible. If \(P\asymp S^2\), the previous bounded/unbounded-\(b\) argument already supplies the assertion. These regimes exhaust any hypothetical unbounded sequence by taking a subsequence.


### Counting a wider fixed quarter-power cone

In the quadratic band \(s\asymp S,\ p\asymp S^2\), permit any fixed constant in \(|b|\le C\sqrt S\), not necessarily the small exclusion constant. The total number of transfer pairs in this cone is \(O_{N_0,C}(S^{1/2}\log S)\). Use the same notation and set
\[
                    G=j^2-16N_0\lambda b.
\]
This is exactly the integer discrepancy \(j^2-16N_0v b^2-16\kappa b\) above. Its magnitude is \(O_{N_0,C}(1)\). Also \(j=O_{N_0,C}(|b|)\), \(\lambda=O_{N_0,C}(|b|)\), and \(v\) ranges over a fixed finite subset of its lattice. For each fixed \(G\ne0\) and \(b\), the congruence \(j^2\equiv G\bmod |b|\) has \(O_G(2^{\omega(|b|)})\) solutions in the required range of \(j\). This is the elementary prime-power root bound: each prime not dividing \(2G\) contributes at most two roots, and the primes dividing \(2G\) contribute only a fixed factor. Then \(\lambda\) is fixed by \(G,j,b\); after choosing \(v\), so is \(\kappa=N_0(\lambda-vb)\). If \(\kappa=0\) then \(j=-N_0^2/(2b^2)\), impossible for unbounded \(|b|\) since \(j/b\) is bounded away from zero; bounded \(|b|\) is already excluded by the small cone for large \(S\). Thus \(a=(2jb^2+N_0^2)/\kappa\), \(p\), and \(d\) are then uniquely fixed. Summing \(2^{\omega(m)}\le\tau(m)\) for \(m\le C\sqrt S\) gives the displayed count for nonzero \(G\).

For \(G=0\), \(j^2=16N_0\lambda b\) and \(\gcd(\lambda,b)\mid N_0\), the latter following from \(\lambda p\equiv a\bmod b\) and \(p\nmid b\). Therefore all primes outside the fixed support of \(2N_0\) occur to even valuation in each of \(|b|\) and \(|\lambda|\). There are \(O_{N_0,C}(S^{1/4})\) choices for each, as each is a square times one of finitely many squarefree kernels. Each pair gives at most two \(j\)'s and finitely many \(v\)'s, and thus at most a constant number of transfer pairs as before. This adds only \(O(S^{1/2})\).

This count is for a fixed direction and width constant, not for generic generator angles.


### A sublinear count in still wider cones

More generally, in the quadratic band the number of transfers for a particular fixed generator direction and \(|b|\le B\), \(\sqrt S\le B\ll S\), is
\[
                         O_{N_0}\!\left((B+B^7/S^3)\log(2B)\right),
\]
with constants also depending on the aspect-ratio and width bounds. For example the count is \(o(S)\) when \(B=S^{4/7-\epsilon}\), for any fixed \(0<\epsilon<1/14\). This is a sparsity result, not an exclusion of the whole wider cone.

For this estimate \(a\asymp S,\ j/b\asymp1,\ \lambda/b=O(1)\), and \(u,v=O(1+B^2/S)\). In the exact normalized calculation above the quadratic term on the right uses the exact bounded combination \(v+\kappa/(N_0b)=\lambda/b\). Multiplying by \(4N_0^2b^2\) bounds the discrepancy by \(|G|\ll 1+B^4/S^2=:M\), while the number of possible grid values of \(v\) is \(O(1+B^2/S)\).

For nonzero \(G\), the number of eligible \(j\) for \(m=|b|\) is \(O(2^{\omega(m)}\sqrt{\gcd(m,G)})\), by the prime-power root bound with the valuation of \(G\) retained. The inequality
\[
 \sum_{1\le |G|\le M}\sqrt{\gcd(m,G)}
   \le 2M\sum_{d\mid m}d^{-1/2}
\]
follows by grouping common divisors and using \(\lfloor M/d\rfloor\le M/d\). Therefore the number of triples \((b,G,j)\) is \(O(BM\log(2B))\): bound \(2^{\omega(m)}\le\tau(m)\), write \(m=d\ell\), use \(\tau(d\ell)\le\tau(d)\tau(\ell)\), and sum \(\tau(d)/d^{3/2}\). The number of possible \(v\)'s multiplies this by \(O(1+B^2/S)\); each choice fixes the transfer as before. For \(G=0\), the same squarefree-support argument counts \(O(B)\) pairs \((b,\lambda)\), again with \(O(1+B^2/S)\) choices of \(v\). Since \(B\ge\sqrt S\), the combined estimate is the one displayed.
