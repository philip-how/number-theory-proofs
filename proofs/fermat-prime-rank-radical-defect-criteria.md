# Logarithmic radical-defect criteria for squarefree Fermat prime rows

*AI-assisted proof note. The radical-defect upper bounds in the criteria below are hypotheses, not consequences of the checked effective abc bound. This note does not establish squarefree infinitude.*

Write \(d_p=\operatorname{ord}_p(2)\), \(h_p=v_p(2^{d_p}-1)\) for an odd prime \(p\), and
\[
 D(n)=\log\frac{2^n-1}{\operatorname{rad}(2^n-1)}.
\]
Let \(D_{\rm odd}(n)\) subtract from \(D(n)\) the excess \((h_p-1)\log p\) at primes with \(d_p\mid n\) and \(d_p\) a power of 2. This optional removal makes the criterion insensitive to repeated prime factors of Fermat seeds of growing index. For a fixed squarefree seed \(F_s=2^{2^s}+1\), “bad” prime rows in color \(s\) mean primes \(r\) for which \(2^{2^s r}+1\) is not squarefree.

**Fixed carrier.** Put \(N_Y=\operatorname{lcm}(1,\dots,\lfloor Y\rfloor)\). If every one of the twelve squarefree seeds \(F_0,\ldots,F_{11}\) has only finitely many squarefree prime rows, then
\[
           \liminf_{Y\to\infty}D_{\rm odd}(N_Y)/\log N_Y\ \ge\ 13.
\]
Using the [primitive prime-factor cutoff](dyadic-progression-local-primitive-factor-cutoffs.md), whose Dedekind ERH dependency was independently checked, the lower bound strengthens to \(14.20104287\ldots\). Thus a smaller subsequential ratio on this particular carrier would give infinitely many squarefree prime rows in at least one fixed color.

**Adaptive carrier.** Fix any set of \(b\ge1\) squarefree seed colors. For \(R\subseteq\{\text{primes in }(Y,2Y]\}\), use
\[
         n_R=\operatorname{lcm}(p-1:p\le2Y,\ p\text{ prime})\prod_{r\in R}r.
\]
If \(D_{\rm odd}(n_R)\le C\log n_R\) uniformly on these carriers for all large \(Y\), with \(C<b+1\), then only \(O_C(Y\log\log Y/(\log Y)^2)\) prime rows in \((Y,2Y]\) are bad in **all** \(b\) colors. With the checked Dedekind ERH input, the simultaneous bad set also has relative density zero at \(C=b+1\), and for larger \(C\) there is the explicit density bound below.

## 1. Packing actual square witnesses and the LTE term together

For every \(n\), lifting the exponent gives the exact formula
\[
 D(n)=\sum_{\substack{p\ {\rm odd}\\d_p\mid n}}
                 (h_p-1+v_p(n))\log p.
\]
If \(d_\ell\mid n\) for each odd prime divisor \(\ell\) of \(n\), the \(v_p(n)\)-terms sum to \(\log n-v_2(n)\log2\). This condition holds on both carriers above: their odd prime divisors are at most \(Y\) or \(2Y\), and their orders divide the corresponding lcm.

The first twelve seeds are squarefree by their [complete factorizations](https://maths-people.anu.edu.au/~brent/pd/rpb161.pdf). For a squarefree seed, a bad prime row \(r\) with \(r\nmid F_s\) has a repeated prime \(p_s(r)\) of exact order \(2^{s+1}r\), and \(h_{p_s(r)}\ge2\), by [the rank reduction](fermat-squarefree-rank-reductions.md). These primes are distinct across different pairs \((s,r)\), since the order recovers both labels. None has pure dyadic order. Their orders divide either carrier when the corresponding \(r\) is included and \(Y\) is sufficiently large; for the adaptive carrier the prime power \(2^{s+1}\) appears in \(\operatorname{lcm}(p-1:p\le2Y)\) by Dirichlet's theorem. Hence on the full carrier all bad rows \(r\le Y\), outside a finite fixed set, contribute the exact lower bound
\[
 D_{\rm odd}(N_Y)\ \ge\ \log N_Y-O(\log Y)+
               \sum_{s,r\ {\rm bad}}\log p_s(r).
\]
Since \(\log p_s(r)\ge\log r\) and \(\log N_Y=\psi(Y)\sim\vartheta(Y)\sim Y\), the base constant is \(1+12=13\). The mixed odd-rank criterion is distinct from the simpler pure-dyadic observation: if all sufficiently large Fermat *seeds themselves* are nonsquarefree, then \(D(2^m)\ge(\tfrac12\log 2-o(1))m^2\), by distinct repeated primes of orders \(2^{s+1}\), \(s<m\). That observation does not address squarefree prime rows in any fixed seed color.

## 2. The explicit sieve gain

Use the checkable density-one prime number theorem and the [rank sieve's relative upper bound](dyadic-progression-local-primitive-factor-cutoffs.md) for the event that some primitive prime is at most \(2^{s+1}r^{1+t}\) on a dyadic prime interval:
\[
 F_\kappa(t)=\kappa\log((1+t)/(1-3t)),\qquad 0\le t<1/3.
\]
Here \(\kappa=2\) for \(s=1\), and \(\kappa=1\) for the other eleven colors. The estimate holds pointwise for each fixed \(t\), optimizing the permitted sieve parameter by taking its limit; no uniform error in \(t\) is needed. Weighted counts with \(\log r\) satisfy the same bounds on a dyadic prime interval, since \(\log r\sim\log Y\) uniformly there. Finite dyadic decomposition and then a bounded tail transfer them to \(r\le Y\). If all sufficiently large prime rows of a color are bad, truncate the layer-cake lower bound for \(\log p_s(r)/\log r-1\) to a fixed compact \(t\)-interval. Apply finite Riemann sums to get the additional contribution \(\ge J_\kappa(1)Y-o(Y)\), where
\[
 J_\kappa(\delta)=\int_0^{1/3}(\delta-F_\kappa(t))_+\,dt
   =\frac{4\kappa}{3}\log\!\left(\frac{1+3e^{\delta/\kappa}}4\right)-\delta.
\]
The formula follows by inverting \(F_\kappa\) inside the integral. Here \(J_1(1)=0.1039852523\ldots\) and \(J_2(1)=0.0572051014\ldots\), yielding \(13+11J_1(1)+J_2(1)\).

## 3. Adaptive carriers and relative densities

Let \(\Lambda(Z)=\operatorname{lcm}(p-1:p\le Z,\ p\text{ prime})\). The elementary two-linear-forms Brun sieve gives
\[
                       \log\Lambda(Z)\ll Z\frac{\log\log Z}{\log Z}.
\]
Indeed, prime powers of exponent at least 2 cost \(O(\sqrt Z\log^2 Z)\), and primes \(q\le Z/\log Z\) cost \(O(Z/\log Z)\) by Chebyshev's bound. Every remaining prime divisor \(q\) occurs in \(p-1=kq\) with \(k\le\log Z\), \(k\) even. The upper-bound sieve for \(q,kq+1\) gives \(O((k/\varphi(k))(Z/k)/\log^2 Z)\) choices at each \(k\), the singular factor being bounded by \(O(k/\varphi(k))\). Multiplication by \(\log Z\) and \(\sum_{k\le L}1/\varphi(k)\ll\log(2L)\) gives the asserted bound. The last harmonic bound follows by expanding \(k/\varphi(k)=\sum_{d\mid k}\mu^2(d)/\varphi(d)\) and summing \(\sum_d\mu^2(d)/(d\varphi(d))<\infty\).

Take \(R\) to be the actual set of rows bad in every selected color. Put \(S=\sum_{r\in R}\log r\). The exact lower bound is \(D_{\rm odd}(n_R)\ge\log n_R+bS-O(\log Y)\), while \(\log n_R=S+O(Y\log\log Y/\log Y)\). If \(C<b+1\), the claimed exceptional count follows. If \(R\) has positive subsequential relative proportion \(\delta\), then \(S\sim\delta Y\) along that subsequence. For each color at least \((\delta-F_{\kappa}(t))_+Y-o(Y)\) of the logarithmic rank mass in \(R\) has \(\log p_s(r)/\log r\ge1+t\). None of the individual prime-factor cutoff events is presumed independent of \(R\). Integrating by the same finite-sum argument yields the necessary inequality
\[
                 C\ \ge\ b+1+\frac1\delta\sum_{s}J_{\kappa_s}(\delta).
\]
The sum is strictly positive for \(\delta>0\), so at \(C=b+1\) relative density zero follows. For \(C=b+1+\varepsilon\) close to the endpoint, the density upper bound is \(8\varepsilon/\sum_s 1/\kappa_s+O(\varepsilon^2)\). For an unrestricted \(C\), invert the displayed monotone bound, or retain the trivial cap \(\delta\le1\).

The actual logarithmic radical-defect upper bounds required here are unproved. [Checked effective abc](effective-abc-high-square-witnesses.md) gives an upper bound on a much larger scale and does not verify these criteria.


## 4. A mean-defect criterion, without a prescribed carrier

The ordinary LTE contribution to the mean defect is bounded and converges:
\[
 \lim_{X\to\infty}\frac1X\sum_{n\le X}
          \sum_{p:\,d_p\mid n} v_p(n)\log p
       = \sum_{p\ {\rm odd}}\frac{\log p}{d_p(p-1)}<\infty .
\]
Indeed write \(v_p(n)=\sum_{j\ge1}1_{p^j\mid n}\). The periods \(d_pp^j\) have summable logarithm-weighted reciprocals. For convergence of the displayed series, at \(p\asymp T\) whose orders satisfy \(d_p\le\sqrt T/\log T\), the primes divide the product of \(2^j-1\) through \(j\le\sqrt T/\log T\), so there are \(O(T/(\log T)^3)\) such primes. Each summand is \(O(1/T)\) since \(d_p\gg\log p\). All other summands in this dyadic block together are \(O(\log^2 T/\sqrt T)\), even using the trivial prime count. Both tails sum over dyadic blocks. Dominated convergence now gives the formula.

Under eventual nonsquarefreeness on the prime rows of a fixed squarefree seed, its distinct \(p_s(r)\) contribute to the mean \(D_{\rm odd}\) at least
\[
       \frac{1}{2^{s+1}}\log X-o(\log X).
\]
Use \(\log p_s(r)\ge\log r\) and the fraction of indices \(n\le X\) divisible by \(2^{s+1}r\), summing \(r\le X/2^{s+1}\). The floor errors for the **lower bound** weighted by \(\log r\) are \(O(1)\) for fixed \(s\), and \(\sum_{r\le Y}\log r/r\sim\log Y\). With the primitive-factor sieve, replace that weight by \(\log r\) times \(1+\min(t_s,\log p_s(r)/\log r-1)\) where \(t_s=(e^{1/\kappa_s}-1)/(1+3e^{1/\kappa_s})\). The weight is bounded by a fixed multiple of \(\log r\), so the same floor estimate applies. The layer-cake bound and partial summation give the stronger coefficient \(2^{-s-1}(1+J_{\kappa_s}(1))\). Summing across the twelve disjoint colors, eventual nonsquarefreeness in all of them therefore requires
\[
 \liminf_{X\to\infty}\frac1{X\log X}\sum_{n\le X}D_{\rm odd}(n)
    \ \ge\ 1-2^{-12},
\]
or \(1.0920206869\ldots\) with the checked Dedekind ERH-dependent sieve. A smaller subsequential mean rules out that hypothetical failure on all twelve prime slices. This is a different unproved control target from a pointwise carrier bound; the ordinary LTE term contributes nothing on the normalized logarithmic scale.
