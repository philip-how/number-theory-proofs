# Local congruences do not decide the squarefree powers-of-two question

*AI-assisted comparison result for [Erdős #1102](https://www.erdosproblems.com/1102). See also the [factorial comparison](factorial-close-squarefreeness-comparators.md).*

**Theorem.** Fix positive \(\alpha,\theta,\kappa\) with
\[
 \alpha+\theta+\frac{2\kappa}{\log 2}<\frac12.
\]
There are increasing integer sequences \(u_n,v_n\) in
\[
 [\,2^n,\ 2^n+2^{(1-\theta)n}\,]
\]
that are both divisible by \(2^{\lfloor\alpha n\rfloor}\) and both agree with \(2^n\) modulo \(p^2\) at every odd prime \(p\le\kappa n\). Yet they have opposite properties:

- For every sufficiently large \(n\) and \(|c|\le n\), \(u_n+c\) is squarefree exactly when \(2^n+c\) has no square divisor from a prime \(p\le\kappa n\). In particular \(u_n+1\) is squarefree at all sufficiently large prime exponents.
- For every fixed integer \(c\), all sufficiently large \(v_n+c\) are nonsquarefree. One may force a prime in \((\kappa n,2\kappa n]\) to have exact valuation tending to infinity, simultaneously for a growing menu of shifts.

The statements are about comparison sequences, not squarefreeness of the original \(2^n+c\).

## Proof

Set \(X=2^n\) and
\[
 M=2^{\lfloor\alpha n\rfloor}\prod_{2<p\le\kappa n}p^2,\qquad
 L=X^{1-\theta}/M .
\]
Work with \(X+Mt\) for integers \(0\le t\le L\). The prime number theorem gives \(M=X^{\alpha+2\kappa/\log 2+o(1)}\), so \(L\ge X^{1/2+\epsilon_0}\) for some fixed \(\epsilon_0>0\) and all large \(n\). All candidates have the required local agreement, including modulo \(4\) for large \(n\).

For \(u_n\), for every \(|c|\le n\) and prime \(p>\kappa n\), exclude \(t\) with \(p^2\mid X+Mt+c\). The prime is outside the support of \(M\), so each exclusion occupies one class modulo \(p^2\). All the values are positive and at most \(2X\) for large \(n\), so summed over the shifts the number of excluded \(t\)'s is
\[
 O\!\left(nL\sum_{p>\kappa n}\frac1{p^2}+n\sqrt X\right)
 =O(L/\log n+n\sqrt X)=o(L).
\]
Choose a surviving integer. For a large odd prime exponent \(n\), every odd prime factor of \(2^n+1\) has order 2 or \(2n\). The order-2 factor is 3, with valuation one for prime \(n\ne3\); an order-\(2n\) factor is \(>2n\). Thus none of the retained local conditions obstructs \(u_n+1\) for those exponents.

For \(v_n\), choose \(K=\lfloor n^{1/3}\rfloor\) and \(e_n=\lfloor n^{1/3}\rfloor\). Assign a distinct prime \(p_c\in(\kappa n,2\kappa n]\) to each \(|c|\le K\), possible by the prime number theorem. Put
\[
 X+Mt+c\equiv p_c^{e_n}\pmod{p_c^{e_n+1}} .
\]
These impose one class of \(t\) modulo the product of the indicated prime powers, since \(M\) is a unit modulo each. Its logarithm is \(O(n^{2/3}\log n)=o(n)\), but \(\log L\gg n\). Thus choose a \(t\) in the interval satisfying the whole system. The congruences give the prescribed exact valuation at every selected shift. For the finitely many small indices, take \(u_n=v_n=2^n\); the permitted intervals are disjoint and ordered for large \(n\).


## Agreement at small multiplicative orders as well

The comparators can also agree with \(2^n\) modulo \(p^2\) for every odd prime with \(\operatorname{ord}_p(2)\le \nu\sqrt n\), for any sufficiently small fixed \(\nu>0\) satisfying
\[
 \alpha+\theta+2\kappa/\log 2+\nu^2<1/2.
\]
Multiply \(M\) by the square of \(\operatorname{lcm}\{2^d-1:1\le d\le\lfloor\nu\sqrt n\rfloor\}\). Its log is at most \((\nu^2+o(1))n\log 2\), by bounding the lcm by the product. Thus \(L\) still beats \(X^{1/2}\) by a fixed power. In the survivor count only primes outside the enlarged support need be excluded; the same error bound applies. For prime exponents \(n\), the possible order \(2n\) of a nonseed divisor of \(2^n+1\) is beyond this cutoff, so \(u_n+1\) is still squarefree.

For the nonsquarefree comparison choose primes in \((A n,2A n]\) for a fixed \(A>\max(\kappa,\nu^2\log2+1)\). The log of the unsquared lcm above is bounded by \((\nu^2/2+o(1))n\log2\), so it rules out only \((\nu^2\log2/2+o(1))n/\log n\) primes in the new band. The prime number theorem leaves far more than the required growing menu size. The same CRT argument applies. This extra agreement concerns the complete set of low-order primes, not only those below a bound on their size.
