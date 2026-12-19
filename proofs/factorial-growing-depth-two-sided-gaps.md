# Elementary two-sided gaps at growing factorial power depths

*AI-assisted proof note, 19 December 2026. The gap is for a specified cofactor lattice, not a bound on arbitrary prime-power divisors.*

Fix an integer \(c\ne0\), let \(N=n!/|c|\), \(s=\operatorname{sgn}(c)\), and in an actual decomposition write \(N=a b^R\), \(N+s=D y^R\), where \(R\ge2\) is integral, \(a\) is \(R\)-power-free and \(y\ge2\). For all integers \(k\ge1\), the forward and reverse residuals satisfy
\[
             |D-a k^R|+2\ \ge\ a/y,\qquad
             |a-D k^R|+2\ \ge\ a/y .
             \tag{1}
\]
For the reverse assertion take \(b\ge2\). If \(b=1\) and \(k=y\), the reverse residual is the trivial \(-s\).

In particular, for a fixed \(R\) and any \(\epsilon>0\), an actual power part \(y\le\exp((\log R-\epsilon)n)\) leaves no residual of magnitude less than \(\exp((\epsilon-o(1))n)-2\) in either direction. At growing depth, let \(\rho(n)>1\) solve \(\rho(n)\log\rho(n)=\log n-1\). Uniformly at depths \(R\ge \rho(n)+1\), each applicable residual has magnitude at least
\[
                \exp\!\left(c_1\,\frac{n(\log\log n)^2}{\log n}\right)-2
\]
for some absolute \(c_1>0\) and all sufficiently large \(n\) for fixed \(c\). A simpler large-gap form is: for any fixed \(C>1\), uniformly for \(R\ge C\log n/\log\log n\), the bound is
\[
                   |r|+2\ \ge\
                  \exp\!\left((1-1/C-o(1))\,n\log\log n\right).
\]
The reverse assertions retain \(b\ge2\), which holds, for example, up to \(R\le v_2(N)\).

## Power gaps for the two directions

If nonnegative integers \(u,v\) are unequal, then
\[
                     |u^R-v^R|\ge\max(u,v)^{R-1}
\]
by comparing with the two consecutive powers at their maximum. In the forward case, put \(r=D-a k^R\). The exact identity is
\[
                       a(b^R-(ky)^R)=r y^R-s.
\]
Equality \(b=ky\) would give \(r y^R=s\), impossible as \(y\ge2\). The gap with maximum at least \(y\) gives \(|r|y^R+1\ge a y^{R-1}\).

In the reverse case put \(r=a-D k^R\), so
\[
                       D(y^R-(kb)^R)=r b^R+s .
\]
Equality \(y=kb\) would give \(r b^R=-s\), impossible when \(b\ge2\). Otherwise \(|r|b^R+1\ge D y^{R-1}=(a b^R+s)/y\). Both conclusions imply (1).

## Uniform size of the power-free part

Let \(n!=A_R B_R^R\) with \(A_R\) power-free, and put \(m=\lfloor n/R\rfloor\). For each prime \(\ell\), Legendre's formula gives
\[
   v_\ell(n!)-R v_\ell(m!)
              =\sum_{j\ge1}\bigl(\lfloor n/\ell^j\rfloor\bmod R\bigr).
\]
Reducing this sum modulo \(R\) produces \(v_\ell(A_R)\). The carried quotient is nonnegative and at most the number of nonzero possible powers beyond the first, since each summand is less than \(R\). Equivalently, \(B_R/m!\) is an integer with logarithm between zero and
\[
                     \sum_{j\ge2}\vartheta(n^{1/j})=O(\sqrt n),
\]
using the Chebyshev bound. Consequently
\[
                   \log A_R=\log(n!)-R\log(m!)+O(R\sqrt n).
\]
Normalization by \(|c|\) changes the power-free exponent only at its fixed prime divisors by at most \(R-1\), so its logarithmic effect is \(O_c(R)\). Stirling therefore gives the convenient uniform estimate
\[
                       \log a=n\log R+O_c(R\sqrt n) \qquad(2\le R\le n).
                       \tag{2}
\]
The fixed-depth main term was proved by [Jakimczuk, Theorem 2.1](https://www.m-hikari.com/imf/imf-2017/13-16-2017/p/jakimczukIMF13-16-2017-1.pdf), and at square depth the \(O(\sqrt n)\) error is due to [Broughan](https://kevinbroughan.nz/papers/nfac2.pdf). The estimate here keeps the dependence on growing \(R\) explicit via the floor-factorial comparison.

A second estimate, useful when (2) is too coarse, is \(\log a\ge n\log R-O(n)\) throughout \(2\le R\le n\) for fixed \(c\) and large \(n\). Indeed for \(\ell>n/R+1\) we have \(v_\ell(N)\le v_\ell(n!)\le n/(\ell-1)<R\), so this part of the factorial enters \(a\) with full valuation. The discarded log mass is at most \(n\sum_{\ell\le n/R+1}\log\ell/(\ell-1)=n\log(n/R+1)+O(n)\) by Mertens. If \(R>n\), instead \(a=N\).

Finally, \(y^R\le N+s\) gives
\[
                   \log(a/y)\ge\log a-\frac{n(\log n-1)+O_c(\log n)}R .
\]
For \(R\le n^{1/4}\) use (2); the principal term is \(n f(R)\) with
\[
                  f(R)=\log R-\frac{\log n-1}{R}.
\]
It is increasing and \(f(\rho(n))=0\). Over \([\rho(n),\rho(n)+1]\), \(f'(R)\gg(\log\log n)^2/\log n\) since \(\rho(n)\asymp\log n/\log\log n\). The error \(O_c(n^{3/4}+\log n)\) is smaller than the resulting gap. At \(R\ge n^{1/4}\) the coarser lower bound, or \(a=N\), is already much stronger. This also gives the form with \(C>1\), by evaluating \(f\) at \(C\log n/\log\log n\).
