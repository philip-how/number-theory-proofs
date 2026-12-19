# Class-count obstruction to nearby square owners two factorial rows apart

*AI-assisted proof note. Unconditional. This is a two-owner theorem, not an exclusion of isolated prime squares.*

Fix nonzero integers \(c,c'\), write \(F=(n+2)!\), and suppose \(P^2\mid n!+c,\ Q^2\mid F+c'\), for distinct primes \(P,Q\). Set \(p=\min(P,Q)\). For every fixed \(\alpha<1/6\), almost every row \(n\) has
\[
            |P-Q|>\eta (p^4/F)^{1/3}
            \qquad\text{whenever }p\ge F^{1/3}n^{-\alpha},
\]
with fixed \(\eta>0\). No congruence progression is required. More precisely, in \(X\le n\le 2X\), the exceptional row count is \(O_\epsilon(X^\epsilon)\) for every fixed \(\epsilon>0\) if \(c+4c'\ne0\), and \(O(\sqrt X\log X)\) if \(c+4c'=0\). Constants can depend on the shifts and \(\alpha\). One may also use the endpoint lower cutoff \(p\ge K F^{1/3}n^{-1/6}\) with a sufficiently large fixed \(K\).

## Previously obtained local restrictions

Use the [adjacent and two-step cubic reduction](factorial-adjacent-index-prime-owner-spacing.md). Put \(A=(n+1)(n+2)\), \(C=Ac\), and \(h=|P-Q|\). If the gap bound fails in the stated range, the adaptive calculation gives \(a=2h\), \(b>0\), and
\[
        b h^2=4|c'-C|,\qquad b\ll n^{2/3+2\alpha}=o(n).
\]
At the endpoint cutoff, \(b^3\sim16|c|n^2F^2/p^6\), so the same argument gives \(b<n\) by choosing \(K\) large. The reduction produces an irreducible cubic \(P_0(T)=T^3-3b^2h^2T-8b^2h(C+c')\), with an integral value \(P_0(b(2p+h))=8a b^2 F\). Its discriminant has squareclass \(-3Cc'\). The established local tests show the following if all primes dividing \(b h\) are at most \(n+2\).

1. No finite inertia contains a 3-cycle. At primes dividing \(6cc'\) use strong Hensel; at the other primes dividing \(b h\) use the endpoint valuation argument. Away from these primes the cubic cannot have triple reduction.
2. No prime \(\ell\le n+2\) can be unramified with 3-cycle Frobenius. Small \(\ell\le\sqrt{n+2}\) are covered by strong Hensel. The endpoint test covers primes dividing \(b h\). At the other larger primes, a divisor of \(A\) has valuation one in \(A\), hence ramifies in the quadratic resolvent, while if it does not divide \(A\) the cubic discriminant is a unit and the factorial congruence gives a simple root.

The cyclic case is impossible by (1) and Minkowski. In the \(S_3\) case the splitting field is an unramified cyclic cubic extension over the quadratic field \(E=\mathbb Q(\sqrt{-3Cc'})\), with quadratic discriminant \(\Delta\). It is unramified also at real places by odd degree. The ordinary ideal class group of \(E\) thus has a surjective Artin character of order three. Every prime ideal over a rational prime \(\ell\le n+2\) has trivial Artin value. Indeed a relative nontrivial value at an inert rational prime is impossible since the rational Frobenius is a transposition and its square is trivial. At a ramified rational prime the absolute inertia is at most a transposition and its normalizer has order two. A split unramified rational prime with nontrivial relative Artin value would have absolute Frobenius a 3-cycle, contrary to (2).

## Counting the ideal classes

Write \(H=\sqrt{|\Delta|}\ll_{c,c'} X\). If \(H\le n+2\), Minkowski gives an integral ideal of norm at most \(H\) in each class, whose prime factors all lie over rational primes at most \(n+2\). That contradicts surjectivity. Hence assume \(H>n+2\).

Any integral ideal of norm at most \(H\) in a class with nontrivial Artin value has a prime ideal factor over \(q>n+2\). Such a factor has degree one (since \(q^2>H\)) and the cofactor ideal has bounded norm, depending only on the shifts. There are at most two prime ideals over any rational prime and a uniformly bounded number of ideals of bounded norm in a quadratic field (at norm \(v\) there are at most \(\tau(v)\)). Thus there are \(O(H/\log X)\) possible ideals, by the prime number theorem upper bound.

For imaginary \(E\), pick a Minkowski representative of norm at most \(H\) in each of the two-thirds of ideal classes with nontrivial Artin value. This gives \(h_E\ll H/\log X\). For real \(E\), take a cycle of reduced ideals in each such class, using the [classical quadratic-irrational correspondence](https://link.springer.com/article/10.1007/s00605-026-02202-5). A reduced ideal with associated quotient \(\xi=(v+\sqrt\Delta)/(2u)\), \(\xi>1\) and \(-1<\bar\xi<0\), has norm \(u<H\). Since its Artin value is nontrivial, \(u>n+2\); hence
\[
                      1<\xi<H/u\ll_{c,c'}1 .
\]
The product of quotients around a complete cycle is a unit greater than one: multiply the continued-fraction matrices \(\left(\begin{smallmatrix}\lfloor\xi\rfloor&1\\1&0\end{smallmatrix}\right)\) and use the eigenvalue on the vector with slope the starting quotient. The product is an algebraic integer of norm \(\pm1\) by the integer determinant. Its logarithm is at least the regulator \(R_E\). Thus each class of nontrivial Artin value provides \(\gg_{c,c'} R_E\) distinct reduced ideals of norm at most \(H\); distinct reduced quotients give distinct ideals since their conjugates in \((-1,0)\) cannot differ by an integer. Counting them yields \(h_E R_E\ll H/\log X\).

Both class number formulas now imply \(L(1,\chi_\Delta)\ll1/\log X\). But [Granville and Soundararajan, Proposition 2.2](https://dms.umontreal.ca/~andrew/PDF/L1chi2002.pdf) gives \(L(1,\chi_\Delta)\gg_{\epsilon}1/\log\log X\), outside \(O_\epsilon(X^\epsilon)\) primitive discriminants of conductor at most \(O(X^2)\): apply their short Euler product with a sufficiently large fixed exponent, and bound it below by \(\prod_{p\le(\log X)^B}(1+1/p)^{-1}\). Since \(H>n+2\), the square multiplier between the fixed constant times \(A\) and its fundamental discriminant is bounded: \(4(-3cc')A=\Delta k^2\) for some bounded positive integer \(k\). For each \(\Delta,k\) there are at most two rows solving this quadratic equality. Thus there are only \(O_\epsilon(X^\epsilon)\) rows where the class-count contradiction can fail.

## When a prime of \(h\) is above the endpoint

It remains to count rows admitting a prime \(\ell>n+2\) dividing \(b h\). It must divide \(h\) since \(b=o(n)\), so \(\ell^2\mid d_0=c'-c(n+1)(n+2)\). Write \(d_0=j\ell^2\) with a nonzero signed integer \(j\) in a fixed bounded set. Then
\[
                   c(2n+3)^2+4j\ell^2=c+4c'.
\]
If the right side is nonzero, the reduced rationals \((2n+3)/\ell\) must lie within \(O(X^{-2})\) of the fixed positive square root of \(-4j/c\); if that square root does not exist there are no large solutions. Two such distinct reduced rationals with denominators \(\ell\asymp X\) differ by \(\gg X^{-2}\). If the rational were not reduced, primality and \(0<2n+3<2\ell\) would force \(2n+3=\ell\), impossible for large \(\ell\) in the nonzero-constant equation. Thus there are \(O(1)\) possibilities per dyad.

If \(c+4c'=0\), then \(d_0=c'(2n+3)^2\), forcing \(\ell=2n+3\). Write \(h=k\ell\); \(k\) belongs to a fixed finite set and \(bk^2=4|c'|\). Choose the prime \(P_*\) belonging to the later fixed shift \(c'\). Its exact owner equation, reduced at any good test prime \(q\le X\), is
\[
        2k\ell\,c'=b P_*^2(P_*+\operatorname{sgn}(c')3k\ell/2),\qquad
        \ell=-\operatorname{sgn}(c')\,\frac{2P_*^3}{k(3P_*^2-k^2)}
                        \pmod q .
\]
The denominator cannot vanish in an admissible solution. The rational map has degree three with simple critical points at \(\pm k\) and a triple point at zero. Hence its geometric monodromy is \(S_3\), and its image occupies \(2q/3+O(\sqrt q)\) residue classes. The same [additive large-sieve test](factorial-below-root-prime-owner-ratio-sieve.md#sieve-on-the-ratio-integer) as for adjacent indices gives \(O(\sqrt X\log X)\) possible \(n=(\ell-3)/2\) for each \(k\), as claimed.
