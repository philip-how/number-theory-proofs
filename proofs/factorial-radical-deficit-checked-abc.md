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

### Sharper effective rate from the checked three-level rational bound

The separate rational abc theorem of Alpöge–Anonymous–Claude has a smaller explicit constant, with exact statement in [AbcInequalityRationals.lean](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean) and independent verifier results in [Andrew Sutherland's report, row 2](https://math.mit.edu/~drew/alpoge-anon-claude/). In its notation, for every nonnegative integer \(j\) the constant at exponent increment \(1/(j+1)\) is \(K_j=T_3(12j+90)\), with \(T_0(x)=x\) and \(T_{i+1}(x)=2^{T_i(x)}\). We use that checked statement, not an unverified stronger threshold.

Put \(L=\log\log X_0\) (natural logarithms). In this paragraph only, \(\log^{[2]}x=\log x/\log 2\) denotes the base-two logarithm. Choose
\[
 j=\left\lfloor\frac{\log^{[2]}(\log^{[2]}(\sqrt{X_0}/\log2))-90}{12}\right\rfloor
\]
for sufficiently large \(X_0\). Then \(\log K_j=(\log2)2^{2^{12j+90}}\le\sqrt{X_0}\), and
\[
 j=\frac{L}{12\log2}+O(1),\quad
 \tau_j=\frac{1}{j+2}=\frac{12\log2}{L}+O(L^{-2}).
\]
The checked inequality implies \(\log\operatorname{rad}(\text{primitive triple})\ge(1-\tau_j)(X_0-\log K_j)\). Consequently the full accounting above holds with
\[
 E=\vartheta(n)+\log R_A+
      \frac{12\log2}{\log\log X_0}\,X_0+
      O\!\left(\frac{X_0}{(\log\log X_0)^2}\right).
 \tag{4}
\]
This improves the earlier iterated-logarithm rate. The positive-shift specialization, including the parameter choice, eventual explicit leading coefficient, all composite-power divisors, exact valuation-one mass and parity kernels, is [kernel-checked in Lean](../formal/FactorialRadicalDeficit/FactorialRadicalDeficit.lean) from the exact external rational abc statement as an explicit hypothesis; see the [build and scope notes](../formal/FactorialRadicalDeficit/BUILDING.md). In particular for each fixed \(A\ne0\) (and uniformly for any fixed finite set of shifts) we have the explicit leading constant
\[
 \boxed{\ \Delta_Z\le(12\log2+o(1))\,\frac{n\log n}{\log\log n}.\ } \tag{5}
\]
For sufficiently large \(n\), \(v_p(n!+A)=v_p(A)\) for every prime \(p\le n\) dividing \(A\), and no other prime at most \(n\) divides \(Z\). Thus the log radical deficit from those primes is bounded in terms of \(A\). Formula (5) also bounds the full log radical deficit and yields, at each fixed shift:

* Every integer \(b\ge1\) and integer \(h\ge2\) with \(b^h\mid n!+A\) satisfy
  \[
  (h-1)\log b\le (12\log2+o(1))\,\frac{n\log n}{\log\log n},
  \]
  uniformly even in \(h\), since \((h-1)v_p(b)\le v_p(n!+A)-1\) on every prime dividing \(b\). This controls composite repeated factors simultaneously, not just individual primes.
* Primes of valuation at least two carry total log multiplicity at most \((24\log2+o(1))n\log n/\log\log n\). The complementary valuation-one mass, and the logarithm of the squarefree kernel, are each at least
  \[
  \log(n!)-(24\log2+o(1))\,n\log n/\log\log n.
  \]
* For every fixed \(\delta>0\), no squared prime at or above \(\exp((12\log2+\delta)n\log n/\log\log n)\) can divide \(n!+A\) once \(n\) is sufficiently large. Prime squares at intermediate scales are not excluded.

The improved error also gives an explicit near-critical block length for private exact-once factors. Fix a finite set of distinct nonzero shifts \(C\) of size \(s\), and a constant \(D>12\log2\). For a block of
\[
 H=\left\lfloor\sqrt{2N/s}\left(1-\frac{D}{\log\log N}\right)\right\rfloor
\]
rows starting at \(N\), every label \((n,c)\) in the block, with \(c\in C\), has private valuation-one prime mass at least
\[
 (2D-24\log2-o(1))\,N\log N/\log\log N. \tag{6}
\]
Indeed the transfer-marker argument of the last section bounds all shared log-prime mass at a row by \(sH(H-1)\log(N+H)/2+O_C(H)\), with the maximum at an end of the block. Subtract this from its valuation-one mass, using \(n!=\exp(n\log n-O(n))\), \(n=N+O(\sqrt N)\), and the uniform bound (5). The claimed coefficient follows by expansion. The prime number theorem supplies a private valuation-one prime at least \((2D-24\log2-o(1))N\log N/\log\log N\) for every label. The statement permits other primes occurring with multiplicity two.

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
