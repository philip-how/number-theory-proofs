# Growing prime-power depths near the shifted-factorial endpoint

These exclusions concern high powers, not arbitrary squares. They supplement the [endpoint aperture proof](factorial-endpoint-averaged-prime-aperture.md). Fix a nonzero shift \(c\), use odd indices for \(c=1\), even indices for \(c=-1\), and either parity for \(|c|\ge2\). Use its functions
\[
F(S)=\tfrac14 S^2(\log S-\tfrac32),\qquad F(G_*(n))=\tfrac n2(\log n-1).
\]
All depths and counts below are in terms of the counting parameter \(X\).

**Slowly growing depths.** Suppose \(1\ll e=e_X=o(\sqrt X/\log X)\) is integral. For any fixed \(0\le\kappa<1/4\), at least
\[
(1/8-\kappa/2+o(1))\,e\sqrt X\log X
\]
rows \(n\le X\) of the chosen parity have no prime \(n<p\le n+G_*(n)+\kappa e\log n\) with \(p^e\mid n!+c\). The cutoff improves in scale on the fixed-depth aperture when \(e/X^{1/4}\to\infty\).

**Proportional endpoint scales.** Fix \(\tau>0\), \(g>0\), and suppose \(e_X\ge\tau\sqrt X/\log X\). A lower bound on the number of rows of the chosen parity with no \(p^e\mid n!+c\) at \(n<p\le n+g\sqrt n\) is
\[
\left(\frac12-\frac12\int_0^g
\min\!\left(\frac z2,\frac2\tau(1-(z/g)^2)\right)\,dz-o(1)\right)X.
\tag{1}
\]
At \(g=2\) the bound is positive for every \(\tau>0\), and hence it remains positive for some \(g>2\). It is also positive whenever \(g<3\tau/4\), by bounding the minimum by its second argument.

## The spacing rule

Choose one witness \(p\) for each failed row. If the same \(p\) witnesses \(n<n'\), then \(p^e\mid \prod_{n<j\le n'}j-1\), since \(n!\equiv n'!\equiv-c\bmod p^e\) and \(p\nmid c\) for sufficiently large \(n\). This positive integer is less than \(p^{n'-n}\) because \(n'<p\). Thus \(n'-n>e\). Consequently in \(B\) consecutive same-parity complement buckets, a prime has at most \(2B/e+1\) chosen incidences. This is a spacing bound for each prime separately, not a bound on how many primes can witness two prescribed complement buckets.

## Averaged narrow aperture

Use \(G(n)=G_*(n)+\kappa e\log n\). For an endpoint \(Y\in[X-X/\log^2X,X]\), let \(S=S(Y)\) be the last eligible complement at most \(G(Y)-1\), and let the \(j\)-th bucket mean \(s=S-2j\). A chosen witness charges \(\log p\) to the nonzero marker \(c s!-(-1)^s\) by Wilson's theorem. The total marker budget exceeds the log-row budget at \(Y\) by
\[
(\kappa/2+o(1))e\sqrt X(\log X)^2 .
\]
This follows from \(F'(G_*(Y))\sim \frac12\sqrt X\log X\), \(e\log X=o(\sqrt X)\), and the Stirling error \(O(\sqrt X\log X)\) in the complement budget.

For top buckets up to \(J=O(e\log X)=o(\sqrt X)\), \(G(n)\ge S-2J+1\) implies \(n\sim X\) and \(Y-n\le(2J+2)(1+o(1))\sqrt X\). Thus their available primes lie in an interval of length \((2J+2)(1+o(1))\sqrt X\) with right endpoint \(Y+S(Y)+1\), which increases at least as fast as \(Y\). This length is \(o(X)\), though it need not be \(o(X/\log^2X)\) over the entire stated range of \(e\). To average, take the endpoint interval instead to have length
\[
V=X\max\{(\log X)^{-2},\sqrt{e\log X/\sqrt X}\}.
\]
It is \(o(X)\), at least \(X/\log^2X\), and much longer than the prime aperture. All previous budget estimates hold uniformly for \(Y\in[X-V,X]\). Each fixed prime can belong to the aperture for endpoint measure at most its length, and the containing interval has length \((1+o(1))V\). The classical prime number theorem with error term then gives mean available-prime count at most \((2J+2)(1+o(1))\sqrt X/\log X\).

Put \(J=t e\log X\) and consider blocks of \(B=\lfloor e\sqrt{\log X}\rfloor\) buckets, with the block right edge giving \(t\). By the spacing rule their mean incidence count is at most \((4t+o(1))B\sqrt X\), uniformly for \(t\) bounded above and away from zero. Each bucket's full log capacity is \((1+o(1))\sqrt X\log X\). Integrating the normalized savings over \(0<t<1/4\) gives \(\int_0^{1/4}(1-4t)\,dt=1/8\): to justify the lower limit first start at a positive fixed threshold and then let it decrease to zero. Some endpoint has at least this mean saving, in units \(e\sqrt X(\log X)^2\). Subtract the global budget excess and divide by \(\log X\) to count clean rows. The same rows lie beneath \(X\).

## Wider bands at \(e_X\ge \tau\sqrt X/\log X\)

Fix \(0<\delta<g\) and group the eligible complements ranging from \(\delta\sqrt X\) to \(g\sqrt X\) into nearly equal blocks of \(B=\lfloor\sqrt X/\sqrt{\log X}\rfloor\) buckets. For the smallest complement \(s\sim z\sqrt X\) of a given block, any witness in it has \(n\ge((s+1)/g)^2\), and \(p\le X+g\sqrt X\). By the prime number theorem the prime count for the whole block is at most
\[
(1-(z/g)^2+o(1))X/\log X
\]
uniformly at fixed \(\delta\) (an additive \(o(X/\log X)\) suffices). The spacing rule bounds the chosen incidences by at most \(2B\log X/(\tau\sqrt X)+1\) times that prime count. On the scale \(B\sqrt X\log X\) the charge is therefore at most \(\frac2\tau(1-(z/g)^2)+o(1)\); separately the actual charge is at most the Wilson budget, which gives \(z/2+o(1)\) at the same scale. The factor \(1/2\) in the integral comes from spacing two of the complement indices, so \(B\) buckets cover a normalized interval \(2B/\sqrt X\). Sum the smaller of the two bounds over the blocks. Complements below \(\delta\sqrt X\) have total Wilson capacity \(O(\delta^2 X\log X)\). Any unused terminal partial block costs \(o(X\log X)\). Let \(\delta\downarrow0\), subtract the resulting total charge from the log-row mass \((1/2+o(1))X\log X\), and divide by \(\log X\). This yields (1).

## Either parity

The proportional-endpoint statement (1) holds on either parity as written. The only identically zero markers are \(s=0,c=1\) and \(s=1,c=-1\); all chosen witnesses at such a complement charge at most \(\vartheta(X+2)=O(X)\), which is \(o(X\log X)\). Exclude the zero bucket from the capacity calculation and include this harmless extra charge.

For the slowly growing depth statement, allow either parity by replacing \(G_*\) with the smoothed baseline from [equation (3) in the aperture note](factorial-endpoint-averaged-prime-aperture.md#including-a-parity-with-a-zero-wilson-marker), with \(k=m=1\) and the zero count at the current depth \(e_X\). The smoothed count is \(O(x)\) and its derivative is \(O(1)\) uniformly in \(e_X\) by the same Brun–Titchmarsh argument, so all narrow aperture estimates retain their leading constants. The zero bucket contributes at most its smoothed budget.
