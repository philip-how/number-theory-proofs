# Smooth neighbors of actual isolated factorial prime-power owners

*AI-assisted proof note. These are restrictions on specified smooth-neighbor cases, not on all square divisors.*

Fix a nonzero integer \(c\) and \(e\ge2\). Let \(p^e\mid n!+c\) with \(p>n\), and set the positive cofactor \(k=(n!+c)/p^e\). No second row, prime interval, or lift-phase hypothesis is needed in the congruence below.

## Exact cofactor inverse

Let \(F(T)\in\mathbb Z[T]\) be nonconstant with \(F(0)=\pm1\). Let \(Q_e(T)\) be the degree-\(<e\) truncation at zero of \(-1/F(T)\), and put \(B_e(T)=(1+F(T)Q_e(T))/T^e\in\mathbb Z[T]\), with degree at most \(\deg F-1\). For any positive \(D\mid\gcd(n!,F(p))\),
\[
k\equiv c B_e(p)\pmod D.
\tag{1}
\]
Indeed \(p^e k\equiv c\pmod D\) and \(p^eB_e(p)\equiv1\pmod D\). Thus if \(D>|cB_e(p)|\), either the exact normalized exception
\[
k=cB_e(p)>0,\qquad n!=cF(p)Q_e(p)
\tag{2}
\]
holds, or
\[
p^e\big(D-|cB_e(p)|\big)\le n!+c.
\tag{3}
\]
In particular whenever \(D\gg |cB_e(p)|\) along a family, (3) cuts the prime-power owner scale by the additional *actual smooth factor* \(D\), not only by \(n!\)'s magnitude. If \(cB_e(p)<0\), there is no normalized exception.

## Broad full- and partial-divisor examples

- With \(D=\gcd(n!,p^2-1)\) and \(e=2\), take inverse \(B=1\). Thus \(k\equiv c\bmod D\). Except \(k=c>0\), one gets \(p^2(D-|c|)\le n!+c\). The same applies separately with \(D=\gcd(n!,p-1)\), \(\gcd(n!,p+1)\), or their lcm. If \(p-1\mid n!\), it gives the cubic bound \(p\le(1+o(1))(n!)^{1/3}\); if \(p^2-1\mid n!\), it gives the fourth-root bound; for \(c<0\) the exception is impossible, and for \(c>0\) it is only \(n!/c+1=p^2\), already sparse by the [small-cofactor factorial count](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-squares-polylogarithmic-count.md).
- More generally if \(D\mid\gcd(n!,p^j-\sigma)\), \(j\ge e\), \(\sigma=\pm1\), then \(B=\sigma p^{j-e}\) in (1) exactly. For \(c>0\) and \(D=p^j+1\mid n!\), no exception exists and
  \[
  p^{e+j}-cp^j+p^e\le n!+c.
  \]
  For \(e=2,j=3\) this gives a fifth-root cutoff, stronger than the fourth-root bound already supplied by the prime-support of \(p^2-p+1\). For \(D=p^3-1\mid n!\), likewise obtain fifth-root beyond the exception \(n!/c+1=p^3\). For \(D=p^4-1\mid n!\), obtain sixth-root beyond the exception \(n!/c+1=p^4\); the bare cyclotomic support bound there has fourth-root exponent. For positive \(c\), all these normalized powers of exponent \(j\ge3\) are ruled out in the [normalized perfect-power note](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/shifted-factorial-normalized-perfect-powers.md). If the permitted exception has \(c<0,\sigma=-1,j\) even, it would give \(n!/|c|=1+p^j\equiv2\bmod4\) and is impossible for large \(n\).
- The partial smooth parts of both square neighbors combine. Let \(D_-=\gcd(n!,p^2-1)\), \(D_+=\gcd(n!,p^2+1)\). Their gcd is at most \(2\); their lcm divides \(p^4-1\). If \(D_-\ge p^{\alpha+o(1)}\), \(D_+\ge p^{\beta+o(1)}\) with fixed \(\alpha+\beta>2\), (1) with \(B=p^2\) gives \(p^{2+\alpha+\beta+o(1)}\le n!\) outside the same normalized fourth-power exception. This is stronger than using either factor separately. No claim is made for completely unsmoothed partners.

## Fixed quadratic cyclotomic partial factors

For \(m\ge3\) fixed, put \(F=\Phi_m\), \(d=\varphi(m)\), \(u=F'(0)=-\mu(m)\), and \(F=1+uT+T^2G\). For \(e=2\), one has \(Q_2=uT-1\) and \(B_2=u^2+(uT-1)G\). There is no exceptional equality (2) once \(n\) is large. Indeed every prime \(q\equiv-1\pmod m\) is coprime to \(m\) and cannot divide \(\Phi_m(p)\): if it did, \(p\) would have order \(m\bmod q\), whereas \(m\nmid q-1\). Thus its full factorial valuation outside the fixed factor \(c\) would have to lie in \(up-1\). Its collective log mass is \((1/d+o(1))n\log n\) by the prime number theorem in this fixed class and partial summation (the errors from higher prime powers and floors total \(O(n)\)). If \(u=0\) this is immediately impossible. Otherwise the equality gives \(\log|up-1|=(1/(d+1)+o(1))n\log n\), a contradiction.

When \(d=2\) (the indices \(m=3,4,6\)), this gives a nonvacuous strict improvement for a **partial** smooth cyclotomic factor \(D=\gcd(n!,\Phi_m(p))\ge p^{\gamma+o(1)}\), \(1<\gamma<2\). The bare prime-support bound is \(p\le(n!)^{1/(2\gamma)+o(1)}\) because all but fixed exceptional primes of \(\Phi_m(p)\) lie in one of the two unit classes modulo \(m\). Formula (3), since \(D\gg |cB_2(p)|\), improves this to \(p\le(n!)^{1/(2+\gamma)+o(1)}\). For a *full* quadratic cyclotomic factor the leading exponents tie. For larger \(d\), existing prime-support bounds can be strictly stronger than the inverse bound; the formal certificate is not by itself a new exponent in those cases.

## About use of checked abc

For fixed \(F,c,e\ge2\), the checked abc theorem can dispose of (2) very directly, but that would also already give a stronger generic restriction at the absolute high scale. Indeed put \(b=\deg B_e\ge0\). In (2), \(n!+c=c p^e B_e(p)\) has log height \((e+b)\log p+O(1)\), while the radical of all terms of the additive relation \(n!+c\) has log at most \(O(n)+(b+1)\log p\). Divide the fixed gcd with \(c\) and apply abc; since \(\log p\asymp n\log n\) and \(e\ge2\), the ratio is bounded away from 1 in the wrong direction. No abc input is needed for the elementary sign branches, the stated cyclotomic exception argument, or the [unconditional split-power result](factorial-split-neighbor-power-cutoffs.md). The value of (1)–(3) is the direct elementary support restriction on a genuinely isolated owner with smooth neighbors.