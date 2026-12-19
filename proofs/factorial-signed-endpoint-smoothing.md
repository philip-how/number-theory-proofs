# Signed smoothing improves the factorial endpoint aperture

*AI-assisted proof note, 19 December 2026. The improvement applies at fixed depth, including \(e=1\) and \(e=2\). It is a local exclusion band, not a solution of the fixed-shift squarefreeness question.*

Fix a nonzero integer \(c\). Use odd rows if \(c=1\), even rows if \(c=-1\), and either fixed parity otherwise. Let \(G_*(n)\) be the baseline in the [endpoint aperture proof](factorial-endpoint-averaged-prime-aperture.md). There is an absolute constant
\[
                               D>0.180126
\]
such that for every fixed \(0\le\kappa<2D\) and every fixed integer \(e\ge1\), at least
\[
                          (D-\kappa/2-o(1))X^{3/4}\log X
\]
rows \(n\le X\) of the chosen parity have no prime \(p\) with
\[
                 n<p\le n+G_*(n)+\kappa n^{1/4}\log n,
                       \qquad p^e\mid n!+c .
\]
The previous leading deficit constant was \(2\sqrt2/(5\pi)\simeq0.1800633\); its cosine optimization is exact among nonnegative kernels at fixed depth. The improvement comes from allowing weights with both signs in the Cauchy–Schwarz smoothing and then retaining only the positive part of their autocorrelation in the pair bound. We give an exact rational certificate and an analytic explanation.

## The signed smoothing inequality

Let \(f\) be real, bounded, piecewise continuous and compactly supported on the line, with \(\int f=1\), and put
\[
            K_f=f*\widetilde f,\quad a=\int f^2,\quad
            b_+=\int_{\mathbb R}|u|(K_f(u))_+\,du,
                     \qquad v_+=\max(v,0).
\]
Use lattice weights proportional to \(f(v/(wX^{1/4}))\) with sum one, for fixed \(w>0\). They may be negative. As in the existing aperture proof, \(B=\lfloor X^{1/4}\sqrt{\log X}\rfloor\) and \(J=tX^{1/4}\log X\), with the block's right edge at bucket \(J\). If \(I\) is the chosen incidence count and \(M\) counts the primes available up through that edge, the sum of all smoothed coordinates is still exactly \(I\). Cauchy–Schwarz needs no sign restriction on the coordinates; it bounds \(I^2\) by \(M(B+O(wX^{1/4}))\) times their squared norm. On expansion of that norm every pair count is nonnegative. We bound the diagonal using \(K(0)\), discard terms with negative lattice autocorrelation, and use the ordinary Wilson pair bound \((1+o(1))|v|\) for the remaining terms. Riemann summation gives a diagonal coefficient \((a+o(1))/(wX^{1/4})\) and positive-part first moment \(wX^{1/4}b_++o(X^{1/4})\). For the step kernels below this also follows immediately from linear interpolation of the discrete autocorrelation.

The existing averaged aperture bound \(\mathbb E M\le (2t+o(1))X^{3/4}\) and concavity of the positive quadratic root therefore bound the normalized mean charge \(I/(B\sqrt X)\) by the root of
\[
                             y^2=2t(ay/w+w b_+).
\]
As before take \(w=\sqrt{a y/b_+}\); the optimized charge is \(y=(4t\sqrt{a b_+})^{2/3}\), capped at one. Integration of the savings gives
\[
                             D=\frac{1}{10\sqrt{a b_+}}.           \tag{1}
\]
As in the earlier proof, work away from \(t=0\) and then take the limit there, so the chosen widths stay in a compact range during the block argument. The complement capacity minus the row budget is \((\kappa/2+o(1))X^{3/4}(\log X)^2\). Subtracting it from the mean saving, taking an endpoint attaining at least the mean, and dividing by \(\log X\) gives the row bound. No extra spacing hypothesis is used.

## An explicit rational kernel

Take \(f\) constant on 40 consecutive intervals of length one, with heights divided by \(10^6\). The first twenty heights before division are
\[
\begin{array}{rrrrr}
-1424&-1630&-1203&33&2193\\
5342&9187&13562&18311&23218\\
28089&32739&37006&40708&43913\\
46639&48856&50542&51677&52242 .
\end{array}
\]
The last twenty are their reverse. The heights before division sum to \(10^6\). Here are exact instructions to verify the bound without rounding the autocorrelation. Let \(C_j=\sum_{i=1}^{40-j}h_i h_{i+j}\) for \(0\le j\le39\), \(C_{40}=0\), using the integer heights. In particular \(C_0=41028569740\). On \(u=j+x\), \(0\le x\le1\), \(10^{12}K_f(u)=C_j+(C_{j+1}-C_j)x\). Integrate \((j+x)\) times that linear function over its positive subinterval. If \(\Delta_j=C_{j+1}-C_j\), the antiderivative is
\[
             j C_j x+(C_j+j\Delta_j)x^2/2+\Delta_j x^3/3.
\]
The positive subinterval is all of \([0,1]\) for \(j=0,\ldots,26,36,\ldots,39\); at \(j=27\) it is the initial part up to \(-C_j/\Delta_j\); at \(j=35\) it is the final part starting there; otherwise it is empty. Multiplying the sum of these integrals by \(2C_0/10^{24}\) gives
\[
 a b_+ =
 \frac{5487732762472443418114576919013734412377892439313}
      {17805631993994073432979984087500000000000000000000}
 <\frac{30821}{100000}.
\]
It follows from (1) that \(D>0.180126\) (the actual value for this kernel is about \(0.1801284\)). The comparison with the cosine constant is strict already with the displayed rational upper bound on \(a b_+\).

## Why a small negative tail helps

There is also a conceptual proof of strict improvement without finding a particular list of heights. Let \(f_0(u)=\frac12\cos u\) on \([-\pi/2,\pi/2]\), zero elsewhere, and put \(a_0=\pi/8\), \(b_0=\pi/4\). Take any nonnegative probability density \(g\) supported on the two exterior bands \(\pi/2+1/8\le|x|\le\pi/2+1/4\), and set \(f_\epsilon=(1+\epsilon)f_0-\epsilon g\). The first-order autocorrelation change is nonpositive where \(K_{f_0}=0\), because there it is the negative of the two cross-correlations with \(g\). Thus one may differentiate \(b_+\) from the right by integrating that change over \(|u|<\pi\) only. The derivative of \(a b_+\) is
\[
                   4a_0 b_0-2a_0\int g(x)V(x)\,dx,\qquad
      V(x)=\int_{|x-z|<\pi}|x-z| f_0(z)\,dz.
\]
For \(x=\pi/2+h\) with \(1/8\le h\le1/4\), the unrestricted potential is \(x\) by symmetry. The omitted opposite-edge tail is at most \((\pi+h)h^2/4\) since \(\tfrac12\sin u\le u/2\). Hence \(V(x)>\pi/2=2b_0\), and likewise on the other band. The derivative is strictly negative.

The same mechanism applies to the [nonnegative transition-depth optimum](factorial-transition-depth-endpoint-aperture.md) at any fixed positive spacing \(d=\tau/2\). Let \(f_0\) be a minimizing symmetric density for \(y\int f^2+\iint k_d(x-z)f(x)f(z)\), \(k_d(x)=|x|1_{|x|>d}\). Its continuous support is \([-A,A]\) with \(2A>d\) and \(f_0(A)=0\), as follows from the first variation in that note and the strict widened-box competitor (compact support also follows since the potential is at least \(|x|/2\) for \(|x|>d\)). On the support \(y f_0+k_d*f_0\) is its constant energy \(\lambda\). Just outside at \(A+h\) the full potential increases by at least \(h\int_{z<A-d}f_0(z)\,dz\), a positive multiple of \(h\); clipping the distances beyond \(2A\) removes only \(o(h)\), since the density vanishes continuously at the opposite endpoint. As above, perturb by moving a negative weight just outside. The right derivative of \(y\int f^2+\int_{|u|>d}|u|(K_f(u))_+\,du\) is then strictly negative. Thus signed kernels also strictly improve the optimal **nonnegative** transition deficit, though the explicit signed optimum and its end expansions are not asserted here.


## Upper checks on what signed smoothing can gain

For \(t>0\), periodization gives the exact identity
\[
            \sum_{m\in\mathbb Z}K_f(mt)
              =\int_0^t\left|\sum_{m\in\mathbb Z}f(x+mt)\right|^2dx
              \ge\frac1t
\]
by Cauchy–Schwarz and \(\int f=1\). Therefore \(a+2\sum_{m\ge1}(K_f(mt))_+\ge1/t\). At zero spacing, multiply by \(t\) and integrate up to \(1/a\). Changing variables \(u=mt\) on the nonnegative terms gives
\[
                 \frac1{2a}\le
                   2\int_0^\infty u(K_f(u))_+
                                  \sum_{m\ge a u}m^{-2}\,du
                           \le \frac{\pi^2}{6}b_+ .
\]
Thus every such kernel has \(a b_+\ge3/\pi^2\), and the optimal signed deficit at fixed depth is at most \(\pi/(10\sqrt3)\). The certificate above gives a strict increase but does not exhaust this range.

For a large hard cutoff \(d=\tau/2\), now write \(b_{+,d}=2\int_d^\infty x(K_f(x))_+dx\). Integrate the periodized inequality over \(d\le t\le d+u\) with \(0<u\le d/3\). For \(x\ge d\), the weight \(\sum_{m:\ x/m\in[d,d+u]}1/m\) is at most one. It is at most one directly when \(x<2d\), and otherwise is bounded by
\[
                     \frac{d+u}{x}+\frac{u}{d}\le1
\]
by counting integers in \([x/(d+u),x/d]\). Consequently \(a u+b_{+,d}/d\ge\log(1+u/d)\). Taking \(u=y/d\) for \(0<y\le1\) and large \(d\) shows that even the signed energy obeys
\[
                  y a+b_{+,d}\ge d\log(1+y/d^2).
\]
After inverse integration as in the transition note, the optimized signed deficit is therefore at most
\[
                            \frac{\tau}{8}+\frac{1}{6\tau}
                                                   +O(\tau^{-3}).
\]
The lower \(1/\tau\) coefficient can itself be made strictly larger than the nonnegative value \((2-\pi/2)/3\). Here is a boundary-scale argument.

Put \(\varepsilon=y/d\). A left profile \(G(v)\) that equals zero far to the left and one far to the right defines a symmetric physical density before normalization by
\[
                           q(x)=G(x/\varepsilon)G((d-x)/\varepsilon).
\]
Its two edge transitions do not overlap for large \(d\), uniformly in \(0<y\le1\). Define
\[
 A=\int (G(v)-1_{\{v>0\}})\,dv,\quad
 B=\int (G(v)^2-1_{\{v>0\}})\,dv,\quad
 J=\int_0^\infty\!\left(\int G(v)G(-u-v)\,dv\right)_+du .
\]
Then \(\int q=d+2\varepsilon A\), \(\int q^2=d+2\varepsilon B\), and \(K_q(d+\varepsilon u)=\varepsilon\int G(v)G(-u-v)\,dv\) for \(u\ge0\). After normalization the signed energy is
\[
              \frac yd-\mathcal C(G)\frac{y^2}{d^3}
                        +O_G(y^3/d^5),\qquad
                         \mathcal C(G)=4A-2B-2J.
\]
For the sine taper \(G_0(v)=\sin(v+\pi/4)\) on \([-\pi/4,\pi/4]\), zero to the left and one to the right, \(A=1-\pi/4,\ B=0,\ J=1-\pi/4\), giving the nonnegative coefficient \(\mathcal C(G_0)=2-\pi/2\).

Now put \(G=G_0-\epsilon h\), where \(h\) is a fixed nonnegative unit-mass bump on \(-\pi/4-z\) with \(1/8\le z\le1/4\). The derivative of \(A\) is \(-1\) and that of \(B\) is zero. At \(u\ge\pi/2\) the unperturbed correlation is zero and its first variation is nonpositive, so the first variation of the positive part is zero there. At \(0<u<\pi/2\) the correlation is positive. Hence
\[
          J'(0^+)=-2\int h(v)\int_0^{\pi/2}G_0(-u-v)\,du\,dv .
\]
At \(v=-\pi/4-z\) the inner integral is \(z+\cos z>1\): it includes a flat piece of length \(z\) and then the truncated sine piece. Therefore \(\mathcal C'(0^+)>0\). Take any sufficiently small fixed \(\epsilon>0\) with a strict gain. This yields
\[
       D_\tau^{\rm signed}\ \ge\
           \frac{\tau}{8}+\frac{\mathcal C(G)}{3\tau}
                         +O_G(\tau^{-3}),\qquad
              \mathcal C(G)>2-\pi/2 .
\]
In particular the strict signed improvement persists at the first correction scale as \(\tau\to\infty\), while the preceding periodization bound caps the coefficient by \(1/6\) after integration. These are bounds for the smoothing method, not for arithmetic optimality.
