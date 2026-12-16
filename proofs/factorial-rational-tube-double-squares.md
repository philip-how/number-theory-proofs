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

Here is a direct treatment of rational critical roots. A rational root \(x=u/v\) of \(P_h'\) is not a root of \(P_h\); write \(x=u/v\) in lowest terms with \(v>0\). If \(v\) is odd, there is a unique term of largest \(2\)-adic valuation among \(u+jv\), \(1\le j\le h\): between two terms of the same maximal valuation \(k\) there would be a term of valuation \(\ge k+1\), by looking at the halfway offset \(2^k\). Thus the sum of their reciprocals is nonzero. If \(v\) is even, the rational root theorem makes \(h=2m\) even. Pairing terms shows that the reciprocal sum equals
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


## 3. Uniform widths for growing gaps

Fix \(a/q,c,d\) as above and \(0<\epsilon<1\). There is a constant \(C>0\) such that for sufficiently large primes \(p>n+h\), the same two contacts are impossible throughout
\[
 5\le h\le (1-\epsilon)\frac{\log p}{\log\log p},
 \qquad |t|\le\left(\frac{p}{C h^3}\right)^{1/(h-2)}.
\]
In particular, for each fixed \(1<\gamma<1/(1-\epsilon)\) this excludes the entire region \(|n-(a/q)p|\le(\log p)^\gamma\), uniformly over these gaps: the logarithm of the displayed radius is at least \((1/(1-\epsilon)+o(1))\log\log p\), and the recentering of \(t\) adds only \(O_q(h)\).

Write \(G(t)=\prod_{j=1}^h(t+\lambda_j)\) with \(\lambda_j=q(j-(h+1)/2)\), so \(F=cG-dq^h\). For \(|t|\le C_0 q h\) with \(C_0\) fixed, bounding the products and their derivatives term by term gives \(|F|+|F'|\ll (C_1 h)^h\ll p^{1-\delta}\) for some \(\delta>0\), uniformly in the stated range. Thus (1) gives \(b=0\); integrality and \(|F|<p\) then imply \(F'=F=0\). The rational-critical-root argument above applies for each \(h\), giving the midpoint of an even gap. The Wilson congruence there is impossible uniformly: both \(c^2[(h-1)!!]^2\) and \(2^h\) are \(o(p)\), by the bound \(\exp(h\log h+O_c(h))\), and their difference and sum are nonzero.

Take \(|t|\ge C_0 q h\), with \(C_0\) sufficiently large depending only on the fixed parameters. All factors have absolute value between \(|t|/2\) and \(3|t|/2\), and pairing gives \(|G|\le |t|^h\). We retain the actual size of \(G\) in the square root estimate. Logarithmic differentiation gives
\[
 tG'/G=h+\Delta,\qquad
 \Delta=\sum_{\lambda_j>0}\frac{2\lambda_j^2}{t^2-\lambda_j^2}
       \asymp_q \frac{h^3}{t^2}.
\]
It follows that
\[
 F/F'=t/h+O(h/|t|),\quad |aF'|\asymp h|G|/|t|,\quad
 |F-tF'/h|\gg h^2|G|/t^2.
\]
For the last bound, the bracket is \(-cG\Delta/h-dq^h\), and the first term dominates the constant uniformly. The same bounds imply \(b\ne0\): otherwise \(F/F'=-ap\), yet \(|t|=O(p^{1/3})\). Equation (1) gives \(|b|\ll h|G|/(p|t|)\ll h|t|^{h-1}/p\) and hence \(|b|/|t|\le\kappa/h^2\) for arbitrarily small fixed \(\kappa>0\) upon increasing \(C\).

With \(A=aF'\), take the integer square root in (1) with the sign of \(A\). The relative perturbation \(4bF/A^2\) is uniformly small; Taylor expansion gives the root as
\[
 A+\frac{2b}{a}\frac{F}{F'}+
          O\!\left(\frac{b^2 |t|^3}{h^3 |G|}\right).
\]
Its distance from \(A+2bt/(ah)\) is \(O(|b|h/|t|+|b|t^2/(h^2p))<1/(ah)\) by the bound on \(\kappa\) and \(h\ge5\). Since \(A\) and \(2t\) are integers, this forces exact equality. Squaring and canceling the nonzero \(b\) would give
\[
 \frac{h^2|G|}{t^2}\ll\frac{|b|t^2}{h^2}\ll\frac{|G|\,|t|}{hp},
\]
which is impossible because \(|t|^3/(h^3p)\) is uniformly small after increasing \(C\) (use \(h-2\ge3\) in the radius bound). This excludes pairs of contacts, not an isolated squared prime.


### The wider tube for growing gaps

In the same range, for \(h\ge8\) one can also use
\[
 |t|\le (p/(C h^6))^{1/(h-3)} .
\]
Here are the additional uniform estimates. Set \(S_2=\sum_j\lambda_j^2\), \(S_4=\sum_j\lambda_j^4\), \(R=t/h-S_2/(h^2t)\). The bounded-\(t\) branch of the preceding proof applies without change. In the large-\(t\) branch,
\[
 F/F'=R+O(h^3/|t|^3),\qquad |F-F'R|\gg h^4|G|/t^4.
\]
For the first estimate, \(\Delta=S_2/t^2+O(h^5/t^4)\), and expand \(t/(h+\Delta)\); the contribution of \(dq^h\) is smaller. For the second, the exact product identity is
\[
 1-(h+\Delta)R/t=-\frac{1}{ht^2}
   \sum_j\frac{\lambda_j^2(\lambda_j^2-S_2/h)}{t^2-\lambda_j^2}.
\]
The sum equals the unnormalized covariance of the lists \(s_j=\lambda_j^2\) and \(s_j/(t^2-s_j)\), namely \(h^{-1}\sum_{i<j}(s_i-s_j)(s_i/(t^2-s_i)-s_j/(t^2-s_j))\). The function \(s/(t^2-s)\) has derivative at least \(1/t^2\), so the sum is at least \((S_4-S_2^2/h)/t^2\). For these equally spaced centered factors, \(S_4-S_2^2/h=q^4h(h^2-1)(h^2-4)/180\). The resulting magnitude of \(cG(1-(h+\Delta)R/t)\) dominates \(dq^h\) as before.

The wider radius gives \(|b|\le \kappa t^2/h^5\) since \(|b|\ll h|t|^{h-1}/p\). The integer square root now differs from \(A+2bR/a\) by \(O\!\left(\frac{|b|h^3}{|t|^3}+\frac{|b|t^2}{h^2p}\right)\). Its product with \(h^2|t|\) is \(O(\kappa+\kappa |t|^5/(h^5p))\), arbitrarily small for \(h\ge8\). Since \(12S_2\) and \(2t\) are integers, the rational has denominator dividing \(12ah^2|2t|\), so equality is exact. Squaring would imply \(h^4|G|/t^4\ll |b|t^2/h^2\ll |G|\,|t|/(hp)\), impossible since \(|t|^5/(h^5p)\) is uniformly small by \(h-3\ge5\) and the radius bound.
