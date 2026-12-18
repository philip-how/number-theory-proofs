# Private exact-once primes in short windows of shifted factorials and powers

*AI-assisted proof note. The exact-once mass below uses the checked December 2026 effective abc theorem. None of the statements excludes an additional prime-square divisor in an individual row.*

Call a prime **private** to a row in a specified collection if it divides that row and no other row in the collection. We will account only for primes that also divide their row to exact exponent 1.

## Exact-once mass

Let \(F(n)=n!+c\) or \(b^n+c\), with \(c\ne0\) and integer \(b>1\) fixed. For large \(n\), divide the corresponding sum or difference by the gcd of its two summands, which divides \(|c|\), and apply the [checked effective abc theorem](https://math.mit.edu/~drew/abc/#effectiveabc). The log radical of the original factorial is \(O(n)\), and that of the power is \(O_b(1)\); the shift has bounded log radical. Therefore
\[
                 \log\operatorname{rad}F(n)=(1-o(1))\log F(n).
\]
The theorem used here is the positive coprime triple statement \(\log\operatorname{rad}(u v (u+v))>(1-\eta)\log(u+v)\) for every fixed \(0<\eta<1/2\) beyond its threshold. If \(R_1(n)=\prod_{p\parallel F(n)}p\), then
\(\log(F(n)/R_1(n))\le2\log(F(n)/\operatorname{rad}F(n))\). Thus the exact-once primes carry \((1-o(1))\log F(n)\). All estimates are uniform over any fixed finite menu of shifts and indices tending to infinity.

## Factorial windows

Consider the rows of \(n!+c\) for \(N\le n\le N+H\), or all rows from a fixed menu \(C\) of \(s\) distinct nonzero shifts on that interval. If \(n<m\), a shared prime outside the factors of the shifts divides
\[
                             c_n(m!/n!)-c_m.
\]
Here \(c_n\) and \(c_m\) are the shifts of the two selected rows. This is nonzero for sufficiently large \(N\), and its log absolute value is at most \((m-n)\log(N+H)+O_C(1)\). At the same index the relevant primes divide a nonzero fixed shift difference. This shared-prime elimination also underlies [Luca and Shparlinski's work on shifted factorials](https://doi.org/10.1112/S0024609305004923).

Fix a row with index at distances \(a,b'\) from the endpoints, \(a+b'=H\). The log weight of all its nonprivate primes is at most
\[
 s\left(\frac{a(a+1)+b'(b'+1)}2\right)\log(N+H)+O_C(H+1),
\]
including fixed primes in the error. Therefore if \(H\le\alpha\sqrt N\) with \(\alpha<\sqrt{2/s}\), every row has private exact-once prime factors of aggregate log weight at least
\[
                       (1-s\alpha^2/2-o(1))N\log N.
\]
If the collection uses only prime indices, the window can be widened to \(H\le\alpha\sqrt{N\log N}\) with \(\alpha<1/\sqrt{2s}\). To see this, apply the uniform Brun–Titchmarsh bound to suffixes of one side of length \(L\). Integrating the count of primes at distance at least \(t\) gives at most \((1+o(1))L^2/\log L\) in total distance on that side, since \(\int_2^L 2u/\log u\,du\sim L^2/\log L\). At sides shorter than \(\sqrt{N\log N}/\log N\) use the trivial quadratic bound, which contributes \(o(N)\) after multiplying by \(\log(N+H)\). On longer sides \(\log L=(1/2+o(1))\log N\) uniformly, so nonprivate log weight is at most \((2+o(1))s H^2+o(N\log N)\). The private exact-once mass is at least \((1-2s\alpha^2-o(1))N\log N\) for every prime row present. This asserts no lower bound on the number of prime indices in an individual window.

If only independence is needed, the prime-index constant can approach \(1/\sqrt{s}\), rather than \(1/\sqrt{2s}\). Follow the median-label argument from the earlier factorial note. Sort just the active labels in a proposed relation, take any median, and pair the \(j\)-th smallest label with the \(j\)-th largest up to the middle. The sum of distances from the median equals the sum of the paired differences. At a position \(t\) in the window \([0,H]\), at most the smaller of the numbers of labels on the two sides can have pairs straddling \(t\). By the same uniform short-interval upper bound, this is at most \((2+o(1))s\min(t,H-t)/\log H\) away from endpoint strips of length \(H/\log N\); the strips are negligible by the trivial bound. Integration gives total median distance at most \((1+o(1))sH^2/(2\log H)\). Multiplication by \(\log(N+H)\) gives shared-prime log weight at most \((1+o(1))sH^2\) in the window \(H\asymp\sqrt{N\log N}\). For \(H< (1/\sqrt{s}-\varepsilon)\sqrt{N\log N}\), this is strictly smaller than the exact-once mass, and some prime is private relative to the active support. Its valuation rules out a power relation. Whole-window privacy for each row still uses the smaller constant.

## Power windows

For \(b^n+c\), a prime shared at distance \(h>0\) divides \(b^h-1\) outside a fixed finite set. The log weight of all these primes for \(h\le H\) is at most the log of \(\prod_{d\le H}\Phi_d(b)\). Möbius inversion gives \(\log\Phi_d(b)=\phi(d)\log b+O_b(1)\), with bounded error because \(\sum_{j\ge1}|\log(1-b^{-j})|\) converges. Hence the weight is \((3/\pi^2+o(1))H^2\log b\).

For the joint collection \(b^n+c,b^n-c\), include the primes in \(b^h+1\) as well. This adds only the even \(d\) in \(H<d\le2H\), of totient mass \((3/\pi^2+o(1))H^2\), since \(\sum_{2\mid d,\ d\le x}\phi(d)\sim x^2/\pi^2\). Consequently for \(H\le\alpha\sqrt N\), every row has private exact-once log mass at least \((1-C\alpha^2-o(1))N\log b\), where \(C=3/\pi^2\) for one shift and \(6/\pi^2\) for both opposite shifts. The result is nontrivial for \(C\alpha^2<1\).

The fixed-menu integer factorial case agrees with the [earlier actual-bases note](factorial-actual-valuation-bases.md). Each positive mass conclusion gives independent classes of the entire collection in \(\mathbb Q^\times/(\mathbb Q^\times)^d\), for every \(d\ge2\): at a private prime of any given row, the valuation of a product relation is just the exponent of that row. For a single pure power layer, [Granville's primitive odd-valuation theorem](https://arxiv.org/abs/1212.6306) already gives stronger global independence modulo squares for \(2^n-1\) apart from its stated exceptions (and an analogous consequence for \(2^n+1\) from primitive primes at exponent \(2n\)). The window result here gives short-range independence for general fixed nonzero shifts, and exact valuation one with a log mass bound.

## Telescoping incidence and exact-once matching for factorials

For one fixed shift write \(n_1<\cdots<n_k\le N\) for any selected occurrences of one prime \(p\nmid c\), not necessarily all its occurrences. The first occurrence costs \(\log p\le\log(n_1!+c)\). For each later occurrence the common-prime identity above gives \(\log p\le\log(n_j!/n_{j-1}!)\). Thus
\[
                              k\log p\le\log(N!)+O_c(1).
\]
If all selected occurrences are square divisors, the same argument gives \(2k\log p\le\log(N!)+O_c(1)\). In either case the selected occurrences may omit rows and the intervening ratios telescope.

For a set \(S\) of indices, divide the aggregate log weight of primes \(p>N\) exact-once in the rows \(n!+c\) for \(n\in S\) by \(\log(N!)+O_c(1)\) to get a lower bound on the number of such distinct primes. Primes \(p\le N\) weigh at most \(O(N)\) in any row. The exact-once result therefore gives at least \((1/2-o(1))N\) distinct primes exact-once in at least one row through \(N\), or \((1/4-o(1))N\) if only odd rows are used. The primes in both aggregate bounds can moreover be required to exceed any \(Y=o(N^{3/2}\log N)\), since the [weighted small-prime incidence bound](factorial-large-exact-once-prime-mass.md) gives total small-prime weight \(o(N^2\log N)\) uniformly on dyadic blocks contained in \([\delta N,N]\) for any fixed \(\delta>0\). Apply the double sum there, then let \(\delta\downarrow0\) after taking the lower limit in \(N\). All statements allow discarding finitely many early rows.

For indices in \([N-o(N),N]\), every row contributes \((1-o(1))N\log N\) exact-once weight above \(N\). The telescoping inequality applies to every subset, so the number of prime neighbors of any subset is at least \((1-o(1))\) times its size, with a uniform error factor. Hall's theorem with dummy vertices matches all but \(o(L)\) rows in an \(L\)-row interval of this form to distinct primes above \(N\) with exact valuation 1. The primes need not be private for this larger interval. [Convariance's global matching](https://hexagonmath.org/2612.01395v1) is unconditional and covers almost all indices through \(N\), but does not require exact valuation.

For \(c=-1\) and odd \(n\), keep the primes in the aggregate bound above \(4N\). As in Convariance's reflection argument, \(1,n,p-1-n,p-2\) are four distinct indices with factorial 1 modulo \(p\). Their successive factorial ratios are three consecutive products equal to 1 modulo \(p\). The first product is \(n!\) itself and is **not** 1 modulo \(p^2\), because the selected prime divides \(n!-1\) exactly once. Taking \(N!\le x<(N+1)!\) yields at least \((1/4-o(1))\log x/\log\log x\) primes up to \(x\) with this added depth condition; the earlier tame-only count is larger.


## An unconditional comparison: normalized factorial power classes

The preceding factorial private-prime bound for integer-index windows recovers the corresponding fixed-menu result in the [earlier actual-bases note](factorial-actual-valuation-bases.md). A separate argument, adapting the [short exponential-block truncation](exponential-shift-squareclass-independence.md), makes no use of abc and concerns the **normalized** factorial ratios \(1+c/n!\). The latter distinction is essential. For example, the normalized families were used for ordinary multiplicative relations in the [global prime-matching paper](https://hexagonmath.org/2612.01395v1); the statement here concerns relations modulo powers. For (d=2) on integer-index blocks, the same constant is already obtained in the [earlier normalized factorial result](factorial-short-block-squareclass-independence.md), which also treats growing menus at smaller constants for higher powers. Here the transfer argument gives the fixed-menu constants for all (d) and the larger prime-index windows.

Fix an integer \(d\ge2\) and \(s\) distinct nonzero shifts. For every fixed \(\delta>0\), take a collection of at most \(L\) labels in \([N,N+H]\) with
\[
            H=o(N),\qquad \bigl((1-1/d)L+O_{d,C}(1)\bigr)H\le (1-\delta)N,
\]
where the bounded constant in the criterion may be chosen in terms of the fixed data. Then the normalized ratios have no product relation modulo rational \(d\)-th powers. In particular the interval constant may approach \(\sqrt{2/s}\) at scale \(\sqrt N\). With only prime indices it may approach \(1/\sqrt{2s}\) at scale \(\sqrt{N\log N}\), by the uniform short-interval prime upper bound.

To prove this, reduce proposed exponents modulo \(d\), discard zero exponents, and write \(a_{n,c}\in\{1,\dots,d-1\}\) for the remaining ones. Replacing every positive exponent by its complement \(d-a_{n,c}\) preserves a relation, by inversion modulo powers. Choose the version with \(\sum a_{n,c}/d\le L/2\). Put \(M=N+H\) and
\[
                    F(z)=\prod_{(n,c)}(1+cz/n!)^{a_{n,c}/d}.
\]
Choose the Taylor branch near zero with \(F(0)=1\). A purported relation makes \(F(1)\) rational with denominator dividing \((M!)^{\lceil\sum a_{n,c}/d\rceil}\). There is a fixed integer \(D_d\) such that the degree-\(h\) Taylor sum has denominator dividing \((D_d M!)^h\). In fact \(\binom{a/d}{j}\) is integral at primes not dividing \(d\) by continuity of the binomial polynomial on those \(p\)-adic integers; at primes dividing \(d\), its denominator valuation is at most \(jv_p(d)+v_p(j!)\). Taking \(D_d=d\prod_{p\mid d}p\) suffices. On the circle of radius \(N!/(2\max|c|)\) the sum of the moduli of \(cz/n!\) over all available labels is bounded in terms of the fixed menu, by the rapidly decreasing factorial ratios. Thus \(F\) is uniformly bounded there. After multiplying by the common denominator, the error of truncation at \(h\) is at most
\[
    \exp\!\bigl(h(\log(M!)-\log(N!))-\log(N!)+O_{d,C}(h+1)\bigr).
\]
It is less than one for \(h=\lceil\sum a_{n,c}/d\rceil+O_{d,C}(1)\) in the stated regime (for \(H=0\) the bounded number of shifts makes this immediate). Hence the corresponding Taylor sums equal \(F(1)\) exactly.

Take consecutive truncation degrees immediately before and at a sufficiently large even \(h=\lceil\sum a_{n,c}/d\rceil+O_{d,C}(1)\). Their equality would make the even coefficient zero. Scale \(z\) by the reciprocal of the largest \(|c|/n!\) used. At that magnitude there is at most one factor of each sign, because factorial ratios between distinct indices eventually exceed all fixed ratios of shifts. The remaining product is uniformly analytic in a disk of radius \(>1\), and is positive and bounded away from zero at \(1,-1\). The uniform bounds follow from the fixed gap from the next ratio at the same index and the factorial decay at later indices. At each singular point \(1\) or \(-1\) the scaled function has leading form \(G_\pm(1\mp z)^\gamma\), with \(G_\pm>0\) uniformly bounded away from zero and \(\gamma\in\{1/d,\ldots,(d-1)/d\}\); its next term is of order one power higher. The [coefficient transfer theorem](https://algo.inria.fr/flajolet/Publications/FlOd90b.pdf) gives each leading contribution with sign determined by \(1/\Gamma(-\gamma)<0\) at even degrees, and all errors are smaller by a factor \(O(1/h)\) relative to the largest contribution, uniformly by the disk bounds. Thus the even coefficient cannot vanish for large enough \(h\), a contradiction.

For a fixed menu with a reference shift \(c_0\), this also proves unconditional independence of the *actual* same-index ratios \((n!+c)/(n!+c_0)\), taking one for each \(c\ne c_0\) at each index. In each such ratio the normalizing factorial cancels; a nontrivial relation among these ratios would give a nontrivial relation among the normalized labels. It does not prove independence of a single actual integer per row, since its factorial denominator may affect the power class.

## Larger private power windows in rank two

When \(a,|c|\) are multiplicatively independent, one can sharpen the power-window bound for \(a^n+c\), and also jointly for \(a^n\pm c\). If a prime shared by two labels with different indices belongs to a window of width \(H\), then \(\operatorname{ord}_p(a)\le2H\); for opposite signs use \(a^{|n-m|}\equiv-1\bmod p\). The two coefficient primes and the fixed primes dividing \(2ac\) are harmless. Compatibility with either sign forces \(|\langle a,c\rangle\bmod p|\le2\operatorname{ord}_p(a)\). The rank-two height bound from the [large exact-once factor note](large-valuation-one-shifted-power-primes.md) therefore bounds the log weight of **all possible shared primes** by \(O_{a,c}(H^{3/2})\). In particular for \(H=o(N^{2/3})\), every row in such a window beginning at \(N\) retains \((1-o(1))n\log a\) exact-once weight on primes private even to the two-sign collection. This strengthens the pointwise square-root window in the independent case.

For an interval of \(H+1\le N+1\) indices in \([N,2N]\), the total nonprivate incidence weight (counting every occurrence of a shared prime) is also \(O_{a,c}(H^{3/2}+H+1)\). For each compatible shared prime the two arithmetic progressions give at most \(2(1+(H+1)/\operatorname{ord}_p(a))\) occurrences; sum with the rank-two height estimate restricted to orders \(\le2H\). Thus the whole exact-once log mass, apart from \(o(N(H+1))\), is carried by private primes uniformly over complete intervals, even for some windows wider than the pointwise one. This gives aggregate privacy, not exclusion of further square factors.
