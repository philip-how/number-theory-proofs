# Isolated factorial owners at balanced rough offsets

*AI-assisted proof note. Unconditional. Every exclusion below is for actual prime divisors and therefore also applies to isolated prime-square divisors, but only at the specified offsets.*

Fix a nonzero integer \(c\), and write \(s=p-1-n\) for a prime \(p>n\) dividing \(n!+c\). Wilson gives
\[
                         p\mid c\,s!-(-1)^s .
\]
For \(s\ge2\) the marker is nonzero. Its logarithm is \(s\log s+O_c(s)\). If one chooses one qualifying owner on each bad row, a fixed \(s\) and prime \(p\) specify only one physical row, and the total of \(\log p\) over all chosen primes at a fixed \(s\) is at most the marker's logarithm. This is the [known sparse offset marker budget](sparse-shifted-factorial-displacements.md); the new offsets below have large constituent primes of comparable sizes, rather than a small smooth core.

## Fixed balanced prime multisets

Fix \(k\ge2\) and a real \(\Lambda>1\). Require
\[
               s=q_1q_2\cdots q_k,\qquad
          q_1\le\cdots\le q_k\le\Lambda q_1,\qquad q_i\text{ prime}.
\]
The number of these offsets at most \(H\) is asymptotic to
\[
   A_{k,\Lambda}\frac{H}{(\log H)^k},\qquad
          A_{k,\Lambda}=\frac{k^{k-1}(\log\Lambda)^{k-1}}{(k-1)!}.
\]
Indeed, scale each prime by \(H^{1/k}\), obtaining \(u_i\), and set \(t=\prod_i u_i\), \(x_i=\log(u_i/u_1)\) for \(i\ge2\). Then \(0<t\le1\), \(0\le x_2\le\cdots\le x_k\le\log\Lambda\), and the volume element is \(dt\,dx_2\cdots dx_k/k\). On \(t\ge\epsilon\) this is a compact Riemann-volume problem, with prime density \((k/\log H)^k\) by the prime number theorem on proportional boxes. Repeated primes contribute negligibly compared with all points. To bound the omitted tail, for \(Z<s\le2Z\) all constituents are \(\ll_{k,\Lambda} Z^{1/k}\), giving \(O_{k,\Lambda}(Z/(\log Z)^k)\) multisets for \(Z\ge H^{1/2}\), and \(O(H^{1/2})\) for smaller offsets altogether. Sum over the dyads and let \(\epsilon\downarrow0\).

Partial summation now gives marker budget
\[
               (A_{k,\Lambda}/2+o(1))
                       \frac{H^2}{(\log H)^{k-1}} .
\]
At \(0<s\le C\sqrt n(\log n)^{k/2}\), the upper **relative** density of odd rows with a qualifying owner is at most \(2^{k-1}A_{k,\Lambda}C^2\). To see this put \(H=C\sqrt X(\log X)^{k/2}\), discard rows \(n\le X/(\log X)^2\), and divide the budget by the minimum charge \((1-o(1))\log X\) and by the odd-row count \(X/2\). All sufficiently large offsets in this class are odd (a factor 2 would force every constituent to be bounded), consistent with \(s\equiv n\bmod2\).

In particular for \(k=2\) and the full \(\sqrt n\log n\) aperture the upper relative bound is \(4C^2\log\Lambda\). If the factor ratio tends to one, the screened owners are therefore absent on density-one rows at that aperture: use the estimate for each fixed \(\Lambda>1\) and then let \(\Lambda\downarrow1\), without a prime number theorem in shrinking boxes. For \(k\ge3\), the \(\sqrt n\log n\) aperture already gives density-one absence for every fixed \(\Lambda\).

### Ratios that grow slowly

For \(\Lambda\le\exp((\log H)^\alpha)\), \(0\le\alpha<1\), an upper bound is
\[
 O_k\left(H^{1/2}+\frac{H(1+\log\Lambda)^{k-1}}{(\log H)^k}\right).
\]
For \(s\ge H^{1/2}\), all the primes are at least \(H^{1/(2k)-o(1)}\). Put them in dyadic boxes \([2^{j_i},2^{j_i+1})\). With ordered indices, each difference \(j_i-j_1\) lies in a range of length \(O(1+\log\Lambda)\). For each vector of differences, the prime upper bounds in the boxes have product \(O_k(2^{\sum j_i}/(\log H)^k)\); summing over \(j_1\) with \(\sum j_i\le\log_2 H\) is geometric. This proves the estimate. For example, a ratio cutoff \(\exp((\log s)^\alpha)\) still allows density-one screening at \(\sqrt n\log n\) for \(k\ge3\) and \(\alpha<(k-2)/(k-1)\).

## Tighter factor clusters

Fix \(0<\delta<1/k\). If \(q_k-q_1\le s^\delta\), put \(\beta=1/k+(k-1)\delta<1\). The number of offsets up to \(H\) is
\[
                           O_{k,\delta}(H^\beta/(\log H)^k).
\]
Choose \(q_1\le H^{1/k}\) by the prime number theorem and each of the other \(k-1\) primes in \([q_1,q_1+H^\delta]\). Brun–Titchmarsh gives \(O_\delta(H^\delta/\log H)\) choices in each of those intervals. The marker budget is \(O(H^{1+\beta}/(\log H)^{k-1})\), and hence gives density-one exclusion of qualifying owners through any monotone cutoff
\[
                        o\!\left(n^{1/(1+\beta)}
                                  (\log n)^{k/(1+\beta)}\right).
\]
In particular near-balanced semiprimes give polynomial apertures approaching exponent \(2/3\). The factors can all be large and distinct, without any hypothesis involving the power-free core being smooth.

One may also multiply such a clustered core by an unrestricted perfect power \(u^d\), \(d\ge2\). If \(\beta>1/d\), the same count and aperture still hold: sum the previous count at \(H/u^d\), originally for cores of that size, first for \(u\le H^\varepsilon\), using convergence of \(\sum u^{-d\beta}\). For larger \(u\) remove the logarithmic saving and use that convergence with a power-saving tail \(O(H^{-\varepsilon(d\beta-1)})\). This includes a square factor for all fixed positive diameter exponents in the semiprime case.

## Growing balanced rank

On each dyad freeze \(k=\lfloor\sqrt{\log\log X}\rfloor\), fix \(\Lambda>1\), and put \(H=\sqrt X(\log X/C_0)^{k/2}\) for sufficiently large fixed \(C_0\). All constituents are at most \(\Lambda H^{1/k}\), and their prime pool has size \(P\ll_\Lambda k H^{1/k}/\log H\). The multiset bound \(\binom{P+k-1}{k}\le (e(P+k)/k)^k\) gives \(H(C_\Lambda/\log H)^k\) offsets. Their marker mass divided by \(\log X\) is \(o(X)\), since \(\log H\sim(\log X)/2\) and \(C_0>2C_\Lambda\) can be chosen with fixed slack. For \(s\ge X^{1/3}\), every constituent in the balanced class exceeds each fixed power of \(\log X\); smaller offsets have negligible total marker charge even without this restriction. This is a moving screened class with a superpolylogarithmic enlargement over \(\sqrt X\), not one full interval of permitted offsets.
