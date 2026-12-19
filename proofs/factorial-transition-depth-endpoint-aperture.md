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

Use any bounded, compactly supported, piecewise continuous probability density \(f\) on the line. Two reference shapes are
\[
 f_{\rm cos}(u)=\tfrac12\cos u\,1_{|u|\le\pi/2},\qquad
 f_{\rm box}(u)=1_{|u|\le1/2}.
\]
Write \(K_f=f*\widetilde f\), \(a_f=K_f(0)\), and \(b_f(z)=\int_{|u|>z}|u|K_f(u)\,du\). For a width \(w>0\), let \(y_{f,w}(t)\) be the positive root of
\[
                    y^2=2t\left(a_f y/w+w b_f(\tau/(2w))\right)
                     \quad(t>0).
\]
If the second term vanishes, take the nonzero root, and put \(y_{f,w}(0)=0\). Define the optimized one-kernel deficit
\[
                         D_\tau=\int_0^\infty
                       \bigl[1-\min(1,\inf_{f,w}y_{f,w}(t))\bigr]\,dt.
                   \tag{2}
\]
A countable dense family of rational step densities and widths gives the same infimum; approximations on bounded support converge in both \(L^1\) and \(L^2\), and the truncated interaction is continuous under such approximations.

Put \(d=\tau/2\), and on the physical \(X^{1/4}\) scale define
\[
 {\cal E}_{d,y}(g)=y\int g^2+
         \iint_{|x-z|>d}|x-z|g(x)g(z)\,dx\,dz,\qquad
               E_d(y)=\inf_g{\cal E}_{d,y}(g).
\]
The rescaling \(g(x)=f(x/w)/w\) turns this energy into \(a_f y/w+w b_f(d/w)\). For any \(g\), the probability of \(|x-z|\le d\) is at most \(2d\int g^2\) by Cauchy–Schwarz on translations. Thus \(E_d(y)\ge\min(y/(4d),d/2)>0\) for \(d,y>0\), making (2) finite (use \(y=1\)). Layer-cake and inversion of the increasing root give
\[
                        D_\tau=\int_0^1 \frac{y^2}{2E_d(y)}\,dy.
\]
This optimization is over the smoothing method only, not over actual prime incidence patterns.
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

## The optimized constant at small spacing

The optimum with no truncation has an elementary form. For a distribution function \(G\) of a density \(g\),
\[
 \left(\int g^2\right)\left(\iint|x-z|g(x)g(z)\,dx\,dz\right)
 =2\left(\int g^2\right)\left(\int G(1-G)\right)
 \ge 2\left(\int_0^1\sqrt{u(1-u)}\,du\right)^2
 =\pi^2/32.
\]
This is Cauchy–Schwarz and a change of variables; equality is attained by a translated, scaled cosine. Thus \(E_0(y)=2\sqrt{aby}\), with \(a=\pi/8,b=\pi/4\) as above. In particular \(D_0=2\sqrt2/(5\pi)\) is the optimum of the unrestricted single smoothing inequality at zero spacing.

The gain from deleting distances \(|x-z|\le d\) is at most \(d^2\int g^2\), by Cauchy–Schwarz on the autocorrelation. Hence \(E_d(y)\ge E_0(y-d^2)\) for \(y>d^2\). For \(y\ge2d^2\) the resulting inverse bound is
\[
              \frac{y^2}{2E_d(y)}
          \le \frac{y^{3/2}}{4\sqrt{ab}}
                       +\frac{d^2\sqrt y}{8\sqrt{ab}}
                       +O(d^4/\sqrt y).
\]
For \(0<y<2d^2\) the earlier lower energy bound gives inverse at most \(2dy\), with integral \(O(d^5)\). Conversely, use the untruncated optimal cosine width \(w=\sqrt{ay/b}\). Its autocorrelation is \(a+O(u^2)\) near zero, so \(b_{\rm cos}(z)=b-a z^2+O(z^4)\). For \(y\ge C d^2\), with fixed sufficiently large \(C\), the trial inverse is at least the same two main terms minus \(O(d^4/\sqrt y)\). The remaining region has contribution \(O(d^5)\) at the level of these main terms. Integrating proves
\[
             D_\tau=\frac{2\sqrt2}{5\pi}
                       +\frac{\sqrt2}{12\pi}\tau^2+O(\tau^4)
                                    \qquad(\tau\downarrow0).
                  \tag{4}
\]

## The optimal large-spacing taper

Uniformly for \(0<y\le1\) and large \(d\), the minimizing profile is flat in the middle and has sine tapers to first order. The optimized smoothing constant satisfies
\[
                D_\tau=\frac{\tau}{8}
                         +\frac{2-\pi/2}{3\tau}
                         +\frac{3-\pi}{\tau^3}+O(\tau^{-5})
                                      \qquad(\tau\to\infty).
                  \tag{5}
\]
Here is a variational proof including the lower bound for the energy.

For each \(d,y>0\) the energy infimum over probability densities is attained by a symmetric decreasing density. Indeed [Riesz rearrangement](https://www.math.utoronto.ca/almut/rearrange.pdf#page=33), applied to each interval indicator \(1_{\{|x-z|\le r\}}\), increases all closeness probabilities. The interaction \(k_d(x-z)=|x-z|1_{\{|x-z|>d\}}\) is an increasing function of separation, hence its integral decreases, while the \(L^2\) norm is unchanged. A bounded-energy symmetric minimizing sequence has bounded first moment: for each \(x\), at least half the probability lies on the opposite half-line and \(|x-z|\ge|x|\) there, so the part \(|x|>d\) of its first moment is bounded by twice the interaction. It also has bounded \(L^2\) norm. Weak compactness gives a probability density limit; the \(L^2\) term and the interaction are lower semicontinuous (the latter by the nonnegative lower semicontinuous kernel under weak product convergence). The symmetric decreasing property is preserved. These arguments can take the infimum over all densities, since truncation and \(L^1,L^2\) approximation with bounded support recover the same infimum.

For a minimizer \(g\), first variation against any bounded compactly supported probability density yields
\[
                g(x)=\frac{(\lambda-(k_d*g)(x))_+}{y},
                       \qquad \lambda=E_d(y).
\]
Indeed \(y g+k_d*g\ge\lambda\) almost everywhere and equals \(\lambda\) where \(g>0\), by testing against arbitrary densities and integrating against \(g\). The convolution is continuous because \(g\) has finite first moment and no atoms, so take \(g\) continuous. The box of width \(d\) gives \(\lambda\le y/d\), and the strict widened-box comparison gives \(\lambda<y/d\).

For \(d^2>2y\), the symmetric support half-width is less than \(d\): at any positive support point \(x\ge d\), the opposite half-line would already contribute at least \(d/2>\lambda\) to the convolution. If the half-width were exactly \(d\), the same contradiction holds by continuity at the boundary. The total width is greater than \(d\) because otherwise the tail integral vanishes and Cauchy–Schwarz gives energy at least \(y/d\). Translate the support to \([0,d+u]\), \(0<u<d\). The middle \([u,d]\) has no interaction at distance greater than \(d\), so \(g=\lambda/y\) there. On the left taper \([0,u]\) write \(g(x)=(\lambda/y)G(x/\varepsilon)\), where \(\varepsilon=y/d\), \(L=u/\varepsilon\), and \(\delta=y/d^2\). Reflection gives the equation
\[
         G(t)+\int_t^L (1+\delta(v-t))G(L-v)\,dv=1,\quad
                          G(0)=0,\ G(L)=1 .
\]
This gives \(G'(t)=G(L-t)+\delta\int_t^L G(L-v)\,dv\) and \(G'(L)=0\). The equation at zero shows \(1/(1+\delta L)\le\int_0^L G\le1\), with \(\delta L=u/d<1\). Also \(G(L/2)\ge\int_{L/2}^L G\) by integrating the derivative inequality over the first half. Monotonicity gives \(G(L/2)>1/4\), hence \(L\le8\). Uniformly on this bounded interval, \(G''+G=O(\delta)\), \(G'(0)=1+O(\delta)\), so \(G(t)=\sin t+O(\delta)\) and \(G'(t)=\cos t+O(\delta)\). The endpoint conditions and monotonicity force \(L=\pi/2+O(\delta)\).

For one more term, the exact derivative equation gives
\[
             G''(t)+G(t)=-\delta\left(\int_0^t G(v)\,dv+G(L-t)\right)
                       =-\delta+O(\delta^2),
\]
and \(G'(0)=1+\delta+O(\delta^2)\). Thus
\(G(t)=\sin t+\delta(\cos t+\sin t-1)+O(\delta^2)\), with the same error on its derivative. Using \(G'(L)=0\) gives \(L=\pi/2-\delta+O(\delta^2)\), and then \(I=\int_0^L G=1+(1-\pi/2)\delta+O(\delta^2)\). The exact mass relation is
\[
               \lambda=\frac{y}{d+(y/d)(2I-L)},\qquad
                  2I-L=2-\pi/2+(3-\pi)\delta+O(\delta^2).
\]
Its inverse, integrated over \(0<y\le1\), proves (5) with uniform errors. This determines the corrections for the optimized one-kernel estimate, not for the true arithmetic aperture.


### Exact one-dimensional optimizer when \(d^2>2y\)

The wing equation also gives a numerical formula without optimizing over densities. Define
\[
 \alpha^2=\frac{\sqrt{1+4\delta^2}-1}{2},\quad
 \beta^2=\frac{\sqrt{1+4\delta^2}+1}{2},\quad
 U_0=\alpha+\beta,\quad V_0=\beta-\alpha,\quad S_0=\alpha^2+\beta^2.
\]
With \(l=L/2\), the centered wing \(h(x)=G(l+x)\) obeys \(h''(x)=-h'(-x)-\delta h(-x)\), hence \(h''''+h''-\delta^2 h=0\). Separating the even and odd parts in the reflected equation shows its solutions are linear combinations of
\[
 \cos(\beta x)+V_0\sin(\beta x),\qquad
 \cosh(\alpha x)-U_0\sinh(\alpha x).
\]
The conditions \(h(-l)=0\) and \(h'(l)=0\) give the scalar equation
\[
             \tan(\beta l)=
                  \frac{S_0+V_0\tanh(\alpha l)}
                       {U_0+S_0\tanh(\alpha l)},\qquad
           \arctan V_0<\beta l<\arctan U_0.                     \tag{6}
\]
To verify the location and uniqueness, \(G''+G\le0\) with a strict deficit gives \(L<\pi/2\): if \(L\ge\pi/2\), the integral formula for \(G'(\pi/2)\) would make it strictly negative. Since \(d^2>2y\), this implies \(\beta l<\pi/2\). The determinant of the two boundary equations has positive sign for \(\beta l\le\arctan V_0\) and negative sign for \(\beta l\ge\arctan U_0\) in that range. In between, the ratio of the trigonometric derivative at \(l\) to the value at \(-l\) is \(\beta(V_0-\tan(\beta l))/(1-V_0\tan(\beta l))\), strictly decreasing in \(l\). The corresponding hyperbolic ratio is \(\alpha(\tanh(\alpha l)-U_0)/(1+U_0\tanh(\alpha l))\), strictly increasing. Their equality is exactly (6), and there is only one solution in the stated interval. Determine the coefficients from \(h(-l)=0,h(l)=1\). Now \(I=\int_{-l}^l h(x)\,dx\) and the mass formula above give \(E_d(y)=y/[d+(y/d)(2I-2l)]\) exactly. When \(\tau>2\sqrt2\) this applies to every \(y\in(0,1]\) in the formula for \(D_\tau\).
