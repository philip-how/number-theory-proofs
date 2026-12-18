# Nearly full private simple factor mass for the two signs \(a^n\pm1\)

*AI-assisted proof note. Uses the independently checked effective ABC theorem. It matches actual simple prime factors, not all prime factors, and does not prove either fixed-shift squarefreeness direction.*

Fix an integer \(a\ge2\). For a block of positive exponents \(N\le n\le N+H\), take both \(a^n+1\) and \(a^n-1\). A private simple prime of one of these values has valuation exactly one there and does not divide any other value in this entire signed block.

**Uniform theorem.** For every fixed \(\epsilon>0\), if
\[
 H\le N\exp\!\left(-(1+\epsilon)
              \frac{\log_2 N\,\log_3 N}{\log_4 N}\right),
\]
the product of the private simple primes of **each** signed value has logarithm \((1-o(1))n\log a\), uniformly in \(n\) and the sign. In particular every label has its own distinct private simple prime above \((1-o(1))N\log a\), and their valuation vectors retain independent unit pivots modulo any \(\ell\ge2\).

**Mean theorem.** For any \(H=o(N)\), all but \(o(H+1)\) rows have the same mass conclusion simultaneously for both signs, against the full block, not merely against the good rows. Furthermore, for every fixed \(\eta,\theta>0\) there is \(b=b(a,\eta,\theta)>0\) such that in **every** block of width \(bN\), a fraction at least \(1-\theta\) of the rows have, for both signs, private simple primes above \((1-\eta)N\log a\).

These are dependent-base statements; the [private long-block result for independent shifts](dyadic-private-simple-primes-long-blocks.md) uses a different pairwise bound. Here it is important to count the union of shared factors, not to sum a charge over all pairs.

## 1. What can be shared?

Effective ABC gives log simple-factor mass \((1-o(1))n\log a\) in \(a^n\pm1\), uniformly for \(n\) in these blocks. Indeed the log radical deficit is \(o(n)\), and a prime with valuation \(j\ge2\) contributes at most twice its deficit \(j-1\) to the nonsimple mass.

For an odd prime \(p\) dividing one signed value at row \(n\), write \(d=\operatorname{ord}_p(a)\); then \(d\mid2n\). If \(p\) also occurs at another row \(m\ne n\), then \(d\mid 2|m-n|\) and \(d\le2H\). The other sign at the very same row shares only a possible prime 2, which we may discard. A prime of exact order \(d\) divides \(\Phi_d(a)\). In fact \(p\nmid d\) and this follows by the usual cyclotomic factorization. For fixed \(a\),
\[
 \log|\Phi_d(a)|=\varphi(d)\log a+O_a(1)
\]
uniformly, by Möbius inversion on \(a^d-1\) and absolute convergence of \(\sum_{j\ge1}|\log(1-a^{-j})|\). Thus all shared simple primes of a row together have log weight at most
\[
 O_a(1)+\sum_{\substack{d\mid2n\\ d\le2H}}\log|\Phi_d(a)|
 \le 2n\log a\!\sum_{\substack{t\mid2n\\t\ge n/H}}\!\frac1t
                +O_a(\tau(2n)). \tag{1}
\]
Here \(t=2n/d\), and \(\varphi(d)\le d=2n/t\). The last error is \(N^{o(1)}\). If \(H=0\) there are no other rows and only \(p=2\) is discarded.

## 2. Uniform reciprocal-divisor tail

Set \(T=N/H\) and \(L_j=\log_j N\). For \(m\le4N\), fix \(0<\delta<1\) and let \(v=(1-\delta)L_4/L_2\). Rankin's inequality gives
\[
 \sum_{\substack{t\mid m\\t\ge T}} t^{-1}
 \le T^{-v}\prod_{q\mid m}(1-q^{-1+v})^{-1}.
\]
The log Euler product is bounded by \(O(1)+\sum_{q\mid m}q^{-1+v}\), since \(v\to0\) and the squared local terms are absolutely summable. For \(q>\log N\), their count is at most \(\log(4N)/L_2\) and the maximum term is \((\log N)^{-1}\exp(vL_2)\); the total is \(O(L_3^{1-\delta}/L_2)=o(1)\). For \(q\le\log N\), Mertens gives \(\sum1/q=L_3+O(1)\). The extra charge from \(q^v\) is bounded by
\[
 v e^{vL_2}\sum_{q\le\log N}\frac{\log q}{q}
       \ll L_4 L_3^{1-\delta}=o(L_3),
\]
using \(e^u-1\le ue^u\) and prime Mertens. Thus the stated product has log at most \(L_3+o(L_3)\), uniformly in \(m\). When \(\log T\ge(1+\epsilon)L_2L_3/L_4\), choose \(\delta\) such that \((1-\delta)(1+\epsilon)>1\). Then the tail is \(o(1)\), uniformly. In (1) take \(m=2n\), yielding shared mass \(o(n)\), and subtract from the already known simple mass.

## 3. Mean reciprocal-divisor tail

The bound \(\#\{N\le n\le N+H:t\mid2n\}\le 2H/t+1\) is uniform. Averaging the sum in (1) and weakening \(t\ge n/H\) to \(t\ge N/H\) yields
\[
 \frac1{H+1}\sum_{N\le n\le N+H}
       \sum_{\substack{t\mid2n\\t\ge n/H}}\frac1t
 \ll \frac{H}{N}+\frac{\log N}{H+1}.
\]
This is \(o(1)\) when \(H=o(N)\) and \(H\gg(\log N)^2\). The uniform theorem already covers smaller widths. Markov's inequality yields the almost-all mass statement for both signs at once, since (1) bounds either sign at each row. For \(H=bN\) use Markov at a fixed small threshold chosen in terms of \(\eta\), and choose \(b\) sufficiently small in terms of \(\eta,\theta\). In each case prime number theory bounds the log weight of primes up to the asserted cutoff, leaving a larger private simple coordinate for every good label. Such a prime is automatically distinct from those for all other good labels, since privacy is against the entire block.

An existing [simple primitive prime theorem](integer-cyclotomic-simple-primitive-primes.md) concerns a potentially much larger individual prime from the top order layer. The point here is near-full logarithmic mass of factors private over long blocks, including the simultaneous signs and without requiring the factors to be in the top layer. That mass still does not control a sparse additional squared prime.

## Sharpness of the uniform divisor-tail estimate

This is a limit of the proof technique, not a counterexample to actual prime privacy at longer widths. For fixed \(0<\epsilon<1\), take \(m=\prod_{q\le y}q\) and \(T=\exp((1-\epsilon)\log y\log_2 y/\log_3 y)\). Fix \(1-\epsilon<\alpha<1\) and take \(k=\lceil\log T/(\alpha\log y)\rceil\) primes from \((y^\alpha,y]\), then multiply them by any divisor composed of primes at most \(y^\alpha\). Their products exceed \(T\). The sum of reciprocals of the high primes tends to \(-\log\alpha>0\), and each individual weight is at most \(y^{-\alpha}\). Summing over ordered selections with no repeats and dividing by \(k!\) gives reciprocal weight at least \(c_\alpha^k/k!\) for the high part. The low-prime Euler product contributes \(\gg\log y\). Stirling's formula therefore bounds the tail below by
\[
 \exp\left(\bigl(1-(1-\epsilon)/\alpha+o(1)\bigr)\log_2 y\right)\longrightarrow\infty.
\]
Since \(\log m\sim y\), this matches the leading constant in the uniform Rankin argument. It does not assert that any of these divisors are orders of actual shared prime factors.
