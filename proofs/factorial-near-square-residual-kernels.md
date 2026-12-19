# Squarefree kernels of residuals near a multiple of a factorial

Fix \(0<\varepsilon<4\sqrt{\mathrm e}\). There is an absolute-in-\(n,L,z\) constant \(\kappa=\kappa(\varepsilon)>0\) with the following property. Let \(L\ge1\) be any integer, \(z\) any integer, and let
\[
s=z^2-Ln!,\qquad 0<|s|\le n^{\kappa n}.
\]
For all sufficiently large \(n\), either \(s\) is a positive square or its signed squarefree kernel \(t\), defined by \(s=t w^2\) with \(w>0\) integral, satisfies
\[
|t|>n^{4\sqrt{\mathrm e}-\varepsilon}.
\tag{1}
\]
In particular a nonzero residual of absolute size at most \(n^{4\sqrt{\mathrm e}-\varepsilon}\) is a positive square. The result uses classical sieve and character-sum bounds, not abc or effective Ridout. It applies to arbitrary \(L\), even when \(L\) itself has many large prime factors. It is not a general exclusion of square factors of a shifted factorial.

## Good primes and rough tests

Put \(D_0=4\sqrt{\mathrm e}-\varepsilon\). Choose \(u\) strictly between \(\max(1,D_0/4)\) and \(\sqrt{\mathrm e}\), let \(x=n^u\), and write \(\Delta_0=\tfrac12-\log u>0\). Call a prime \(p\le n\) bad if \(v_p(s)\ge v_p(n!)\). For any other odd such prime, \(z^2\equiv s\bmod p^{v_p(n!)}\) with precision strictly above \(v_p(s)\). Thus \(v_p(s)\) is even and the normalized unit is a square modulo \(p\), so the primitive quadratic character \(\chi_t\) associated to the fundamental discriminant of \(t\) satisfies \(\chi_t(p)=1\).

For \(B=n^\beta\) with fixed \(\beta>0\), the bad primes above \(B\) have reciprocal mass at most
\[
\sum_{\substack{B<p\le n\\p\ {\rm bad}}}\frac1p
\le \frac{2\log|s|}{n\log B}\le \frac{2\kappa}{\beta},
\tag{2}
\]
since \(v_p(n!)\ge\lfloor n/p\rfloor\ge n/(2p)\). We test \(\chi_t\) on the integers up to \(x\) with no prime factor at most \(B\). Write \(P_B=\prod_{p\le B}p\) and \(V_B=\prod_{p\le B}(1-1/p)\).

Choose a small \(\gamma>0\) satisfying \(2\gamma<u-1\), \(\gamma<u-D_0/4\), and small enough relative to \(\Delta_0\) as below. Take level \(D=n^\gamma\), and then take \(\beta>0\) sufficiently small relative to \(\gamma,\Delta_0\). The dimension-one [fundamental lemma for Rosser sieve weights](https://www.impan.pl/shop/publication/transaction/download/product/102606?download.pdf=) supplies upper and lower weights \(\lambda_d^\pm\) of magnitude at most one supported on \(d\mid P_B,\ d\le D\), such that
\[
\sum_{d\mid m}\lambda_d^-\le 1_{(m,P_B)=1}\le
\sum_{d\mid m}\lambda_d^+,\qquad
\sum_d\lambda_d^\pm/d=V_B(1+O(\delta))
\tag{3}
\]
with \(\delta\) arbitrarily small when \(\gamma/\beta\) is sufficiently large and \(n\) is sufficiently large. We only use the fixed local density \(1/p\) here. In particular the rough count up to any \(y\) is \(V_By(1+O(\delta))+O(D)\), by counting multiples of each \(d\).

Among these rough tests, an integer that is not \(n\)-smooth has precisely one prime factor \(p>n\), since \(x<n^2\). For \(n<p\le x/n^{2\gamma}\), count its rough cofactor by (3). The main terms sum to at most \((1+O(\delta))V_B x(\log u+o(1))\) by Mertens, and the total of the \(O(D)\) errors is \(O(xn^{-\gamma})=o(V_Bx)\). For \(p>x/n^{2\gamma}\), write the test as \(p\,v\). Here \(v\le n^{2\gamma}\) is rough. By the prime number theorem upper bound for \(p\le x/v\), these tests number at most
\[
\frac{O(x)}{\log n}
   \sum_{\substack{v\le n^{2\gamma}\\(v,P_B)=1}}\frac1v
\ \le\
\frac{O(x)}{\log n}
   \prod_{B<p\le n^{2\gamma}}(1-1/p)^{-1}
\ \ll\ \gamma V_B x .
\]
The last constant can be taken absolute in our range of \(u,\gamma\), by Mertens, with \(\beta<\gamma\). Choose \(\gamma\) such that this final contribution is at most \(\Delta_0 V_Bx/8\).

The rough multiples of bad primes are bounded by \((1+O(\delta))V_Bx\sum_{p>B,\ {\rm bad}}1/p+O(Dn)\), since a cofactor \(m/p\) must itself be rough. Here \(Dn=o(V_Bx)\). Take \(\delta\) suitably small in (3), and finally take \(\kappa/\beta\) suitably small in (2). The fraction of rough tests retained after both exclusions is then at least \(1/2+\Delta_0/4\), for large \(n\). Each retained integer has character value one, because it uses only good odd primes at most \(n\). All others have value at least minus one. We deduce
\[
\sum_{\substack{m\le x\\(m,P_B)=1}}\chi_t(m)\gg_\varepsilon V_Bx .
\tag{4}
\]

## Character cancellation after the sieve

If \(t=1\) the residual is a positive square. Otherwise \(\chi_t\) is a nonprincipal real primitive character of conductor at most \(4|t|\), with an odd squarefree part and a possible \(2\)-primary part of exponent at most three. Suppose \(|t|\le n^{D_0}\). The upper sieve expression in (3) differs from the rough indicator by a nonnegative error whose total up to \(x\) is at most \(O(\delta V_Bx+D)\), by subtracting the lower weight sum. We may make this smaller than the lower bound in (4) by choosing \(\delta\) sufficiently small in the earlier parameter selection.

The upper expression paired with \(\chi_t\) gives a sum bounded by
\[
\sum_{d\le D}\left|\sum_{v\le x/d}\chi_t(v)\right|
\]
by complete multiplicativity and \(|\lambda_d^+|\le1\). For every \(d\le D\), the length \(x/d\) exceeds \(n^{D_0/4+\eta}\) for a fixed \(\eta>0\), by the choice of \(\gamma\). Apply the [Burgess estimate for cube-free characters](https://arxiv.org/abs/1203.5219) to the odd part. If there is a \(2\)-primary part, split the sum into residue classes modulo that fixed power of 2, and use the invertible step modulo the odd conductor to turn each odd-character sum into a translated ordinary interval. If the odd conductor is 1, the nonprincipal fixed character has bounded partial sums. For larger conductors choose a sufficiently large fixed Burgess moment, and a sufficiently small fixed exponent loss; uniformly over the possible conductors and intervals this bounds each sum by \(O_\varepsilon((x/d)n^{-\xi})\) for some \(\xi>0\). Complete periods, if present, contribute zero. Summing gives \(o(V_Bx)\), contradicting (4). This proves (1).

## Consequences for actual square-divisor cofactors

Suppose \(p>n\), \(p^2\mid n!+c\), and \(q=(n!+c)/p^2\). For positive integers \(a,b\) and an integer \(r\), put \(R=aq-br^2\). The identity
\[
(bp r)^2-ab n!=ab c-bp^2 R
\]
feeds the actual cofactor into (1). In the displayed residual range this right side is either a positive square, zero, or has signed squarefree kernel larger than the indicated power of \(n\).

For example \(a=b=c=1\): \(q\) cannot lie strictly above a square by a positive error \(R\) with \(p^2R-1\le n^{D_0}\), since the resulting residual is negative. Nor can it lie below a square by a positive error \(r^2-q\) with \(1+p^2(r^2-q)\le n^{D_0}\) and \(r^2-q<p^2-2\): the residual would have to be a square of an integer \(z>1\) with \(z\equiv\pm1\bmod p^2\), forcing \(z\ge p^2-1\). These are structured cofactor exclusions. On portions of the low-height approximation range the earlier [checked effective estimates](effective-ridout-smooth-backbone-powerfree-kernels.md) are stronger; the point of (1) is control of the signed kernel even for factorial-scale residuals and arbitrary multiplier \(L\).
