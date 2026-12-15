# Distinct odd-valuation primes in short intervals

*Research note, December 2026. AI-assisted derivation. This is a moving-shift result, not a solution to a fixed-shift case of [Erdős #1102](https://www.erdosproblems.com/1102). No priority claim.*

**Two consequences.**
1. For large \(n\), among \(n!+1,\ldots,n!+2n\), one can match \(2n-O(n/\log n)\) different integers to distinct primes \(p>n\) occurring to odd exponent in the matched integers.
2. Let \(x\) be a large positive integer and \(L=\lfloor\exp(\sqrt{\log x})\rfloor\). For each fixed \(0<\alpha<1/(2\log 2)\), among \(x+1,\ldots,x+L\) one can match at least
\[
\left(\frac1{2\log 2}-\alpha-o(1)\right)\log x
\]
different integers to distinct primes \(p>\alpha\log x\log\log x\) occurring to odd exponent.

These are matching bounds, not claims that the matched primes occur exactly once or that the integers themselves are squarefree.

## A short even subset cannot have square product

Take distinct \(c_1,\ldots,c_{2m}\in\{1,\ldots,L\}\), and put \(P(T)=\prod_i(T+c_i)\). Let
\[
H(z)=\prod_i(1+c_i z)^{1/2}=\sum_{j\ge0}h_j z^j,
\]
with the branches at zero equal to \(1\). The denominator of \(h_j\) divides \(4^j\), by the binomial coefficients of \((1+z)^{1/2}\) and multiplication of series. Cauchy's bound on \(|z|=1/(2L)\) gives \(|h_j|\le(3/2)^m(2L)^j\).

Let \(Q(x)=\sum_{j=0}^m h_j x^{m-j}\); its denominator divides \(4^m\) at an integer \(x\). There is a first nonzero coefficient \(h_{j_*}\) with \(m<j_*\le2m\). Otherwise squaring the truncation would give the polynomial \(\prod_i(1+c_i z)\) through degree \(2m\), hence exactly, impossible since its roots are simple. The first nonzero term of \(\sqrt{P(x)}-Q(x)\) has absolute value at least \(4^{-j_*}x^{m-j_*}\). For \(x\ge4L\), the later terms have total size at most \(2(3/2)^m(2L)^{j_*+1}x^{m-j_*-1}\). Thus, uniformly for \(2m\le w\), the difference cannot vanish if
\[
(3/2)^{w/2}(8L)^{w+1}=o(x).
\]
The same bound on the entire tail starting at \(m+1\) makes the difference smaller than \(4^{-m}/2\). An integer cannot lie at such a nonzero distance from a number with denominator dividing \(4^m\). Hence \(P(x)\) is not a square.

## The relation code and matchings

Form the binary matrix with one row per \(x+i\) and columns indexed by the primes occurring in these rows. An entry is \(1\) precisely when the valuation is odd. In the left kernel over \(\mathbb F_2\), take the subcode of even-weight relations. By the previous argument, this code has minimum distance \(>w\) and dimension at least \(L-\mathrm{rank}(M)-1\), where \(M\) denotes the matrix.

For the first consequence, take \(x=n!\), \(w\) the largest even integer at most \(n-6n/\log n\), and \(L=2w-1\). The displayed smallness condition follows from \(\log(n!)=n\log n-n+O(\log n)\) and \(\log(8L)\le\log n+\log 16\). The binary Plotkin bound gives a code of size \(O(L)\): if there are \(B\) words, the sum of ordered pair distances is at most \(L B^2/2\) and at least \(B(B-1)(w+1)\). Hence \(\mathrm{rank}(M)\ge L-O(\log L)\). Removing the \(\pi(n)=O(n/\log n)\) prime columns at most \(n\) leaves rank at least \(2n-O(n/\log n)\). A nonsingular minor yields the claimed matching: at least one term in its determinant has all entries \(1\).

For the second consequence, let \(w\) be the largest even integer at most \((1-(\log x)^{-1/4})\log x/\log(8L)\). The same smallness condition holds. The Hamming balls of radius \(t=\lfloor w/2\rfloor\) around the codewords are disjoint, so
\[
\mathrm{rank}(M)\ge \log_2\binom{L}{t}-1
\ \ge\ t\log_2(L/t)-1
=\left(\frac{1}{2\log 2}-o(1)\right)\log x.
\]
With \(Y=\alpha\log x\log\log x\), the prime number theorem gives \(\pi(Y)\sim\alpha\log x\). Removing those columns and taking a nonsingular minor proves the second matching bound.

For related work on prime factors and power products in short intervals, see [Erdős and Turk, *Products of integers in short intervals*](https://users.renyi.hu/~p_erdos/1984-17.pdf), and [Erdős, Malouf, Selfridge and Szekeres, *Subsets of an interval whose product is a power*](https://www.sciencedirect.com/science/article/pii/S0012365X9800332X).
