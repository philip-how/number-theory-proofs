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


## 4. Polynomial companion tubes at genuinely higher prime scales

The exclusion also holds, with the same \(H=\sqrt P(\log P)^\alpha\), in any fixed finite list of tubes
\[
 |q-1-F(p-1)|\le H ,
\]
where \(F\in\mathbb Q[X]\) has \(F(0)=0\), degree \(j\ge2\), and positive leading coefficient. In particular these tubes concern actual primes \(q\asymp P^j\), usually much larger than the row exponent. They contain no prime divisor (simple or squared) in the density-one source rows above.

Choose a positive integer \(b\) with \(bF\in\mathbb Z[X]\). The same effective order \(r=\operatorname{ord}_q(2)/\gcd(\operatorname{ord}_q(2),k)\) divides \(p-1,q-1\), so it divides \(b(q-1-F(p-1))\). At exact zero residual, \((p,1+F(p-1))\) are simultaneous prime values of a fixed linear and fixed degree-\(j\) polynomial, after fixing denominator residue classes. If the second polynomial is reducible there are no large prime values (the fixed denominator cannot cancel two growing integer factors). If irreducible, the dimension-two Selberg upper bound gives \(O_F(P/\log^2P)\) such rows: the polynomials are coprime, and the mean number of roots of the second is one by the prime ideal theorem. Finitely many local exceptions only affect the constant.

With nonzero residual, \(r\ll H\). The small-order argument with \(r\le T\) now costs \(O(T^2/\log P)\): the product-of-powers bound counts the possible \(q\), and each such \(q\) can be in this tube for at most one integer \(p\asymp P\), because \(F'(p-1)\asymp P^{j-1}\gg H\).

For the remaining dyadic shells \(r\asymp R\), \(T<r\ll H\), put \(p=1+ru\) and fix \(w=b(q-1-F(ru))/r\), a nonzero integer of size \(O(H/R)\). Sieve the two forms on the rectangular box of side lengths \(O(R)\), \(O(P/R)\):
\[
 p=1+ru,\qquad bq=b+bF(ru)+rw .
\]
One may include points where \(bq/b\) is not an integer in the sieve majorant, ignoring all small primes dividing \(b\). At a sufficiently large prime modulus \(\ell\nmid bw\), put \(x=ru\bmod\ell\). There are \(\ell-1\) prohibited pairs from \(p=0\), since it requires \(x=-1\). For \(bq=0\), a nonzero \(r\) is prescribed as \(-b(1+F(x))/w\); it exists for all but \(O_F(1)\) values of \(x\), with \(u\) then unique. The two sets intersect in at most one pair. Hence the local sieve dimension is exactly two, with \(2\ell+O_F(1)\) forbidden pairs among \(\ell^2\), even without any equidistribution of roots in one-variable fibers.

The uniform dimension-two Selberg upper bound is \(O(P(\log\log P)^{O_F(1)}/\log^2P)\) per \(w\). For the remainder estimate, at a squarefree modulus \(d\) the number of forbidden residue pairs is \(O_F(1)^{\omega(d)}d\), so counting them in the box has error \(O_F(1)^{\omega(d)}(R+P/R+d)\). Both side lengths have size \(P^{1/2}(\log P)^{O(1)}\) in the relevant shells. Sieve to a fixed sufficiently small power of \(P\); primes dividing \(bw\) and the fixed bad primes cost at most the stated factor. Summing the count over \(w\) and the dyadic shells costs \(O(PH(\log\log P)^{O_F(1)}/(T\log^2P))=o(P/\log P)\) with the same choice of \(T\) as before. All actual prime values exceed the sieve cutoff. The plus-sign families of §3 inherit the exclusion from \(2^{p-1}-1\) without a separate order estimate.


### Endpoint little-oh widths

The two-variable count improves the widths to \(H=o(\sqrt{P\log P})\) for linear slopes and \(H=o(\sqrt P\log P)\) for degree at least two. Use the same two-variable argument also for the linear polynomial \(F(x)=(a/b)x\); the local count is still two-dimensional at nonzero \(w\). Rather than maximizing the singular factor, average it over \(w\): off the fixed bad primes its only variable loss is bounded by \(\prod_{\ell\mid w}(1+C/\ell)\) for some fixed \(C\). This has mean \(O(1)\) over \(0<|w|\le W\), uniformly in \(W\ge1\), by expanding over squarefree divisors and summing the convergent series \(\sum_{d\ \mathrm{squarefree}}C^{\omega(d)}/d^2\). Consequently the total large-order cost is \(O(PH/(T\log^2P))\) without logarithmic losses. All boxes still have side lengths \(P^{1/2}(\log P)^{O(1)}\) whenever there is a large-order part.

For linear slopes choose \(T=\sqrt{P/\log P}\); the small-order cost \(O((HT+T^2)/\log P)\) is \(o(P/\log P)\). For degree at least two the smaller cost \(O(T^2/\log P)\) allows a larger radius: if \(H\ge\sqrt P\), set \(T=\sqrt P\sqrt{H/(\sqrt P\log P)}\), and otherwise take \(T=\sqrt{P/\log P}\). Both errors are \(o(P/\log P)\) at the respective stated widths. Exact-center pairs are handled as in §§1 and 4.
