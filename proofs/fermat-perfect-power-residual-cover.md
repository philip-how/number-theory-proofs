# Screening perfect-power residuals in Fermat order rows

*Research note, 17 December 2026. AI-assisted derivation. This concerns a restricted residual family, not a squarefreeness result.*

Fix integers \(a\ge1,\ k\ge2\), and let \(\tau(k)\) denote the number of divisors of \(k\). There is a constant \(c_k>0\) such that infinitely many prime exponents \(r\) have the following property: every integer
\[
  2^a r b^k+1,\qquad 1\le b\le c_k\log r\,(\log\log r)^{\tau(k)-1},
\]
is composite. For squares, any fixed finite collection \(\mathcal A\) of colors \(a\) can instead be covered simultaneously, with \(b\le c_{\mathcal A}\log r\sqrt{\log\log r}\). A single color has the stronger bound with \(\log\log r\) in place of its square root.

In particular, if a base-2 Wieferich prime has exact order \(2^a r\) on such a row, its quotient \((p-1)/(2^a r)\) cannot be a \(k\)-th power in the stated range. The conclusion rules out those primes altogether and does not assume Wieferich heuristics.

## First stage: count the survivors

Take large \(Y\) and use primes \(k+2<q\le Y\). For each \(q\) choose \(t_q\) independently uniformly in \(\mathbf F_q^\times\) and require \(r\equiv-2^{-a}t_q^{-k}\pmod q\). For \(q\nmid b\), the probability \(q\mid 2^a r b^k+1\) is \(g_q/(q-1)\) with \(g_q=\gcd(k,q-1)\); for \(q\mid b\), it is zero. The expected number of surviving \(b\le B\) is at most
\[
 B\prod_q(1-g_q/(q-1))\prod_q
 \left(1+\frac{g_q}{q(q-1-g_q)}\right).
\]
Indeed, factor out the first product and expand the missing factors for the primes dividing \(b\); for each squarefree \(d\) in the expansion, there are at most \(B/d\) multiples of \(d\). The second product is bounded in terms of \(k\). The first is \(\asymp_k(\log Y)^{-\tau(k)}\). This follows from \(g_q=\sum_{d\mid k,\,q\equiv1\bmod d}\varphi(d)\) and the prime Mertens estimate in each of these fixed progressions: each divisor of \(k\) contributes \(\log\log Y+O_k(1)\) to \(\sum_q g_q/q\).

For simultaneous squares, divide the primes \(q>3\) according to the Legendre symbol \((2/q)\). If it is \(+1\), take \(r\equiv-t_q^{-2}\pmod q\); for every color \(a\), the equation for a nonzero \(b\) then has two solutions in \(t_q\). If it is \(-1\), allocate the prime to parity \(\sigma\in\{0,1\}\) and use \(r\equiv-2^{-\sigma}t_q^{-2}\): then it serves every color of parity \(\sigma\), and no color of the other parity. Alternate the allocation among the nonresidue primes in increasing order. The two alternating harmonic sums differ by \(O(1)\). By the fixed-progression prime Mertens estimates modulo 8, each color gets sieve exponent \(2(1/2+1/4)=3/2\). Apply the same expectation bound separately to each color's supporting primes and add: the total number of surviving pairs \((a,b)\) is \(O_{\mathcal A}(B/(\log Y)^{3/2})\) for some choice.

## Second stage and prime rows

Choose \(B=\lfloor cY(\log Y)^{\tau(k)-1}\rfloor\) in the single-color case, or \(B=\lfloor cY\sqrt{\log Y}\rfloor\) in the simultaneous case, with sufficiently small positive fixed \(c\). Make a first-stage choice leaving fewer than half the primes in \((Y,2Y]\) as survivors in count. Assign each surviving pair a different prime \(q\) in that interval with \(q\nmid b\), possible since \(b\le B\) has only \(O_k(1)\) prime divisors there. Prescribe \(r\equiv-(2^a b^k)^{-1}\pmod q\) for that pair. Finally choose an extra prime \(s\in(2Y+1,4Y+2)\) and prescribe \(r\equiv-1\pmod s\) so that positive \(r\ge s-1>2Y\). All classes are units, all moduli are distinct primes, and their CRT modulus has logarithm \(O(Y)\). [Linnik’s theorem](https://arxiv.org/abs/0906.2749) now supplies a prime \(r\) with \(\log r\ll Y\). Every candidate integer is strictly larger than its assigned divisor \(q\le2Y\), and hence composite. Since \(r>2Y\) for arbitrarily large \(Y\), there are infinitely many such prime rows. The upper bound on \(\log r\) translates the displayed \(B\) to the stated ranges.

This is a CRT covering construction for a sparse family of residuals; compare the more general prime-gap covering methods of [Ford–Konyagin–Maynard–Pomerance–Tao](https://ems.press/content/serial-article-files/32526). It does not give a positive density of the selected prime rows or constrain arbitrary residuals.