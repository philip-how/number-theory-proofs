# A stronger factorial endpoint aperture from integer occupancies

*AI-assisted proof note, 19 December 2026. This is a local exclusion for a prime-power owner, including depth two. It does not control primes beyond the endpoint band.*

Fix a nonzero shift \(c\). Use odd rows for \(c=1\), even rows for \(c=-1\), and either fixed parity otherwise, so the Wilson complement markers in use are nonzero. Let \(G_*(x)\) be the baseline in the [endpoint aperture proof](factorial-endpoint-averaged-prime-aperture.md). Fix \(\tau\ge0\), let \(e_X\ge1\) be integral with \(e_X\ge\tau X^{1/4}\), and write \(d=\tau/2\). Define
\[
                   D_{\rm int}(\tau)
                       =\frac{(d^2+2)^{5/2}-d^5-5d^3}{30}.
\]
For each fixed \(0\le\kappa<2D_{\rm int}(\tau)\), at least
\[
                        (D_{\rm int}(\tau)-\kappa/2-o(1))
                                                X^{3/4}\log X
\]
rows \(n\le X\) of the chosen parity have no prime \(p\) with
\[
          n<p\le n+G_*(n)+\kappa n^{1/4}\log n,\qquad
                                         p^{e_X}\mid n!+c .
\]
At fixed depth one may take \(\tau=0\), giving \(D_{\rm int}(0)=2\sqrt2/15\simeq0.18856\), versus \(2\sqrt2/(5\pi)\simeq0.18006\) for the original Cauchy smoothing. The cutoff increment can extend to any \(\kappa<4\sqrt2/15\), including at square depth. In the transition its large-spacing expansion is
\[
                 D_{\rm int}(\tau)=\frac{\tau}{8}
                                +\frac1{6\tau}-\frac1{6\tau^3}
                                +O(\tau^{-5}).
\]
The improvement uses the integer-valued local occupancy, not a larger-sieve or random model.

## The integer inequality

Write \(L=X^{1/4}\), \(J=tL\log X\), and use the same top complement blocks of \(B=\lfloor L\sqrt{\log X}\rfloor\) consecutive same-parity buckets as the [averaged aperture argument](factorial-endpoint-averaged-prime-aperture.md#2-prime-aperture-and-overlap). Choose one actual witness per failed row. Write \(I\) for incidences in the block and \(M\) for primes available up through the right edge of the block. That argument gives \(\mathbb E M\le(2t+o(1))X^{3/4}\), and for each pair of buckets at distance \(v>0\) at most \((1+o(1))v\) common primes. Moreover a common prime at \(2v\le e_X\) is impossible: at the two physical rows, \(p^{e_X}\) would divide the positive consecutive transfer product minus one, which is less than \(p^{2v}\).

Take \(W=\lfloor wL\rfloor\) for a fixed \(w>0\) and let \(z_{p,j}\) count incidences of prime \(p\) in the moving box of \(W\) consecutive buckets at \(j\), extending the incidence function by zero off the block. Every \(z_{p,j}\) is an integer, including the zeros. We have
\[
              \sum_{p,j}z_{p,j}=WI,\qquad
              \#\{(p,j)\text{ available}\}\le M(B+W-1).
\]
The quadratic expansion of its second moment has diagonal \(WI\); using the pair-count upper bounds in the off-diagonal terms yields
\[
   \sum_{p,j}z_{p,j}^2\ \le\ WI+
         BW^3\left(b(d/w)+o(1)\right),\quad
   b(z)=
       \begin{cases}\frac13-z^2+\frac23z^3,&0\le z\le1,\\
                      0,&z\ge1.
       \end{cases}
\]
This is the Riemann sum for \(2\sum_{v>e_X/2}(W-v)v\) over \(v<W\). In place of Cauchy–Schwarz, use the lower bound \(z^2\ge3z-2\) valid for every integer \(z\), since \((z-1)(z-2)\ge0\). Summing it and comparing the last display gives
\[
                      2WI\le2M(B+W-1)+BW^3(b(d/w)+o(1)).
\]
This is linear in \(M\), so averaging and putting \(y=\mathbb E I/(B\sqrt X)\) gives
\[
                            y\le \frac{2t}{w}+\frac{w^2}{2}b(d/w)+o(1).
                    \tag{1}
\]
At \(d=0\), optimize with \(w^3=6t\), giving \(y^3\le(9/2)t^2+o(1)\). The strength is precisely the gap between the convex envelope on the integers and the continuous square at a nonintegral mean occupancy.

For general \(d\), the inverse value of \(t\) at \(0\le y\le1\) under the optimal bound (1) is the maximum over \(w>0\) of \(wy/2-w^3b(d/w)/4\). For \(w\le d\) the maximum is at \(d\). For \(w>d\) the function is
\[
                        w(y/2+d^2/4)-w^3/12-d^3/6
\]
and its maximum is at \(w=\sqrt{d^2+2y}\). The optimized inverse is therefore
\[
                             t(y)=\frac{(d^2+2y)^{3/2}-d^3}{6}.
\]
Its integral over \(y\in[0,1]\) is \(D_{\rm int}(\tau)\). One may integrate the blockwise mean deficit using finite width menus on compact \(t\)-ranges, and then approximate the continuous optimum (first stay away from \(t=0\)). The complement log capacity minus the row budget is \((\kappa/2+o(1))X^{3/4}(\log X)^2\), as in the earlier aperture. Subtract it from the saved capacity, choose an endpoint attaining the mean, and divide by \(\log X\). This proves the stated count.

The more general integer tangent \(z^2\ge(2k+1)z-k(k+1)\) gives inverse \(t_k(y)=[(d^2+2ky)^{3/2}-d^3]/[3k(k+1)]\) for the box, \(k\ge1\). Equivalently \(t_k(y)=\frac{y}{k+1}\int_0^1\sqrt{d^2+2kyu}\,du\), decreasing in \(k\ge1\), since the derivative of the integrand divided by \(k+1\) has the sign of \((1-k)yu-d^2\). Thus the tangent at occupancies 1 and 2 is actually the best integer tangent for the box at every spacing.

## A uniform secondary gain above transition depth

There is an actual secondary improvement when the spacing parameter grows slowly, rather than just a formal expansion at fixed \(\tau\). Suppose
\[
              \tau_X=e_X/X^{1/4}\longrightarrow\infty,\qquad
                                 \tau_X=o((\log X)^{1/4}).
\]
For fixed \(0\le\kappa<1/3\), use the cutoff
\[
       n<p\le G_*(n)+n+
                  \left(\frac{\tau_X}{4}+\frac{\kappa}{\tau_X}\right)
                                         n^{1/4}\log n .
\]
Then at least
\[
                 \left(\frac16-\frac{\kappa}{2}-o(1)\right)
                                            \frac{X}{e_X}\log X
\]
rows \(n\le X\) of the chosen parity have no such \(p\) with \(p^{e_X}\mid n!+c\). The old spacing-only main cutoff is the term \((\tau_X/4)n^{1/4}\log n\); the positive addition here survives all aperture errors.

Here are the uniform estimates. Write \(L=X^{1/4}\), \(H=L\log X\), \(\tau=\tau_X\), \(\beta=\tau/4+\kappa/\tau\), and take blocks of \(B=\lfloor L\tau\sqrt{\log X}\rfloor\) buckets. The optimized width near the useful range \(0\le y\le1\) is \(w=\sqrt{(\tau/2)^2+2y}\asymp\tau\). Thus replacing \(M(B+W-1)\) by \(MB\) costs \(O(1/\sqrt{\log X})\) in normalized incidence over a \(t\)-range of length \(O(\tau)\). The right-edge block Riemann sum for the monotone capped profile costs at most its mesh \(B/H=O(\tau/\sqrt{\log X})\), including the partial initial and final blocks. These errors are \(o(1/\tau)\). The lattice truncated pair sum differs from its integral by \(O(W^2)\); after normalization and integration this costs \(O(\tau^2/L)=o(1/\tau)\).

Keep the original averaging interval of length \(X/\log^2 X\). The aperture width of a block at \(J=tH=O(\tau H)\) is \(O(\tau X^{3/4}\log X)=o(X/\log^2 X)\). In the relevant rows
\[
 \frac{d}{dn}\bigl(G_*(n)+\beta n^{1/4}\log n\bigr)
     =X^{-1/2}\bigl(1+O(1/\log X+\tau X^{-1/4}\log X)\bigr),
\]
uniformly over the necessary \(n=X+O(X/\log^2 X+\tau X^{3/4}\log X)\). This follows by differentiating the defining equation and \(G_*(X)=2\sqrt X(1+O(1/\log X))\). Hence the mean available-prime count is at most \(2(t+O(1/H))X^{3/4}(1+O(1/\log X))\), by the same endpoint averaging and the classical prime-number error term. All bucket marker capacities and pair-marker log bounds have relative errors \(O(1/\log X)\) in these blocks. Their area errors \(O(\tau/\log X)\) are negligible. Taylor expansion of the total complement budget through the new cutoff gives excess, in units \(X^{3/4}\log^2 X\), of
\[
                    \beta/2+
             O\bigl(\tau/\log X+\tau^2X^{-1/4}\log X+
                                            X^{-1/4}/\log X\bigr)
                         =\beta/2+o(1/\tau).
\]
Thus integration saves \(D_{\rm int}(\tau)+o(1/\tau)\) in those units. Subtracting the excess leaves \((1/6-\kappa/2-o(1))/\tau\); division by the maximum row weight \(\log X\) gives the claimed count.

## Comparison with the continuous signed-kernel method

The box occupancy bound is stronger than *every* signed one-kernel Cauchy estimate at zero spacing, since the [periodization bound](factorial-signed-endpoint-smoothing.md#upper-checks-on-what-signed-smoothing-can-gain) gives at most \(\pi/(10\sqrt3)\simeq0.18138\) there. There is also a strict comparison for \(d\ge\sqrt{2/3}\), at every \(0<y\le1\).

For a real kernel \(f\) of mass one write \(a=\int f^2\), \(K=f*\widetilde f\), \(b=2\int_d^\infty x K_+(x)\,dx\). Periodization gives \(a+2\sum_{m\ge1}K_+(mt)\ge1/t\). Multiply by \(t\) and integrate over \(t\in[d,w]\) with \(w\le2d\). The coefficient of \(x K_+(x)\) after the change \(x=mt\) involves \(\sum_{m:x/m\in[d,w]}1/m^2\le1\): if the term \(m=1\) occurs then no other term occurs off a single boundary point, and otherwise the sum is at most \(\sum_{m\ge2}m^{-2}<1\). Thus
\[
                            a(w^2-d^2)/2+b\ge w-d .
\]
Taking \(w=\sqrt{d^2+2y}\le2d\) implies \(y a+b\ge w-d\). Therefore the signed Cauchy inverse can be at most \(y(w+d)/4\), while the integer-box inverse equals \((w^3-d^3)/6\). Their difference is exactly \((w-d)^3/24>0\). This comparison is between smoothing estimates, not a claim of optimality for the true arithmetic aperture.

## Optimal single integer stencils at zero spacing

At zero spacing the same constant \(2\sqrt2/15\) is optimal for the following generalization of the integer smoothing inequality: an arbitrary single compactly supported bounded integer-valued stencil, even signed, and a single integer tangent for all its occupancy slots. This does not cover extra constraints from several different stencil convolutions at once.

Normalize the stencil horizontally to have integral one (leaving its amplitudes integral). Put \(a=\int f^2\), \(K=f*\widetilde f\), and \(b=\int|x|K_+(x)\,dx\). Then \(a\ge1\) because \(f^2\ge f\) for integral values. At width \(wL\), comparing the quadratic upper bound to the tangent \(z^2\ge(2k+1)z-k(k+1)\) gives
\[
             (2k+1-a)wy\le2k(k+1)t+w^3 b .
\]
Only \(k\ge1\) with \(2k+1>a\) can give a bound. Maximizing the inverse over \(w\) shows it suffices to prove
\[
                       (2k+1-a)^3\le 6 k^2(k+1)^2 b .           \tag{2}
\]
Equality is attained by the unit box and \(k=1\).

Use the periodized identity but now note that the periodized function takes **integer** values and has mean \(1/t\). Its second moment is at least \(t\Phi(1/t)\), where \(\Phi\) is the piecewise-linear interpolation of the square on the integers. Thus \(a+2\sum_{m\ge1}K_+(mt)\ge t\Phi(1/t)\). Multiplying by \(t\) and integrating on \([0,1]\) yields
\[
       \zeta(2)b\ge\int_0^1t(t\Phi(1/t)-a)\,dt
                              =\zeta(2)/3-(a-1)/2 .
\]
To see the evaluation, for \(t\in[1/(k+1),1/k]\) one has \(t\Phi(1/t)=2k+1-k(k+1)t\); at \(a=1\) the integrals sum to \(\sum_{k\ge1}\bigl[\tfrac23(1/k-1/(k+1))-\tfrac1{3k^2}+\tfrac2{3(k+1)^2}\bigr]=\zeta(2)/3\). In addition ordinary periodization gives \(ab\ge3/\pi^2\), as in the signed argument.

For \(k=1\) and \(1\le a\le5/4\), the bound \(b\ge1/3-3(a-1)/\pi^2\) is at least \((3-a)^3/24\) by expansion about \(a=1\); for \(5/4\le a<3\), use \(a(3-a)^3\le (5/4)(7/4)^3<72/\pi^2\). For \(k=2\), the first bound is at least \((5-a)^3/216\) on \([1,34/25]\): their difference decreases there but is positive at \(34/25\). On \([34/25,5)\), \(a(5-a)^3\) is decreasing and below \(648/\pi^2\). These comparisons follow already from \(3.14<\pi<22/7\). For \(k\ge3\) the maximum of \(a(2k+1-a)^3\) is \(27(2k+1)^4/256\), which is less than \(18k^2(k+1)^2/\pi^2\) at \(k=3\) and thereafter by monotonicity of \((2k+1)^2/[k(k+1)]\). These inequalities prove (2).


## Optimal single integer stencils when \(d\ge\sqrt{2/3}\)

There is also exact stencil optimality throughout this large-spacing regime, for the same class of methods (one arbitrary signed integer-valued compactly supported stencil, and a single tangent). Keep coordinates on the physical \(X^{1/4}\) scale rather than normalizing the stencil mass. If \(f\) is the stencil, let \(m=\int f>0\), \(a=\int f^2\), and \(b_d=2\int_d^\infty x K_+(x)\,dx\). With tangent index \(k\ge1\) put \(A_k=(2k+1)m-a\). The occupancy inequality bounds the inverse at a prescribed \(y\) by \((A_k y-b_d)/(2k(k+1))\) for this stencil.

Periodizing the integer-valued \(f\) and applying the integer tangent in the period gives
\[
                  a+2\sum_{j\ge1}K_+(jt)
                       \ \ge\ (2k+1)m-k(k+1)t .
\]
As in the preceding signed comparison, multiplying by \(t\) and integrating over \(d\le t\le w\le2d\) loses no more than \(b_d\) on the left. Consequently
\[
           A_k(w^2-d^2)/2-b_d
                              \ \le\ k(k+1)(w^3-d^3)/3 .
\]
Choose \(w=\sqrt{d^2+2y}\), permissible for every \(y\le1\) if \(d\ge\sqrt{2/3}\). The inverse is then at most \((w^3-d^3)/6\), exactly the unit-box value, which is attained at that width. This proves optimality for single integer stencils here, just as the previous section does at \(d=0\). The argument does not resolve optimality for smaller positive \(d\) or when several simultaneous occupancy constraints are used.
