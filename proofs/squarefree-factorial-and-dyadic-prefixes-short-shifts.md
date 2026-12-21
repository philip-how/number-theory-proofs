# Squarefree factorial and dyadic prefixes in short shift intervals

**Later quantitative improvement for factorials:** the [explicit subpower prefix and contact-packing note](factorial-effective-prefix-and-contact-packing.md) replaces the fixed positive exponent of the factorial size by a specified exponent tending to zero. It also extends the integer simultaneous menu and the mixed-pattern count. The shift remains movable.

For any fixed \(\gamma>1/5-2/90935\), the following holds. For a positive integer \(H\), take either \(T_j=j!\) or \(T_j=2^j\) for \(1\le j\le H\), and \(T_0=0\). Put
\[
 b_p=\#\{-T_j\bmod p^2:0\le j\le H\},
 \qquad \mathfrak S_H=\prod_p(1-b_p/p^2).
\]
Uniformly for \(X\ge(\max_jT_j)^\gamma\), as \(H\to\infty\),
\[
 \#\{c\in[X,2X]\cap\mathbb Z:\ c+T_j\text{ is squarefree for all }0\le j\le H\}
 = (1+o(1))X\mathfrak S_H. \tag{1}
\]
Here \(\mathfrak S_H\gg (\log H)^{-2}\) for factorials and \(\mathfrak S_H\ge \exp(-O(\sqrt H))\) for powers of two. In particular, one movable squarefree \(c\) makes the first \(H\) terms squarefree at size \(O((H!)^\gamma)\) or \(O(2^{\gamma H})\), respectively.

The shift in (1) is allowed to depend on \(H\). This does not give an integer shift making infinitely many terms, or all sufficiently late terms, squarefree. For the dyadic family either sign in \(2^j\pm1\) may be translated separately by adjusting \(c\) by 1. Requiring both signs to work with the same translate is impossible for \(H\ge6\): the first six powers of 2 exhaust the units modulo 9, so both signed translating offsets would have to be divisible by 3, though they differ by 2.

## A quantitative large-square input

Use [Pandey, *Squarefree numbers in short intervals*](https://arxiv.org/abs/2401.13981), specifically the dyadic bound (6) in the proof of Theorem 1.1. Choose sufficiently small fixed \(\eta>0\) and put \(\gamma=1/5-\eta\). For an interval \([Z,Z+h]\) with \(h\asymp Z^\gamma\), Pandey takes \(U=Z^\eta\) and bounds by \(O(h/U)\) each dyadic block of integers \(d\ge h/U\) for which \(d^2\) has a multiple in the interval. The upper limit is \(2\sqrt Z\). Since \((h/U)^2\gg h\), each such \(d^2\) has at most one multiple. Below \(h/U\), the primes \(p>Y\) contribute at most \(h\sum_{p>Y}p^{-2}+O(h/U)\) multiples by elementary counting. Thus the total count of integers with a prime-square divisor \(p^2\) with \(p>Y\) is
\[
 O\!\left(\frac{h}{Y\log Y}+hZ^{-\rho}\right),\qquad \rho=\eta/2. \tag{2}
\]
The prime number theorem or a Chebyshev bound gives \(\sum_{p>Y}p^{-2}\ll1/(Y\log Y)\). For \(Z^\gamma\ll X\le Z\), subdivide \([Z,Z+X]\) into intervals of these local lengths, padding the final one if necessary. Their left endpoints are comparable to \(Z\) and their total length is \(O(X)\), so (2) holds with \(X\) in place of \(h\).

For each row use \(Z=X+T_j\), so \(X\le Z\) and \(Z^\gamma\ll X\) by the assumption on \(X\). Summing (2), the number of shifts in the proposed interval lost to any prime \(p>Y\) is at most
\[
 O\!\left(\frac{HX}{Y\log Y}+HX^{1-\rho}\right). \tag{3}
\]

## Finite-prime counts without a full product modulus

Write \(S=\sum_{p\le Y}b_p/p^2\) and \(\mathfrak S_{H,Y}=\prod_{p\le Y}(1-b_p/p^2)\). Apply the Bonferroni inequalities to the events \(c\bmod p^2\) lying in the forbidden set. For a subset \(D\) of the primes, CRT and counting an interval give exactly
\[
 X\prod_{p\in D}b_p/p^2+O\!\left(\prod_{p\in D} b_p\right)
\]
shifts satisfying every event in \(D\). The corresponding alternating main terms bound the finite product with gap at most \(S^J/J!\) for truncations on opposite sides of order \(J\). Total error from interval endpoints is \(O((1+\sum_{p\le Y}b_p)^{J+1})\). Consequently the count passing all primes through \(Y\) is
\[
 X\mathfrak S_{H,Y}
   +O\!\left(X\frac{S^J}{J!}+\left(1+\sum_{p\le Y}b_p\right)^{J+1}\right). \tag{4}
\]
The full versus truncated singular series differ by at most \(O(H/(Y\log Y))\).

**Factorials.** For \(p\) odd, \(b_p\le\min(H+1,2p)\), since \(p^2\mid n!\) for \(n\ge2p\). At \(p=2\), \(c\equiv1\bmod4\) is allowed. For odd \(p\le H\) the local factor is at least \(1-2/p\); for \(p>H\) the total loss is \(O(1/\log H)\). Mertens' theorem gives \(\mathfrak S_H\gg(\log H)^{-2}\). Set \(Y=H^2\), so \(S=O(\log\log H)\), and choose \(J\) to be a sufficiently large constant times \(\log\log H\). Then \(S^J/J!=o((\log H)^{-2})\), and the endpoint term in (4) is \(\exp(O(\log H\log\log H))\). This and (3) are \(o(X\mathfrak S_H)\) uniformly in the stated range.

**Powers of two.** At \(p=2\), odd \(c\) is allowed. For odd \(p\), all \(-2^j\) are units, so the \(p-1\) nonzero multiples of \(p\) modulo \(p^2\) survive, and \(b_p\le H+1\). For \(p\le\sqrt{2(H+1)}\), bounding the factors below by \((p-1)/p^2\) costs \(O(\sqrt H)\) on the logarithmic scale. Above that point the lossy sum is \(O(\sqrt H/\log H)\). Thus \(\mathfrak S_H\ge\exp(-C\sqrt H)\). Also \(S=O(\sqrt H/\log H)\), by counting at most one per prime up to \(\sqrt{2(H+1)}\) and summing \((H+1)/p^2\) above it. Take \(Y=\exp(K\sqrt H)\) and \(J=\lceil K'\sqrt H/\log\log H\rceil\) for sufficiently large constants. The factorial bound gives \(S^J/J!\le\exp(-(K'+o(1))\sqrt H)\). The endpoint contribution in (4) is \(\exp(O(H/\log\log H))\), and (3) is \(o(X\mathfrak S_H)\). This proves (1) in both cases.


## An explicit exponent using only the formalized squarefree count

For the all-good count (1), one can take any fixed \(\gamma>1/5-2/90935\). Here is an alternative to the large-square proof of (3) that uses only [Pandey's explicit Lean-formalized count, Theorem 1.1](https://arxiv.org/abs/2608.06682). The argument does not need to infer an unconditional count of all large square divisors from a squarefree asymptotic. It only counts large square divisors on rows that have already passed the small-prime sieve.

Choose a fixed \(0<\epsilon\le1/90935\) with \(\theta=1/5-2/90935+\epsilon<\gamma\). In a row window \([Z,Z+X]\), \(Z=X+T_j\), tile greedily with disjoint intervals of the explicit length \(u^\theta\) at their successive starting points \(u\) (using integer endpoints); discard the final incomplete interval. If \(X\ge(\max_jT_j)^\gamma\), then \(Z^\theta\ll X^{\theta/\gamma}=o(X)\) when \(\gamma<1\); the case \(\gamma\ge1\) is easier. The discarded piece and endpoint changes are power-small relative to \(X\). All starting points are comparable to \(Z\ge X\), so the explicit power-saving error sums to \(O(X^{1-\rho'})\) for a positive \(\rho'\) depending on \(\gamma,\epsilon\). In particular, at least \(X/\zeta(2)-O(X^{1-\rho'})\) integers in the row window are squarefree.

In that same window, the number avoiding all \(p^2\) for \(p\le Y\) is
\[
 X\prod_{p\le Y}(1-p^{-2})+
 O\!\left(X\frac{S_0^J}{J!}+(1+Y)^{J+1}\right),\qquad S_0=\sum_p p^{-2}<1,
\]
by the one-offset version of (4). The difference between this count and the fully squarefree count is exactly the number that pass all small-prime tests but fail a larger one. The two main terms differ by \(O(X/(Y\log Y))\).

For factorial rows take \(Y=H^2\) and \(J\) a sufficiently large constant times \(\log H/\log\log H\). For powers of two take \(Y=\exp(K\sqrt H)\) as before and \(J\) a sufficiently large constant times \(\sqrt H/\log H\). In either case, summing the difference over all \(H+1\) row windows gives \(o(X\mathfrak S_H)\). Every shift counted by the simultaneous small-prime sieve passes the one-offset sieve in every row, so (1) follows with this explicit exponent. The mixed-pattern result below uses the separate unweighted large-square estimate (2), and keeps its absolute exponent \(\gamma<1/5\) rather than claiming the numerical value here.

In fact, putting \(\theta_0=1/5-2/90935\) and \(N=\max_j T_j\), (1) already holds for
\[
 X\ge N^{\theta_0}\exp(A'\sqrt{\log N})
\]
with a sufficiently large absolute constant \(A'\). In the explicit theorem take \(\epsilon=A/\sqrt{\log N}\) with fixed large \(A\), and \(A'=2A\). Eventually \(\epsilon\le1/90935\) and \(\log X\ge10^{27}/\epsilon^2\). For \(X\le N\) the relative terminal block length is \(O(e^{-A\sqrt{\log N}})\), and for \(X>N\) it is power-small. The relative squarefree count error is \(O(\sqrt{\log N}\exp(-A\theta_0\sqrt{\log N}/10^{25}))\), up to the fixed constant in Pandey's bound. Choose \(A\) so these errors, even after summing \(H+1\) rows, are \(o(\mathfrak S_H)\); this is possible for both lists by the stated lower bounds for \(\mathfrak S_H\).

## What controls the dyadic singular series

For odd \(p\) the exact local count in the dyadic case is
\[
 b_p=1+\min(H,\operatorname{ord}_{p^2}(2)).
\]
Let \(\mathcal P_*\) be the primes for which 2 generates all units modulo \(p^2\). Then
\[
 -\log\mathfrak S_H=\sum_{\substack{p\le\sqrt H\\p\in\mathcal P_*}}\log p+o(\sqrt H). \tag{5}
\]
For \(p\le\sqrt H\) the orbit fits in the prefix. If \(p\in\mathcal P_*\), the local factor is exactly \((p-1)/p^2\). Otherwise the order divides \(\varphi(p^2)\) with index at least 2, so the local loss is \(O(1)\) per prime. For \(p\in(\sqrt H,(1+\delta)\sqrt H]\) the logarithmic loss is at most \(O(\sum\log p)\), which is \(O(\delta\sqrt H)+o(\sqrt H)\) for fixed \(\delta>0\) by the prime number theorem. Above that interval the loss is \(O_\delta(H\sum_{p>\sqrt H}p^{-2})=o(\sqrt H)\). Send \(\delta\) to zero to obtain (5).

Moreover, every integer \(c\) counted in (1) must be divisible by every \(p\in\mathcal P_*\) with \(p(p-1)\le H\), since the full unit orbit has already appeared. Formula (5) and this divisibility are unconditional statements in terms of \(\mathcal P_*\); they do not assume an Artin density or any estimate for the Wieferich subset.

## Prescribed factorial patterns

Every finite binary pattern of squarefreeness of \(1!+c,\ldots,H!+c\) occurs with positive natural density of positive squarefree shifts \(c\). More quantitatively there is a fixed \(\delta>0\) such that, with \(B\le\delta H\) specified nonsquarefree rows and all other rows required squarefree, the pattern occurs for
\[
 \gg \frac{X}{M(\log H)^2}
\]
shifts in \([X,2X]\), uniformly for \(X\ge(H!)^\gamma\), where the constructed \(M\) satisfies \(\log M=O(B\log H)\).

For each specified bad row \(n\), choose a distinct prime \(p_n\in[P,2P]\) with \(P=K H^2\log H\), where \(K\) is a sufficiently large absolute constant. Require that \(p_n^2\nmid m!-n!\) for each good row \(m\). All these primes exceed \(H\), so each excluded prime must divide
\(\prod_{i=\min(m,n)+1}^{\max(m,n)}i-1\), a nonzero integer with logarithmic size \(O(H\log H)\). There are \(O(H)\) excluded primes in \([P,2P]\) per good row and \(O(H^2)\) per bad row. The prime number theorem supplies enough primes when \(K\) is large. Impose \(c\equiv-n!\bmod p_n^2\) for each bad row, with \(M=\prod p_n^2\). These classes do not conflict with good rows or with squarefreeness of \(c\) at the witness primes.

Run (4) in the imposed progression for the remaining small primes: the main term is now \(X\mathfrak S_{H,Y}/M\), with the same endpoint bound, omitting witness primes and using only forbidden residues from good rows and \(T_0=0\). With \(Y=H^2\), in each critical block used for (2) the contribution of \(Y<p<h/U\) is at most \(h/(M Y\log Y)+O(h/U)\), by CRT since \(p\nmid M\). For \(p\ge h/U\) simply use Pandey's unweighted bound. Thus the summed large-prime loss is \(O(HX/(M Y\log Y)+HX^{1-\rho})\). Taking \(\delta\) sufficiently small ensures \(M\le X^{\rho/2}\), so all errors are negligible against \(X/(M(\log H)^2)\). For fixed \(H\) and arbitrary \(B\), the same argument as \(X\to\infty\) gives a positive density in the single imposed progression, since then \(M\) is fixed and the tail over primes is summable. The full pattern set has a natural density for fixed \(H\): truncate the tests for each good or bad row to finitely many primes and bound the discarded tail by a union bound and \(\sum_{p>Y}p^{-2}\), letting the interval endpoint tend to infinity before \(Y\). This is finite-pattern flexibility, not an infinite pattern for one ordinary integer \(c\).


## Mixed patterns at any fixed exponent above the explicit threshold

Fix \(\gamma>1/5-2/90935\), and impose \(X\ge N^\gamma\) with \(N=\max_j T_j\). The finite-pattern construction works at this exponent for factorials with \(B\le\delta_\gamma H\) and for powers of two with \(B\le\delta_\gamma H/\log H\), where \(\delta_\gamma>0\) is sufficiently small. In either case the prescribed pattern occurs in a fixed progression modulo \(M=\exp(O(B\log H))\) on
\[
 (1+o(1))\frac{X}{M}\,\mathfrak S_{\mathrm{good},M}
\]
shifts in \([X,2X]\); the product is the singular series for \(c\) and the good rows, omitting the primes dividing \(M\). At witness primes the enforced unit class is compatible with all the good rows. For powers of two choose the distinct witness primes in \([P,2P]\), \(P\asymp H^2\log H\), avoiding prime divisors of \(\prod_{d\le H}(2^d-1)\); this excludes only \(O(H^2)\) primes there. Then different dyadic rows have different residues at those primes.

The useful one-row sieve estimate is uniform in the cutoff \(Y_b\). In an interval of length \(X\), the number avoiding \(p^2\) for all \(p\le Y_b\) is at most
\[
 X\prod_{p\le Y_b}(1-p^{-2})+O(X^{2/3}). \tag{6}
\]
For clarity, apply the squared Selberg upper weight with support on squarefree \(d\le R=X^{1/3}\) composed of tested primes, where \(g(d)=1/d^2\) is the intersection density and \(h(d)=\prod_{p\mid d}(p^2-1)\) is its diagonal parameter. Set \(G=\sum_{d\le R}1/h(d)\) over the support. The minimizing weight has diagonal coordinates \(u_d=\mu(d)/(G h(d))\) and \(\lambda_d g(d)=\sum_{d\mid k}\mu(k/d)u_k\). Thus \(\lambda_1=1\) and \(|\lambda_d|\le d^2/h(d)\le\zeta(2)\). The endpoint error is \(O(R^2)\), since each intersection specifies one residue class modulo the square of the least common multiple. The main term is \(X/G\); the unrestricted product for \(G\) has tail \(O(1/R)\) because \(1/h(d)\ll1/d^2\). This proves (6).

Take \(Y_b=X^{1/4}\) and first sieve in the prescribed progression only through \(Y_0\), with \(Y_0=H^2\) for factorials and \(Y_0=\exp(K\sqrt H)\) for powers of two. The Bonferroni main term and endpoint errors in (4) are unchanged except for the main length \(X/M\) and omission of witness primes. For \(Y_0<p\le Y_b\), CRT in the progression bounds the sum of failures, over all good rows and \(c\) itself, by
\[
 O\!\left(\frac{HX}{M Y_0\log Y_0}+H\pi(Y_b)\right).
\]
For \(p>Y_b\), restrict to candidates that already pass every prime through \(Y_b\). In each one-row window subtract the lower squarefree count from the formalized theorem from the upper bound (6). The number of escaped failures, even ignoring the progression, is \(O(X/(Y_b\log Y_b)+X^{1-\rho'})\) for a \(\rho'>0\) depending on the fixed exponent \(\gamma\). All these errors are negligible relative to the progression main term as long as \(M\le X^\mu\) for some sufficiently small fixed \(\mu>0\). The stated bounds on \(B\) ensure this, since \(\log M=O(B\log H)\), and \(\log X\) is at least of order \(H\log H\) or \(H\) for the respective lists.


## Prime shifts for factorial prefixes

The same factorial-prefix result holds among prime shifts, using the [Cureton–Thorner uniform zero-free strip](https://hexagonmath.org/2610.00200v2) for finite-order Hecke \(L\)-functions, in particular Dirichlet \(L\)-functions. Its [pinned Lean development](https://github.com/AxiomMath/DedekindZetaZeroFree/tree/09afbb4ce6570c1615d58509dc197fc9f0956b7d) is a cited input. Write \(b_p^*\) for the number of **unit** classes among \(-n!\bmod p^2\) for the required good rows, and put
\[
 \mathfrak S_{H,M}^*=\prod_{p\nmid M}\left(1-\frac{b_p^*}{\varphi(p^2)}\right)\gg \frac1{\log H}.
\]
The last bound holds because only \(n<p\) gives a unit class and \(b_p^*\le\min(H,p-1)\). For the all-good case take \(M=1\) and \(X\ge(H!)^{\theta_0}\exp(A'\sqrt{\log H!})\) as above, possibly increasing \(A'\). For a prescribed pattern with \(B\le\delta_\gamma H\) bad rows and any fixed \(\gamma>\theta_0\), take the witness modulus \(M\) above and \(X\ge(H!)^\gamma\). The number of prime shifts in the indicated progression and interval is
\[
 (1+o(1))\,\frac{X}{\varphi(M)\log X}\,\mathfrak S_{H,M}^* .
\]

To prove this, first count with a fixed nonnegative smooth weight \(w(c/X)\) and a factor \(\log c\). The uniform zero-free strip gives the smoothed prime number theorem in a reduced residue class modulo \(q\), with main term \(X\!\int w/\varphi(q)\) and error \(O_w(X^\sigma\log^2(qX))\) for some fixed \(\sigma<1\). This follows by the smoothed explicit formula for primitive Dirichlet characters and character orthogonality; the omitted prime powers and imprimitive Euler factors are smaller. Apply the same Bonferroni truncation at \(Y_0=H^2\), now with \(b_p^*/\varphi(p^2)\) in the main term. The surviving classes are units and their moduli are at most \(M Y_0^{O(\log\log H)}\). The total error is \(X^{\sigma+o(1)}\) for these choices, which is negligible relative to the progression main term when \(M\le X^\mu\) and \(\mu\) is sufficiently small.

For \(Y_0<p\le X^{1/4}\), count a violation by Brun–Titchmarsh in the resulting reduced class modulo \(Mp^2\). A nonunit class cannot contain a prime shift in this interval: its prime divisor would be at most \(X^{1/4}\) or a witness prime of size polynomial in \(H\). Thus the intermediate-prime error before the log weight is \(O(HX/(\varphi(M)\log X\,Y_0\log Y_0))\). For larger \(p\), the preceding escaped-hit argument (6) and the formalized squarefree count bound all escaped integers, hence also escaped primes; power-saving errors suffice for the mixed case, and the relative \(e^{-c\sqrt{\log H!}}\) error suffices for the all-good case after increasing \(A'\). Multiplying these rejections by \(O(\log X)\) still gives negligible error. Smooth upper and lower approximations to the indicator of \([1,2]\), with integrals tending to 1, then give the displayed unweighted asymptotic since \(\log c/\log X\to1\) uniformly on the interval.


## Shorter prime intervals and the exact first bad factorial row

The prime asymptotic holds more locally than on a doubling interval. Let \(N=H!\), \(A\ge L\), and write \(Z=A+N\). Choose a fixed zero-free-strip line \(\sigma<1\) as in the previous section, a fixed \(\delta>0\) with \(\sigma+\delta<1\), and require \(L\ge A^{\sigma+\delta}\). For all-good prime shifts it suffices to require additionally
\[
 L\ge Z^{\theta_0}\exp(C\sqrt{\log Z})
\]
with sufficiently large absolute \(C\). The count in \([A,A+L]\) is \((1+o(1))L\mathfrak S_H^*/\log A\). For mixed patterns as above one can instead assume \(L\ge Z^\gamma\), fixed \(\gamma>\theta_0\), taking \(\delta_\gamma\) small enough (depending also on the strip margin). The count in the prescribed progression is \((1+o(1))L\mathfrak S_{H,M}^*/(\varphi(M)\log A)\). Integer all-good counts hold with the same squarefree range and do not need the separate strip constraint.

Here are the estimates that give this uniformity and allow subtraction at adjacent prefix lengths. In a reduced class modulo \(q\), smooth with a function \(w((t-A)/L)\) supported within a bounded enlargement of \([A,A+L]\), with support on positive \(t\) comparable to \(A\). On the moved Mellin line the transform is
\[
 O_{K,w}\!\left(\frac LA A^\sigma(1+|v|L/A)^{-K}\right).
\]
The length \(A/L\) in the integral cancels the prefactor \(L/A\); the resulting log-weighted error is \(O_w(A^\sigma\log^2(qA))\). Removing prime powers costs \(O_w(\sqrt A\log^2 A)\), which is smaller. Thus on a fixed power margin above the strip line there is a power saving relative to \(L\). This remains so after multiplying by the number of small-prime Bonferroni classes and, for mixed patterns, allowing \(M\le L^\mu\) with \(\mu\) sufficiently small. For power-saving precision in \(H\) one can take a smooth transition of width \(H^{-B}\) on the rescaled interval, with any fixed \(B\); the derivative constants in the Mellin bound grow only polynomially in \(H\) and the prime power saving absorbs them. Outside transition intervals \(\log t=\log A+O(1)\), and removing the log weight changes the relative count by \(O(1/\log A)\). For arbitrary inverse-polynomial accuracy in \(H\), one can instead use the weight \(w((t-A)/L)/\log t\) in the explicit formula: its derivatives satisfy the same bounds after a factor \(1/\log A\), and the main term is the exact integral of \(dt/\log t\).

Use the previous Bonferroni and intermediate-prime estimates with length \(L\), cutoff \(Y_b=L^{1/4}\), and \(M\le L^\mu\), so Brun–Titchmarsh gives the same bound with \(\log L\asymp\log A\). The one-row explicit squarefree theorem tiles starting points of size comparable to \(A+n!\), as before. In the all-good near-threshold range take \(\epsilon\asymp1/\sqrt{\log Z}\) with sufficiently large constant. The per-row terminal tile and the explicit count errors are \(O(L\exp(-c\sqrt{\log Z}))\). This error and the power saving from (6), even summed over the \(H+1\) rows and multiplied by \(\log A\), are smaller than any fixed inverse power of \(H\). In the mixed power-margin range one obtains power savings in \(L\) instead. For all-good factorial counts one may set \(Y_0=H^{K}\) and \(J=\lceil C_{K,B}\log H/\log\log(3H)\rceil\) in Bonferroni, with \(K,C_{K,B}\) arbitrarily large fixed constants. Indeed \(S=O(\log\log(3H))\), so Stirling gives \(S^J/J!=H^{-C_{K,B}+o(1)}\); a constant times \(\log\log H\) alone would not give inverse-polynomial accuracy. The increased rounding error and aggregate class count are \(\exp(O_{K,B}((\log H)^2/\log\log H))\), still absorbed by the power savings. This makes the finite-product and intermediate-prime errors smaller than any prescribed inverse power of \(H\) times the unrestricted interval main scale. The integer count uses the same steps with direct CRT and no prime weight.

For factorials let \(\mathfrak S_H\) and \(\mathfrak S_H^*\) be the local products through row \(H\) for integer squarefree shifts and prime shifts respectively, with \(T_0=0\) included. Then in this range the exact first failure at row \(H\), with all earlier rows squarefree, occurs on asymptotically
\[
 L(\mathfrak S_{H-1}-\mathfrak S_H)
 \quad\text{integer squarefree shifts},\qquad
 \left(\int_A^{A+L}\frac{dt}{\log t}\right)(\mathfrak S_{H-1}^*-\mathfrak S_H^*)
 \quad\text{prime shifts}.
\]
Indeed the two count differences have inverse-polynomial errors, whereas the relative drop for each product satisfies
\[
 \frac{1}{H^2(\log H)^2}\ \ll\
 1-\frac{\mathfrak S_H}{\mathfrak S_{H-1}}\ \ll\ \frac{1}{H\log H},
\]
and likewise for the starred products. For the upper bound, row \(H\) adds no new class if \(p^2\mid H!\) (integer case, in particular \(p\le H/2\)) or \(p\mid H!\) (prime case, \(p\le H\)); at all larger prime levels each possible addition has relative local cost \(O(1/p^2)\). For the lower bound, take \(p\in[P,2P]\) with \(P=K H^2\log H\). Since \(p>H\), row \(H\) is a unit and differs from row \(0\); a collision with row \(j\in[1,H-1]\) requires \(p^2\mid H!/j!-1\). The product of these positive integers has logarithm \(O(H^2\log H)\), so at most \(O(H^2)\) primes in this interval collide. For large fixed \(K\) there remain \(\gg P/\log P\) primes with a new class. Their costs are at least \(1/(4P^2)\), giving the lower bound. Using \(\mathfrak S_{H-1}\gg(\log H)^{-2}\) and \(\mathfrak S_{H-1}^*\gg(\log H)^{-1}\) justifies the relative asymptotics after subtraction.

Consequently there are infinitely many prime shifts \(c\) whose factorial squarefree prefix has length at least \((1/\theta_0-o(1))\log c/\log\log c\). Set \(A=L=(H!)^{\theta_0}\exp(C'\sqrt{\log H!})\) with sufficiently large \(C'\) and apply the all-good count. This gives no fixed shift with an infinite prefix.
