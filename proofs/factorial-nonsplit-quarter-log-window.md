# A nonsplit quarter-index factorial screen on a sequence of primes

*AI-assisted proof note. Unconditional. The screen excludes one specified prime in a growing window of factorial rows. It does not imply squarefreeness of those shifted factorials.*

Fix a nonzero integer shift \(c\). There is a constant \(\kappa>0\) and an unbounded sequence of primes \(p\equiv3\bmod8\) such that
\[
                        p\nmid n!+c
       \qquad\left(\left|n-\frac{p-3}{4}\right|
                                       \le \kappa\log p\right).
\]
Thus the statement also excludes square divisibility at these primes. Unlike the [split quarter-anchor searches](factorial-polynomial-jacobi-anchor-repulsion.md), this screen treats a class where the two-square Gauss congruence for the quarter binomial does not apply. It uses a prescribed quadratic sign rather than an exact factorial residue.

## The sign at the nonsplit quarter

Write \(p=4m+3\) and \(\chi=(\,\cdot\,/p)\). Let \(S=\sum_{j=1}^m\chi(j)\) and \(T=\sum_{j=1}^{2m+1}\chi(j)\). The even terms in \(T\) contribute \(\chi(2)S\). Reflect the odd terms by \(j\mapsto p-j\); the reflected even indices are twice \(m+1,\ldots,2m+1\), so the odd terms contribute \(-\chi(2)(T-S)\). Thus
\[
               (1+\chi(2))T=2\chi(2)S.
\]
For \(p\equiv3\bmod8\) this gives \(S=0\), and consequently
\[
                         \chi(m!)=(-1)^{m/2}=(-1)^{(p-3)/8}.
\]

For a positive integer \(H\), let \(P_H\) be the product of the odd primes at most \(4H+|c|+3\). Require \(p\equiv1\bmod P_H\). For every odd prime \(q\mid P_H\), reciprocity gives \(\chi(q)=(-1/q)\). In particular at offsets \(1\le i\le H\), the factorial factors above \(m\) reduce to \((4i-3)/4\bmod p\), all of quadratic sign \(+1\): their positive odd numerators are \(1\bmod4\). The factors removed below \(m\) reduce to \(-(4i-1)/4\bmod p\) for \(1\le i\le H\). They too have sign \(+1\): their positive odd parts are \(3\bmod4\), and the extra minus sign cancels it. Thus
\[
                         \chi(n!)=\chi(m!)\quad (|n-m|\le H).
\]
The same CRT condition, together with \(p\equiv3\bmod8\), fixes the sign of \(\chi(-c)\) independently of the choice \(p\equiv3\) or \(11\bmod16\). Choose between these two classes to make \((-1)^{(p-3)/8}\) the opposite sign. Then \(n!\equiv -c\) is impossible at every offset in the window.

The selected class modulo \(16P_H\) is reduced. By [Linnik's theorem](https://arxiv.org/abs/0906.2749), it contains a prime \(p\ll(16P_H)^L\) for an absolute \(L\). Also \(p\ge P_H+1\) because \(p\equiv1\bmod P_H\). Hence \(p\to\infty\) with \(H\), all the rows in the window are physical, and \(\log p\le (4L+o(1))H\) by the prime number theorem. This proves the claim, for example for any fixed \(\kappa<1/(4L)\).

For a fixed \(H\) the same arithmetic progression supplies a positive proportion of primes, with the proportion depending on the window. It can also screen a finite set of shifts for which the congruence forces the same quadratic sign of the target, by choosing the prime-product bound to contain all their prime factors. No simultaneous assertion is made for opposite signs of a shift.

For a quantitative alternative, in a dyadic prime interval \([X,2X]\) take \(H=\lfloor \gamma\log\log X\rfloor\) for fixed \(\gamma>0\). The modulus \(16P_H\) is at most \((\log X)^{4\gamma+o(1)}\), so Siegel–Walfisz gives
\[
        (1+o(1))\,\frac{X}{\varphi(16P_H)\log X}
\]
primes in the selected reduced class in every sufficiently large dyad. In particular there are at least \(X/(\log X)^{1+4\gamma+\varepsilon}\) such primes for every fixed \(\varepsilon>0\) and all large \(X\). This is a shorter window for each prime but gives a population lower bound, as distinct from the Linnik sequence with logarithmic width.
