# Actual shared factorial squares at a fixed gap

*AI-assisted proof note. These bounds concern prime squares shared by two genuine shifted factorial values, not isolated square owners.*

Fix signed nonzero squarefree integers \(c,d\). If \(p^2\) divides both \(n!+c\) and \((n+h)!+d\) for fixed \(h>0\), then
\[
 p^2\mid c\prod_{i=1}^h(n+i)-d.
\]
For sufficiently large \(n\) all such \(p\) exceed \(n+h\): otherwise \(p\mid d\), and the finitely many such primes are excluded once \((n+h)!\) absorbs their squares. Simultaneously negating the shift coefficients changes only the sign of this transfer expression, so take \(c>0\) in its study. As in every use of the transfer, a necessary congruence on the polynomial does not imply an actual factorial witness.

## Uniform elementary norm lemma

For \(N_0\ne0\) fixed and \(D>0\) any integer, positive integer solutions of \(U^2-DV^2=N_0\) have \(z=U+V\sqrt D\) spaced by a fixed multiplicative factor \(>1\) depending only on \(N_0\). In fact two increasing \(z_1<z_2\) have
\[
 z_2/z_1-z_1/z_2=2\sqrt D(U_1V_2-U_2V_1)/N_0.
\]
The determinant is nonzero: proportional positive solutions of the same nonzero norm are identical. Hence the difference is at least \(2/|N_0|\). This works even when \(D\) is a square, needs no Pell-unit bounds, and yields \(O_{N_0}(\log Z)\) solutions with \(z\le Z\), uniformly in \(D\).

## Lag two

With \(h=2\), write \(c(n+1)(n+2)-d=kp^2\). For sufficiently large \(n\), \(1\le k<c\), since \(p\ge n+3\) and the difference \(cp^2-c(n+1)(n+2)\) tends to infinity. Completing the square,
\[
 [c(2n+3)]^2 - (4ck)p^2 = c(c+4d)\ne0.
\]
The last nonvanishing follows from squarefreeness of \(c\), since \(c=-4d\) is impossible. The finitely many possible \(k\) and the norm lemma show at most \(O_{c,d}(\log X)\) exceptional candidate rows \(n\le X\), unconditionally, and uniformly no witness for \(c=\pm1\) once \(n\) is large. Same-shift cases have none once \(p\nmid c\), by cancellation and the strict inequality \((n+1)(n+2)-1<p^2\). With both original shifts in \(\{1,2,3\}\), the only possible ordered lag-two pair for large \(n\) is \((c,d)=(2,3)\): \(c=1\) excluded; \(c=2\) forces \(k=1\) and \(d\equiv3\bmod4\); for \(c=3\), parity forces \(k=1\) for odd \(d\) and \(k=2\) for even \(d\), and reduction modulo 3 excludes all three choices. The residual Pell equation \(2(n+1)(n+2)-3=p^2\) does have prime transfer candidates, e.g. \((n,p)=(12,19)\), so this step does not formally exclude the last pair.

## Lag four, large primes and non-opposite shifts

The identity \(\prod_{i=1}^4(n+i)=(n^2+5n+5)^2-1\) gives
\[
 [c(n^2+5n+5)]^2-(ck)p^2=c(c+d).
\]
When \(c+d\ne0\), the norm lemma applies again. For \(n\le X\) and \(p\ge P\), there are \(O_{c,d}(1+X^4/P^2)\) possible \(k\); also \(z\ll_{c,d}X^2+1\) because \(V\sqrt D=\sqrt{U^2-N_0}\). Thus the number of possible rows is \(O_{c,d}((1+X^4/P^2)\log(2X))\). On a dyadic block \(n\asymp X\), this gives a power saving for \(p\ge X^{3/2+\varepsilon}\). The opposite-shift case has zero norm and is deliberately not claimed. For individual fixed irreducible quartics, recent general squarefree-value estimates are much stronger in prime range; the present point is the direct elementary dependence and the lag-two classification. Related primary literature: Helfgott's cubic squarefreeness theorem (https://arxiv.org/abs/1112.3820) and the OpenAI quartic/power-free paper (https://github.com/openai/math/tree/main/preprints/Squarefree-values-of-quartics-and-power-free-values-of-polynomials-September-24-2026).

## All fixed lags \(h\ge3\): effective exclusion near the largest possible shared prime

Except when \(h=4\) and \(c+d=0\), an actual shared prime-square witness obeys
\[
 p\ll_{h,c,d}\frac{n^{h/2}}{(\log n)^{1/(32h^3)}}.
\]
For a separable transfer polynomial \(f(T)=cP_h(T)-d\), \(P_h(T)=\prod_{i=1}^h(T+i)\), use Theorem 2.1(i) of Bérczes, Bugeaud, Győry, Mello, Ostafe and Sha, [Explicit bounds for the solutions of superelliptic equations over number fields](https://arxiv.org/pdf/2310.09704). Take \(K=\mathbb Q\), \(S=\{\infty\}\), exponent \(m=2\), \(b=k\) in \(f(n)=kp^2\). There are \(h\ge3\) simple roots, hence at least three adjusted multiplicities equal 2. All theorem factors are fixed except \(|k|^{16h^3}\). It follows that \(\log n\ll_f k^{16h^3}\), and the claimed cutoff follows from \(kp^2\ll_f n^h\). Without an effective saving, the qualitative \(p=o(n^{h/2})\) also follows immediately from Siegel's integral-point theorem on the finitely many twists that arise from \(p\gg n^{h/2}\).

For repeated roots, the derivative \(P_h'\) has exactly one simple real root between each successive pair of roots of \(P_h\), by Rolle and degree. Hence all repeated roots of \(f\) have multiplicity exactly two. On the right half of the root intervals, consecutive critical absolute values strictly increase outward: if \(x\) is the critical point of the inner interval then \(x+1\) belongs to the next interval, where the maximum absolute value is at least \(|P_h(x+1)|>|P_h(x)|\). The strict inequality follows from
\[
 |P_h(x+1)/P_h(x)|=(x+h+1)/(-x-1)>1
 \qquad (-(h+2)/2<x<-1).
\]
When \(h\) is even, the middle critical point \(x=-(h+1)/2\) also satisfies this argument; when \(h\) is odd the midpoint is a root, and the first right interval starts there. By \(P_h(-h-1-x)=(-1)^hP_h(x)\), each critical value occurs at most twice, and at most once when \(h\) is odd (opposite critical values cannot coincide as none is zero). Therefore after clearing denominators \(L f=A^2B\) with \(L>0\), \(A,B\in\mathbb Z[X]\), \(1\le\deg A\le2\) and \(\deg A\le1\) for odd \(h\). For \(h=4\), the only way to have \(\deg A=2\) is at the two reflected off-center critical points, which are the minima \(-1\) of \(P_4=(T^2+5T+5)^2-1\); this is exactly the excluded opposite-shift case. Otherwise \(\deg A<h/2\). If \(p\) exceeds the claimed cutoff, then \(A(n)\ne0\), \(|A(n)|<p\), and \(k\ll_f(\log n)^{1/(16h^3)}\). As \(A(n)^2\mid Lkp^2\), we get \(A(n)^2\mid Lk\), incompatible with \(|A(n)|\asymp n^{\deg A}\). This concludes the elementary repeated-root case independently of effective hyperelliptic bounds.
