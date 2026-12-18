# Finite squarefree shift windows have the same limiting profiles as Haar shifts

*AI-assisted research note using an independently kernel-checked short-interval counting theorem. The shifts are genuine integers but the chosen horizon grows with the sampling interval; this does not establish squarefree infinitude for a fixed integer shift.*

Let \(c\) be sampled uniformly from an interval of \(Y\) **actual integers**. Compare this with a Haar-random \(C\in\widehat{\mathbb Z}\), i.e. one whose prime coordinates are uniform and independent. Given an integer offset \(a\), a Haar test is that \(C+a\) is nonzero modulo \(p^2\) at every prime \(p\).

Fix \(B>0\). For every \(Y\), take any finite list of offsets \(a_i\), of any length \(H=H(Y)\ge1\). Assume the translated intervals for \(c+a_i\) are positive with left endpoints between 0 and \(Y^B\) (an absolute constant factor may be absorbed by increasing \(B\)). Let \(Z_Y\) be the fraction of the \(H\) offsets with \(c+a_i\) squarefree, and \(Z_Y^{\mathrm H}\) the corresponding fraction of Haar tests. Then the laws of \(Z_Y\) and \(Z_Y^{\mathrm H}\) have 1-Wasserstein distance \(o(1)\), uniformly over all these choices. This distance is the least possible mean absolute difference when the two variables are coupled. The same argument applies jointly to any fixed number of lists, including individual shift tests such as \(c-1,c+1\).

The input is the theorem named \(\texttt{SquarefreeShortIntervals}\) in [Sutherland's verification of the Alpöge / anonymous / Claude results](https://math.mit.edu/~drew/alpoge-anon-claude/further/index.html). For each fixed \(B\) it gives an asymptotic squarefree fraction \(\sigma=6/\pi^2\), **uniformly** in intervals \((N,N+Y]\) with \(N\le Y^B\). Indeed when \(N\ge Y\) first choose fixed \(a,b\) with \(a+1\ge B\), and use the checked error bound \(Y/(b+1)\) once \(N\) exceeds its threshold; send \(b\) to infinity. When \(N<Y\), subtract the two standard initial-interval estimates with square-root errors.

## Truncate, couple, and remove the truncation

For fixed \(P\), retain only primes \(p\le P\), and write \(\sigma_P=\prod_{p\le P}(1-p^{-2})\). The residue of the actual integer \(c\) modulo \(M_P=\prod_{p\le P}p^2\) has total variation distance \(O(M_P/Y)\) from uniform, and the Haar residue is exactly uniform. Hence the truncated integer and Haar tests over the **whole list** can be coupled to agree except with that probability. For each offset the actual truncated squarefree fraction is \(\sigma_P+O(M_P/Y)\) by CRT, while the full fraction is \(\sigma+o(1)\) by the checked uniform interval count. The truncated test contains the full one, so the mean difference of the empirical fractions is \(\sigma_P-\sigma+o(1)\), independent of the list length. For Haar the corresponding mean difference is exactly \(\sigma_P-\sigma\), by the Euler product. The desired coupling bound follows by the triangle inequality, first taking \(Y\to\infty\) then \(P\to\infty\). For several lists sum the differences. No mixing or independence across offsets is used.

## Simultaneous squarefree rows in both of the Erdős test families

As one concrete application, choose integers \(H=H(Y)\to\infty\) and a shift interval \((U,U+Y]\), with \(U\ge1\) and \(U+H!+2^H+2\le Y^B\) for fixed \(B\) (any \(B>1\) allows examples). Condition the integer shift \(c\) on \(c-1,c+1\) both being squarefree. This conditioning set has asymptotic positive fraction \(\prod_p(1-2/p^2)\) by the same truncation argument: the residues for the two failures are distinct for every \(p^2\).

Fix \(0<\eta\le1\). Except for a limiting upper conditional fraction at most \(10^{-28}\) of integer shifts, **every** contiguous window of at least \(\eta H\) indices in \(1,\ldots,H\) has at least a \(1/300\) fraction of indices where all four actual integers
\[
                         2^n+c-1,\quad 2^n+c+1,\quad n!+c-1,\quad n!+c+1
\]
are squarefree. This is a statement about many actual integer translates through growing finite windows, not the existence of one translate that works infinitely often. Here are the explicit constants and the uniformity argument.

First condition a Haar shift on the same two squarefree tests on \(C\pm1\). Its prime-square coordinates remain independent, each uniform away from two residues. In particular \(C\pm1\) are both nonzero modulo 4, so prime 2 is cleared once \(n\ge2\). For each of the two dyadic shifts, the total profinite exponent measure removed by ordinary primes is strictly less than \(1/3\), by the [uniform order-sum bound](ordinary-square-cover-finite-obstruction.md). At an odd Wieferich prime \(p\), denote the base-2 order mod \(p^2\) by \(D_p\) (it equals the order mod \(p\)). Each active shift contributes \(1/D_p\) to the union bound; activity probability is at most \(D_p/(p^2-2)\) under the conditioning. For \(p\le P_0=2^{20}\) the only two odd Wieferich primes are 1093 and 3511; their combined two-shift removal is at most \(2(1/364+1/1755)<0.0068\), by the finite certificate in the linked order note. Above \(P_0\) the independent nonnegative weights have individual bound \(a=2/41\), since \(2^{D_p}\ge p^2+1\), and total mean
\[
 \mu\le 2\sum_{m>P_0}\frac1{m^2-2}<\frac{2.01}{P_0}.
\]
The bounded-variable Chernoff estimate \((e\mu/\tau)^{\tau/a}\) for exceeding \(\tau=0.32\) is \(<10^{-28}\): the ratio is less than \(1/60000\) and the exponent exceeds 6. Off this exception the profinite simultaneous dyadic survivor measure is at least
\[
                         1-2/3-0.0068-0.32>1/200.
\]
In particular **every** finite-prime truncation of it has measure at least \(1/200\).

For fixed \(P\) the two truncated dyadic conditions are periodic in the exponent \(n\) for every choice of \(c\bmod M_P\), apart from the initial \(n=1\) issue at 2 which costs one row. In any window of length at least \(\eta H\) their fraction differs from the periodic mean by \(o(1)\), uniformly across all windows and \(c\bmod M_P\). The actual conditioned integer law of that residue vector tends to the corresponding conditioned Haar law: approximate the two conditioning tests at any larger fixed truncation, compare by CRT, and remove that truncation with the uniform interval counts. Thus the fraction of shifts having truncated dyadic mean below \(1/200\) has limiting upper bound \(10^{-28}\).

The truncated factorial conditions cost at most \(2P\) initial rows among those same conditioned shifts, since \(p^2\mid n!\) for every \(p\le P\) when \(n\ge2P\). Finally, average over the \(H\) rows the four indicators of a full square failure not detected in its truncated test. The mean of that average before conditioning is at most \(4(\sigma_P-\sigma)+o(1)\) by the uniform interval bound throughout the four lists. After conditioning, divide by the fixed positive limiting fraction of allowed shifts. Markov then bounds the fraction where the average exceeds \(\eta/1000\). On every other shift the loss in **any** window of length at least \(\eta H\) is at most \(1/1000\) as a proportion, uniformly. Letting \(P\) grow after \(Y\) makes this extra exceptional fraction tend to zero; \(1/200-1/1000>1/300\) finishes the assertion.

The polynomial-height restriction and the order of these limits matter. They allow the interval length in the shift variable to grow throughout. They cannot fix a positive integer shift once and then pass to unbounded exponents, which remains the problem for the named families.
