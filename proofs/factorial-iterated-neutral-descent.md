# Iterated neutral-block descent of an exact factorial to a polylogarithmic logarithmic residual

*AI-assisted proof note; the construction, parameter inequalities, uniform discrepancy estimate, and iterative capacity argument were checked in separate mathematical review passes. It is a constructive partial result on actual factorials. It does not settle the fixed-shift squarefree-infinitude question.*

Write all logarithms as natural logarithms. The main analytic input is [Alexandru Pascadi, *Smooth numbers in arithmetic progressions to large moduli*, Theorem 4.2 of the published paper](https://www.cambridge.org/core/journals/compositio-mathematica/article/smooth-numbers-in-arithmetic-progressions-to-large-moduli/D8E4EE07BDAA6D41CCD8C5455D81CD7A) ([arXiv:2304.11696](https://arxiv.org/abs/2304.11696), Theorem 4.1 in that version). We use its power-saving triple-convolution estimate directly, not a uniform Siegel–Walfisz assumption on a varying multiplicative support.

## 1. Statement

Fix \(\xi>0\). For every sufficiently large fixed \(B\) there are constants \(C_1,C_2>0\) such that, putting \(P=n^B\), all but \(o(P/\log P)\) primes \(p\in[P,2P]\) have an exact integer factorization
\[
 n!=R\prod_{i=1}^J(1+pt_i),\qquad R\in\mathbb Z_{>0},\quad t_i\in\mathbb Z_{>0},
\]
with
\[
 0<S=\sum_i t_i\le p^{41/66+\xi},\qquad
 \log R\ll (\log n)^{C_2},\qquad
 q\mid R\ \Longrightarrow\ (\log n)^{C_1}<q<(\log n)^{C_2}
 \quad(q\text{ prime}). \tag{1}
\]
It is enough to prove this for small \(\xi\) with \(41/66+\xi<1\).

In particular for any fixed positive \(c\), this residual is coprime to \(c\) for large \(n\). If a prime in the indicated good set satisfies \(p^2\mid n!+c\), expansion of the exact product gives
\[
 R+c\equiv cpS\pmod {p^2}, \qquad
 v_p(R+c)=1,\qquad
 0<\frac{R+c}{p}\bmod p=cS\le c p^{41/66+\xi}.
 \tag{2}
\]
Because \(c\ge2\) and \(\gcd(R,c)=1\), in this case in fact \(R+c>p^2\) for large \(n\): write \(R+c=cpS+p^2t\), with \(0<cS<p\). Positivity gives \(t\ge0\); \(t=0\) would force \(c\mid R\). Thus \(t\ge1\). This is a remaining height constraint rather than a contradiction.

The result considerably strengthens the [single-stage neutral-layer construction](factorial-neutral-layer-peeling.md). It leaves a genuinely small smooth and rough residual on a logarithmic scale, not a polynomially bounded integer \(R\). The density-one assertion is among *primes in an interval*, not among the unknown square witnesses.

## 2. A useful uniform form of the triple-convolution input

Let \(T=B(107/66+\xi/4)\) and \(\lambda_0=B/T\). Then \(1/2<\lambda_0<66/107\). Write \(\omega=7/32\) for the admissible spectral parameter in the published theorem (not a carry exponent). Choose a small \(b>0\) and the three positive numbers
\[
 u=1-\lambda_0-b,\quad v=1-\lambda_0-2b,\quad
 w=2\lambda_0-1+3b,\qquad u+v+w=1. \tag{3}
\]
They describe product lengths with normalized logarithms near \(u,v,w\), and moduli with normalized logarithm near \(\lambda_0\).

Here is the margin check for the analytic input; this is relevant because we later vary the sizes of the individual prime slots. In the theorem's notation let \(x=MNL\) up to bounded factors. At the proposed logarithmic proportions, the inequality \(R_0 x^{5\varepsilon}\ll NL\) for its modulus parameter \(R_0\) holds if \(b>5\varepsilon\); the upper bound on \(NL\) follows from \(\lambda_0+b<2/3\). The \(N^9L^8\) condition reduces to \(3\lambda_0+6b\le2\), and the bound on \(N\) also holds when \(b>\varepsilon\). The lower bound on \(R_0\) follows from \(\lambda_0>1/2\). Choose \(b\) small so that \(v>w\). The final two inequalities of the theorem reduce respectively to
\[
 \begin{split}
 (8-6\omega)\lambda_0
 &\le 5-4\omega-(13-10\omega)b-17\varepsilon,\\
 (8-6\omega)\lambda_0
 &\le 5-4\omega-(9-6\omega)b-5\varepsilon.
 \end{split}
\]
Since \((5-4\omega)/(8-6\omega)=66/107\), choose \(b\) and then \(\varepsilon>0\) so that all these inequalities have strict margins. The same remains true in some fixed open neighborhood of the proportions in (3) and \(\lambda_0\). We will always remain in that neighborhood.

Let \(\delta_*>0\) be the theorem's constant for the chosen \(\varepsilon\). Choose the conductor cutoff \(D=x^{d_*}\) with fixed \(0<d_*<\varepsilon\) small enough that \(D<P\). At prime moduli \(p\sim P\), the only character induced from primitive conductor at most \(D\) is the principal character. Thus if \(h\) is a positive integer \(h\ll x^{\delta_*}\), the theorem with \(a_1=1,a_2=h\) is an ordinary discrepancy estimate for products in the reduced residue class \(h^{-1}\pmod p\). The definition of its error is exactly the indicator of that class minus the principal average on products coprime to \(p\). The error is bounded uniformly over its three 1-bounded sequences by a power saving
\[
 O_\varepsilon(x^{1-\nu})
 \tag{4}
\]
for some \(\nu>0\) (decrease \(\nu\) to absorb its displayed logarithmic factor). In particular no exceptional nonprincipal character contributes on these prime moduli.

Keep \(x\) in a sufficiently narrow exponent window \(n^{T-\Delta T}\le x\le n^{T+\Delta T}\), with the three length proportions remaining in the checked neighborhood. Choose \(\Delta>0\) small enough also that \(\Delta T<\xi B/8\). After weighting a triple of dyadic product variables by the reciprocal of their product, (4) gives \(O(n^{-\sigma})\) summed absolute discrepancy over \(p\in[P,2P]\), for a positive \(\sigma\) proportional to \(B\). Indeed on a dyadic box one can multiply the three coefficients by their respective lower dyadic endpoints to keep them 1-bounded and then divide the estimate by the product of those endpoints. A sum of \(O((\log n)^3)\) such boxes is still power-saving, by decreasing \(\sigma\) once. The saving and the denominator bound remain uniform on the whole neighborhood. In later uses each grouped product has at most one representation; no multiplicity losses are needed.

Choose a constant exponent \(\Lambda>2\), small enough relative to \(\sigma,\delta_*T,\xi B\), so that all the following are satisfied:
\[
 \Lambda+1<\delta_*(1-\Delta)T,\quad
 \Lambda+1+\Delta T<\xi B/2,\quad
 \sigma>4\Lambda+12. \tag{5}
\]
Such choices exist by taking \(B\) sufficiently large: the normalized margins and \(\nu,\delta_*\) depend on \(\xi\), not on \(B\). For example choose \(\Lambda\) a sufficiently small positive multiple of \(B\) after fixing those constants. We allow **all** packet multipliers \(1\le h\le n^\Lambda\); if a prime factor \(q\le n\) is additionally prescribed, apply (4) with \(a_2=hq\), which is covered by (5). This uniformity over a relatively small polynomial multiplier menu is essential for later stages.

## 3. Harmonic sampling cells within a factorial reserve

Choose small fixed \(\eta,\alpha>0\), with
\[
 \eta+\alpha< \Lambda/(100T),
\]
and choose a small fixed \(0<\kappa<\min(\eta,\alpha)/10\). Partition the exponent interval \([\eta,1-\alpha]\) into finitely many bands \([a,b]\) of sufficiently small relative width. Take them half-open as needed so that prime sets are disjoint. These choices are independent of \(n\). The narrowness will ensure the exponent margins in §2. The lower endpoints remain bounded away from zero.

At stage size \(m\), with
\[
 (\log n)^C\le m\le n,
 \tag{6}
\]
where \(C\) will be large and fixed, the band consists of primes in \((m^a,m^b]\). Let
\[
 W=\sum_{m^a<q\le m^b}\frac1q,\qquad
 \beta=\frac{a+b}{2},\qquad
 k=\left\lfloor \frac{T\log n}{\beta\log m}+\frac12\right\rfloor.
\]
By prime reciprocals, \(W\sim\log(b/a)>0\) uniformly along all these stages as \(m\to\infty\). Divide the sorted primes into \(k\) consecutive, disjoint cells whose harmonic weights \(W_i\) differ from \(W/k\) by at most \(2m^{-a}\). To do so, make the cuts at the nearest cumulative harmonic weights to \(jW/k\); the maximum individual jump is at most \(m^{-a}\). All cells are nonempty eventually since
\[
 W_i=\frac Wk(1+o(m^{-\kappa}))
 \tag{7}
\]
uniformly: \(k=O_B(\log n/\log m)\) and \(C\) is chosen with \(C(\eta-\kappa)>2\).

A candidate \(A\) chooses one prime from each cell. Weight it by \(1/A\). Its prime factors are distinct and, by disjointness of the cells, there is only one choice tuple for each integer \(A\). Its full harmonic mass \(H\) and marginal mass at one prime \(q\) in cell \(i\) are exactly
\[
 H=\prod_{i=1}^k W_i,\qquad
 H(q)=\frac{H}{q W_i}. \tag{8}
\]
In particular
\[
 H\ge (c_0/k)^k\ge n^{-h_0}
 \tag{9}
\]
with \(h_0>0\) as small as required, by taking \(C\) large. To see uniformity, \(-\log H\le k(\log k+O(1))\) and \(k\le O(T\log n/(\eta C\log\log n))\). We henceforth take \(h_0<\sigma/8\). All constants in this argument are fixed; \(k\) is allowed to grow because the cells are disjoint, so tuple grouping has no factorial coefficient cost.

For a packet \(h\le n^\Lambda\), put
\[
 H_p(h)=\sum_A\frac1A\,1_{hA\equiv1\bmod p},\qquad
 H_p(h;q)=\sum_{A:\ q\mid A}\frac1A\,1_{hA\equiv1\bmod p}.
\]
Each full tuple can be divided into three groups by choosing slot counts as close as possible to \(uk,vk,wk\). The products within each group are uniquely represented, so the grouped reciprocal-product coefficients on dyadic ranges are the 1-bounded coefficients required in §2 after the indicated normalization. The logarithm (to base \(n\)) of each prime in the band is in \([a,b]\log m/\log n\). Thus the group length exponents and total exponent are in arbitrarily small relative neighborhoods of \(uT,vT,wT,T\) respectively, provided the bands are narrow and \(B\) sufficiently large. The rounding of an integer slot count contributes \(O(1)\) to these exponents, harmless against fixed margins times \(B\). For the marginal sum remove the prescribed prime's cell, regroup the remaining \(k-1\) cells in the same way, multiply the reciprocal weight by \(1/q\), and use residue denominator \(hq\). Its group and total exponents differ by at most another \(O(1)\); the same strict margins apply. Since the full tuple set is Cartesian across the cells, no product-interval boundary condition is imposed on the three groups.

It follows from (4) and the dyadic normalization that
\[
 \begin{split}
 \sum_{P<p\le2P\atop p\ {\rm prime}}\left|H_p(h)-\frac H{p-1}\right|&\ll n^{-\sigma},\\
 \sum_{P<p\le2P\atop p\ {\rm prime}}\left|H_p(h;q)-\frac H{q W_i(p-1)}\right|&\ll q^{-1}n^{-\sigma}.
 \end{split} \tag{10}
\]
All products and \(hq\) consist of factors coprime to \(p\), because the individual prime factors in the candidates are at most \(n<p\) and \(hq<p\). The constants in (10) are uniform in stages, bands, \(h,q\).

We will have \(O(\log\log n)\) predetermined stages, and a fixed finite number of bands. Choose \(\tau> \kappa\) with \(\tau+h_0+\Lambda+2<\sigma\), and let \(\zeta=n^{-\tau}\). It follows from Markov's inequality, (9), (10), the prime number theorem for \([P,2P]\), and a union bound over all \(h\le n^\Lambda\) and \(q\le n\), that a relative density-one set of primes simultaneously satisfies
\[
 H_p(h)=\frac H{p-1}(1+O(\zeta)),\qquad
 H_p(h;q)=\frac{H}{qW_i(p-1)}(1+O(\zeta)).
 \tag{11}
\]
For example the relative exceptional proportion for a single \(h,q\) is \(O(n^{-\sigma+\tau+h_0}\log P)\), using the \(q^{-1}\) in (10) and \(W_i=O(1)\). The stated strict exponent inequality allows even one extra factor \(n\) in this bound. The union over stages and bands adds only \(n^{o(1)}\). Increasing \(C\) if needed has no adverse effect on the analytic parameter margins.

In particular for every good prime and **any** such packet, one may sample a candidate \(A\) with probabilities proportional to \(1/A\) among the candidates satisfying \(hA\equiv1\bmod p\); (11) guarantees a nonempty choice. Its marginal at \(q\) is \((1+O(\zeta))/(qW_i)\). The point is that the packet may be chosen adaptively once \(p\) is fixed, because the exceptional set was excluded uniformly beforehand.

## 4. A stage removing virtually all of a factorial quotient

Start at \(m=n\) with an extra factor \(E=1\). Inductively the integer still to be factored has form \(m!\,E\), where all prime factors of \(E\) are at most \(n\), and \(\log E=o(m\log m)\) uniformly (we verify this induction below).

Choose \(m'=\lfloor m^{1-\kappa/2}\rfloor\), unless \(m'\) would be less than \((\log n)^C\), in which case put \(m'=1\) for the terminal stage. Leave \(m'!\) untouched and factor the quotient
\[
 U=(m!/m'!)E.
\]
Put \(m_0=m-m'\) and \(\epsilon_m=m^{-\kappa}\). In each band of §3 give
\[
 M_j=\left\lfloor(1-\epsilon_m)\frac{m_0 W_j}{k_j}\right\rfloor
\]
labeled block slots, where \(W_j\) and \(k_j\) are the harmonic sum and slot count for that band. Their total \(M\) satisfies
\[
 M\asymp \frac{m\log m}{T\log n}.
 \tag{12}
\]
In fact for all large \(n\), \(M\ge m\log m/(6T\log n)\) and \(M=O(m\log m/(T\log n))\): compare \(W_j/k_j\) with \(\beta_j\log(b_j/a_j)\log m/(T\log n)\) and sum over the fixed partition. The sum of the band lengths is \(1-\eta-\alpha\); \(\beta_j\log(b_j/a_j)\) is comparable to \(b_j-a_j\) and differs from it by a small relative amount. Also \(m_0/m\to1\) and \(M\to\infty\) uniformly, so the fixed number of floor errors is negligible.

Put every prime occurrence in \(E\), and all prime occurrences of \(m!/m'!\) **outside** the middle bands, into \(M\) packets \(D_l\) by greedy balancing of logarithmic weights. That is, assign each factor occurrence to a currently least-loaded packet. This gives a largest load at most the average plus the maximum individual load, at most \(\log n\). Using
\[
 \sum_{q\le m^\eta}v_q(m!)\log q\le(\eta+o(1))m\log m,\qquad
 \sum_{q>m^{1-\alpha}}v_q(m!)\log q\le(\alpha+o(1))m\log m
\]
from the elementary factorial valuation formula and prime partial summation, the total load is at most \((\eta+\alpha+o(1))m\log m\). By (12) its average is at most \(6T(\eta+\alpha+o(1))\log n\). Equations (5) and our choice of \(\eta,\alpha\) ensure
\[
 1\le D_l\le n^\Lambda
 \tag{13}
\]
for every slot, including any empty packet. The packet assignment to the band slots is arbitrary. All input factors allocated to these packets are treated as a separate stock, even if some prime from \(E\) happens also to lie within a middle band; the partner capacities will refer only to the unallocated valuations in \(m!/m'!\).

Fix a good prime \(p\) from (11). Independently for each slot \(l\) in band \(j\), sample \(A_l\) from that band's candidates with probability given by §3 for packet \(D_l\). Then
\[
 D_l A_l=1+pt_l>1.
\]
The strict inequality holds since \(A_l\) has prime factors. Every prime in a candidate comes from the middle band belonging to that slot.

For \(q\) in band \(j\), let \(X_q\) be its total partner usage. This is a sum of independent Bernoulli random variables because each candidate contains at most one occurrence of \(q\). From (7), (11), and the chosen \(M_j\), uniformly,
\[
 (1-2\epsilon_m)m_0/q\le \mu_q=\mathbb E X_q
 \le(1-\epsilon_m/2)m_0/q. \tag{14}
\]
Here \(\zeta=o(\epsilon_m)\) because \(m\le n\) and \(\tau>\kappa\). The relative floor loss \(O(k_j/(m_0W_j))\) is \(o(\epsilon_m)\) by (6) and large \(C\). The available factorial valuation is
\[
 V_q=v_q(m!/m'!)\ge m_0/q-1.
\]
Since \(q\le m^{1-\alpha}\), \(m_0/q\gg m^\alpha\); hence (14) implies \(\mu_q\le (1-\epsilon_m/4)V_q\). A Chernoff bound and union over at most \(m\) primes yield a probability \(o(1)\) of violating any capacity: the individual bounds are at most \(\exp(-c_1m^{\alpha-2\kappa})\) for an absolute \(c_1>0\).

Let \(Z=\sum_l\log A_l=\sum_q X_q\log q\) be the partner logarithmic mass. By (14),
\[
 \mathbb E Z\ge(1-2\epsilon_m)m_0\sum_{q\text{ in middle bands}}\frac{\log q}{q}.
\]
The available logarithmic mass in these bands is \(\mathcal M=\sum V_q\log q\). Legendre's formula gives the upper bound \(V_q\le m_0/q+1+m/[q(q-1)]\), so
\[
 0\le \mathcal M-\mathbb E Z
 \ \le\ O(\epsilon_m m\log m+m^{1-\eta}\log m+m^{1-\alpha})
 \tag{15}
\]
with the understanding that if the left difference were negative, only the upper bound is required. The discrepancy estimate in (15) is obtained by summing the per-prime bound and using \(\sum_{q\le x}\log q=O(x)\). The last two terms are \(o(\epsilon_m m\log m)\). The lower bound in (15) also follows directly since the expected usage in (14) is below capacity.

Each \(\log A_l\) is at most \((T+\Delta T)\log n\). Independence and (12) imply \(\operatorname{Var} Z\ll m\log m\log n\). Therefore
\[
 \Pr\{Z<\mathbb E Z-\epsilon_m m\log m\}
 \ll \frac{\log n}{m^{1-2\kappa}\log m}=o(1),
\]
by choosing \(C\) large. Both this and the capacity probability estimate are uniform across stages; we only need a successful realization in each stage, not a single simultaneous random draw. Select one with every \(X_q\le V_q\) and \(Z\ge\mathcal M-O(m^{1-\kappa}\log m)\). The product of its blocks divides \(U\) exactly. Crucially, **all** the packets are included, with no post-sampling deletion.

The uncovered integer is exactly \(E'=U/\prod_l(D_l A_l)\), and consists only of the unconsumed middle-band prime factors in \(m!/m'!\). We have proved
\[
 \log E'\ll m^{1-\kappa}\log m,\qquad
 q\mid E'\ \Longrightarrow\ m^\eta<q\le m^{1-\alpha}.
 \tag{16}
\]
This proves a stage. If it is not terminal, \(m'!\,E'\) is the new integer to be factored. Since \(m'\sim m^{1-\kappa/2}\), (16) gives \(\log E'=o(m'\log m')\), verifying the required next-stage hypothesis with uniform bounds. This also justifies the earlier small packet-load assertion inductively.

## 5. Finish the iteration

The reserve sizes \(m\) are predetermined by \(n,\kappa,C\); only the leftover packets \(E,D_l\) depend on \(p\) and the preceding choices. The number of stages before reaching the terminal criterion is \(O(\log\log n)\). All the needed residue distributions were checked uniformly over the predetermined stages, bands and all packet multipliers in (5), so the adaptive construction introduces no additional exceptional primes. The terminal stage starts at an \(m\) with
\[
 (\log n)^C\le m\ll(\log n)^{C/(1-\kappa/2)}.
\]
There we set \(m'=1\), so there is no small factorial reserve left. The final residual \(R=E'\) satisfies (16). This gives \(\log R\ll(\log n)^{C(1-\kappa)/(1-\kappa/2)}\log\log n\) and the two polylogarithmic prime-support bounds in (1), on adjusting constants \(C_1,C_2\). In particular \(R\) is coprime to every fixed nonzero \(c\) eventually.

Finally each product \(D_l A_l\le n^{\Lambda+T+\Delta T}\), and across all stages the block count is \(O(n\log\log n)\) by (12) (even a geometric sum bound is possible). Since \(p\ge P\),
\[
 S\ll n\log\log n\cdot n^{\Lambda+T+\Delta T-B}
 \le P^{41/66+\xi}\le p^{41/66+\xi}
\]
for all sufficiently large \(n\), using \(T/B=107/66+\xi/4\) and (5) with its strict margin. The full factorization follows from the exact division at each stage, and \(S>0\) because the construction removes many factors. This proves the theorem and (2).

### A limitation at the bottom of a smooth reserve

There is a simple independent obstruction to finishing by further positive neutral blocks supported on an *arbitrarily small* polylogarithmic prime pool. Fix \(0<\beta<1\), and suppose all prime factors permitted in a subsequent block are at most \(y=(\log P)^d\), with
\[
 0<d<\frac{1+\beta}{\beta}.
\]
For all but \(o(P/\log P)\) primes \(p\in[P,2P]\), there is no positive such block \(A=1+pt>1\) with \(t\le P^\beta\). Indeed \(A\le3P^{1+\beta}\). Let \(X=3P^{1+\beta}\). By Rankin's elementary bound, for any \(s>0\),
\[
 \Psi(X,y)\le X^s\prod_{q\le y\atop q\ {\rm prime}}(1-q^{-s})^{-1}.
\]
Choose a fixed \(s\) with \(\max(0,1-1/d)<s<1/(1+\beta)\); the assumed strict inequality on \(d\) makes this possible. The logarithm of the Euler product is \(o(\log P)\), since \(\sum_{q\le y}q^{-s}\ll y^{1-s}=o(\log P)\). Hence \(\Psi(X,y)\le P^{(1+\beta)s+o(1)}=o(P/\log P)\). Each integer \(A>1\) in this set can have only \(O_\beta(1)\) prime divisors of \(A-1\) in the interval \([P,2P]\). Summing over the possible integers proves the assertion. For \(\beta\) close to \(41/66\), the limiting pool exponent in this argument is \(107/41\).

This does not rule out a different method that absorbs those small-prime factors into earlier, larger blocks (the iterated construction does use such absorption), nor a signed or fractional method. It explains why simply repeating small-pool smooth sampling all the way to a logarithmic reserve cannot be justified by a uniform positive-neutral-block theorem.


## Remaining issue

The residual in (1) is exponentially smaller than the initial factorial, and the construction exhausts every prior-stage leftover in the next stage's packets. However it does not produce a residual of polynomial height, nor does it show that every potential isolated square witness \(p^2\mid n!+c\) lies among the good primes. A complete fixed-shift result requires a further argument about those actual witnesses, not just a small residual for typical moduli. No claim of such a result or priority is made here.
