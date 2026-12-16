# Fixed-shift factorial prime divisors in reflected gap windows

*AI-assisted proof note, December 2026. No priority claim.*

Fix a nonzero integer \(c\). For any fixed \(C>0\),
\[
 \#\{n\le X:\exists p,\ n<p\le n+C\sqrt n,\ p\mid n!+c\}
 \le (C^2/4+o(1))X .
\]
In particular any fixed \(C<2\) leaves a positive lower density of rows with no actual prime, hence no prime square, in this window. For \(c=1\) the classical almost-all result at \(o(\sqrt n)\) is due to [Erdős and Stewart](https://www.renyi.hu/~p_erdos/1976-27.pdf); the [earlier boundary-band note](factorial-reflected-boundary-bands.md) also records the integer-row boundary coefficient. We include it for context and extend the marker count to prime parameters and sparse reflected gaps. Sparse shapes of the gap allow larger windows, even close to linear, as below. No unrestricted larger-prime exclusion is claimed.

## The fixed-reflection bound

For \(p>n\) put \(m=p-1-n\). Wilson gives \(n!m!\equiv(-1)^{m+1}\bmod p\). Thus an actual divisor forces
\[
 p\mid c\,m!-(-1)^m .
\]
The marker is zero only for \(m=0,c=1\) or \(m=1,c=-1\). These cases contribute \(O(X/\log X)\) integer rows, by primality of \(p=n+m+1\). For a fixed nonzero marker, each possible \(p\) fixes \(n\). Since \(p\ge m+1\) and the marker has log size at most \(m\log m+O_c(1)\) for \(m\ge1\), any such \(m\) costs \(O_c(1+m)\) rows.

To get the displayed coefficient, discard \(n\le X/\log X\). Then each eligible \(p\) costs at least \((1-o(1))\log X\) in the log of its nonzero marker. Summing \(m\log m+O_c(1)\) over \(m\le C\sqrt X\) gives \((C^2/4+o(1))X\log X\). This proves the bound. For prime \(n\), the same calculation uses only odd \(m\) (apart from the finite \(n=2\) case). At width \(C\sqrt{n/\log n}\) it gives relative upper density \(C^2/8\) among prime \(n\). The zero-marker case \(m=1\) is negligible here by the two-linear-form upper sieve for \(n,n+2\); \(m=0\) is impossible for odd prime \(n\).

## Sparse reflected gaps

Always retain \(m=p-1-n\), rather than \(p-n\).

* **Polynomial gaps.** Suppose \(m=g(j)\) for one fixed degree-\(k\) integral polynomial with positive leading coefficient \(a\), \(k\ge2\), and \(j\) a positive integer. For every \(\alpha<k/(k+1)\), almost every \(n\) has no such actual prime divisor with \(m\le n^\alpha\). At the boundary \(m\le C n^{k/(k+1)}\), the upper density is at most \(k a^{-1/k} C^{1+1/k}/(k+1)^2\). For the first statement use \(\sum_{g(j)\le H}g(j)\ll_g H^{1+1/k}\); for the boundary, discard the same short initial interval and use \(\sum_{0<g(j)\le H}g(j)\sim a^{-1/k}H^{1+1/k}/(k+1)\) and \(\log m\le (k/(k+1))\log X+O(1)\). Thus squares in the gap parameter reach exponent \(2/3\), cubes \(3/4\), with no claim on gaps of other shapes.
* **Prime gaps in the reflected parameter.** Restrict \(m\) itself to be prime. At width \(m\le C\sqrt{n\log n}\) the upper density on integer rows is at most \(C^2/2\). After the same deletion, apply \(\sum_{m\le H,\ m\ {\rm prime}}m\sim H^2/(2\log H)\) and \(\log m\le(1/2+o(1))\log X\) with \(H=C\sqrt{X\log X}\).
* **Smooth gaps.** Fix \(K>0\) and require every prime factor of \(m>1\) to be at most \((\log n)^K\). For \(K\le1\), almost every row has no such prime divisor with \(m\le n^\alpha\) for any fixed \(\alpha<1\). For \(K>1\), the same holds for every \(\alpha<1/(2-1/K)\). Indeed with \(y=(\log X)^K\), \(H=X^\alpha\), and \(\max(0,1-1/K)<\sigma<1\), the elementary Rankin bound gives
  \[
    \#\{m\le H:P^+(m)\le y\}
       \le H^\sigma\prod_{q\le y}(1-q^{-\sigma})^{-1}
       =H^\sigma X^{o(1)}.
  \]
  Multiply by the \(O_c(H)\) marker budget per gap and choose \(\sigma\) with \(\alpha(1+\sigma)<1\). This gives a power-saving exceptional count (apart from the separate zero markers).
* **Fixed prime support.** If every prime factor of \(m>1\) is in a fixed set of \(k\ge1\) primes, the total marker budget through \(m\le H\) is \(O(H(1+\log H)^{k-1})\). Fix the exponents of \(k-1\) primes and sum the geometric series over the remaining exponent to obtain it. Hence for any \(\varepsilon>0\) almost every row avoids all these actual primes through \(m\le n/(\log n)^{k-1+\varepsilon}\).

All statements can exclude prime squares by excluding the underlying prime. They leave general single square contacts at unrestricted gaps open.
