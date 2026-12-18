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

## Power windows

For \(b^n+c\), a prime shared at distance \(h>0\) divides \(b^h-1\) outside a fixed finite set. The log weight of all these primes for \(h\le H\) is at most the log of \(\prod_{d\le H}\Phi_d(b)\). Möbius inversion gives \(\log\Phi_d(b)=\phi(d)\log b+O_b(1)\), with bounded error because \(\sum_{j\ge1}|\log(1-b^{-j})|\) converges. Hence the weight is \((3/\pi^2+o(1))H^2\log b\).

For the joint collection \(b^n+c,b^n-c\), include the primes in \(b^h+1\) as well. This adds only the even \(d\) in \(H<d\le2H\), of totient mass \((3/\pi^2+o(1))H^2\), since \(\sum_{2\mid d,\ d\le x}\phi(d)\sim x^2/\pi^2\). Consequently for \(H\le\alpha\sqrt N\), every row has private exact-once log mass at least \((1-C\alpha^2-o(1))N\log b\), where \(C=3/\pi^2\) for one shift and \(6/\pi^2\) for both opposite shifts. The result is nontrivial for \(C\alpha^2<1\).

Each positive mass conclusion gives independent classes of the entire collection in \(\mathbb Q^\times/(\mathbb Q^\times)^d\), for every \(d\ge2\): at a private prime of any given row, the valuation of a product relation is just the exponent of that row. For a single pure power layer, [Granville's primitive odd-valuation theorem](https://arxiv.org/abs/1212.6306) already gives stronger global independence modulo squares for \(2^n-1\) apart from its stated exceptions (and an analogous consequence for \(2^n+1\) from primitive primes at exponent \(2n\)). The window result here gives short-range independence for general fixed nonzero shifts, and exact valuation one with a log mass bound.

## Telescoping incidence and exact-once matching for factorials

For one fixed shift write \(n_1<\cdots<n_k\le N\) for any selected occurrences of one prime \(p\nmid c\), not necessarily all its occurrences. The first occurrence costs \(\log p\le\log(n_1!+c)\). For each later occurrence the common-prime identity above gives \(\log p\le\log(n_j!/n_{j-1}!)\). Thus
\[
                              k\log p\le\log(N!)+O_c(1).
\]
If all selected occurrences are square divisors, the same argument gives \(2k\log p\le\log(N!)+O_c(1)\). In either case the selected occurrences may omit rows and the intervening ratios telescope.

For a set \(S\) of indices, divide the aggregate log weight of primes \(p>N\) exact-once in the rows \(n!+c\) for \(n\in S\) by \(\log(N!)+O_c(1)\) to get a lower bound on the number of such distinct primes. Primes \(p\le N\) weigh at most \(O(N)\) in any row. The exact-once result therefore gives at least \((1/2-o(1))N\) distinct primes exact-once in at least one row through \(N\), or \((1/4-o(1))N\) if only odd rows are used. The primes in both aggregate bounds can moreover be required to exceed any \(Y=o(N^{3/2}\log N)\), since the [weighted small-prime incidence bound](factorial-large-exact-once-prime-mass.md) gives total small-prime weight \(o(N^2\log N)\) uniformly on dyadic blocks contained in \([\delta N,N]\) for any fixed \(\delta>0\). Apply the double sum there, then let \(\delta\downarrow0\) after taking the lower limit in \(N\). All statements allow discarding finitely many early rows.

For indices in \([N-o(N),N]\), every row contributes \((1-o(1))N\log N\) exact-once weight above \(N\). The telescoping inequality applies to every subset, so the number of prime neighbors of any subset is at least \((1-o(1))\) times its size, with a uniform error factor. Hall's theorem with dummy vertices matches all but \(o(L)\) rows in an \(L\)-row interval of this form to distinct primes above \(N\) with exact valuation 1. The primes need not be private for this larger interval. [Convariance's global matching](https://hexagonmath.org/2612.01395v1) is unconditional and covers almost all indices through \(N\), but does not require exact valuation.

For \(c=-1\) and odd \(n\), keep the primes in the aggregate bound above \(4N\). As in Convariance's reflection argument, \(1,n,p-1-n,p-2\) are four distinct indices with factorial 1 modulo \(p\). Their successive factorial ratios are three consecutive products equal to 1 modulo \(p\). The first product is \(n!\) itself and is **not** 1 modulo \(p^2\), because the selected prime divides \(n!-1\) exactly once. Taking \(N!\le x<(N+1)!\) yields at least \((1/4-o(1))\log x/\log\log x\) primes up to \(x\) with this added depth condition; the earlier tame-only count is larger.
