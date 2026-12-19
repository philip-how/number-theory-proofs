# Cofactor independence across actual factorial owners using checked abc

*AI-assisted deduction from the checked abc statements, not an abc-free result.* The input is the real \(\eta\) statement of the effective log radical bound with its explicit height threshold, in [Andrew Sutherland's independent Lean verification report](https://math.mit.edu/~drew/abc/). The deductions below are not formalized here. The [abc-free two-sign rank theorem](factorial-two-sign-cofactor-rank.md) and [abc-free matching windows](factorial-noncoprime-matching-root.md) have separate proofs.

Fix \(c\in\mathbb Z\setminus\{0\}\), \(F=n!\) and \(L=\log F\). Let \(\mathcal P\) denote the primes \(p>n\) with \(p^2\mid F+c\). Write \(\ell_3(n)=\log\log\log n\) for sufficiently large \(n\). For each \(p\in\mathcal P\) take any integer \(0<d<p\) such that \(A_{p,d}=p^2-d^2\mid F\), and define
\[
 Q_p=(F+c)/p^2,\qquad
 N_{p,d}=(d^2Q_p-c)/A_{p,d}.
\]
The normalization by \(|c|\) is not needed. For all sufficiently large \(n\), uniformly for each fixed \(c\):

1. The total owner budget is \(\sum_{p\in\mathcal P}\log p=O_c(L/\ell_3(n))\).
2. Every such transform has \(\log \operatorname{sf}(N_{p,d})\ge L-O_c(L/\ell_3(n))\), where \(\operatorname{sf}\) is the positive squarefree part. In particular none is a square.
3. Choose at most \(K\) distinct transforms per owner, for fixed \(K\) or for \(K=o(\ell_3(n))\). All their parity vectors are linearly independent in prime coordinates above \(n\). In fact, in decreasing order of owner size, each vector has primes of total log mass \(L-O_c((K+1)L/\ell_3(n))\) that do not occur in any earlier vector. The vector of \(F+c\) can be adjoined.
4. Separately, for fixed \(B>1\), choose at most \(n/(10B)\) distinct transforms with \(p\le n^B\), without a fixed bound per owner. Each has a parity prime above \(n\) present in no other chosen transform.

These statements constrain the cofactors when owners exist; they do not prove existence of any squarefree value of a fixed shifted factorial.

## Applying the height theorem twice

The threefold iterated logarithm of the published height threshold is
\[
 \log\log\log(\operatorname{heightThreshold}(\eta))
     =(3{,}200{,}000\log 2)/\eta+O(1).
\]
Indeed, putting \(w=2^{\lceil64000/\eta\rceil}\), the threshold is \(2^{(2^{w^{50}})^3}\). Take \(\eta=10^7/\ell_3(n)\). Eventually \(0<\eta<1/2\), and the height condition holds whenever the logarithm of the largest entry is at least \(L/2\): the threefold logarithm of \(L/2\) is \(\ell_3(n)+o(1)\), larger than the corresponding threshold value.

Apply the verified theorem to \(F,|c|,F+c\), arranged into an additive triple and divided by their common gcd, at most \(|c|\). The log radical contribution from primes dividing \(F c\) is \(O_c(n)\). Consequently
\[
 \log\operatorname{rad}(F+c)\ge L-O_c(L/\ell_3(n)).
\]
Since \(\log(F+c)-\log\operatorname{rad}(F+c)=\sum_{p\mid F+c}(v_p(F+c)-1)\log p\), the owner budget follows. In particular \(\log p=O_c(L/\ell_3(n))\) uniformly for owners.

The new transform is integral since \(p^2Q_p=F+c\equiv c\bmod A_{p,d}\), with \(p^2\equiv d^2\bmod A_{p,d}\). It obeys
\[
 Z:=p^2 N_{p,d}=d^2 F/A_{p,d}-c.
\]
Put \(Y=d^2 F/A_{p,d}\), a positive integer. Since \(A_{p,d}\le p^2\) and \(d<p\), the owner budget gives \(\log Y=L+O_c(L/\ell_3(n))\). Thus \(Z>0\) for large \(n\), with the same log size. Also \(\log\operatorname{rad}(Y c)=O_c(n+\log d)=O_c(L/\ell_3(n))\), as \(F/A_{p,d}\) divides \(F\). Apply the same height theorem to the reduced triple built from \(Y,|c|,Z\). Its gcd is at most \(|c|\) and the largest log is at least \(L/2\), so \(\log\operatorname{rad}(Z)\ge L-O_c(L/\ell_3(n))\). The inequality \(\operatorname{rad}(Z)^2\le Z\operatorname{sf}(Z)\) now proves the kernel bound, since \(\operatorname{sf}(Z)=\operatorname{sf}(N_{p,d})\).

## Distinct owner packets

For distinct labels \((p,d),(q,e)\), the congruences from \(Z=Y-c\) give
\[
 \gcd(N_{p,d},N_{q,e})\mid c(d^2q^2-e^2p^2).
\]
The determinant is nonzero: equality of the reduced fractions \(d/p\) and \(e/q\) implies equal labels. The absolute upper bound is \(|c|p^2q^2\).

Order the labels by decreasing \(p\), breaking ties arbitrarily. The total log weight of the parity primes of a row at \(p\) shared with any earlier row is at most
\[
 \sum_{\text{earlier }(q,e)}(\log|c|+2\log p+2\log q)
 \le O_c(K)\sum_{q\in\mathcal P}\log q.
\]
The log weight of primes at most \(n\) is \(O(n)\). Subtract both losses from the kernel bound to get the log mass in (3). A vector with a nonzero coordinate absent in all earlier vectors is independent of their span. For an above-\(n\) prime \(q\mid F+c\) with \(q\ne p\), \(q\mid Q_p\) and the defining identity implies \(q\nmid N_{p,d}\). Thus the original vector costs at most \(\log p\) more per transform if placed first, and itself has parity mass \(L-O_c(L/\ell_3(n))\) by the first radical argument.

For (4), if \(p,q\le n^B\), each overlap costs at most \(4B\log n+O_c(1)\) even when \(p=q\). Summing over all other selected rows costs at most \((0.4+o(1))n\log n\), strictly below the kernel bound after dropping the small primes. In this case each vector has a prime private to the whole selection, with no ordering required.



The same ordered sharing budget gives a quantitative bound for every product of a nonempty subfamily \(S\) in part (3):
\[
 \log\operatorname{sf}\!\left(\prod_{i\in S}N_i\right)
 \ge |S|L-O_c\!\left((K+1)|S|L/\ell_3(n)\right).
\]
Indeed for any prime that occurs in \(j\) of the individual parity parts, the loss on multiplication is \(j-(j\bmod 2)\le 2\binom j2\). Charge it to the sum of pairwise log gcd's. Summing the bound for each row against all earlier rows charges each pair exactly once. Primes at most \(n\) may be ignored at the cost of a further \(O(n)\) in the resulting squarefree part's log mass.

## Entire cofactor banks across all near-linear owners

Fix \(0<\epsilon<1\), and put \(P_0=n(\log n)^{1-\epsilon}\). There is a second way to combine many owner families under the same checked input. For every owner \(n<p\le P_0\), set \(H=\lfloor p/4\rfloor\). Take the family with \(d=p-2U,\ H\le U<2H\), from the [unbalanced construction](factorial-superlinear-cofactor-rank.md). In this range its smooth choices number \((1-o(1))H\), since \(\log p/\log(n/2)=1+o(1)\). All are admissible and \(M_d=N_{p,d}/|c|\) has no prime factor at most \(n\).

Set \(T_p=2pP_0\). Every shared prime above \(n\) between this row at \(p\) and any distinct admissible row at an owner \(q\le P_0\) divides one of \(d q-e p,\ d q+e p\), by the determinant identity; neither factor vanishes, and both have absolute size below \(2pq\le T_p\). Thus a parity prime \(>T_p\) at this row is private to it across **every** admissible transform at every owner in the band.

For primes \(\ell>n\), a fixed owner's family has at most \(2(H/\ell+1)\) labels divisible by \(\ell\), by the congruence in \(d^2\). The total parity log mass from primes up to \(T_p\) in this family is at most \(O(H\log T_p+T_p)\). The squarefree part at each row has log weight \((1-o(1))n\log n\) by the checked-abc kernel estimate. Thus at most \(O(p/(\log n)^\epsilon)=o(H)\) labels fail to have a prime above \(T_p\). In total this gives at least a constant times
\[
 \sum_{\substack{n<p\le P_0\\ p^2\mid F+c}}p
\]
independent auxiliary rows, each with a private prime above \(2pP_0\). No bound on the number of actual owners is needed. The sum can be zero; this does not show on which factorial indices an owner exists.
