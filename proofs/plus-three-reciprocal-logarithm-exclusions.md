# Reciprocal logarithm exclusions for actual square divisors of \(2^n+3\)

*AI-assisted proof note. These exclusions concern particular positions of the reciprocal logarithm; they do not establish infinitude of fully squarefree rows.*

Suppose \(X\le n\le2X\) is prime and \(p\) is an odd ordinary base-2 prime with \(p^2\mid 2^n+3\). Set \(d=\operatorname{ord}_p(2)\), \(j=(p-1)/d\), and \(D=pd=\operatorname{ord}_{p^2}(2)\). Fix a bound \(J\) on \(j\). When \((n,D)=1\), let \(m\) be the least positive reciprocal exponent, so \((-3)^m=2\bmod p^2\) and \(m=n^{-1}\bmod D\).

1. **Fixed linear windows.** For fixed \(0<c<C\), \(R>0\), and a finite menu of rational angles \(a/b\) with \(b>0\), all but \(o(X/\log X)\) prime rows have no such owner \(cX\le p\le CX\) whose \(m\) lies within \(RX\) of any \((a/b)D\).
2. **Polynomial-width sparse windows.** Fix a signed integer set \(S\) with \(O_\xi(M^{\theta+\xi})\) values in every absolute dyad \([M,2M]\), for all \(\xi>0\), with \(0\le\theta<1\). For each fixed \(a/b\), at primes \(p\asymp X\), the number of prime rows with \(bm-aD\in S\) and \(|bm-aD|\le X^{2/(1+\theta)-\varepsilon}\) is \(O(X^{1-\eta})\), for some \(\eta>0\). A degree-\(r\) polynomial value set has \(\theta=1/r\).
3. **Far dyads.** Uniformly for \(X\le P\le X^{3/2-\varepsilon}\), the number of prime rows with an owner \(P\le p\le 2P\) whose reciprocal logarithm \(m\) is a square at most \(P^{4/3}X^{-\varepsilon}\) is \(O(X^{1-\eta})\). The same power-saving conclusion holds after a union over dyads in that range.

## The actual inverse relation

For \(p\asymp X\), the inverse exists at every owner once \(X\) is sufficiently large. Indeed \(p=n\) would give \(p\mid5\). If \(n\mid d\), write \(p=\ell n+1\); then \((-3)^\ell\equiv2^{p-1}\equiv1\bmod p\), while \(\ell\) is bounded. No sufficiently large \(p\) divides these finitely many nonzero integers. More generally for \(p\asymp P\ge X\), the same condition has \(\ell\ll P/X\), and the integers \((-3)^\ell-1\) have only \(O(\ell/\log P)\) prime factors in this dyad. The number of projected exceptional rows is therefore \(O((P/X)^2/\log P)\). This is a power saving in the far range of assertion 3.

Write \(t=bm-aD\). Then for some nonzero signed integer \(k\) one has
\[
 nt-b=kD,\qquad jnt=k p(p-1)+jb,\qquad (k,t)\mid b .
\]
In particular \(t\ne0\) for large \(X\), and \(|t|\gg P^2/(jX)\).

## Linear windows: prime-root equidistribution and a fixed affine sieve

If \(p\asymp X\) and \(|t|\ll X\), only finitely many \(j,k,b\) can occur. For each, \(n\) divides the fixed quadratic \(Q(p)=kp(p-1)+jb\). For irreducible \(Q\), fix any squarefree \(W>C+1\) and write \(p=Wz+u\), \((u,W)=1\). Now \(0\le z<n\) and \(z/n\le C/W\). For each fixed residue \(u\), apply [Duke–Friedlander–Iwaniec](https://annals.math.princeton.edu/1995/141-2/p08) and [Tóth](https://academic.oup.com/imrn/article-abstract/2000/14/719/667937) to the fixed irreducible quadratic \(Q(WZ+u)\), discarding fixed bad primes. The total root mass in the interval of prime moduli is asymptotic to \(\pi(2X)-\pi(X)\), since the root count is 1 plus the nonprincipal discriminant character. Equidistribution bounds the upper normalized count of prime pairs by \(C\varphi(W)/W\) after summing over \(u\). Taking \(W\) through growing fixed primorials *after* the \(X\)-limsup proves the asserted \(o(X/\log X)\); no uniformity over the affine polynomials is required.

For reducible \(Q\), a linear factor \(A p+B\) with \(B\ne0\) must be divisible by \(n\). Write \(Ap+B=\ell n\) with \(\ell\) in a finite menu. For each admissible \(\ell\ne0\), the prime pair is then on two nonproportional linear forms in a parameter; the standard upper-bound sieve gives \(O(X/\log^2 X)\). The nonzero constant is needed even in the repeated-factor case.

## Sparse windows: two-variable count

On a dyad \(M\le |t|\le2M\), one has \(|k|\ll jXM/P^2\). For fixed \(k,t\), \(p\bmod |t|\) is a root of \(kY(Y-1)+jb\). Unless \(k=4jb\), the number of roots is
\[
 \ll_{b,j}2^{\omega(|t|)}\sqrt{\gcd(k-4jb,|t|)} .
\]
At odd primes not dividing \(b\), complete the square using that \((k,t)\mid b\), then use the square-root bound at each prime power. At \(2\) with unit leading coefficient the derivative is odd; at primes dividing \(b\), divide out the common power of the prime in \(k,jb\), bounded in terms of \(b,j\), and either the leading coefficient is a unit or there is no root at the remaining level. This gives the bound after the bounded multiplicities from these divisions.

For fixed \(t\), sum over \(0<|k|\le K\) except \(k=4jb\). Using \(\sqrt{\gcd(k-4jb,|t|)}\le\sum_{v\mid(k-4jb,\,t)}\sqrt v\), the sum is \(O_{b,j}(K |t|^{o(1)})\). In fact the nonzero multiples of \(v\) among \(k-4jb\) number \(O_{b,j}(K/v)\) when \(K\ge1\), and the remaining divisor sum is \(|t|^{o(1)}\). Each root yields \(O(1+P/M)\) representatives \(p\) and each representative fixes \(n\). After summing over the fixed menu of \(j\) and the sparse \(t\)'s, the total nonrepeated count is
\[
 \ll \frac{X}{P^2}\,M^{\theta+o(1)}(M+P).
\]
In the repeated case \(nt=b(2p-1)^2\); each positive \(t\) determines \(n\) as the squarefree part of \(bt\), then determines \(p\). The extra count is \(O(M^{\theta+o(1)})\); for positive square \(t=m\) and \(b=1\) the repeated case is impossible.

When \(P\asymp X\), \(M\gg X\), so the main count is \(M^{1+\theta+o(1)}/X\), giving assertion 2. The repeated count also saves a power since \(2\theta/(1+\theta)<1\). For far dyads and square \(m\), \(M\gg P^2/X\) and hence \(M+P\ll M\). The bound is \(XM^{3/2+o(1)}/P^2\le X^{1-3\varepsilon/2+o(1)}\). Add the reciprocal-existence exceptions and sum over the logarithmically many dyads in \(p,m\). This proves assertion 3.

A generic reciprocal position has size comparable to the full lifted period \(D\). None of the three conclusions excludes such a position or controls an unrestricted large-prime singleton.

## Higher prime-power owners and perfect-power deviations

There is an analogous result for *every* pair of fixed integers \(e,u\ge3\). Replace the premise by \(p^e\mid2^n+3\) at an ordinary \(p\), and let \(D=p^{e-1}(p-1)/j\) be the exact lifted period. Fix \(\varepsilon,\xi>0\), bounded \(j\), a rational angle \(a/b\), and a finite set of nonzero integer coefficients \(c_0\). Uniformly over \(X\le P\le X^{3/2-\xi}\), up to \(O(X^{1-\eta})\) exceptional prime rows no owner \(P\le p\le2P\) has
\[
 t=bm-aD=c_0 z^u,\qquad
 0<|t|\le P^{eu/(u+1)}X^{-\varepsilon}
\]
for an integer \(z\), where \(m\) is the reciprocal logarithm modulo \(D\). Here \(\eta>0\) depends on the fixed parameters. The elementary lower bound \(|t|\gg P^e/X\) means the upper range only has content where these scales overlap.

The signs and the existence count for the inverse are as above. On a \(t\)-dyad of size \(M\), the relation \(nt-b=kD\) gives \(M\gg P^e/X\) and \(|k|\ll XM/P^e\). Set \(g(Y)=Y^{e-1}(Y-1)\) and
\[
 H_0=(e-1)^{e-1}k-e^e jb .
\]
For \(H_0\ne0\), the number of roots of \(kg(Y)+jb\) modulo \(|t|\) is
\[
 \ll_{e,b,j} C_e^{\omega(|t|)}\sqrt{\gcd(H_0,|t|)}.
\]
To verify this local bound, at a prime \(\ell\nmid2e(e-1)jb\) all roots are units. The derivative \(g'(Y)=Y^{e-2}(eY-e+1)\) has just one possible critical residue at \(q=(e-1)/e\). All other roots lift uniquely. On the critical disk,
\[
 g(q+y)=g(q)+v_0y^2(1+yR(y)),\qquad v_0=e q^{e-2}/2,
 \qquad k g(q)+jb=-H_0/e^e .
\]
Here \(v_0\) is a unit. The map \(y\mapsto y\sqrt{1+yR(y)}\) with the branch near 1 is an isometry on the disk, so one counts square roots of a constant with valuation \(v_\ell(H_0)\).

For the fixed bad primes, at precision exceeding \(v_\ell(jb)\) a solution requires \(v_\ell(k)\le v_\ell(jb)\). Divide out \(v_\ell(k)\), at bounded cost in the number of lifts. The valuation of \(g(Y)\) at a root is bounded by \(v_\ell(jb)\), so \(v_\ell(Y)\) is bounded. Off a fixed sufficiently small disk about \(q\), the derivative valuation is consequently bounded, and splitting into a fixed set of residue classes gives a bounded number of roots by the first-order Taylor valuation. There is no critical disk if \(\ell\mid e\). When there is one, shrink it until \(1+yR(y)\) is in the square-root neighborhood of 1 (also at \(\ell=2\)). The difference of the chosen square roots has valuation at least \(v_\ell(y_1-y_2)-C\) for a fixed \(C\), by the difference-of-squares identity. The disk can be taken deeper than \(C\), so multiplication by \(y\) again produces an isometry. The same square-root count applies up to the fixed valuations of \(v_0,k,e^e\). This proves the displayed CRT bound.

Average over \(k\) as before: \(H_0\) ranges over nonzero values of size \(O(K)\) when \(|k|\le K\), with each value occurring at most once. There are \(O(M^{1/u})\) shapes of the required type and \(O(1)\) primes \(p\) per residue since \(M\gg P\). The nonrepeated count is \(\ll XM^{1+1/u+o(1)}/P^e\), which is a power saving in the stated range.

If \(H_0=0\), the polynomial has exactly a double root at \(q\). After clearing fixed denominators its value factors as \((ep-e+1)^2 J_e(p)\), times a fixed rational constant, with the two factors having bounded gcd because \(J_e(q)\ne0\). The prime \(n\) cannot divide \(ep-e+1\): since \(P=o(X^2)\), that valuation would be exactly 1, giving valuation 2 on the factored side of \(jnt=kg(p)+jb\) but valuation \(1\bmod u\) on the other. Outside fixed bad primes, valuations of the linear factor are therefore multiples of \(u/\gcd(u,2)\). Absorb the residues of valuations at bad primes into a finite coefficient menu. This yields only \(O(P^{\gcd(u,2)/u})\) candidate \(p\)'s, at most \(O(P^{1/2})\), each determining at most one owner row because \(D\gg X\). Together with the already bounded reciprocal-existence exceptions this proves the result. The argument excludes only the stated power shapes; a generic higher-depth owner is not excluded.
