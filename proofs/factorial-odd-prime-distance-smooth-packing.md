# Odd-valuation prime divisors beyond the shifted-factorial endpoint

Fix a nonzero integer \(c\). For every fixed \(C>0\), the set of rows \(n\) on which \(n!+c\) has an odd-valuation prime
\[
p>n+C\sqrt{n\log n}
\tag{1}
\]
has lower natural density at least \(\max(0,1-(\log 2)C^2/2)\). In particular for any nonnegative \(g(n)=o(\sqrt{n\log n})\), almost every row has such a prime \(p>n+g(n)\). The density bounds are unconditional. The prime is not asserted to have valuation one, and this does not exclude another prime square on the same row.

The [earlier packing proof](factorial-squares-polylogarithmic-count.md#an-explicit-exponent-from-burgess-packing) bounds the frequency of very small parity kernels. Here we only need to count the rows on which **all** odd-valuation primes are near the endpoint. This makes the pair conductors smooth, allowing an established stronger character bound.

## Small, smooth kernel packing

Fix \(B<1/(2\log 2)\). In a dyadic interval \(X\le n\le2X\), the number of rows whose parity kernel has magnitude at most \(\exp(B(\log X)^2)\) and all its prime factors are at most \(3X\) is \(o(X)\).

Indeed, for all large \(n\) put \(c_0=|c|\) and \(Q_n=(n!+c)/c_0\). This is integral, all its prime divisors are greater than \(n\), and if \(D\) is its positive squarefree kernel then \(\Delta=\operatorname{sgn}(c)D\equiv1\bmod8\). For all odd primes \(p\le n\), \(Q_n\equiv\operatorname{sgn}(c)\bmod p\), so \(\chi_\Delta(p)=1\). The same holds at 2 from the discriminant class. Thus this primitive quadratic character equals one on all \(X\)-smooth integers. Its conductor has primes in \((X,3X]\) in the rows under consideration; the class \(1\) is also allowed. The original parity kernel differs by only the fixed factor \(\operatorname{sf}(c_0)\), whose primes can be ignored in this smoothness restriction.

Write \(L=\log X,\ \ell=\log\log X\) and choose constants \(a<1,\ t<1/\log 2\) with \(at>2B\). Set \(M=\lfloor \exp(aL^2/\ell)\rfloor,\ k=\lfloor t\ell\rfloor,\ K=2^k\). For two distinct characters in the inventory their product is the nonprincipal primitive character of odd squarefree conductor \(q\le\exp(2B L^2)\), multiplied by the condition of coprimality to their shared conductor factor \(g\). Both \(g\) and \(q\) have prime factors in \((X,3X]\).

Use [Goldmakher, Theorem 3.1](https://web.williams.edu/Mathematics/lg5/SCS.pdf#page=7), the Graham–Ringrose character sum estimate with an absolute implicit constant and the explicit parameter \(k\). For squarefree \(q\) its auxiliary \(q'\) may be taken to be \(1\). Since \(\log P^+(q),\log d(q)=O_B(L)\), the exponents in the bound, after bringing them to denominator \(8K-2\), give for a sum of length \(M/d\), \(d\mid g,\ d\le M\), an upper bound of the form
\[
\ll M\, d^{-1+(k+3)/(8K-2)}
\exp\!\left(
 \frac{-(k+3)\log M+\log q+O_B(k^2L+k\ell)}{8K-2}
\right).
\]
By \(at>2B\) the exponent is at most \(-c_1 L^{2-t\log2}\) for some \(c_1>0\). Inclusion–exclusion over \(d\mid g\) costs \(1+o(1)\): the sum of the displayed \(d\)-weights is \(\prod_{p\mid g}(1+p^{-1+(k+3)/(8K-2)})\), and the logarithm tends to zero since \(\omega(g)=O_B(L)\) and \(p>X\). Thus distinct-character correlations through \(M\) are at most \(M\exp(-c_2 L^{2-t\log2})\).

On the other hand, the smooth-number density estimate used in the earlier packing proof gives \(\Psi(M,X)/M=X^{-a+o(1)}\). Indeed for \(u=\log M/\log X\sim aL/\ell\), \(-\log\rho(u)\sim u\log u\sim aL\), in the valid Hildebrand range. Since \(2-t\log2>1\), the pair correlations are negligible compared with this density. If the inventory has size \(J\), its sum of characters equals \(J\) on every smooth test integer. Squaring and summing through \(M\) gives
\[
\Psi(M,X)J^2\le MJ+O\!\left(M e^{-c_2 L^{2-t\log2}}J^2\right),
\]
so \(J\le X^{a+o(1)}\). The [common-class Gram count](factorial-squares-polylogarithmic-count.md#arbitrary-fixed-polynomial-width) then bounds the rows per class by a power of \(\log X\). Its stated proof is uniform here as well: the heights and prime-power losses are \(O_B((\log X)^2)=o(X)\), easily absorbed in the short-window Gram estimate. A normalized label cannot repeat at distinct rows for this fixed shift. Since \(a<1\), the total is \(o(X)\).

## The Wilson-prime budget

Outside a density-zero set of rows, the small-kernel result implies that any row failing (1) has odd-prime logarithmic mass at least \(B(\log n)^2\), for every fixed \(B<1/(2\log 2)\). Here one may first apply the dyadic estimate with a slightly larger fixed \(B\) and then sum over dyads; the change from \(\log X\) to \(\log n\) is negligible.

For such a failed row and an odd-valuation prime \(n<p\le n+C\sqrt{n\log n}\), put \(s=p-1-n\). Wilson gives
\[
p\mid c\,s!-(-1)^s.
\]
Each pair \((s,p)\) arises at most once as \(n\) varies. For \(n\le X\), all these complements satisfy \(s\le S=C\sqrt{X\log X}+O(1)\). The entire log budget of nonzero markers of both parities is
\[
\sum_{\substack{0\le s\le S\\c s!-(-1)^s\ne0}}
\log |c s!-(-1)^s|
=(1/2+o(1))S^2\log S
=(C^2/4+o(1))X(\log X)^2
\]
by Stirling. A zero marker can only occur for \(c=1,s=0\) or \(c=-1,s=1\); each costs \(O(X)\) extra by the prime number theorem. Ignoring \(n<X/\log X\) costs \(o(X)\) rows, and on the remaining range \((\log n)^2\sim(\log X)^2\) uniformly. Primes dividing the fixed shift contribute only bounded log mass. Dividing the total available charge by the minimum failed-row charge and taking \(B\uparrow1/(2\log2)\) proves the claim. The small-\(o\) version follows by taking any fixed \(C>0\) and then \(C\downarrow0\).


The small-kernel packing is unchanged if the smoothness upper bound \(3X\) is replaced by \(X^A\) for any fixed \(A>1\): \(\log P^+(q)=O_A(\log X)\) still enters only the lower-order term in the character estimate. Consequently, fix \(B<1/(2\log 2)\) and any \(A>1\). On almost every row, **every** square divisor \(u^2\mid n!+c\) whose positive cofactor \((n!+c)/u^2\) is at most \(\exp(B(\log n)^2)\) leaves a prime \(>n^A\) of odd valuation in that cofactor. Indeed dividing by a square preserves valuation parity, and the cofactor size bounds the parity kernel. Apply the packing with a slightly larger fixed exponent than \(B\) to pass from dyadic \(X\) to \(n\). This excludes a near-root square divisor with both a small cofactor and smooth parity kernel, not every near-root square divisor.


For each fixed \(B<1/(2\log2)\) the same conclusion holds with \(n^A\) replaced by
\[
\exp\!\left(\gamma_B\frac{(\log n)^2}{(\log\log n)^2}\right)
\]
for some fixed \(\gamma_B>0\). In the packing use \(Q\) up to \(\exp(2B' L^2)\) with \(B<B'<1/(2\log2)\), and cap its prime factors by \(\exp(\gamma L^2/\ell^2)\). Its odd prime factors still all exceed \(X\), so \(\log d(q)=O_{B'}(L)\) is unchanged. In Goldmakher's estimate the additional cost is at most \(O(k^2\log P^+(q))=O_t(\gamma L^2)\) in the numerator before division by \(8K-2\). Choose \(\gamma>0\) small relative to \(at-2B'\); the same power saving and packing apply. A slightly smaller \(\gamma_B\) handles the conversion from the dyadic cutoff to \(n\). Thus any near-root square divisor with cofactor at most \(\exp(B(\log n)^2)\) must, on almost every row, leave an odd-valuation prime beyond this superpolynomial threshold.


### Quantitative exceptional sets for shorter distances

For any fixed \(B<1/(2\log2)\) with the prime bound \(P^+\le X^A\) for fixed \(A\), the packing in fact gives at most \(O_{A,B,\epsilon}(X^{2B\log2+\epsilon})\) exceptional rows in the small-kernel assertion. Choose \(a\) arbitrarily close above \(2B\log2\), and \(t\) close enough below \(1/\log2\); the polylogarithmic per-class count is absorbed by \(\epsilon\).

In particular, for \(0\le G\le X\), the number of rows \(X\le n\le2X\) having no odd-valuation prime \(p>n+G\) is at most
\[
O_{c,\epsilon}\!\left(X^\epsilon+\frac{1+G^2\log(G+2)}{(\log X)^2}\right).
\]
Take a sufficiently small fixed \(B>0\) so the small-kernel exceptional set has size \(O(X^\epsilon)\). Each remaining failed row has large odd-valuation log mass and contributes all but \(O_c(\log X)\) of it to nonzero Wilson markers below \(G\). Here it is better to discard any zero-marker prime on a row directly: there are only boundedly many such primes per row, so their cost is absorbed by that row's \(\gg(\log X)^2\) mass rather than by a separate global count. Summing the nonzero marker capacities gives the bound. For \(G=n^\alpha\), fixed \(0<\alpha<1/2\), the dyadic count is \(O_{c,\alpha}(X^{2\alpha}/\log X)\) after choosing \(\epsilon<2\alpha\).
