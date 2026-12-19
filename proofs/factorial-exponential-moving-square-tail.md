# Moving factorial-divisor shifts with no very small square cofactor

*AI-assisted proof note. Unconditional. This is a uniform near-root exclusion; arbitrary prime-square divisors are still uncontrolled.*

Fix nonzero signed shifts \(c\) allowed to vary with \(n\), write \(C=|c|\), and impose
\[
                 C\mid n!/\operatorname{rad}(n!).
       \tag{1}
\]
In particular the normalized integer \(N=n!/C\) has exactly the primes at most \(n\) in its support. Put \(\mathcal L(n)=(\log n)^2/\log\log n\). For a sufficiently small fixed \(\delta>0\), consider shifts \(C\le\exp(\delta n)\). If \(w^2\mid n!+c\), write \(Q=(n!+c)/w^2\) for the positive cofactor. Then:

- For almost all rows \(n\), **no** such shift of arbitrary support and square divisor leaves \(Q\le\exp(B\mathcal L(n))\), for any fixed \(B<26/15\).
- If additionally \(\omega(C)\le n^{o(1)}\) uniformly on the permitted labels, the same assertion holds for any \(B<2\). The number of labels \((n,c)\) in a dyad with such a cofactor is \(O_\epsilon(X^{B/2+\epsilon})\). For bounded \(\omega(C)\), the number of labels with \(Q\le n^A\) for fixed \(A\) is \(O_A((\log X)^2)\), with constants also depending on the support-size bound. The prime support itself need not be fixed.
- In the same sparse-support exponential range, for any \(b<3\) and \(b/3<\theta<1\), almost every row has the following simultaneous property: every such cofactor \(Q\le\exp(b\mathcal L(n))\) contains a prime \(p>\exp(\theta\mathcal L(n))\) of valuation exactly one in \(Q\). If the removed square is a prime square, that valuation is exactly one in the original integer too.

The earlier [small-cofactor inventory](factorial-squares-polylogarithmic-count.md) already gives power and polynomial-cap results for small moving shifts; the new point here is the exponential range of (1) and its simultaneous row-wise control.

## Character lists do not see the shift size

Let \(s=\operatorname{sgn}c\), and write \(N+s=D y^2\) with \(D>0\) squarefree. The signed squarefree kernel \(t=sD\) of \((n!+c)/c=1+n!/c\) has no prime factor at most \(n\), is \(1\bmod8\), and its quadratic character is identically one on \(n\)-smooth integers. These follow from (1), since \(N\equiv0\bmod p\) for every prime \(p\le n\), and \(v_2(N)\ge3\) for large \(n\) by the exponential cap with sufficiently small \(\delta\). Moreover
\[
                                  D\mid Q,
       \tag{2}
\]
since every prime of \(D\) is greater than \(n\), does not divide \(C\), and has odd valuation in \(n!+c=C D y^2\), unchanged modulo two by removing a square.

Here is the existing [Burgess character-list mechanism](factorial-squares-polylogarithmic-count.md#a-subexponential-kernel-count-from-burgess-packing) in the normalized variables. In \(X\le n\le2X\) suppose \(|t|\le\exp(B'\mathcal L(X))\) for \(B'<2\). Choose \(B'/2<a<1\), and test the list of distinct signed \(t\)'s on \(m\le M=\lfloor\exp(a\mathcal L(X))\rfloor\). There are \(M X^{-a+o(1)}\) \(X\)-smooth test integers by the Dickman estimate. All characters in the list equal one there. For distinct \(t,t'\), their product is the primitive nonprincipal quadratic character of conductor \(q=\operatorname{sf}(|tt'|)\), with coprimality to their common factor \(g\) added. Opposite signed kernels with the same absolute value cannot both be \(1\bmod8\), so \(q>1\). Omitting coprimality costs at most \(M\sum_{p\mid g}1/p=MX^{-1+o(1)}\), since all such primes exceed \(X\). The primitive conductor \(q\le\exp(2B'\mathcal L(X))\) satisfies \(M\ge q^{1/4+\epsilon_0}\) for some fixed \(\epsilon_0>0\). Burgess gives normalized cancellation \(O(q^{-\eta})\), which is \(o(X^{-a})\) for \(q>X^K\) and a sufficiently large fixed \(K\); for \(q\le X^K\), Pólya–Vinogradov gives this stronger bound because \(M\) is superpolynomial. Squaring the sum of all characters and summing through \(M\) now bounds the list size by \(X^{a+o(1)}\). Take \(a\) arbitrarily close above \(B'/2\), and then \(B'\) arbitrarily close above the desired \(B\). A polynomial cap on \(|t|\) instead gives \(O_A(1)\) classes: use a sufficiently long fixed polynomial test interval, with a positive limiting smooth proportion.

## Lifting a signed class back to labels

For each fixed \(t=sD\) apply the [uniform polynomial-factorial count](factorial-polynomial-uniform-count-and-multiplicities.md) at degree two to
\[
                         D y^2-s=\frac{n!}{C}.
\]
Its coefficients have log height \(o(X)\) in the ranges considered, and the moving rational multiplier \(1/C\) has log height at most \(2\delta X\). Thus there are \(O((\log X)^2)\) distinct \(y\)'s for each class. This application alone counts distinct arguments, **not** physical labels, when \(C\) is exponential.

For each repeated \(y\), the normalized \(N\) and sign \(s\) are fixed, and each compatible index determines \(C=n!/N\). Under (1) all compatible rows have the same prime support \(\{p:p\le n\}\), so they lie within one prime gap. [Guth–Maynard, Corollary 1.4](https://arxiv.org/pdf/2405.20552) gives, for each \(\gamma>2/15\) and almost all starts \(n\in[X,2X]\), a prime in \((n,n+X^\gamma]\). Restricting to those good starts, the multiplicity for an individual \(y\) is \(O(X^\gamma)\), by starting at its earliest good row. Thus all good row labels with the stated cofactor cap number \(X^{B/2+\gamma+o(1)}\). If \(B<26/15\), choose \(\gamma>2/15\) close enough below \(1-B/2\); the discarded starts already form a density-zero set. This proves the first assertion, without claiming the same label count on the exceptional starts.

For the sparse-support alternative, suppose \(\omega(C)\le R(X)\) uniformly on the dyad. If rows \(n<m\) share \(N\), the consecutive product \(m!/n!=C_m/C_n\) is supported on at most \(2R(X)\) primes. That product includes a multiple of every prime up to \(m-n\), so \(\pi(m-n)\le2R(X)\) and \(m-n\ll R(X)\log(2+R(X))\). Thus multiplicity is \(X^{o(1)}\) when \(R(X)=X^{o(1)}\), and bounded when \(R(X)\) is bounded. This proves the claimed label counts and the density-one assertion for \(B<2\).

## Exact-once large primes in the sparse-support case

Suppose \(|t|\le\exp(b'\mathcal L(X))\) with \(b'<3\), and all its prime factors are at most \(\exp(\theta'\mathcal L(X))\) for fixed \(b'/3<\theta'<1\). The [smooth-conductor packing proof](factorial-small-cofactor-exact-once.md) using Cochrane–Granville–Zheng bounds the number of such signed classes by \(O_\epsilon(X^{\theta'+\epsilon})\). That proof needs only the small-prime splitting and conductor properties above; it does not use a fixed \(c\) in its character-list part. The per-class argument and sparse-support multiplicity bound here convert this to \(o(X)\) physical labels. Choose \(b'>b\) and \(\theta'>\theta\) with \(b'/3<\theta'<1\), to absorb the dyadic change from \(X\) to \(n\). Thus, on almost all rows, (2) yields an odd-valuation prime \(p>\exp(\theta\mathcal L(n))\) whenever the stated cofactor cap is met. The inequality \(p^3>Q\) forces valuation one in \(Q\). If \(w\) is prime then \(w>Q\) for large \(n\), so \(p\nmid w\). For composite \(w\) no transfer to the original valuation is asserted without that coprimality.

For example, any fixed finite prime support for \(C\) automatically satisfies (1) in the stated exponential range if \(\delta\) is sufficiently small depending on that support. The sparse-support statement also permits the support to vary entirely from row to row.
