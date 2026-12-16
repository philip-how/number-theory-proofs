# Large distinct primes of valuation one in shifted factorials

*AI-assisted proof note related to [Erdős #1102](https://www.erdosproblems.com/1102). The matching result uses the December 12 [checked abc theorem](https://klein.mit.edu/~drew/abc/). It does not say that any of the rows are squarefree.*

**Theorem.** Fix a finite set \(C\) of distinct nonzero integer shifts, \(1<U<e\), and
\[
 0<\lambda<\frac{e-U}{e-1}.
\]
For all sufficiently large \(N\), each pair \((n,c)\) with \(N\le n\le UN\) and \(c\in C\) can be assigned a **distinct** prime \(p>\lambda N\log N\) of valuation exactly one in \(n!+c\). In the same assignment, all but \(o(N)\) pairs can be made to receive a prime greater than \(N^{3/2}\log N/\log\log N\).

The main separation estimate used below is independent of abc: for any fixed \(U\) and \(C\), if a prime power \(p^r\) divides both \(n!+c\) and \(k!+c'\) at two distinct pairs in this block, then
\[
 r\log p\ll_{U,C} N\sqrt{\log N}.
\]

## 1. Separating common prime factors

If the indices coincide, the prime power divides the fixed nonzero difference of the shifts. For \(n<k\) and \(k-n\le N^{3/4}\), it divides the nonzero integer \(c\prod_{i=n+1}^k i-c'\); this gives the claimed bound directly. Otherwise, for every large \(N\), there is a prime in \((n,k]\) by the [Baker–Harman–Pintz prime gap theorem](https://doi.org/10.1112/plms/83.3.532). It divides no shift in \(C\).

For any \(Q\ge2\), Dirichlet approximation gives positive integers \(\ell\le Q\) and \(m\ll_U Q\) with \(|\ell k-m n|\le n/Q\). Set
\[
 G=\gcd((k!)^\ell,(n!)^m),\qquad
 A=(k!)^\ell/G,\qquad B=(n!)^m/G.
\]
Since \(A(n!)^m=B(k!)^\ell\), the shared \(p^r\) divides \(A(-c)^m-B(-c')^\ell\). This integer is nonzero: a prime in \((n,k]\) divides \(A\) and not \(B\), and does not divide \(c,c'\).

For a prime \(q\le UN\), Legendre's formula gives
\[
 \left|\ell v_q(k!)-m v_q(n!)\right|
 \le \frac{|\ell k-m n|}{q-1}
       +O_U\!\left(Q\left(1+\frac{\log N}{\log q}\right)\right).
\]
Multiply by \(\log q\) and sum. The bounds \(\sum_{q\le UN}\log q/(q-1)\ll_U\log N\) and \(\pi(UN)\ll_U N/\log N\) give
\[
 \log A+\log B\ll_{U}N\log N/Q+QN.
\]
The fixed shifts add only \(O_C(Q)\) to the logarithmic size of the nonzero integer. Taking \(Q\asymp\sqrt{\log N}\) proves the separation estimate.

## 2. The log mass at valuation exactly one

Put \(x_n=\log(n!)\) and let \(\Pi_1(n,c)\) be the product of primes of valuation exactly one in \(n!+c\). Apply abc to the primitive triple obtained from \(n!, c,n!+c\), using \((n!+c)+|c|=n!\) for \(c<0\). Its common divisor before normalization is bounded by \(|c|\), and \(\log\operatorname{rad}(n!)=O(n)\). Taking the abc exponent arbitrarily close to one gives
\[
 \log\operatorname{rad}(n!+c)\ge(1-o(1))x_n.
\]
The error is uniform in any fixed \(C\). Since \(\operatorname{rad}(v)^2\le v\prod_{p:\,v_p(v)=1}p\), it follows that \(\log\Pi_1(n,c)\ge(1-o(1))x_n\). Discarding all \(p\le\lambda N\log N\) costs at most \((\lambda+o(1))N\log N\) by the prime number theorem.

## 3. Full matching on a fixed relative interval

Write \(T=N\log N\). Give an eligible prime \(p\) at row \((n,c)\) weight \(\log p/(x_n-\lambda T)\). By §2 the total eligible weight per row is at least \(1-o(1)\), uniformly. First assign any private eligible prime to each row that has one, where private means it divides no other row in the whole block. These chosen primes are distinct and cannot touch the remaining rows.

For a nonprivate prime, §1 gives \(\log p=o(T)\) uniformly. The exponents at its hits are distinct, as \(p\) exceeds every fixed difference of shifts. At successive hits separated by \(h\), the relation \(p\mid c\prod_{i=n+1}^{n+h}i-c'\) gives \(x_{n+h}-x_n\ge\log p-O_C(1)\). Set \(w=\log p-O_C(1)>0\), taking a common constant in this inequality. The normalized hit positions \(u_j=x_{n_j}-\lambda T\) are \(w\)-separated. Their total weight for this prime is bounded by the integral over their disjoint intervals \([u_j-w,u_j]\):
\[
 \sum_j\frac{\log p}{u_j}\ \le\
 (1+o(1))\int_{(1-\lambda+o(1))T}^{(U-\lambda+o(1))T}\frac{du}{u}
 =\log\frac{U-\lambda}{1-\lambda}+o(1)<1.
\]
The factor \(1+o(1)\) follows from \(p>\lambda N\log N\), and the lower endpoint error from \(w=o(T)\). Consequently every subset of remaining rows has more candidate primes than its cardinality: its total weight is at least \((1-o(1))\) per row and each candidate has capacity bounded strictly below one. Hall's marriage theorem gives the desired matching.

For the stronger typical-row cutoff, sum log masses from \(p\le Y\) over one fixed shift \(c\), dropping the finitely many primes dividing \(c\) at cost \(O_C(N)\). For each such prime, its first hit and its successive gaps \(>H\) contribute at most \((1+O_U(N/H))\log p\). Each remaining consecutive gap \(h\le H\) at \(n\) forces \(p\mid\prod_{i=n+1}^{n+h}i-1\), so the sum of \(\log p\) over the possible primes for that particular gap is \(O(h\log N)\). Summing both estimates and choosing \(H\asymp(Y/\log N)^{1/3}\) bounds the total log mass by
\[
 O_{U,C}\bigl(NY^{2/3}(\log N)^{1/3}+Y+N\bigr)=o(N^2\log N)
\]
for \(Y=N^{3/2}\log N/\log\log N\). This applies to all primes dividing the terms, so it also bounds the loss from eligible valuation-one primes. For all but \(o(N)\) pairs, remove every \(p\le Y\) at a cost \(o(T)\) in that row. The weight per row remains \(1-o(1)\), the prime capacities can only decrease, and the same Hall argument proves the strengthened assignment. No assertion is made that all prime factors of any one term have valuation one.
