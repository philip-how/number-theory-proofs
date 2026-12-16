# Exact complementary digits in polynomial factorial families

*AI-assisted proof note, December 2026. These are exact first- and second-digit constraints on actual contacts. They do not bound isolated generic contacts.*

Let \(p\) be odd, \(0\le n<p\), \(k=p-1-n\), and \(\sigma=(-1)^{n+1}\). Write \(W=((p-1)!+1)/p\), and let \(\Delta=H_k-W\bmod p\), where \(H_k=\sum_{j=1}^k j^{-1}\bmod p\). Wilson reflection gives \(n!k!\equiv\sigma(1+p\Delta)\bmod p^2\).

## 1. Reciprocal polynomials

For \(F(X,Y)\in\mathbb Z[X,Y]\) of degree at most \(D\) in \(Y\), define the reciprocal polynomial in each row parity by
\[
 G(X,Y)=Y^D F(-1-X,\sigma/Y).
\]
If \(p\mid F(n,n!)\), then \(p\mid G(k,k!)\), and the exact identity of quotient digits is
\[
 \frac{G(k,k!)}p\equiv (k!)^D\!
 \left[\frac{F(n,n!)}p-F_X(n,n!)-\Delta\, n! F_Y(n,n!)\right]\pmod p .
\]
Indeed at the two arguments used by \(G(k,k!)\) one has \(-1-k=n-p\) and \(\sigma/k!\equiv n!(1-p\Delta)\bmod p^2\); expand the fixed polynomial to first order. In particular, when \(F_Y\ne0\bmod p\), the second contact can be a square simultaneously with the first only at the stationary value \(\Delta=-F_X/(n!F_Y)\). At a tame contact this condition is also sufficient for the two square conditions to agree. If \(F\) is separable and independent of its first argument, one may omit finitely many discriminant and leading-coefficient primes; stationarity then reduces to \(\Delta=0\). Self-reciprocal families such as \(F(Y)=Y^2+1\) give an exact square-to-simple injection within the same family away from this stationary value.

For the moving shift \(F(X,Y)=Y+C(X)\) with \(p\nmid C(n)\), write \(B=C(-1-k)k!+\sigma\). For ordinary first-digit divisibility \(p\mid n!+C(n)\),
\[
 B/p\equiv k!\,(n!+C(n))/p+\sigma(C'(n)/C(n)-\Delta)\pmod p .
\]
This identifies the *precise* reflected digit forced by a square at \(n\), not just whether the reflected prime is simple. For \(C\) constant it is the elementary reflection used in the [first-moment bound](factorial-square-reflection-first-moment.md).

## 2. All-depth residue-class multiplication

Let \(d\ge2\), \(p>d\), and \(0\le j\le \lfloor(p-1)/d\rfloor\). For \(p=dm+1\), take \(a_r=rm\) for \(0\le r<d\); for \(p=dm-1\), take \(a_0=0\), \(a_r=rm-1\) for \(1\le r<d\). The following is an exact equality of \(p\)-adic units:
\[
 \frac{(dj)!}{d^{dj}\prod_{r=0}^{d-1}(a_r+j)!/a_r!}
    =\prod_{r=0}^{d-1}\prod_{i=1}^j
       \left(1-\frac{rp}{d(a_r+i)}\right).
\]
Indeed \(d(a_r+i)-rp\) is \(di-r\) in the plus case and \(di-(d-r)\) for \(r>0\) in the minus case (and \(di\) for \(r=0\)); each lists every factor exactly once. All denominators are prime to \(p\). Writing \(H_x^{(\ell)}=\sum_{1\le t\le x}t^{-\ell}\), the \(p\)-adic logarithm of the ratio is therefore
\[
 -\sum_{\ell\ge1}\frac{p^\ell}{\ell d^\ell}
  \sum_{r=0}^{d-1}r^\ell\big(H_{a_r+j}^{(\ell)}-H_{a_r}^{(\ell)}\big).
\]
At first order this gives, with \(q_p(U)=(U^{p-1}-1)/p\bmod p\) on integral \(p\)-adic units,
\[
 q_p((dj)!)= dj\,q_p(d)+
 \sum_r\left(q_p((a_r+j)!)-q_p(a_r!)\right)
 +d^{-1}\sum_r r(H_{a_r+j}-H_{a_r})\pmod p.
\]
Both signs of \(p\) allow reflection of the baseline endpoints because \(a_r+a_{d-r}=p-1\) for \(r>0\). At generic \(j\), however, the shifted endpoints do not all coincide with reflected or baseline endpoints, so multiplication does not pin all the remaining companion digits.
