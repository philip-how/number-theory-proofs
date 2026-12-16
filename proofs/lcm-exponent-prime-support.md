# Sparse prime support on least-common-multiple exponent rows

*AI-assisted proof note, December 2026. The prime support and valuation-one conclusions do not exclude isolated square divisors.*

Let \(L(N)=\operatorname{lcm}(1,\ldots,N)\) and \(n_N=2L(N)\). The primes dividing at least one term \(2^{n_N}+3\) have relative prime density zero unconditionally, and with the [checked Dedekind ERH input](https://math.mit.edu/~drew/erh/) the count through \(P\) is \(O(P/\log^2 P)\). Moreover every such row avoids all odd prime factors \(p\le2N+1\). Thus, unlike a bounded-period mask, this family has no prime that can persist as a square witness on infinitely many late rows.

## The support sieve

The LCM changes only at prime powers. For each auxiliary odd prime \(q\), all rows with \(N\ge q\) have \(n_N\equiv0\bmod q\); before then there are at most the number of distinct prime powers below \(q\), plus one, possibilities. Consequently the exponent image \(S_q\) has size
\[
 |S_q|\ll q/\log q+\sqrt q\log q.
\]
Thus \(\sum_q |S_q|/q^2<\infty\) by the prime-counting bound and partial summation. The [independent Kummer support sieve](polynomial-exponents-sparse-prime-support.md#independent-tame-exclusions) has local deletion mass \((q-|S_q|)/q^2\). Its harmonic sum is \(\log\log y+O(1)\), so finite Chebotarev sieves give density zero and the effective upper-bound sieve gives the stated \(O(P/\log^2 P)\). In particular the reciprocal support is summable with this ERH input. The same proof applies to any exponents that become \(0\bmod q\) once their index reaches \(q\), and have \(O(q/\log q+\sqrt q\log q)\) distinct pre-\(q\) values. For example one can index by primes \(q_j\) and take \(n_j=q_j!\) or \(n_j=2L(q_j)\).

The pointwise small-prime exclusion uses no analytic input: for any odd prime \(p\le2N+1\), \((p-1)/2\le N\) divides \(L(N)\). Hence \(2^{n_N}+3\equiv4\bmod p\). The prime 2 cannot divide it either.

## Exact-once factors on any strict divisibility chain

A more general valuation statement is available. Let \(u_1<u_2<\cdots\) be positive integers with \(u_i\mid u_{i+1}\), and let \(a,b\) be fixed nonzero integers of magnitudes greater than one. Put \(M_i=|a^{u_i}-b|\) once the expression is nonzero. Call a prime *new* at \(i\) if it divides no earlier \(M_j\). Using the [independently checked effective abc estimate](https://math.mit.edu/~drew/abc/#effectiveabc), primes that are both new and of valuation one have log mass
\[
 \log M_i-O_{a,b}\!\left(\frac{u_i}{L_3(u_i)}+\sqrt{u_i}\right)
\tag{1}
\]
in each sufficiently late row, with \(L_3\) the three-fold natural logarithm. In particular there is a new simple prime at least \((1-o(1))\log M_i\) at each such row.

Indeed the fixed prime factors of \(ab\) can be stripped at bounded cost; when a prime divides both bases, the valuation in the difference eventually equals its valuation in \(b\). The bound on the radical defect is \(O_{a,b}(u_i/L_3(u_i))\), by applying checked effective abc to the primitive signed equation after moving terms across the equality as necessary. The mass of factors occurring with valuation at least two is at most twice that defect.

For \(j<i\), any prime \(p\nmid ab\) shared by \(M_j,M_i\) also divides
\(b^{u_i/u_j-1}-1\): raise \(a^{u_j}\equiv b\bmod p\) to \(u_i/u_j\) and compare. This nonzero marker and the size of \(M_j\) bound the shared log radical by \(O_{a,b}(\min(u_j,u_i/u_j))\). Since successive members of a strict divisibility chain increase by a factor of at least two, the sum of these minima over all earlier \(j\) is \(O(\sqrt{u_i})\), splitting at \(u_j=\sqrt{u_i}\). Thus the old primes cost only \(O_{a,b}(\sqrt{u_i})\) in the valuation-one mass. The prime number theorem yields the largest new simple prime in (1). The proof covers the distinct \(n_N\), which form a strict divisibility chain.

Even with sparse global support, exclusion of every fixed small prime and a fresh large prime of exact valuation one on each late row, a different prime can still square-divide that row. None of these results establishes squarefree infinitude.
