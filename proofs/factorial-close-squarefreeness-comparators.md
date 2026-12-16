# Two factorial-close sequences with opposite squarefreeness behavior

*AI-assisted elementary comparison result for the fixed-shift factorial questions discussed in [van Doorn–Tao, §1.6](https://arxiv.org/html/2512.01087v2#S1.SS6). It makes no claim about square factors of the actual \(n!+c\).*

**Theorem.** Put \(m=\lfloor n/2\rfloor\). There are increasing integer sequences \(u_n,v_n\), both divisible by \(m!\) and both in
\[
 [\,n!,\, (1+2^{-n/4})n!\,],
\]
with the following opposite properties:

1. For every fixed nonzero integer \(c\) with \(|c|\) squarefree, \(u_n+c\) is squarefree for all sufficiently large \(n\). For fixed \(c\) with \(|c|\) not squarefree, \(u_n+c\) is not squarefree for all sufficiently large \(n\).
2. For every fixed nonzero integer \(c\), for all sufficiently large \(n\) there is a prime \(p\in(m,2m]\) with \(v_p(v_n+c)=2\).

All shifts are positive after adding the sequence terms for sufficiently large \(n\), so ordinary positive-integer squarefreeness applies. In particular, even this relative proximity to \(n!\), together with a growing common factorial divisor, does not determine whether fixed shifts have infinitely many nonsquarefree terms.

## 1. The available interval

Let \(X=n!\), \(D=m!\), and restrict the multiplier \(t\) to the real interval
\[
 I=[X/D,\ X/D+L],\qquad L=2^{-n/4}X/D.
\]
It contains \(L+O(1)\) integers. The central binomial-coefficient bound (or Stirling's formula) gives \(D/\sqrt X=O(n^{1/4}2^{-n/2})\), for even or odd \(n\). Thus
\[
 m\sqrt X/L=O(n^{5/4}2^{-n/4})=o(1),\qquad
 \log L=(\tfrac12+o(1))n\log n.
\]
Every integer \(t\in I\) produces \(Dt\) in the asserted interval, and these intervals are disjoint and in order for consecutive \(n\).

## 2. Simultaneously squarefree shifts

For all squarefree \(0<|c|\le m\), exclude any \(t\) for which \(p^2\mid Dt+c\), as follows.

- If \(p\le m/2\), then \(p^2\mid D\) and \(p^2\nmid c\), so there is no exclusion.
- If \(m/2<p\le m\), then \(v_p(D)=1\). Only \(c=\pm p\) can matter, and each of these excludes one class of \(t\bmod p\). The total loss over this range is \(O(L/\log m+m)\), using \(\sum_{m/2<p\le m}1/p\ll1/\log m\).
- If \(p>m\), then \(D\) is invertible modulo \(p^2\) and there is one excluded class per shift, at most \(2m\) classes. A witness satisfies \(p\le\sqrt{2X}\) for large \(n\), since \(0<Dt+c\le 2X\). Consequently the loss here is
\[
 O\!\left(mL\sum_{p>m}\frac1{p^2}+m\sqrt X\right)
 =O(L/\log m+m\sqrt X),
\]
where \(\sum_{p>m}p^{-2}\ll1/(m\log m)\) follows from the Chebyshev prime counting bound by dyadic summation.

The losses sum to \(o(L)\). Choose any surviving integer \(t\) and put \(u_n=Dt\). Every fixed squarefree shift is eventually among the protected shifts. For a fixed nonsquarefree \(c\), a prime square dividing \(c\) eventually divides \(D\), so it always divides \(u_n+c\) thereafter.

## 3. Simultaneously nonsquarefree shifts

Let \(K=\lfloor m/(10\log m)\rfloor\). For \(n\) large, the prime number theorem supplies at least \(2K\) distinct primes \(p_c\in(m,2m]\), one for each integer \(0<|c|\le K\). Since \(p_c\nmid D\), impose the class
\[
 Dt+c\equiv p_c^2\pmod{p_c^3}.
\]
The Chinese remainder theorem gives one class for \(t\) modulo \(M=\prod_{0<|c|\le K}p_c^3\). Here \(\log M\le 6K\log(2m)=O(n)\), whereas \(\log L\sim\tfrac12n\log n\); hence \(I\) contains an integer in that class. Take \(v_n=Dt\). The congruence forces valuation exactly two for all these shifts simultaneously, and \(K\to\infty\). For finitely many small \(n\), both sequences can simply use \(n!\).

## 4. Why a fixed-prime orbit does not transfer to factorials

For an odd prime \(p\), define the \(p\)-depleted factorial
\[
 F_p(a)=\prod_{\substack{1\le k\le a\\p\nmid k}}k,\qquad
 W_p=\frac{(p-1)!+1}{p},\qquad H_r=\sum_{k=1}^r k^{-1}\pmod p.
\]
For \(0\le r<p\) and \(j\ge0\) an exact congruence is
\[
 F_p(pj+r)\equiv (-1)^j r!\bigl(1+pj(H_r-W_p)\bigr)\pmod{p^2}.
\]
Indeed each complete block \(\prod_{k=1}^{p-1}(ap+k)\) is \((p-1)!\pmod{p^2}\), because \(H_{p-1}=0\pmod p\); the final block contributes \(r!(1+pjH_r)\), and \(((p-1)!)^j\equiv(-1)^j(1-pjW_p)\pmod{p^2}\). Hence if a chosen parity gives \((-1)^j r!\equiv -c\pmod p\) and \(H_r\ne W_p\pmod p\), varying \(j\) with that parity reaches every lift of the residue modulo \(p^2\). For the actual \(a!\), however, \(p\nmid c\) requires \(a<p\): the only available block is \(j=0\). The unit orbit in the depleted product therefore gives no such orbit in the original sequence.

One exact observation in the varying-shift direction is that every prime \(p\ge5\), used as a squarefree shift \(c=p\), gives three distinct rows with \(p^2\mid a!+p\), namely \(a=p,p+1,2p-2\). For \(a=p+r<2p\), \(a!/p=F_p(p+r)\equiv-r!\pmod p\), and the required \(r=0,1,p-2\) have \(r!\equiv1\pmod p\). Also
\[
 \frac{p!+p}{p^2}=W_p,\qquad
 \frac{(p+1)!+p}{p^2}=(p+1)W_p-1,
\]
so at least one of the first two rows has valuation exactly two. These are finitely many witnesses for each changing shift, not recurrence of square divisibility for any one fixed shift.
