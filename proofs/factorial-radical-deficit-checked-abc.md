# Pointwise radical bounds for shifted factorials from checked abc

*AI-assisted proof note. This applies the independently checked rational abc theorem. It gives pointwise control of large repeated factors, but does not settle ordinary intermediate square factors or fixed-shift squarefree infinitude.*

Let \(F=n!\), \(A\ne0\) be an integer with \(Z=F+A>0\), \(g=\gcd(F,|A|)\), and \(H=\max(F,|A|,Z)\). For a nonzero integer \(m\), write \(m_{>n}=\prod_{p>n}p^{v_p(m)}\), \(\operatorname{rad}_{>n}(m)=\prod_{p>n,\,p\mid m}p\), and \(\operatorname{sf}_{>n}(m)=\prod_{p>n,\,v_p(m)\ {\rm odd}}p\). Use
\[
 R_A=\operatorname{rad}_{>n}(A),\quad R_Z=\operatorname{rad}_{>n}(Z),\quad
 U=\operatorname{sf}_{>n}(A Z),\quad
 \Delta_Z=\log(Z_{>n}/R_Z),\quad X_0=\log(H/g).
\]
Let \(\vartheta(n)=\sum_{p\le n}\log p\).

For every fixed \(0<\lambda<1\), uniformly over \(0<|A|\le F^{1-\lambda}\), as \(n\to\infty\) one has
\[
 |A|\,U\ \ge F^{1-o(1)}.
 \tag{1}
\]
In particular, if \(Z=D y^2\) with \(D\) squarefree, then
\[
 |A|\,\operatorname{sf}_{>n}(A)\,D\ \ge F^{1-o(1)}.
\]
For any subpower shifts \(|A|=F^{o(1)}\), the parity kernel \(D\) is therefore \(F^{1-o(1)}\), pointwise, with no assumption on its prime-factor shape. The following stronger accounting also distinguishes valuations exactly one and higher valuations.

## Reduced abc triple

Apply classical abc to the positive coprime triple obtained from \(F+A=Z\) by division by \(g\), moving \(|A|\) to the other side if \(A<0\). Its largest entry is \(H/g\). Thus for any fixed \(\varepsilon>0\) the log radical of this triple is at least \((1-\tau)X_0-O_\varepsilon(1)\), where \(\tau=\varepsilon/(1+\varepsilon)\). This is the statement of the [independently verified classical and effective abc theorems](https://math.mit.edu/~drew/abc/).

Above \(n\), the two numbers \(A,Z\) are coprime because \(Z-A=F\) has no such prime. No prime above \(n\) divides \(g\), and primes through \(n\) contribute at most \(\vartheta(n)\) to the log radical. Therefore
\[
 \log R_Z\ \ge\ (1-\tau)X_0-\log R_A-\vartheta(n)-O_\varepsilon(1).
 \tag{2}
\]
Alternatively, \(\operatorname{rad}_{>n}(m)\le\sqrt{m_{>n}\operatorname{sf}_{>n}(m)}\). The high prime supports of \(A,Z\) are disjoint and \(A_{>n}\le |A|/g,\ Z_{>n}\le Z/g\). The log radical of the triple is thus at most
\[
 \vartheta(n)+\tfrac12\log(|A|\,Z\,U)-\log g .
\]
Combining this with abc gives
\[
 \log(|A|\,Z\,U)
 \ \ge\ 2(1-\tau)\log H+2\tau\log g-2\vartheta(n)-O_\varepsilon(1).
 \tag{3}
\]
When \(|A|\le F^{1-\lambda}\), \(H,Z=(1+o(1))F\) uniformly, and \(\vartheta(n)=O(n)=o(\log F)\). Since \(\tau\) can be arbitrarily small and fixed, (1) follows.

## Exact valuation mass and the high tail

Write \(E=\tau X_0+\log R_A+\vartheta(n)+O_\varepsilon(1)\). Because \(Z_{>n}\le H/g\), (2) gives
\[
 \Delta_Z\le E,\qquad \log R_Z\ge X_0-E.
\]
For every \(h\ge2\),
\[
 \begin{aligned}
 (h-1)\log\prod_{p>n}p^{\lfloor v_p(Z)/h\rfloor}
     &\le\Delta_Z,\\
 \sum_{\substack{p>n\\v_p(Z)\ge h}}v_p(Z)\log p
     &\le\frac h{h-1}\Delta_Z,\\
 \sum_{\substack{p>n\\1\le v_p(Z)<h}}\log p
     &\ge X_0-\frac h{h-1}E .
 \end{aligned}
\]
These are termwise consequences of counting \(v_p(Z)-1\) in the deficit. For any fixed \(0\le\alpha<1-1/h\) and \(0<|A|\le F^\alpha\), the last lower bound is at least
\[
 \left(1-\frac{h}{h-1}\alpha-o(1)\right)n\log n .
\]
Indeed \(\log g+\log R_A\le\log|A|\), so \(\log g+\frac h{h-1}\log R_A\le\frac h{h-1}\log|A|\). The prime number theorem then gives a prime exceeding \((1-\frac h{h-1}\alpha-o(1))n\log n\) with valuation from 1 to \(h-1\). In particular for every fixed nonzero \(A\), there is a prime \(p\ge(1-o(1))n\log n\) of valuation **exactly one** in every sufficiently late \(n!+A\). [Murty–Wong](https://mrammurty-ai.github.io/murty-wong.pdf), Theorem 5, give the \(n\log n\) scale from abc for the largest prime divisor of \(n!+1\) without this valuation restriction.

The checked explicit threshold supplies a uniform rate. In the notation of its [formal statement](https://math.mit.edu/~drew/abc/#effectiveabc), solving \(\mathrm{heightThreshold}(\tau)\le X_0\) permits \(\tau=O(1/\log_3 X_0)\) as \(X_0\to\infty\), where \(\log_j\) is \(j\)-fold iteration. Indeed three logarithms of the threshold are \(O(1+1/\tau)\). For \(|A|\le F^{1-\lambda}\) the argument has \(X_0\asymp_\lambda n\log n\); the loss from the threshold is \(O_\lambda(n\log n/\log_3 n)\). At any fixed \(A\), for example, each repeated \(p>n\) has \(\log p\le\Delta_Z=O(n\log n/\log_3 n)\). This leaves a large intermediate range, so it does not prove these terms are squarefree.

## Distance from perfect powers

A related pointwise consequence is that for every fixed \(h\ge2\)
\[
 \min_{y\ge1}|n!-y^h|=(n!)^{1-1/h+o(1)}.
\]
For the lower bound it suffices to consider the nearest powers, with \(|A|=|y^h-F|=O_h(F^{1-1/h})\), \(Z=y^h\sim F\). The integer \(F\) is not an \(h\)-th power for \(n\ge2\), since a prime in \((n/2,n]\) has exponent one. In (2) use \(R_Z\le(Z/g)^{1/h}\), \(R_A\le|A|/g\). This gives
\[
 \log|A|\ge (1-\tau)\log H-\frac1h\log Z
       +(\tau+1/h)\log g-\vartheta(n)-O_\varepsilon(1).
\]
Let \(\tau\to0\) after the large-\(n\) limit. The matching upper bound follows from the spacing of consecutive \(h\)-th powers near \(F\). Thus the arbitrary-shift exponent \(1/2\) for excluding negligible squarefree kernels cannot be improved: an \(A=O(\sqrt{F})\) chosen using the next square makes \(Z\) a square.

## A simple large prime private to each row in a short block

Fix a finite set of nonzero shifts and a block of \(H=o(\sqrt N)\) consecutive indices near \(N\). Every term \(n!+c\) in the corresponding list has a valuation-one prime \(p\ge(1-o(1))n\log n\) dividing no other term in that entire list. For two distinct rows and \(m>n\), a shared prime divides \(d-c(m!/n!)\). For fixed shifts this integer is nonzero for large \(N\), and has logarithmic magnitude \(O((m-n)\log N+1)\); at equal indices use the nonzero difference of shifts. Therefore the total logarithmic mass of primes shared by a single term with any other is \(O(H^2\log N)=o(n\log n)\), uniformly in the block. Subtract it from the valuation-one mass proved above and apply the prime number theorem. This supplements the [exact-once prime matching](factorial-exact-once-matchings.md): in the shorter range each chosen prime is absent from every other term, not merely distinct from the other assigned primes.
