# A deterministic sublinear census for shifted-factorial prime powers

*AI-assisted proof note. The bound is algorithmic in the magnitude of the prime. The accompanying small certificate checks the logic, not the asymptotic running time.*

Fix \(e\ge2\) and an integer \(c\ne0\). Given a prime \(p\), all \(0\le n<p\) with \(p^e\mid n!+c\) can be listed deterministically in \(O_{e,\varepsilon}(p^{3/4+\varepsilon})\) bit operations for every \(\varepsilon>0\), with \(c\) supplied reduced modulo \(p^e\). Thus the all-prime census through \(Y\), including isolated owners and intermediate \(p\), costs \(O_{e,\varepsilon}(Y^{7/4+\varepsilon})\). For any interval \([B,B+N)\subseteq[0,p)\), given \(B!\bmod p^e\), the local cost is \(O_{e,\varepsilon}(N^{3/4+\varepsilon}\log^{1+o(1)}p)\). Use the usual \(\max(2,N)\) convention at bounded lengths. Testing one more digit and removing the deeper hits gives exact-valuation lists. This does not imply a rarity bound or a fixed-shift squarefreeness result.

## Block test

Work over \(R=\mathbb Z/p^e\mathbb Z\), and write \(P_k(T)=\prod_{j=1}^k(T+j)\) and \(P_0=1\). The length-\(L\) block starting at \(b\), with true anchor \(A_b=b!\bmod p^e\), has product polynomial
\[
 F_L(T,U)=\prod_{k=0}^{L-1}\bigl(U P_k(T)+c\bigr).
\]
Evaluate \(F_L\) and \(\partial_U F_L\) at \((b,A_b)\). Each slope \(P_k(b)\) is a unit. Let \(m\) be the number of individual factors vanishing modulo \(p\).
- If \(F_L\ne0\bmod p\), then \(m=0\); discard the block.
- If \(F_L=0\bmod p\) and \(\partial_U F_L\ne0\bmod p\), then \(m=1\): exactly one summand of the product derivative survives. That unique tame factor is a genuine hit if and only if \(F_L=0\bmod p^e\).
- If both vanish modulo \(p\), then \(m\ge2\). Split the block rather than using the product as evidence of a hit.

A shared bound controls this last case even at bad primes. An unresolved block contains a pair \(n,n+h\) with \(1\le h<L\) and \(P_h(n)=1\bmod p\). This is a nonzero degree-\(h\) polynomial test. Disjoint blocks use disjoint pairs, so at most \(L(L-1)/2\) blocks of length \(L\) are unresolved, at every level. The same gap argument gives \(O(N^{2/3})\) tame hits in the entire interval: in the ordered list of hits, gaps at least \(S\) contribute at most \(N/S\), and smaller gaps contribute at most \(\sum_{h<S}h\). Take \(S\) comparable to \(N^{1/3}\). This is the familiar factorial-fiber bound from [Garaev, Luca and Shparlinski, §9](https://arxiv.org/pdf/math/0403424v1); here the key new use of the pair count is to control the computational branching.

## Fast batched evaluation and complexity

The degrees of \(F_L\) in \(U,T\) are at most \(L,L(L-1)/2\). Multiply its factors in a balanced tree. A node holding \(s\) factors has degree bounds \(s\) and \(O(Ls)\); Kronecker packing, fast integer convolution and coefficient reduction multiply those bivariate polynomials in quasilinear time in the dense size. The sum over a level with \(O(L/s)\) nodes is \(O(L^2s)\) coefficient positions, and the total geometric sum is \(O(L^3)\) up to polylogarithmic factors. Differentiate before the following exponent split.

Replace \(T^{a+Lq}\) by \(T^a V^q\), \(0\le a<L\), and evaluate the new polynomial at \((b,A_b,b^L)\). All three individual degrees are \(O(L)\). [Kedlaya–Umans, Corollary 4.3](https://users.cms.caltech.edu/~umans/papers/KU08-final.pdf) applies directly over \(R\), not only over fields. For \(Q\) evaluation points, the cost is \(O_\eta((L^3+Q)^{1+\eta}\log^{1+o(1)}p)\) for every fixed \(\eta>0\); bounded \(L\) can be evaluated directly. This bound applies to the product and its derivative separately.

Choose a power of two \(H\asymp N^{1/4}\). For the full aligned \(H\)-blocks, evaluate \(P_H\) at their start points by standard fast univariate multipoint evaluation and prefix-multiply to compute their anchors from \(B!\); check the shorter tail directly. The product and remainder trees use monic divisors and require no division by nonunits of \(R\). The initial number of queries is \(O(N/H)\). At each smaller length, split only genuinely positive or unresolved parents. If the number of genuine hits is \(Z\), at most \(Z\) disjoint parents are genuinely positive, and the preceding root bound gives \(O(L^2)\) unresolved parents at scale \(L\). To form child anchors, the parent anchor gives the first, and evaluating \(P_{L/2}\) gives the second. Thus each subsequent evaluation batch has \(O(Z+L^2)\) points up to a constant change of scale. All remaining singleton candidates are checked directly. The geometric sum of \(L^3\) is \(O(H^3)\), and \(Z=O(N^{2/3})\); all logs and arbitrarily small exponents in \(N\) can be absorbed by choosing \(\eta\) small. Balancing \(H^3+N/H\) gives the \(N^{3/4+\varepsilon}\) result. Modular exponentiation for the split points costs at most an extra \(Q\) times polylogarithmic factors, absorbed in \(N^\varepsilon\) (its exponent is at most \(N\)). For \(B=0\) the anchor is 1. If an anchor at \(B>0\) is not supplied, the standard univariate block method with block length comparable to \(\sqrt B\) gives it in \(\sqrt B\) times polylogarithmic factors.

## Extension to rational-step products

The same procedure works for an interval of length \(N\le p\) in a recurrence \(x_{n+1}=x_n A(n)/B(n)\), with supplied unit anchor, unit numerator and denominator along the needed transitions, and a fixed-degree ratio \(R(T)=A(T)/B(T)\) whose reduction is nonconstant with degree less than \(p\). The task is to locate \(x_n=t\bmod p^e\) for a unit target \(t\). Replace \(U P_k+c\) by
\[
 U\prod_{j=0}^{k-1}A(T+j)-t\prod_{j=0}^{k-1}B(T+j),
\]
which clears unit denominators. Degrees remain within fixed multiples of the same bounds. For gaps \(0<h<p\), the numerator of \(\prod_{j=0}^{h-1}R(T+j)-1\) is not identically zero over \(\mathbb F_p\). Otherwise dividing the identity at \(T+1\) by the identity at \(T\) would give \(R(T+h)=R(T)\). If a rational function has this invariance, every finite pole translates into an orbit of \(p\) poles over the algebraic closure, impossible at degree less than \(p\). With no finite poles it is a polynomial, and translation changes any nonconstant leading monomial of degree less than \(p\). This proves the required gap root bound \(O(h)\) with a constant depending on the degrees of \(A,B\). Anchor transitions use fast evaluation of the separate block numerators and denominators and invert only units. This covers, for example, binomial rows \(\binom an\) with \(a<p-1\) and \(0\le n\le a\), and the unit portion \(0\le 2n<p\) of the central binomial sequence at odd primes.

## Reproducible small checks

The [JavaScript certificate](../code/factorial-prime-power-census-check.js) uses the direct, slow evaluator on purpose. With argument 5000 it compares the recursion against full scans in 33,450 cases, including both signs, shifts divisible by the prime, and multiple block lengths; all agree. Among its 10,314 unresolved blocks, 302 had a zero product modulo \(p^2\) but no true square hit. A separate 12,768 comparisons checks the dense exponent split and derivative against the direct product computation. These checks do not benchmark the unimplemented fast multivariate evaluator.
