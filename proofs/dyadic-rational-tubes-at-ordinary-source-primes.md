# Rational tubes around an ordinary prime in shifted-power rows

*AI-assisted proof note, December 2026. The entire local factor in each tube is controlled, including possible Wieferich squares. No claim is made about prime factors outside the tubes.*

Fix \(k\ge1\), finitely many positive rational slopes \(a/b\) in lowest terms, and \(\alpha<1/2\). For all but \(o(P/\log P)\) primes \(P<p\le2P\), the following holds in every specified tube:
\[
  |b(q-1)-a(p-1)|\le H,\qquad H=\sqrt P\,(\log P)^\alpha.
\]
No prime \(q\ne p\) in that tube divides \(2^{k(p-1)}-1\). At ordinary primes \(p\) (excluding the finitely many dividing \(k\)), the prime \(p\) itself has exact valuation one. Thus, on a positive-lower-density source set of primes \(p\), the union of the tubes contributes just the single squarefree factor \(p\) when slope 1 is included, and no factor otherwise.

## 1. The order of a companion prime

For any witness \(q\asymp P\), put
\[
 d=\operatorname{ord}_q(2),\qquad r=d/\gcd(d,k).
\]
Then \(r\mid p-1\), since \(d\mid k(p-1)\), and \(r\mid q-1\). In particular \(r\mid b(q-1)-a(p-1)\). Exact equality \(b(q-1)=a(p-1)\), for a slope other than 1, gives only \(O(P/\log^2P)\) prime pairs by the elementary two-linear-forms upper-bound sieve: parametrize \(p-1=b t,\ q-1=a t\), with distinct forms. At slope 1, equality is just the intended \(q=p\).

It remains to count the nonzero difference case, so \(r\le H\). For a cutoff \(T\), consider first \(r\le T\) in dyadic shells \(R\le r<2R\). Then \(d\le2kR\), and every possible \(q\) divides \(\prod_{j\le2kR}(2^j-1)\). Thus there are \(O_k(R^2/\log P)\) such \(q\). Since \(d\) and \(r\) are determined by \(q\), the corresponding \(p\)'s lie in one class modulo \(r\) in an interval of length \(O(H)\). The total for the small-order portion is \(O_k((HT+T^2)/\log P)\).

## 2. Larger orders and a two-linear-form sieve

For \(T<r\le H\), write \(p=1+ru,\ q=1+rv\), and fix the nonzero integer \(w=bv-au\), with \(|w|\le H/r\). The integer solutions have \(u=u_0+bt,\ v=v_0+at\); the relevant \(t\)'s lie in an interval of length \(O(P/r)\). The prime forms have nonzero coefficient determinant \(r(b-a+rw)\) for large \(T\), since \(w\ne0\). The implied constants here and below may depend on the fixed slope.

A dimension-two Selberg upper-bound sieve gives
\[
 \ll \frac{P}{r\log^2 P}\,(\log\log P)^{O(1)}
\]
prime pairs for each \(r,w\). Indeed at primes off the coefficients and the determinant there are exactly two eliminated residues; the remaining local factors are bounded by the usual product of \(1+O(1/\ell)\) over prime divisors of these integers of polynomial size in \(P\). The root-count errors are uniform and a fixed small power of \(P/r\) as sieve level suffices; here \(P/r\) is at least \(P^{1/2-o(1)}\) and both actual prime values exceed the cutoff. The sum over \(r,w\) is
\[
 \ll \frac{PH}{T\log^2P}(\log\log P)^{O(1)}
\]
using \(\sum_{r>T}r^{-2}\ll1/T\).

Choose \(T=\sqrt P(\log P)^{-\beta}\) with \(\max(0,\alpha)<\beta<1-\alpha\), which is possible because \(\alpha<1/2\). Both contributions are \(o(P/\log P)\). The finite union of slopes causes no loss in the order of the bound. Finally for an ordinary \(p\), lifting \(2^{\operatorname{ord}_p(2)}-1\) to \(k(p-1)\) preserves valuation one when \(p\nmid k\). The [ordinary-prime density bound](non-wieferich-density-asymmetric.md) gives the asserted source set.

## 3. The plus sign on finitely many rank families

There is also a plus-sign version on a source set of positive lower relative prime density. The primes with \(\operatorname{ord}_p(2)\) even have natural relative density \(17/24\) ([order law](dyadic-squarefree-order-prime-density.md), or Hasse's theorem). Since the ordinary primes have lower relative density greater than \(0.3346>7/24\), the intersection has positive lower relative density. Discard the tail where \(v_2(p-1)>A\) for fixed sufficiently large \(A\); its density tends to zero. If \(a_0=v_2(p-1)\) and \(e=v_2(\operatorname{ord}_p(2))\) for a retained prime, take
\[
 j=a_0-e+1,\qquad m=(p-1)/2^j .
\]
Then \(1\le j\le A\), \(2^m\equiv-1\bmod p\), and \(v_p(2^m+1)=1\) by ordinariness. Any prime \(q\mid2^m+1\) also divides \(2^{p-1}-1\), as \(2m\mid p-1\); apply the tube exclusion with \(k=1\). Allowing all finitely many \(j\)'s gives positive lower relative density; at least one fixed \(j\) gives positive upper relative density. Multiplying by a fixed power of 2 yields the same odd-prime statement for the shifts \(2^{m+a}+2^a\).
