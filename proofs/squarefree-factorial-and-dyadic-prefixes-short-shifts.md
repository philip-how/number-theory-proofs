# Squarefree factorial and dyadic prefixes in short shift intervals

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
