# Shared factorial square divisors at gaps seven, eight and ten

*AI-assisted. These are bounds for one prime square dividing two actual shifted factorials, not bounds for isolated square divisors.*

Let \(P_h(T)=\prod_{j=1}^h(T+j)\). For each of the following fixed pairs \((c,d)\), the number of indices \(n\le X\) with a prime \(p>n+h\) dividing both \(n!+c\) and \((n+h)!+d\) to depth at least two is \(O(X^{1-\eta})\) for some \(\eta>0\). The number of corresponding \((n,p)\) pairs has the same bound. The concrete examples are
\[
 (h,c,d)=(7,1,896),\quad (8,4,2835),\quad (10,1,-41472).
\]
There are also infinitely many distinct positive ratios \(d/c\) for gap eight with this conclusion. Primes that square-divide both fixed shifts are not part of these counts.

## 1. The polynomial criterion and three certificates

A shared prime square forces
\[
 p^2\mid cP_h(n)-d
\]
by eliminating \(n!\). If \(cP_h-d\) is separable and every irreducible factor has degree at most four, the [short-gap transfer argument](factorial-cubic-quartic-sextic-anchors.md) gives a power saving. Specifically, for \(X<n\le2X,\ p>n+h\), factors of degree one are too small; a quadratic factor gives finitely many fixed Pell-type equations by writing its value as \(mp^2\) with bounded \(m\); a cubic uses the large-prime estimates in [Reuss, Lemma 3 and §6](https://arxiv.org/abs/1307.2802); and a quartic uses [the September 2026 quartic preprint, Proposition 1.4](https://github.com/openai/math/tree/main/preprints/Squarefree-values-of-quartics-and-power-free-values-of-polynomials-September-24-2026). Only the large-prime bound is used, so no local squarefree-admissibility assumption is necessary. Pairwise resultants and contents involve fixed primes only. Each sufficiently large row contributes only a bounded number of primes \(p>n+h\), by the polynomial size, and dyadic summation gives the assertion. No sign assumption on \(d\) is needed. For all listed pairs the first shifted factorial is positive, so even an exceptional finite polynomial-zero row cannot contribute infinitely many primes.

The factorizations are as follows.

* **Gap seven.** For \(x=T+4\),
  \[
   P_7(T)-896=(x^3-2x^2-x-14)(x^4+2x^3-9x^2-2x+64).
  \]
  The whole polynomial is separable modulo 3: \(x^7+x^5+x^3+1\) is coprime to \(x^6+2x^4\).
* **Gap eight.** For \(x=2T+9\),
  \[
   64(4P_8(T)-2835)=(x^4-38x^2+541)(x^4-46x^2-315).
  \]
  The two quadratics in \(z=x^2\) are nondegenerate with nonzero constant, and their only possible common root from their difference would be \(z=-107\), not a root. Thus the composition is separable.
* **Gap ten.** For \(x=2T+11\),
  \[
   1024(P_{10}(T)+41472)
    =(x^2-73)(x^4-58x^2-711)(x^4-34x^2+801).
  \]
  As polynomials in \(z=x^2\), the factors modulo 5 are \(z-3,\ z^2+2z+4,\ z^2+z+1\). They are pairwise coprime, separable, and have nonzero constant terms. Substitution \(z=x^2\) and the affine change in \(T\) preserve separability modulo 5.

## 2. An infinite family at gap eight

Write \(256P_8(T)=R(x^2)\), \(x=2T+9\), with
\[
 R(z)=z^4+A z^3+B z^2+C z+D,\qquad
 (A,B,C,D)=(-84,1974,-12916,11025).
\]
For rational \(u\ne A/2\) set \(w=A-u\), \(S=B-uw\), \(v=(C-uS)/(w-u)\), and \(t=S-v\). Then
\[
 R(z)-\kappa=(z^2+u z+v)(z^2+w z+t),
 \qquad \kappa=D-vt .
\]
As \(u\) approaches \(-42\), \(C-uS\) tends to \(-4096\), so \(v\) has a pole, \(t=-v+O(1)\), and \(\kappa\to+\infty\). For rational \(u\) sufficiently close to \(-42\) this gives infinitely many positive rational \(\kappa\). Delete the finite set of critical values of \(R(x^2)\) and write the remaining ratios \(\kappa/256=d/c\) with positive integer shifts. The displayed quartics give the required factor-degree bound.

## 3. Opposite signs at gap four: the top of the exceptional range

For \(c=1,d=-1,h=4\), the transfer polynomial is the square of \(Q(T)=T^2+5T+5\). The factorwise large-square argument therefore does not apply. Instead, for \(X<n\le2X\) and \(1\le H\le X^{1/2}\), the number of shared primes from this exceptional pair with \(p\ge Q(n)/H\), counted with their rows, is
\[
  O\!\left(\frac{X\log(2H)}{\log X}\right).
\]
The same holds with the two signs reversed. In particular the near-quadratic top range \(p\ge n^{2-o(1)}\) contributes \(o(X)\); this says nothing about the rest of the exceptional range.

Indeed \(p\mid Q(n)\), so \(Q(n)=kp\) with \(k\le H\). Let \(\rho(k)\) count roots of \(Q\bmod k\). For a root \(a\bmod k\) write \(n=a+ku\). The quotient polynomial
\[
 F_{a,k}(u)=k u^2+(2a+5)u+Q(a)/k
\]
on an interval of length \(O(X/k)\) has discriminant 5. At a prime \(\ell\nmid k\) it has the same number of roots as \(Q\bmod\ell\). For \(\ell\mid k,\ \ell\ne 5\) its reduction is nonzero linear, and if \(5\mid k\) it is a nonzero constant modulo 5 (a root modulo 5 has no lift modulo 25). It has no roots at 2. In particular it never vanishes identically modulo a prime.

Here are uniform upper-bound sieve details. Take \(z=X^{1/100}\), and let \(g(\ell)\) be its root fraction modulo \(\ell\), extending multiplicatively to squarefree integers. For any squarefree \(m\), the count in the interval with \(m\mid F_{a,k}\) is \(Tg(m)+O(2^{\omega(m)})\), where \(T\) is the interval length. The Selberg upper bound has main term \(T/G(z)\), with
\[
 G(z)=\sum_{m\le z}\mu^2(m)\prod_{\ell\mid m}\frac{g(\ell)}{1-g(\ell)} .
\]
The usual optimal weights with \(d\le z\) have absolute value at most \(\prod_{\ell\mid d}(1-g(\ell))^{-1}\le d\); the total error is at most \(O(z^6)\), by summing the two weights times the root-count error at \([d,e]\). For a lower bound on \(G(z)\), use only \(\ell\le z^\beta,\ \ell\nmid5k\) and the smaller weight \(\rho(\ell)/\ell\) in the Euler product, where \(\beta>0\) is a sufficiently small constant. In the product-weighted selection of squarefree \(m\), the expected \(\log m\) is \(O(\beta\log z)\), so at least half the weight has \(m\le z\). For odd \(\ell\ne5\), \(\rho(\ell)=1+\chi_5(\ell)\) with the quadratic character of discriminant 5. The prime number theorem in the fixed progressions modulo 5 and Mertens' estimate give
\[
 G(z)\gg (\log z)\prod_{\ell\mid k}(1+2/\ell)^{-1}
      \gg (\log z)(\varphi(k)/k)^2 .
\]
The desired prime values exceed \(z\), so this upper bound applies. Summing over the root classes and \(k\le H\), the error is \(O(z^6 H^{1+o(1)})\). The main term is bounded by
\[
 \frac{X}{\log X}
   \sum_{k\le H}\frac{\rho(k)}{k}\bigl(k/\varphi(k)\bigr)^2
 \ll \frac{X\log(2H)}{\log X}.
\]
For the last estimate, \(\rho(\ell^j)=\rho(\ell)\) away from 2 and 5 by Hensel lifting, so the Euler product through \(H\) is at most a fixed constant times \(\prod_{\ell\le H}(1+\rho(\ell)/\ell)\ll\log(2H)\). This bound uses only a necessary condition for the shared contact. In particular it does not assume factorial values are equidistributed at any prime or that a prime value of \(F_{a,k}\) shares the two factorial squares.
