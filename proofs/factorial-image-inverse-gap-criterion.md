# Inverse-gap collision criteria for factorial image divergence

*AI-assisted proof note, 22 December 2026.* This gives sufficient conditions for divergence of the actual factorial-image series. It does not prove that any of these conditions holds.

Let \(m_p=|\{n!\bmod p^e:1\le n<p\}|\), where \(e=1\) or \(2\). For fixed \(a\ge0\), define
\[
 W_{a,p}=\sum_{\substack{1\le i<j<p\\i!\equiv j!\bmod p^e}}
       \frac{(1+\log(p/(j-i)))^a}{j-i}.
\]
This is an energy of the actual equal-residue pairs, weighted by their row separation. We prove
\[
 W_{a,p}\gg_a \frac{p}{m_p}
   \bigl(\log(2+p/m_p)\bigr)^{a+1}-O_a(1).
\tag{1}
\]
Consequently on any set of primes with \(W_{a,p}\le M\), \(M\ge1\),
\[
 m_p/p\gg_a\frac{\bigl(\log(2+M)\bigr)^{a+1}}{1+M}.
\tag{2}
\]

## Fibre inequality

On \(0<h\le p\), the function \(h^{-1}(1+\log(p/h))^a\) is decreasing and convex. Indeed putting \(u=1+\log(p/h)\ge1\), its derivative is \(-h^{-2}(u^a+a u^{a-1})\) and its second derivative is
\[
 h^{-3}u^{a-2}(2u^2+3au+a(a-1))>0.
\]
For \(a=0\) this is just the reciprocal function.

A fibre of size \(k\) has ordered row positions \(x_1<\cdots<x_k\). For each \(r\le k/2\), the \(k-r\) distances \(x_{i+r}-x_i\) have total length at most \(rp\), since each elementary interval between consecutive positions occurs in at most \(r\) such distances. Decreasing convexity and Jensen's inequality bound the sum of their weights below by
\[
 \frac{(k-r)^2}{rp}
 \left(1+\log\frac{k-r}{r}\right)^a
 \ge \frac{k^2}{4rp}\left(1+\log\frac{k}{2r}\right)^a .
\]
Sum over integers \(1\le r\le k/2\). The harmonic integral gives a total \(\gg_a k^2(\log k)^{a+1}/p\) for \(k\ge2\); the single term at \(r=1\) handles small \(k\), and the bound is zero for \(k=1\).

For \(b=a+1\ge1\), the function \(t^2(\log t)^b\) is convex on \(t\ge1\), as follows by differentiation on \(t>1\) and continuity at 1. Jensen over the \(m_p\) fibres, which have total size \(N=p-1\), now gives
\[
 W_{a,p}\gg_a\frac{N^2}{pm_p}(\log(N/m_p))^{a+1}.
\]
This implies (1) by \(N/p\ge1/2\), absorbing the bounded range \(p/m_p<4\) into the additive constant. For (2), invert the increasing function \(t(\log t)^{a+1}\) for \(t\ge1\): when \(M\) is large its admissible arguments are \(O_a(M/(\log M)^{a+1})\). Bounded \(M\) is covered by adjusting the constant.

## Sufficient mean estimates

Suppose the ordinary arithmetic mean of \(W_{a,p}\) over primes in \([X,2X]\) is at most \(M(X)\ge1\). Markov's inequality gives at least half the primes with \(W_{a,p}\le2M(X)\), so (2) and the prime number theorem imply
\[
 \sum_{X\le p<2X}\frac{m_p}{p^2}
 \gg_a \frac{(\log(2+M(X)))^{a+1}}{(1+M(X))\log X}.
\tag{3}
\]
For example, divergence of \(\sum_p m_p/p^2\) would follow if
\[
 M(X)\ll \log\log X\,(\log\log\log X)^B,\qquad B\le a+2
\]
uniformly for sufficiently large \(X\). This follows by summing (3) over \(X=2^j\) and using a larger upper bound of the indicated form in (2), which yields a lower bound proportional to \(1/[j\log j(\log\log j)^{B-a-1}]\).

There is a cumulative version, which avoids control of every ordinary prime dyad. Put
\[
 T(X)=\sum_{p\le X}1/p,\qquad E_a(X)=\sum_{p\le X}W_{a,p}/p .
\]
Then divergence follows already under the hypothesis
\[
 E_a(X)\ll T(X)^2\,(\log T(X))^{a+2}\log\log T(X).
\tag{4}
\]
Partition the primes by \(2^k<T(p)\le2^{k+1}\). Their harmonic mass is \(2^k+O(1)\), since \(T\) diverges and its jumps are bounded. By (4) the block's weighted \(W\)-sum is at most \(O(2^{2k} k^{a+2}\log k)\); its weighted mean is thus at most \(M_k\ll2^k k^{a+2}\log k\). At least half the harmonic mass satisfies \(W_{a,p}\le2M_k\). Apply (2) with the displayed upper bound, multiply by the block harmonic mass and sum. The block contribution is \(\gg_a1/(k\log k)\), proving divergence.

## Remaining obstacle

No known estimate in this note supplies the hypothesized means. For fixed separation \(h\), equal factorial residues imply \(\prod_{j=1}^h(i+j)-1\equiv0\bmod p\), a nonzero polynomial of degree \(h\). This gives at most \(h\) collision starts at a given gap and only \(W_{a,p}\ll_a p\), far larger than required. Counting square-dividing primes by the logarithm of this integer product minus one, for each pair, also fails: at prime height \(X\) the reciprocal gap weight cancels the height's gap factor and yields only a total \(O(X^2)\) when \(a=0\). Short-gap exclusions alone cannot imply a nearly linear image size, since preventing short repeats only forces the number of colours to exceed the repeat-gap length.

Increasing \(a\) improves the logarithmic exponent in the sufficient criteria but simultaneously increases the weights on short gaps; it is not an assertion of an easier arithmetic estimate. Neither the actual series for \(e=1,2\), nor squarefree infinitude for any fixed translate, is settled.

## Finite deterministic sample

The [reproducible check](../checks/factorial-image-gap-sample.cjs) takes all primes in a dyad if at most 128, otherwise 128 evenly spaced by index, from \(2^8\le p<2^{17}\). It computes all \(p-1\) factorial residues at both depths by exact modular arithmetic. The 1,014 sampled primes account for 24,946,772 physical rows; independent BigInt computation matched all image sizes, square-depth pair counts, and inverse-gap sums. The inverse-gap sums in the table are for \(a=0\) and are rounded floating-point summaries.

| Prime interval | Sampled primes | Mean \(m_1/(p-1)\) | Mean \(m_2/(p-1)\) | Mean \(W_{0,p}\), depth 1 | Mean \(W_{0,p}\), depth 2 | Mean collision pairs, depth 2 |
|---|---:|---:|---:|---:|---:|---:|
| 256–512 | 43 | .633240 | .998249 | 4.357 | .010958 | .6744 |
| 512–1024 | 75 | .631968 | .999180 | 5.127 | .004895 | .6000 |
| 1024–2048 | 128 | .634090 | .999664 | 5.930 | .002278 | .4922 |
| 2048–4096 | 128 | .631607 | .999820 | 6.541 | .001176 | .5156 |
| 4096–8192 | 128 | .632547 | .999922 | 7.371 | .000805 | .4531 |
| 8192–16384 | 128 | .632182 | .999963 | 7.913 | .000306 | .4453 |
| 16384–32768 | 128 | .632267 | .999982 | 8.709 | .000218 | .4453 |
| 32768–65536 | 128 | .632024 | .999989 | 9.436 | .000123 | .5313 |
| 65536–131072 | 128 | .632008 | .999995 | 10.196 | .000106 | .4922 |

The exact distribution of square-depth collision counts in this sample is 618 primes with no pair, 302 with one, 79 with two, 14 with three, and one with four. The total collision-pair count and total image deficit are both 506, so none of these sampled primes has a residue fibre of size three or greater.

For comparison, under an **independent uniform unit-residue model**, the predicted ordinary image fraction tends to \(1-e^{-1}\approx0.632121\); the square-depth collision count has mean \((p-2)/(2p)\) and limiting Poisson parameter \(1/2\). The latter model predicts \(W_{0,p}\) of order \(\log p/p\) in expectation at square depth, since each pair collides with probability \(1/[p(p-1)]\). The sample is numerically consistent with these predictions. It is a finite deterministic calculation, not a proof of a random model or a bound on future primes. In particular the much smaller sampled square-depth energy does not establish the mean or cumulative hypotheses above.
