# The large exact-once prime mass of shifted factorials

*AI-assisted proof note. The incidence bound is unconditional. The logarithmic mass conclusion uses the explicitly cited effective \(abc\) theorem. Neither statement excludes all isolated prime squares.*

Let \(B(n)=\prod_{i=1}^k(a_i n+b_i)!\) with fixed positive integral slopes and integral offsets, let \(u\ne0\) be a fixed integer, and \(g\) a fixed nonzero integral polynomial. Write
\[
              F(n)=B(n)+u^n g(n),\qquad A=\sum_i a_i .
\]
This includes \(n!+c\) for any fixed nonzero \(c\). The following result counts **distinct** prime factors first; it is not a bound on an individual \(p^2\).

## An unconditional weighted incidence bound

For \(Y\ge\log X\), in the range \(Y\ll X^{3/2}\log X\),
\[
 \sum_{X\le n\le2X}\ \sum_{\substack{p\le Y\\p\mid F(n)}}\log p
               \ \ll\ X Y^{2/3}(\log X)^{1/3}+Y+X .
 \tag{1}
\]
Implied constants can depend on the fixed data. Split the rows into blocks of length \(H\). For each \(p\nmid u\), charge its first occurrence in a block just once; total weight of these charges is \(O((X/H+1)\vartheta(Y))\). For any further occurrence \(n=a+h\) choose a preceding occurrence \(a\) in that block. Then \(p\) divides the nonzero integer
\[
              \frac{B(a+h)}{B(a)}g(a)-u^h g(a+h).
\]
Indeed this follows by eliminating \(B(a)\) using the two congruences and cancelling \(u^a\). The integer is nonzero for sufficiently large \(a\): the factorial ratio is \(\gg(cX)^{Ah}\), while \(|u|^h |g(a+h)/g(a)|\ll |u|^h\). Its log height is \(O((h+1)\log X)\). The polynomial bridge for a single factorial and polynomial shift is the one used by [Luca and Shparlinski](https://doi.org/10.1112/S0024609305004923); here we sum the logarithms of all shared primes **for each row pair first**, rather than summing a number of rows for each fixed prime. Thus the later occurrences have total weight \(O(XH^2\log X)\). The finitely many \(p\mid u\) contribute \(O(X)\). Choose \(H\) of order \((Y/\log X)^{1/3}\) and use \(\vartheta(Y)\ll Y\) to get (1).

## The exact-once conclusion with the verified radical inequality

Use the effective theorem \(\texttt{log_radical_bound}\) as independently kernel-checked in [Sutherland's verification report](https://math.mit.edu/~drew/abc/#effectiveabc). For coprime positive summands in \(a+b=c\) it gives a radical logarithm exceeding \((1-\eta)\log c\) beyond the stated threshold. Divide the signed triple \(B(n),u^n g(n),F(n)\) by \(\gcd(B(n),|u^n g(n)|)\) and order the positive terms as needed. The removed factor has log \(O(n)\); the log radical of \(B(n)\) is \(O(n)\), and that of the shift is \(O(\log n)\). Since \(\log F(n)=A n\log n+O(n)\), the inequality gives
\[
              \log\operatorname{rad}(F(n))=(1-o(1))A n\log n.
\]
The log weight of primes occurring with multiplicity at least two is bounded by \(\log F(n)-\log\operatorname{rad}(F(n))=o(n\log n)\).

For any positive function \(J(n)\to\infty\), take \(Y\) on a dyadic block to dominate \(n^{3/2}\log n/J(n)\) throughout the block. It still satisfies \(Y=o(X^{3/2}\log X)\) (a smaller irrelevant threshold can be raised to \(\log X\)). By (1) and Markov, the distinct-prime weight through \(Y\) is \(o(n\log n)\) on a density-one set of rows. Subtract both the repeated-prime weight and this small-prime weight. Thus on density-one rows,
\[
 \sum_{\substack{p\parallel F(n)\\p>n^{3/2}\log n/J(n)}}\log p
                          =(1-o(1))A n\log n.
\]
Here \(p\parallel F(n)\) means the prime divides exactly once. This in particular supplies a prime above the displayed threshold, not just a large prime power.

The cited effective threshold also gives a concrete asymptotic error: one may choose \(\eta=C/\log_3 n\) with a sufficiently large absolute \(C\), since the theorem's height is a three-level exponential in \(1/\eta\). Setting \(J(n)=(\log_3 n)^3\) in (1), outside an \(O(1/\log_3 X)\) fraction of the rows of \([X,2X]\) the sum above differs from \(A n\log n\) by \(O(n\log n/\log_3 n)\). This is about logarithmic mass and allows actual square-prime owners carrying a smaller amount of it.


### Refined rate for the factorial family with polynomial shifts

For \(u=1\), the sharper [checked rational abc inequality of Alpöge–Anonymous–Claude](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean), whose exact statement independently passed [MIT verification, row 2](https://math.mit.edu/~drew/alpoge-anon-claude/), improves the error to the second logarithm, with an explicit leading constant. The calculation is detailed in the [pointwise factorial radical-deficit note](factorial-radical-deficit-checked-abc.md#sharper-effective-rate-from-the-checked-three-level-rational-bound). With \(L=\log\log n\), uniformly on a dyadic block,
\[
 \log F(n)-\log\operatorname{rad}(F(n))
       \le (12\log2+o(1))\,\frac{A n\log n}{L}.
\]
The log contribution of primes of valuation at least two, counting full multiplicity, is at most twice this deficit. In (1) take \(J(n)=L^2\); the average small-prime weight on \([X,2X]\) is \(O(X\log X/(\log\log X)^{4/3})\). Markov at the threshold \(X\log X/(\log\log X)^{7/6}\) leaves only \(O((\log\log X)^{-1/6})X\) exceptional rows, and the remaining small-prime mass is \(o(n\log n/L)\). Therefore, on this density-one set,
\[
 \sum_{\substack{p\parallel B(n)+g(n)\\
                 p>n^{3/2}\log n/(\log\log n)^2}}\log p
   \ \ge\ A n\log n-(24\log2+o(1))\frac{A n\log n}{\log\log n}.
 \tag{2}
\]
The \(O(n)\) term in \(\log F(n)\) is absorbed here. In particular (2) applies to every fixed shifted factorial \(n!+c\), simultaneously over any fixed finite menu of shifts after taking the union of the exceptional sets. It still allows an isolated smaller prime square.
