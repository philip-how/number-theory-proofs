# A stricter endpoint aperture at the transition depth

*AI-assisted proof note, 19 December 2026. This is an unconditional bound for high powers in an endpoint band of a shifted factorial. It is not an exclusion of arbitrary prime squares.*

Fix a nonzero integer \(c\). Use odd indices when \(c=1\), even indices when \(c=-1\), and either fixed parity otherwise, so that none of the Wilson complement markers vanish. With the notation of the [fixed-depth aperture](factorial-endpoint-averaged-prime-aperture.md), put
\[
 F(S)=\tfrac14S^2(\log S-\tfrac32),\qquad
 F(G_*(x))=\tfrac x2(\log x-1).
\]
Fix \(\tau>0\) and let \(e_X\ge\tau X^{1/4}\) be integral. Below we define a constant \(D_\tau\) which satisfies
\[
                   D_\tau>\max\left(\frac{2\sqrt2}{5\pi},
                                                   \frac{\tau}{8}\right).
                  \tag{1}
\]
For every fixed \(0\le\kappa<2D_\tau\), at least
\[
                         (D_\tau-\kappa/2-o(1))X^{3/4}\log X
\]
rows \(n\le X\) of the chosen parity have no prime \(p\) in
\[
            n<p\le n+G_*(n)+\kappa n^{1/4}\log n
                 \qquad\text{with }p^{e_X}\mid n!+c .
\]
The strict inequality in (1) improves both separate leading deficits, the unrestricted overlap smoothing and the hard spacing bound, in the transition \(e_X\asymp X^{1/4}\). Its proof combines them in the same pair budget.

## The truncated smoothing deficit

Use either of two probability density shapes \(f\) on the real line:
\[
 f_{\rm cos}(u)=\tfrac12\cos u\,1_{|u|\le\pi/2},\qquad
 f_{\rm box}(u)=1_{|u|\le1/2}.
\]
Write \(K_f=f*\widetilde f\), \(a_f=K_f(0)\), and
\[
                         b_f(z)=\int_{|u|>z}|u|K_f(u)\,du.
\]
For a width \(w>0\), let \(y_{f,w}(t)\) be the positive root of
\[
                    y^2=2t\left(a_f y/w+w b_f(\tau/(2w))\right)
                     \quad(t>0).
\]
If the second term vanishes, take the nonzero root, and put \(y_{f,w}(0)=0\). Use the best bound from either shape and any width:
\[
                         D_\tau=\int_0^\infty
                       \bigl[1-\min(1,\inf_{f,w}y_{f,w}(t))\bigr]\,dt.
                   \tag{2}
\]
The infimum can be taken over positive rational widths; continuity makes no difference. The deficit is finite: \(b_f(z)\to b_f(0)>0\) as \(z\to0\), so at \(y=1\) the bracket on the right of the root equation tends to infinity for widths tending to infinity, and \(a_f/w\) does the same for widths tending to zero. Thus \(t\) at which any root reaches 1 is uniformly bounded.

For a useful equivalent description, for \(0<y\le1\) let
\[
         t_\tau(y)=\sup_{f,w}
               \frac{y^2}{2(a_f y/w+w b_f(\tau/(2w)))} .
\]
For each fixed shape and width, \(y_{f,w}(t)\) is strictly increasing in \(t\), and its inverse is the displayed quotient for that width. The layer-cake formula yields \(D_\tau=\int_0^1t_\tau(y)\,dy\).

## Truncated pair estimates

Choose one witness per failed row, as in the fixed-depth aperture. The complement \(s=p-1-n\) forces \(p\mid c\,s!-(-1)^s\) by Wilson's theorem; for all sufficiently large \(n\) the witness is prime to fixed \(c\). A shared witness for two buckets \(v>0\) apart yields the usual first-power transfer marker \(\prod_{j=1}^{2v}(s+j)-1\), so at most \((1+o(1))v\) shared primes near \(X\) per bucket pair. But if \(2v\le e_X\), there are **no** shared witnesses: the physical rows have that same gap \(2v\), and the positive physical transfer product minus one is less than \(p^{2v}\), so it cannot be divisible by \(p^{e_X}\). Thus all the overlaps at distances \(|v|\le\tau X^{1/4}/2\), except a bucket's diagonal, can be deleted.

Put \(H=X^{1/4}\log X\), consider the top \(J=tH\) buckets, and use smoothing blocks of \(B=\lfloor X^{1/4}\sqrt{\log X}\rfloor\) consecutive buckets. The endpoint averaging, prime aperture, and complement budget are exactly as in the [fixed-depth proof](factorial-endpoint-averaged-prime-aperture.md#2-prime-aperture-and-overlap). In particular \(\mathbb E M\le(2t+o(1))X^{3/4}\) for primes available through the right edge of such a block. Smooth the indicator of each prime's buckets by the lattice probability weight proportional to \(f(v/(wX^{1/4}))\). Its diagonal autocorrelation is \((a_f+o(1))/(wX^{1/4})\), and the truncated first moment is
\[
             \sum_{|v|>\tau X^{1/4}/2}|v|K(v)
                       =wX^{1/4}b_f(\tau/(2w))+o(X^{1/4}),
\]
by Riemann summation (also for the bounded piecewise-continuous box). Here \(K\) is the lattice autocorrelation on the left. With \(I\) the total incidence count in the block, Cauchy–Schwarz therefore gives
\[
 I^2\le M\bigl(B+O(wX^{1/4})\bigr)
      \left((a_f+o(1))I/(wX^{1/4})+
                   B wX^{1/4}(b_f(\tau/(2w))+o(1))\right).
\]
The positive quadratic root for \(I\) is concave increasing in \(M\), so the mean is bounded using the stated mean aperture. Dividing by \(B\sqrt X\) gives \(y_{f,w}(t)+o(1)\) at fixed shape and width. Each bucket capacity remains \((1+o(1))\sqrt X\log X\). For finitely many shape-width choices, choose the best bound at each block, sum their mean savings, and then exhaust the rational widths; bounded support and monotone convergence recover (2). As in the earlier proof, first stay away from \(t=0\) and pass to the limit there; unused blocks contribute only nonnegative savings. The total capacity minus row budget is \((\kappa/2+o(1))X^{3/4}(\log X)^2\). Subtract it, use an endpoint with at least mean savings, and divide by \(\log X\) to obtain the clean-row count.

## Strictness and the end limits

For the cosine, the untruncated constants are \(a=\pi/8\) and \(b=b_{\rm cos}(0)=\pi/4\), as in the fixed-depth proof. At each \(y>0\), choose the unrestricted optimal width \(w=\sqrt{a y/b}\). Its untruncated inverse gives \(t_0(y)=y^{3/2}/(4\sqrt{ab})\). With \(\tau>0\), \(b_{\rm cos}(\tau/(2w))<b\) since the autocorrelation is positive near zero. So \(t_\tau(y)>t_0(y)\) and integration gives more than \(2\sqrt2/(5\pi)\).

For the box, \(a=1\) and
\[
             b_{\rm box}(z)=\tfrac13-z^2+\tfrac23z^3\quad(0\le z\le1),
                 \qquad b_{\rm box}(z)=0\quad(z\ge1).
\]
Put \(d=\tau/2\). At width \(w=d\) the inverse is \(d y/2\), whose integral is \(\tau/8\). Increasing the width slightly reduces \(y/w+w b_{\rm box}(d/w)\): at \(w=d^+\) its derivative is \(-y/d^2\), because the truncated moment term has zero first derivative there. Hence \(t_\tau(y)>d y/2\) for each \(y>0\), proving (1).

For reference these arguments also give explicit one-sided end estimates:
\[
 \begin{split}
   D_\tau&\ \ge\ \frac{2\sqrt2}{5\pi}
                     +\frac{\sqrt2}{12\pi}\tau^2(1-o(1))
                                     &&(\tau\downarrow0),\\
   D_\tau&\ \ge\ \frac{\tau}{8}+\frac{1}{12\tau}-O(\tau^{-3})
                                     &&(\tau\to\infty).
 \end{split}
\]
For the first, \(b_{\rm cos}(z)=b-a z^2+o(z^2)\) by continuity at zero. At the untruncated width \(w=\sqrt{ay/b}\), the relative reduction in the denominator is \(d^2/(2y)+o(d^2)\) uniformly for \(y\) in any compact subinterval of \((0,1]\). Integrate the gain \(d^2\sqrt y/(8\sqrt{ab})\) there, then let the lower end decrease to zero, using nonnegative gain everywhere. For the second choose the box width \(w=d+y/(2d)\); its denominator before the factor 2 equals \(y/d-y^2/(4d^3)+O(y^3/d^5)\) uniformly for \(0<y\le1\). Integrating the inverse yields the stated bound. These are lower bounds and do not assert optimality among all smoothing shapes.
