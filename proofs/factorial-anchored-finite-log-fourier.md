# The anchored factorial digit: a finite-log identity and a Fourier obstruction

For an odd prime \(p\ge5\), put \(q_p(j)=(j^{p-1}-1)/p\bmod p\) when \(p\nmid j\). If \(p\nmid c\), a row \(0\le n<p\) satisfies \(p^2\mid n!+c\) exactly when
\[
 n!\equiv-c\bmod p,\qquad
 Q_p(n):=\sum_{j=1}^n q_p(j)=q_p(-c)\quad\text{in }\mathbb F_p.
\]
The first digit is an ordinary factorial residue; the second condition is the **normalized prefix sum**, not an increment or a free random phase. Below are an explicit algebraic description of the two functions and a reason that purely absolute Fourier estimates cannot settle the high-prime second-digit question.

## 1. Exact finite-log system

Write \(Q_p,A_p,H_p\) also for the degree-\(<p\) interpolants on the representatives \(0,\ldots,p-1\) of the prefix sum above, of \(j q_p(j)\) (zero at \(j=0\)), and of \(\sum_{j=1}^n j^{-1}\), respectively. Let \(W_p=((p-1)!+1)/p\bmod p\) and \(L_p(X)=\sum_{j=1}^{p-1}X^j/j\). Polynomial identities in \(\mathbb F_p[X]\) are
\[
\begin{aligned}
 A_p(X+1)-A_p(X)&=-L_p(-X)+1-(X+1)^{p-1},\\
 A'_p(X)&=H_p(X)+X^{p-1}-W_p,\\
 A_p(X)&=X\big(Q_p(X)-Q_p(X-1)\big).
\end{aligned}
\tag{1}
\]
For the first, use \(j q_p(j)=(j^p-j)/p\) on integer representatives and expand the difference. Since \(\binom pj/p\equiv(-1)^{j-1}/j\), the difference away from the wrap at \(p-1\) is \(-L_p(-X)\). The correction at the wrap is \(+1\), supplied by \(1-(X+1)^{p-1}\). Both sides have degree below \(p\).

Differentiate the first identity. At \(x\ne0,-1\) the derivative of the right side takes the value \(1/(x+1)\), using \(L'_p(Y)=(1-Y^{p-1})/(1-Y)\); its values at \(x=0,-1\) are \(2,-1\). These are exactly the differences of \(H_p(X)+X^{p-1}\). Their difference from \(A'_p\) is consequently constant on the field. The Lagrange interpolant formula at 0 gives \(A'_p(0)=-\sum_{j=1}^{p-1}q_p(j)=-W_p\) (by additivity of the Fermat quotient and Wilson's theorem). This proves the second identity. The third holds at each representative by the prefix recurrence and at zero by the factor \(X\); both sides again have degree below \(p\).

This prefix polynomial has maximal degree: \(q_p(p-j)=q_p(j)+1/j\bmod p\), so \(S=\sum_{j=1}^{p-1}j q_p(j)\) satisfies \(S=-S+1\). Therefore \(\sum_{n=0}^{p-1}Q_p(n)=-S=-1/2\), and the leading coefficient of its interpolation polynomial is \(1/2\) in degree \(p-1\). In particular one cannot treat it as a bounded-degree trace polynomial via a direct application of Weil to the canonical interpolant.

For the first digit, let \(D_k\) be the number of derangements of \(k\) objects. The integer-valued polynomial
\[
                G_p(X)=\sum_{k=0}^{p-1}D_k\binom Xk
\]
satisfies \(G_p(n)=n!\) for \(0\le n<p\), by counting permutations by their nonfixed set. Its reduction \(F_p\) has leading coefficient in degree \(p-1\) equal to \(-\sum_{j=0}^{p-1}j!\) (expand \(D_{p-1}/(p-1)!\) and use Wilson). Thus the per-prime square-hit count is precisely the degree of the gcd in \(\mathbb F_p[X]\) of
\[
             F_p+c,\quad Q_p-q_p(-c),\quad X^p-X ,
\]
or the analogous gcd restricted by an interval's root polynomial. The identity is exact, but it supplies no useful generic bound on that degree.

## 2. An obstruction to controlling just Fourier absolute values

Fix \(c\ne0\) and let \(I_p\) consist of ordinary first-digit rows \(N\le n<2N\), \(n<p\), for that shift. Define
\[
       S_p(t)=\sum_{n\in I_p}e^{2\pi i t(Q_p(n)-q_p(-c))/p}
\]
for \(p>|c|\). Put \(Y=N\log N/\log\log N\). Then
\[
        \sum_{p>Y}\frac1p\sum_{t\ne0}|S_p(t)|
                              \ \ge\ (1-o(1))N .
\tag{2}
\]
This involves only the actual ordinary-factor incidence sets and the actual normalized digits.

Indeed the [factorial prime matching theorem](sublinear-factorial-shift-largest-primes.md) matches all but \(o(N)\) of the rows in this interval to distinct ordinary prime factors \(p>2N\), upon restriction of its matching up to \(2N\). Removing prime labels up to \(Y\) costs \(o(N)\) more by the prime number theorem. For each matched prime still present, choose any occupied atom of \(Q_p(n)-q_p(-c)\). Fourier inversion at that atom and the triangle inequality give
\[
                     \frac1p\sum_{t\ne0}|S_p(t)|\ge1-|I_p|/p.
\]
Sum over the matched primes and use the [deterministic reciprocal incidence bound](factorial-profinite-squarefree-comparators.md#1-a-bound-on-weighted-actual-ordinary-incidences), which is \(O((N/\log N)^{2/3})\). This proves (2).

By contrast, to prove \(o(N)\) square-witness incidences in this high-prime range by Fourier inversion one needs the **signed** aggregate \(\sum_{p>Y}p^{-1}\sum_{t\ne0}S_p(t)=o(N)\); the reciprocal main term is already \(o(N)\). This is a restriction on proof strategies, not a statement that the signed cancellation fails. In particular neither the exact functional system (1) nor absolute Fourier magnitude bounds presently prove squarefreeness of the normalized factorial shifts.

*AI-assisted proof note. See also the [profinite comparison models](factorial-profinite-squarefree-comparators.md), which change the normalized phase rather than estimate it.*
