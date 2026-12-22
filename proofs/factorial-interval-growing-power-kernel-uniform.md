# Uniform power-free kernel size for long factorial intervals and growing exponent

22 December 2026. This asymptotic is unconditional, using only Legendre's formula and ordinary prime number theory. The fixed squarefree case is classical (see Broughan, [Asymptotic order of the square-free part of n!](https://kevinbroughan.nz/papers/nfac2.pdf)). This extends the fixed-degree factorial-kernel series used in the [cofactor coefficient-height theorem](factorial-canonical-growing-degree-coefficient-height.md) and gives a sharp growing-degree interval analogue. It is an estimate for a factorial backbone, not a squarefree-infinitude result for a fixed shifted factorial.

For \(M>0\) integral and \(d\ge2\), use the \(d\)-power-free kernel
\[
                     k_d(M)=\prod_p p^{v_p(M)\bmod d}.
\]
Let \(0\le m<n\), \(h=n-m\), \(d=d(n)\to\infty\) integer, and put \(Y=h/d\). Suppose \(Y\to\infty\) and
\[
                    \frac{\log n}{d\log Y}\longrightarrow0. \tag{1}
\]
Then, uniformly along all such parameter sequences,
\[
 \boxed{\quad
 \log k_d(n!/m!)=\log(n!/m!)-h\log(h/d)+h+o(h).
 \quad} \tag{2}
\]
Equivalently, with \(0\log0=0\),
\[
 \log k_d(n!/m!)
 =h\log d+n\log(n/h)-m\log(m/h)+o(h). \tag{3}
\]
Condition (1) implies \(\log n=o(h)\), so this equivalence follows by Stirling's formula. In particular:
* For \(m=0\), \(\log k_d(n!)=n\log d+o(n)\) uniformly for **every** sequence \(2\le d=o(n)\). For bounded \(d\) this uses the fixed-degree bin series recalled below; for growing \(d\) the hypotheses in (1) are automatic since \(\log n=\log d+\log Y\).
* If \(h\asymp n\), (1) is likewise automatic for growing \(d=o(h)\).
* If \(h=o(n)\) and (1) holds, the entropy term in (3) gives \(\log k_d(n!/m!)=h\log(nd/h)+h+o(h)\).

## 1. Valuation floors at the mean scale

By Legendre's digit-sum formula, uniformly in primes \(p\le n\),
\[
 v_p(n!/m!)=\frac{h-s_p(n)+s_p(m)}{p-1}
          =\frac{h}{p-1}+O\!\left(1+\frac{\log n}{\log p}\right),
\]
where \(s_p\) is the sum of base-\(p\) digits, including \(s_p(0)=0\). The logarithm of the removed \(d\)-power part is
\[
 d\sum_p \left\lfloor\frac{v_p(n!/m!)}d\right\rfloor\log p.
\]
We claim
\[
 \sum_p\left\lfloor\frac{v_p(n!/m!)}d\right\rfloor\log p
      =\sum_p\left\lfloor\frac{Y}{p-1}\right\rfloor\log p+o(Y). \tag{4}
\]
All sums are finite: the factorial valuation vanishes for \(p>n\); the right-hand floor vanishes for \(p>Y+1\).

Fix \(J\ge2\). For primes \(p\le Y/J\), use the elementary floor difference bound and the uniform valuation error above. The total error weighted by \(\log p\) is
\[
 O\!\left(\vartheta(Y/J)+\frac{\log n}{d}\pi(Y/J)\right)
                 =O(Y/J)+o_J(Y).
\]
Here \(\vartheta\) denotes the log prime sum and \(\pi\) the number of primes; the last estimate follows from (1) and the usual prime upper bounds. For \(p>Y/J\), the two floor arguments differ by \(o_J(1)\) uniformly, using \(d,Y\to\infty\) and (1). In particular both floors vanish for \(p>2Y\) once \(n\) is large. Wherever they differ in \(Y/J<p\le2Y\), \(Y/(p-1)\) is within \(o_J(1)\) of one of finitely many positive integers \(1,\ldots,2J\). Such primes lie in finitely many intervals about \(p=1+Y/j\) of lengths \(o_J(Y)\); their combined logarithmic weight is \(o_J(Y)\) by the prime number theorem (asymptotics at endpoints that are fixed positive multiples of \(Y\)). Each floor difference is at most one for sufficiently large \(n\). Thus the error in (4) is \(O(Y/J)+o_J(Y)\). Let \(J\) be arbitrarily large to get (4).

## 2. An auxiliary prime sum with exact first-order cancellation

For real \(Y\to\infty\) define
\[
 S(Y)=\sum_p\lfloor Y/(p-1)\rfloor\log p.
\]
Then
\[
                         S(Y)=\log(\lfloor Y\rfloor!)+o(Y). \tag{5}
\]
To see this, put
\[
 C=\sum_p\frac{\log p}{p(p-1)}<\infty.
\]
We first compare \(S(Y)\) with \(\sum_p\lfloor Y/p\rfloor\log p\). Their summands before floors differ by \(Y/(p(p-1))\). For \(p\le Y/J\) the cumulative floor error from replacing the difference by this quantity is at most \(2\vartheta(Y/J)=O(Y/J)\). For \(p>Y/J\) the two unfloored arguments differ by \(O_J(1/Y)\), so, by the same finitely many threshold intervals and prime number theorem argument as in (4), the sum of the floor differences in this range is \(o_J(Y)\). The tail of \(C\) beyond \(Y/J\) tends to zero for fixed \(J\). Hence, by taking \(J\) large,
\[
 S(Y)-\sum_p\lfloor Y/p\rfloor\log p=CY+o(Y).
\]
On the other hand Legendre's formula gives
\[
 \log(\lfloor Y\rfloor!)=
 \sum_p\lfloor Y/p\rfloor\log p+
 \sum_p\sum_{k\ge2}\lfloor Y/p^k\rfloor\log p.
\]
The latter double sum is \(CY+o(Y)\), by dominated convergence after dividing by \(Y\), since
\(\sum_{k\ge2}p^{-k}=1/(p(p-1))\). This proves (5).

Combining (4) and (5) now gives
\[
 \log k_d(n!/m!)=\log(n!/m!)-d\log(\lfloor Y\rfloor!)+o(dY).
\]
By \(Y\to\infty\), Stirling gives \(d\log(\lfloor Y\rfloor!)=h\log(h/d)-h+o(h)\), proving (2).

For \(m=0\) and fixed \(d\), splitting the prime sum at \(\sqrt n\) and applying the prime number theorem in finitely many bins \(\lfloor n/p\rfloor=j\) gives
\[
 \frac{\log k_d(n!)}n\longrightarrow
 \sum_{j\ge1}\frac{j\bmod d}{j(j+1)}=\log d.
\]
The omitted tail is \(O_d(1/J)\), and the sum equals \(\log d\) by summation by parts. Any sequence \(2\le d=o(n)\) has, along any subsequence, a further subsequence of bounded/fixed \(d\) or of diverging \(d\) (for which (1) is automatic), proving the stated uniform whole-factorial conclusion.

The argument gives a precise backbone height law in a range far beyond the slowly growing degrees currently permitted by the checked-abc polynomial cofactor classification. It does not extend the latter Diophantine classification to those degrees, nor control any unpaired square divisor of \(n!+c\).
