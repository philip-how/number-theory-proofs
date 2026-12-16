# Two-digit gaps between actual factorial square contacts

*AI-assisted proof note. An unconditional exclusion for a shared squared prime. It does not exclude isolated square divisors.*

Fix positive integer shifts \(c,d\), a fixed gap \(h\ge5\), and a reduced positive rational \(a/q\le1\). For sufficiently small \(C>0\) depending on these parameters, and sufficiently large primes \(p>n+h\), the two simultaneous conditions
\[
 p^2\mid n!+c,\qquad p^2\mid(n+h)!+d
\]
are impossible in the entire tube
\[
 \lvert n-(a/q)p\rvert\le C p^{1/(h-2)}.
\]
If \(h\ge8\), one may replace the exponent \(1/(h-2)\) by \(1/(h-3)\). The result holds separately for each pair from any fixed finite menu. This is stronger than bounding the size of the first modular marker alone.

## 1. Centered polynomial and an exact second-digit identity

Put \(P_h(x)=\prod_{j=1}^h(x+j)\). The contacts imply \(p^2\mid cP_h(n)-d\), by canceling the unit \(n!\bmod p^2\). Let
\[
 t=qn-ap+q(h+1)/2,\qquad
 F(t)=c\prod_{j=1}^h\big(t+q(j-(h+1)/2)\big)-d q^h .
\]
Then \(p^2\mid F(t+ap)\) and \(2t\in\mathbb Z\). At the actual \(t\), both \(F(t)\) and \(F'(t)\) are integers. Expanding the product in \(ap\) gives
\[
 F(t)+apF'(t)=b p^2,\quad b\in\mathbb Z,\qquad
 (2bp-a F'(t))^2=(aF'(t))^2+4bF(t). \tag{1}
\]
Write \(F(t)=ct^h(1+s_2/t^2+s_4/t^4+\cdots)-dq^h\); the product's coefficients of parity opposite to \(h\) are zero. In particular \(s_2<0\).

We may assume \(|t|\to\infty\) along any hypothetical sequence of contacts, except for a possible rational critical root \(F(t)=F'(t)=0\). For a fixed bounded \(t\), (1) forces \(b=0\) for large \(p\) and then the critical root equations. When \(|t|\) grows in either displayed tube, \(F/F'\sim t/h=o(p)\), so \(b=0\) is again impossible.

Here is a direct treatment of rational critical roots. A rational root \(x=u/v\) of \(P_h'\) is not a root of \(P_h\); use reduced integers \(u,v>0\) for the denominator convention, with \(u\) allowed negative. If \(v\) is odd, there is a unique term of largest \(2\)-adic valuation among \(u+jv\), \(1\le j\le h\): between two terms of the same maximal valuation \(k\) there would be a term of valuation \(\ge k+1\), by looking at the halfway offset \(2^k\). Thus the sum of their reciprocals is nonzero. If \(v\) is even, the rational root theorem makes \(h=2m\) even. Pairing terms shows that the reciprocal sum equals
\[
 (2u+v(h+1))\sum_{j=1}^{m}
       \frac{1}{u(u+v(h+1))+v^2 j(h+1-j)} .
\]
The last sum has \(2\)-adic valuation exactly \(v_2(m)\). To see this, expand geometrically about the odd term \(D=u(u+v(h+1))\). The constant term is \(m/D\), and every other term has valuation \(\ge v_2(m)+1\), because for any integer polynomial \(G\), \(\sum_{j=1}^{m}G(j)\) is divisible by \(2^{v_2(m)-1}\) when \(m\) is even (group into blocks of length \(2^{v_2(m)}\) and inductively split each block in halves). The claim is immediate for odd \(m\) as well. Thus the only rational critical point is the midpoint \(x=-(h+1)/2\) for even \(h\).

In (1), a simultaneous root at a fixed rational \(t\) therefore requires \(t=0\) and even \(h\). From \(2 q n=2ap-q(h+1)\) and \(\gcd(a,q)=1\) we have \(q\mid2\) for large \(p\). The case \(q=1\) is impossible by parity; the case \(q=2,a=1\) gives \(p=2n+h+1\). Let \(m=(p-1)/2=n+h/2\). Wilson gives \((m!)^2\equiv(-1)^{m+1}\bmod p\), and hence
\[
 (n!)^2\equiv\pm\,2^h/[(h-1)!!]^2\bmod p .
\]
An actual first contact would force \(c^2[(h-1)!!]^2=\pm2^h\) for large \(p\), which is impossible for even \(h\ge6\). This disposes of the exceptional bounded \(t\).

## 2. The two widths

In the first tube, \(|b|\ll |t|^{h-1}/p+|t|^h/p^2\le\epsilon |t|\) after choosing \(C\) small and taking large \(p,|t|\). With \(A=aF'(t)\), the signed integer square root in (1) with the sign of \(A\) has expansion
\[
 A+\frac{2b}{a}\frac{F(t)}{F'(t)}
   +O\!\left(\frac{b^2}{|t|^{h-3}}\right).
\]
Indeed the relative perturbation \(4bF/A^2\) tends to zero. This is within \(O(|b|/|t|+b^2/|t|^{h-3})\) of the rational \(A+2bt/(ah)\). That rational has denominator bounded independently of \(t,p\), since \(A\) is integral and \(2t\) is integral. For \(h\ge5\) the error is strictly below its possible nonzero distance from an integer after decreasing \(\epsilon\), so the equality with this rational is exact. Squaring gives
\[
 4b\bigl(F(t)-tF'(t)/h\bigr)=(2bt/(ah))^2 .
\]
The bracket has leading term \((2c s_2/h)t^{h-2}\). Since \(b\ne0\), the equality would require \(|t|^{h-2}\ll |b|t^2\), impossible for large \(|t|\) at \(h>5\), and also impossible at \(h=5\) by taking \(\epsilon\) small.

In the wider tube for \(h\ge8\), \(|b|\le\epsilon t^2\), and use the rational
\[
 A+\frac{2b}{a}R(t),\qquad R(t)=t/h+\frac{2s_2}{h^2 t}.
\]
Its denominator divides a fixed integer times \(|2t|\). Since \(F/F'=R(t)+O(|t|^{-3})\), the error times \(|t|\) is \(O(|b|/t^2+b^2/|t|^{h-4})\), again small enough to force exact equality. Now \(4b(F-F'R)=(2bR/a)^2\). The leading coefficient of the bracket at degree \(h-4\) is \(c(4h s_4-2(h-2)s_2^2)/h^2\), which is nonzero: for the centered roots with power sums \(S_2,S_4\), the numerator is \(S_2^2-hS_4<0\) by strict Cauchy–Schwarz. Hence \(|t|^{h-4}\ll |b| t^2\) is impossible for \(h>8\) at large \(|t|\), and for \(h=8\) after taking \(\epsilon\) sufficiently small. This proves the wider exclusion.
