# Rare dyadic ranks with bounded odd prime support under GRH

AI-assisted research, 27 December 2026. This is a conditional counting theorem about the native order of 2, not an exclusion of square divisors of a fixed shifted-power sequence. It uses the explicit GRH Chebotarev estimate in Murata–Pomerance (2004), [Lemma 4](https://math.dartmouth.edu/~carlp/PDF/murata4.pdf).

## 1. Statement

Let \(d(q)=\operatorname{ord}_q(2)\) for odd primes \(q\), and let \(\omega_o(d)\) count the distinct odd prime divisors of \(d\), without multiplicity. Assume GRH for the Dedekind zeta functions of the Kummer-cyclotomic fields \(\mathbb Q(\zeta_n,2^{1/m})\), \(m\mid n\). Then for each fixed \(k\ge1\),
\[
 \#\{q\le X:\omega_o(d(q))\le k\}
 \ll_k \frac{X(1+\log\log X)^{k-1}}{(\log X)^2}.
\]
In particular all orders \(2^a r^b\), with \(a\ge0,b\ge1\) and \(r\) any odd prime, taken along with all two-power orders, occur at only \(O(X/\log^2X)\) primes \(q\le X\). No restriction is made on \(a,b\), on the residual index, or on whether \(q\) is ordinary or Wieferich. The distinction between counting native prime divisors and counting their exponents is important: this is a global prime-height count, not a squarefree-row result.

The proof uses a largest-small-divisor device on the residual index and an upper-bound sieve permitting at most \(k-1\) small odd prime factors of the order. The number of those exceptions is \(k-1\), rather than \(k\), because orders supported entirely on sufficiently small primes can be discarded by a separate elementary argument.

## 2. Uniform splitting counts

Work in \(X<q\le2X\), set \(z=X^\sigma\), where \(\sigma=1/(100(k+3))\), and let \(i(q)=(q-1)/d(q)\). If \(m\mid n\), the splitting condition in \(L_{m,n}=\mathbb Q(\zeta_n,2^{1/m})\) is exactly \(n\mid q-1\) and \(m\mid i(q)\), away from primes dividing \(2n\). In all applications \(n<X\), so the prime of interest is unramified. The degree \(D_{m,n}\) is \(m\varphi(n)\), divided by 2 precisely when \(m\) is even and \(8\mid n\), by the standard Kummer degree formula for base 2 (e.g. Moree–Stevenhagen (2000), §3, Eq. (3.1)). In particular, if \(e\) is squarefree and coprime to \(2n\), then \(D_{m,ne}=D_{m,n}\varphi(e)\).

Murata–Pomerance Lemma 4 (at the two endpoints) gives, with \(\mathcal L=\operatorname{li}(2X)-\operatorname{li}(X)\),
\[
 \#\{X<q\le2X:n\mid q-1,\ m\mid i(q)\}
 =\frac{\mathcal L}{D_{m,n}}
 +O(\sqrt X\log(2X)+mn\log(2n)).
 \tag{1}
\]
The implicit constant is absolute, and \(\mathcal L\asymp X/\log X\). This is the sole analytic hypothesis used below.

## 3. Large small divisors of the residual index

For every prime \(q\), let \(m=m(q)\) be the largest divisor of \(i(q)\) with \(m\le z^2\) (at least 1). The primes with \(m>z\) are bounded by summing (1) with \(n=m\) over integers \(z<m\le z^2\). Since \(\varphi(m)\gg m^{3/4}\) (directly from the Euler product, as the finitely many exceptional primes can be absorbed in a constant),
\[
 \sum_{m>z}\frac1{m\varphi(m)}\ll z^{-3/4}.
\]
The total error in this count is \(O(z^2\sqrt X\log X+z^6\log X)\). Consequently these primes are \(O_k(X^{1-c_k})\) for some \(c_k>0\), which is negligible for the claimed estimate.

For every remaining \(q\), we have \(m\le z\). If an odd prime \(\ell\le z\) does not divide \(m\), then it cannot divide \(i(q)\): otherwise \(m\ell\) would be a larger divisor of \(i(q)\) still at most \(z^2\). In particular each such \(\ell\mid q-1\) divides \(d(q)\).

## 4. Orders with no large odd prime

For primes of interest \(\omega_o(d(q))\le k\). We first discard all those with no odd prime divisor of \(d(q)\) exceeding \(z\). If the two-power part exceeds \(z\), then \(q\equiv1\bmod 2^j\), where \(2^j\) is the least power of two exceeding \(z\). There are \(O(X/z+1)\) such integers in the dyad. If an odd-prime-power component \(r^a\) of \(d(q)\) exceeds \(z^2\) with \(r\le z\), let \(j_r\ge2\) be the least integer such that \(r^{j_r}>z\). Then \(q\equiv1\bmod r^{j_r}\). The reciprocal sum is
\[
 \sum_{3\le r\le z,\ r\text{ prime}}r^{-j_r}
 \le \sum_{3\le r\le\sqrt z}z^{-1}
      +\sum_{r>\sqrt z}r^{-2}\ll z^{-1/2}.
\]
The number of integers satisfying any of these congruences is \(O(X/\sqrt z+z)\). Outside these exceptions, the two-power part is at most \(z\), and each of at most \(k\) odd-prime-power parts is at most \(z^2\). Hence \(d(q)\le z^{2k+1}\). All such \(q\) divide \(\prod_{d\le z^{2k+1}}(2^d-1)\), whose logarithm is \(O(z^{4k+2})\). There are at most \(O(z^{4k+2}/\log X)\) primes from the dyad in this product. Each bound is \(O_k(X^{1-c_k})\) for some \(c_k>0\).

The remaining primes therefore have at least one odd divisor of their order exceeding \(z\), and hence at most \(k-1\) distinct odd primes at most \(z\) dividing the order. In view of §3, they have at most \(k-1\) odd prime divisors of \(q-1\) outside \(m\) and below \(z\).

## 5. Selberg sieve with a bounded number of small exceptions

For each such prime, let \(b\) be the product of all odd primes \(\ell\le z,\ \ell\nmid m,\ \ell\mid q-1\). This is squarefree, \((b,2m)=1\), \(\omega(b)\le k-1\). We may overcount by ranging over all such \(m\le z\) and \(b\le z^{k-1}\), counting primes for which \(m\mid i(q)\), \(mb\mid q-1\), and no prime \(\ell\le z\) with \(\ell\nmid2mb\) divides \(q-1\).

For fixed \(m,b\), consider the sequence of those primes before the last sieving condition. Divisibility by squarefree \(e\) supported on primes \(\ell\le z\), \(\ell\nmid2mb\), has count (1) with \(n=mbe\). Its main term is \(\mathcal L/(D_{m,mb}\varphi(e))\). Thus the local sieve density is \(g(\ell)=1/(\ell-1)\). By the Selberg upper-bound sieve with squarefree multipliers \(d\le z\), the number surviving is at most
\[
 \frac{\mathcal L}{D_{m,mb}G(z)}
 +O\big(z^4(\sqrt X\log X+z^{k+3}\log X)\big),
 \quad
 G(z)=\sum_{\substack{d\le z\\d\text{ squarefree}\\(d,2mb)=1}}
             \prod_{\ell\mid d}\frac1{\ell-2}.
 \tag{2}
\]
For completeness the standard quadratic-form minimizer uses \(\lambda_1=1\),
\(\lambda_d=\mu(d)\prod_{\ell\mid d}(1-g(\ell))^{-1} G_d(z/d)/G(z)\),
where \(G_d(y)\) is the same denominator with the additional restriction \((d',d)=1\). The main quadratic form is \(1/G(z)\), and \(|\lambda_d|\le d\) since the extra ratio is at most 1. Expanding \((\sum_{d\mid q-1}\lambda_d)^2\), each modulus \(e=[d,d']\le z^2\) has \(mn=m^2be\le z^{k+3}\). Bounding the sum of absolute weights by \(z^2\) proves the deliberately generous error in (2).

One needs the denominator uniformly even when \(m,b\) vary. Since \(1/(\ell-2)\ge1/\ell\), restrict the squarefree sum to primes \(\ell\le y=z^{1/10}\) not dividing \(2mb\). The total unrestricted product is
\[
 W=\prod_{\ell\le y,\ell\nmid2mb}(1+1/\ell)
 \gg (\log y)\,\frac{\varphi(2mb)}{2mb}
\]
by Mertens and \(1/(1+1/\ell)\ge1-1/\ell\). Under product weights \(1/d\), the expected \(\log d\) is at most \(\sum_{\ell\le y}\log\ell/(\ell+1)\le2\log y\) for large \(y\), by the prime number theorem. Markov's inequality shows at least \(4W/5\) lies on \(d\le z\). Hence
\[
 G(z)\gg (\log z)\frac{\varphi(2mb)}{2mb}.
\]

Put \(R(M)=M/\varphi(M)\). The main term (2) is therefore at most a constant depending on \(k\) times
\[
 \frac{X}{(\log X)^2}
 \frac{R(2m)}{m\varphi(m)}\,\frac{R(b)}{\varphi(b)},
\]
using \(D_{m,mb}\ge m\varphi(m)\varphi(b)/2\) and \(R(2mb)=R(2m)R(b)\). Summing in \(m\) costs an absolute constant: \(R(2m)\le2R(m)\) and \(\sum_m1/\varphi(m)^2<\infty\). Summing in \(b\) costs at most
\[
 \sum_{j=0}^{k-1}\frac1{j!}
       \left(\sum_{3\le\ell\le z,\ \ell\mathrm{\ prime}}
                       \frac{\ell}{(\ell-1)^2}\right)^j
 \ll_k(1+\log\log X)^{k-1}
\]
by Mertens. There are at most \(z^k\) choices of \(m,b\); the total error in (2) is \(O(z^{k+4}\sqrt X\log X+z^{2k+7}\log X)=O_k(X^{1-c_k})\) with the chosen \(\sigma\).

This proves the bound on one dyad, and summation over dyads gives the stated global result (small primes \(q\le\sqrt X\) trivially negligible, and the remaining dyads have logarithms comparable to \(\log X\)). For \(k=1\) the \(b\)-sum consists only of \(b=1\); arbitrary two-powers and odd prime-power exponents incur no additional logarithmic loss.

## 6. Scope

In contrast with an estimate for a fixed prime native rank, the count here aggregates all primes of bounded odd rank support at a common prime height. It also covers the unknown nonordinary primes. This does not prove that a positive proportion of prime ranks are free of nonordinary native owners at arbitrarily large heights: an owner can be exponentially larger than its rank. In particular neither fixed-shift case of Erdős #1102 follows from this counting bound. The GRH hypothesis is not removed by a recent preprint asserting a uniform cyclotomic Hecke zero-free strip; such a strip is not an independently checked input here.

## 7. Uniform lower-tail large deviations (same GRH)

The same sieve gives a quantitative normal-order-scale lower-tail bound. For each fixed \(0<t<1\),
\[
 \sum_{q\le X,\ q\ {\rm prime},\ q>2} t^{\omega_o(d(q))}
 \ll_t \frac{X}{\log X}(\log X)^{t-1}(1+\log\log X)^{1-t}.
 \tag{3}
\]
Consequently for every fixed \(0<a<1\),
\[
 \frac{\#\{q\le X:\omega_o(d(q))\le a\log\log X\}}{\pi(X)}
 \ll_a \frac{(1+\log\log X)^{1-a}}{(\log X)^{1-a+a\log a}}.
 \tag{4}
\]
This concerns the multiplicative order itself, not merely the number of prime divisors of \(q-1\).

To prove (3) on a dyad, put \(K=\lceil 3\log\log X/|\log t|\rceil+1\) and \(z=X^{1/(100(K+3))}\). Handle the largest divisor \(m=m(q)\) of \(i(q)\) at most \(z^2\) as in §3. The exceptional \(m>z\) contributes at most the number of its primes (the weight is at most 1); the estimate there shows it is
\[
 O\big(Xz^{-3/4}/\log X+z^2\sqrt X\log X+z^6\log X\big),
\]
which is \(o(X/(\log X)^A)\) for every fixed \(A\). For \(m\le z\), form the exact \(b\) from §5 without an order-support restriction. Still \(\omega(b)\le\omega_o(d(q))\), so the weight is at most \(t^{\omega(b)}\). If \(\omega(b)>K\), the weight is \(\le t^K\le(\log X)^{-3}\). By the prime number theorem their total contribution is \(O(X/\log^4X)\).

For the remaining \(b\) (so \(b\le z^K\)), use (2) with \(k=K+1\). All the constants in (1), the quadratic-form sieve, the denominator estimate in §5, and the convergent \(m\)-sum are absolute; in particular we have retained \(\log z\) rather than absorbing it into a constant depending on \(k\). The total error over at most \(z^{K+1}\) pairs is
\[
 O(z^{K+5}\sqrt X\log X+z^{2K+9}\log X)=O(X^{0.6})
\]
for all sufficiently large \(X\). In the main term, the \(b\)-sum weighted by \(t^{\omega(b)}\) is bounded by the full product
\[
 \prod_{3\le\ell\le z,\ \ell\text{ prime}}
       \left(1+\frac{t\ell}{(\ell-1)^2}\right)
 \ll_t(\log z)^t
\]
by Mertens (the reciprocal-prime correction is absolutely summable). Thus the main term is at most
\[
 O_t\left(\frac{X}{\log X}(\log z)^{t-1}\right),
\]
and, since \(\log z=\log X/[100(K+3)]\), this is the right side of (3). Sum dyads as in §5; the use of separate \(K,z\) for each dyad is allowed.

For (4) apply (3) with \(t=a\): on the indicated lower-tail event, \(a^{\omega_o(d(q))}\ge a^{a\log\log X}=(\log X)^{a\log a}\). Divide by this threshold and by \(\pi(X)\asymp X/\log X\). The exponent \(1-a+a\log a\) is strictly positive. This gives a weighted, varying-support refinement of the fixed-\(k\) theorem; it remains conditional on the same GRH and does not settle the unrestricted native singleton square-owner question.

Finally, for each fixed \(k\), partial summation of §1 also gives
\[
 \sum_{\substack{q>Y\\ \omega_o(d(q))\le k}}\frac1q
 \ll_k \frac{(1+\log\log Y)^{k-1}}{\log Y}
\]
for sufficiently large \(Y\). Thus the reciprocal sum over all these native primes converges, although this weights \(1/q\), not the potentially much larger \(1/d(q)\).
