# Uniform full-height higher-power factorial radical-field fibres

31 December 2026. AI-assisted partial result. A direct local divided-difference argument, not a fixed-shift squarefree-infinitude theorem. It uses no abc, GRH, or effective Diophantine theorem.

Fix integers \(r\ge2\), \(d\ge1\), and \(c\ne0\). For every number field \(K\subset\mathbb C\) of degree at most \(d\), uniformly in its discriminant and height, the number of integers \(X\le n\le2X\) for which the **positive real root** \(x_n=(n!+c)^{1/r}\) belongs to \(K\) is
\[
 O_{r,c,d}((\log(2X))^3).
 \tag{1}
\]
Only sufficiently large \(X\) is needed, so all radicands are positive. The assertion is stronger than a fixed-kernel fibre theorem: for every actual \(r\)-power-free \(D>0\), \(n!+c=D y_n^r\) puts \(x_n\) in the single field \(\mathbb Q(D^{1/r})\), of degree at most \(r\). Thus every unrestricted-height \(r\)-power-free kernel has \(O_{r,c}(\log^3 X)\) occurrences on a dyad, and the dyad has \(\gg_{r,c}X/\log^3 X\) distinct actual kernels. The same distinctness estimate holds for the radical fields with their actual real embeddings. For \(r=2\) the earlier [squareclass Gram argument](shifted-factorial-full-height-kernel-fibres.md) gives the stronger exponent 2 for a fixed squareclass. For fixed shift menus and canonical higher-power kernels, the earlier [recurrence-gap theorem](factorial-higher-kernel-recurrence-gaps.md) is stronger (multiplicity at most 1 or 2 for most exponents, and logarithmic for fourth powers). The contribution here is the elementary bounded-degree containing-field argument and its direct growing-shift extension below, without prime distribution estimates; we do not claim an improved fixed canonical-kernel count.

## Local expansion without a field-height assumption

Choose one prime \(\mathfrak p\) of \(K\) above 2 and embed \(K\) in its completion. Normalize its valuation by \(v(2)=1\). For all sufficiently large \(n\), the rational 2-adic binomial series
\[
 h_n=(1+n!/c)^{1/r}=\sum_{j\ge0}\binom{1/r}{j}(n!/c)^j
\]
converges and satisfies \(h_n^r=1+n!/c\). Indeed \(\binom{1/r}{j}=\prod_{a=0}^{j-1}(1-ra)/(r^j j!)\) shows \(v_2(\binom{1/r}{j})\ge-j(v_2(r)+1)\). The formal power identity extends to these convergent series. For each actual row \(x_n\in K\), \(x_n/h_n\) has \(r\)-th power \(c\) in \(K_\mathfrak p\), so there are at most \(r\) distinct values of this local quotient. If a set of rows all has the same quotient \(\alpha\), they obey the exact identity
\[
 x_n=\alpha (1+n!/c)^{1/r}\quad\text{in }K_{\mathfrak p},\qquad v(\alpha)=v_2(c)/r.
 \tag{2}
\]
This works also for negative \(c\) or when 2 divides \(c\) or \(r\); existence of the root \(\alpha\) is inferred from the actual rows, not assumed generally.

## High-order cancellation and nonvanishing

Let \(t=\lceil C\log(2X)\rceil\), with fixed sufficiently large \(C\) (depending at most on the fixed parameters), and let \(H=\lfloor\delta X/t^2\rfloor\), with a fixed \(0<\delta<1\). Suppose a window \([M,M+H]\subset[X,2X]\), or its truncated final version, contains \(t\) distinct rows \(n_1<\cdots<n_t\) having a common quotient in (2). Put \(Q_i=n_i!/M!\): the \(Q_i\) are distinct positive integers, \(1\le Q_i\le (2X)^H\). Define
\[
 V=\prod_{i<j}(Q_j-Q_i),\qquad
 b_i=\frac{V}{\prod_{j\ne i}(Q_i-Q_j)}\in\mathbb Z .
\]
The signs may vary, and the magnitude of each integer is the product of the differences for pairs not involving \(i\). In particular
\[
 |b_i|\le (2X)^{H(t-1)(t-2)/2}.
 \tag{3}
\]
Lagrange interpolation gives \(\sum_i b_i Q_i^j=0\) for \(0\le j\le t-2\). Let \(E=\sum_i b_i x_{n_i}\in\mathcal O_K\); integrality follows from the monic polynomial \(T^r-(n_i!+c)\).

Crucially, \(E\ne0\). At the given real embedding \(E/V\) is the divided difference of order \(t-1\) of the smooth real function \(f(u)=(M!u+c)^{1/r}\) at the distinct nodes \(Q_i\). The real generalized mean-value theorem for divided differences says it equals \(f^{(t-1)}(\xi)/(t-1)!\) for a \(\xi\) between the least and greatest \(Q_i\). Equivalently, subtract the unique interpolation polynomial and apply Rolle's theorem repeatedly. Every derivative of positive order of \(f\) has nonzero sign there: the falling product of \(1/r\) with its successive integer decrements is nonzero and \(M!u+c>0\) on \(u\ge1\). Hence the divided difference is nonzero. The argument does not presume linear independence of actual radicals and remains valid even for \(K=\mathbb Q\).

In the chosen 2-adic completion, by (2) and the interpolation cancellations,
\[
 E=\alpha\sum_{j\ge t-1}\binom{1/r}{j}(M!/c)^j\sum_i b_i Q_i^j.
\]
The inner sum is an integer, so for large \(X\) the valuation of every displayed term is at least
\[
 v(E)\ge v_2(c)/r+
 (t-1)\big(v_2(M!)-v_2(c)-v_2(r)-1\big).
 \tag{4}
\]
The binomial series converges; the same lower bound holds for its limit by the ultrametric inequality.

## Norm contradiction

Write \(D_K=[K:\mathbb Q]\le d\). Because \(E\) is a nonzero algebraic integer, the rational integer \(N_{K/\mathbb Q}(E)\ne0\). Its 2-adic valuation is \(\sum_{\mathfrak q\mid2} f_{\mathfrak q} e_{\mathfrak q}v_{\mathfrak q}(E)\) when all local valuations are normalized by \(v_{\mathfrak q}(2)=1\). All terms are nonnegative; the selected one is at least \(v(E)\), since \(e_{\mathfrak p}f_{\mathfrak p}\ge1\). Legendre's formula \(v_2(M!)=M-s_2(M)\ge X-O(\log(2X))\) gives
\[
 \log|N(E)|\ge (\log2)\{(t-1)(X-O_{r,c}(\log(2X)))-O_{r,c}(1)\}.
 \tag{5}
\]
For any archimedean embedding \(\sigma\), every \(\sigma(x_n)\) is an \(r\)-th root of the same positive integer \(n!+c\), of the same modulus. Using (3) and the triangle inequality at every embedding,
\[
 \log|N(E)|\le d\log t+
 \frac{dH(t-1)(t-2)}2\log(2X)+
 \frac{d}{r}\log((2X)!+|c|).
 \tag{6}
\]
Here for nonintegral \(X\) the factorial at the upper endpoint means \(\lfloor2X\rfloor!\). The right side is at most
\[
 \big(d\delta/2+2d/r+o(1)\big)X\log(2X).
\]
The lower bound (5) is \((C\log2-o(1))X\log(2X)\). For example fix \(\delta=1/10\) and any \(C\) with \(C\log2>2d/r+d/20+1\). This yields a contradiction for sufficiently large \(X\), uniformly in \(K\).

Therefore each window has at most \(r(t-1)\) actual rows (one less than \(t\) for each local quotient). Partition the dyad into \(O(X/H+1)=O(t^2/\delta)\) windows with integer endpoints; (1) follows. No parameter depends on \(D\) or the field discriminant, no field-specific norm estimate was invoked, and no prime squarefree hypothesis was used.

Summation over dyads yields \(O_{r,c,d}(\log^4(2Y))\) occurrences of any one bounded-degree field through \(Y\). A finite menu of fixed shifts and exponents satisfies the sum of the corresponding uniform bounds. These count exact full-height fields and kernels, including those arising from genuine repeated-power cofactors. They do not preclude isolated repeated prime divisors with unrelated kernels in every row.

## Uniform moving shifts and normalized radical fields

The same direct argument accommodates a substantially growing menu of actual shifts. Fix \(r\ge2\), \(d\ge1\). There is \(\kappa=\kappa_{r,d}>0\) such that, uniformly for \(1\le Z\le\exp(\kappa X/\log(2X))\) and every field \(K\subset\mathbb C\) of degree at most \(d\), the number of distinct **labels** \((n,c)\) satisfying
\[
 X\le n\le2X,\quad 0<|c|\le Z,\quad
 \left(\frac{n!}{|c|}+\operatorname{sgn}(c)\right)^{1/r}\in K
\]
where the positive real root is used, is
\[
 O_{r,d}\!\left((1+\log Z/\log(2X))(\log(2X))^3\right). \tag{7}
\]
In particular this gives \(O_{r,d,A}(\log^3 X)\) labels for every polynomial shift range \(Z\le X^A\), and \(o(X)\) even for \(Z\le\exp(X^\theta)\) with any fixed \(\theta<1\). This is uniform in the whole shift menu, not merely a sum of fixed-\(c\) estimates. The radical normalization is essential to this formulation.

To prove it, take \(t,H\) as before, now with \(C,\delta\) fixed in terms of \(r,d\), and \(\kappa\) chosen sufficiently small after \(C\). Group labels by sign \(\epsilon=\operatorname{sgn}c\). In an integer-endpoint window, define \(Q=n!/(M!|c|)>0\), and \(w=(M!Q+\epsilon)^{1/r}\). If two labels of the same sign have equal \(Q\) at indices \(n<m\), then \(m!/n!=|c_m|/|c_n|\le Z\). Thus each distinct \(Q\) represents at most \(1+\lfloor\log Z/\log X\rfloor\) labels (one at each index, because the sign and normalized value determine the shift). Select one label per \(Q\).

At the fixed place of \(K\) above 2 we have \(v_2(M!Q)\ge v_2(M!)-\log_2 Z\gg X\). Consequently the normalized radical satisfies \(w=\alpha (1+\epsilon M!Q)^{1/r}\) in the completion for some \(\alpha^r=\epsilon\), giving at most \(r\) choices. This follows by dividing the actual \(w\) by the convergent rational 2-adic binomial series. Suppose there are \(t\) distinct nodes of the same sign and quotient \(\alpha\). Order the nodes \(Q_1<\cdots<Q_t\). Write \(U=\prod_{i=1}^t|c_i|\) and take
\[
 B_i=U^{t-2}\frac{\prod_{k<l}(Q_l-Q_k)}
                  {\prod_{j\ne i}(Q_i-Q_j)}.
\]
Each \(B_i\) is an integer: the remaining product has pairs on the \(t-1\) nodes other than \(i\), where the denominator of a node occurs at most \(t-2\) times. Its magnitude is at most \(U^{t-2}(2X)^{H(t-1)(t-2)/2}\), since \(0<Q_i\le(2X)^H\). All power moments through \(t-2\) still cancel. The number \(E=U\sum_i B_i w_i\) is integral; indeed \(|c_i|w_i\) is integral because its \(r\)-th power is the integer \(|c_i|^{r-1}n_i!+\epsilon |c_i|^r\). Nonvanishing follows as before from the nonzero derivative of order \(t-1\) of \(f(Q)=(M!Q+\epsilon)^{1/r}\) on the interval between the positive nodes, where \(M!Q\ge M!/Z\gg1\).

The denominators in the canceled moments cause no difficulty. For every \(j\), \(v_2(Q_i^j)\ge-j\log_2 Z\), while all \(B_i\) are integers. Since \(\alpha\) is a unit, expansion from order \(t-1\) gives
\[
 v(E)\ge(t-1)\left(v_2(M!)-\log_2 Z-v_2(r)-1\right).
\]
The additional factor \(U\) is integral and can only improve this. Its norm thus satisfies the lower estimate (5) with the extra subtraction \((t-1)\log Z=O(X)\) in real logarithmic units. At archimedean places use \(|\sigma(w_i)|\le((2X)!+Z)^{1/r}\) and \(U\le Z^t\), giving
\[
 \log|N(E)|\le d\log t+\frac{dH(t-1)(t-2)}2\log(2X)
 +d(t-1)t\log Z+\frac dr\log((2X)!+Z).
\]
The coefficient of \(X\log(2X)\) on the right is at most \(2d/r+d\delta/2+dC^2\kappa+o(1)\). Choose \(C\) first with \(C\log2>2d/r+1\), then \(\delta>0,\kappa>0\) small so the strict norm contradiction remains. All signs, denominator exponents, and field-degree constants are uniform.

There are at most \(r(t-1)\) distinct nodes for each sign per window, multiplied by the equal-node multiplicity above; summing \(O(t^2/\delta)\) windows gives (7). No discriminant or factor-height restriction has entered.
