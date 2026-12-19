# Wide-lag spacing of prime-square owners in shifted factorials

*AI-assisted proof note. Unconditional. This rules out close pairs of actual prime-square divisors on almost all rows; it neither excludes an isolated divisor nor requires the shifts themselves to be squarefree.*

Fix a finite set \(\mathcal C\) of nonzero integer shifts and \(0<\tau<1/3\). For almost every \(n\), simultaneously for every \(1\le j\le n^{1/3-\tau}\) and \(c,c'\in\mathcal C\), the following holds. If distinct primes \(P,Q\) satisfy
\[
             P^2\mid n!+c,\qquad Q^2\mid (n+j)!+c',
\]
put \(p=\min(P,Q)\) and \(F=(n+j)!\). Then
\[
                         |P-Q|>\eta (p^4/F)^{1/3}
\]
for a sufficiently small fixed \(\eta>0\). In a dyad \(X\le n\le2X\), the number of rows with any exception is
\[
 O_{\tau,\mathcal C}\big(
     \max(X^{5/6-\tau},X^{1-2\tau})\log X
                     \big).
\]
For each single fixed lag the count is \(O_{\mathcal C,j}(\sqrt X\log X)\), with no restriction on the scale of \(p\). The [adjacent-index proof](factorial-adjacent-index-prime-owner-spacing.md) and [two-step class-count proof](factorial-two-step-class-count-spacing.md) retain their stronger pointwise cases and sharper two-step exceptional counts in their stated ranges.

## A cubic independent of the prime gap

Put \(A_j(n)=\prod_{i=1}^j(n+i)\), \(C=c A_j(n)\), \(d_0=c'-C\), and \(h=|P-Q|\). Treat the two owners as divisors of the respective shifts \(C,c'\) of the common base \(F\). Denote the shifts by \(s_1,s_2\) in the order of the primes \(p,p+h\), and define
\[
 b=(F+s_1)/p^2-(F+s_2)/(p+h)^2,\quad
 B=2h(F+s_1)/p^2-bp,\quad B'=2h(F+s_2)/(p+h)^2-b(p+h).
\]
Suppose \(1\le h\le\eta(p^4/F)^{1/3}\). As in the [adaptive binomial comparison](factorial-one-owner-matching-root-windows.md#separation-without-any-rational-centre), \(b>0\), the leading integer vanishes identically, and
\[
                         B=3bh/2,\qquad B'=-3bh/2,
                         \qquad bh^2=-4(s_2-s_1).
\]
The rounding here is uniform in \(j\le(2X)^{1/3-\tau}\): \(p\gg F^{1/4}\), \(h/p=o(1)\), and \(|C|\le \exp(O(j\log X))\), so the shift errors after division are \(o(1)\). The remaining second-coefficient error is \(O(Fh^3/p^4)\) with absolute constant, made small by \(\eta\).

Choose the owner \(Q\) of the later fixed shift \(c'\). If it is smaller, put \(u=Q/h\); if it is larger, put \(u=-Q/h\). In the first case \(bh^2=4d_0\) and \(B=3bh/2\); in the second case \(bh^2=-4d_0\) and \(B'=-3bh/2\). Substitution gives in either orientation
\[
                     F+c'=2(c'-c A_j(n))\,f(u),
                     \qquad f(U)=U^2(U+3/2).
\]
In particular, at any prime \(\ell\le X\) not dividing \(2c'h\), \(n\) must admit a root of
\[
                     f(U)=\frac{c'}{2(c'-c A_j(n))}\pmod{\ell}.
\]
If the denominator on the right vanishes, there is no solution to the undivided congruence. The decisive point is that the reduction condition does not otherwise depend on \(h\), even though \(h\) can grow with the factorial index gap.

## Uniform local proportion

Use primes \(\ell>j+3\) not dividing \(6cc'\operatorname{disc}(A_j')\), ignoring the constant derivative case \(j=1\). The derivative of \(A_j\) has \(j-1\) simple real roots, by Rolle between the distinct real roots of \(A_j\). Its height has logarithm \(O(j\log(2j))\), hence its nonzero discriminant has logarithm \(O(j^2\log(2j))\) by a resultant bound. For these good primes the polynomial \(c'-c A_j(n)\) has roots of multiplicity at most two over \(\overline{\mathbb F}_\ell\).

Over \(\overline{\mathbb F}_\ell(n)\) the cubic in \(U\) is irreducible: a rational root would make every pole on the right have order divisible by three, whereas there is a finite pole of order one or two. Its smooth projective curve is a tame degree-three cover of the \(n\)-line. The only branch values come from \(A_j(n)=0\), \(c'-c A_j(n)=0\), and infinity: the critical values of \(f\) are \(0,1/2,\infty\). Riemann–Hurwitz bounds its genus by \(O(j)\). The Weil bound then gives \(\ell+O(j\sqrt\ell)\) total rational \((n,U)\) pairs on nonsingular affine fibers, since at most \(O(j)\) points lie over omitted fibers.

On a nonsingular fiber with right side \(t\), the discriminant of \(f(U)-t\) is \((27/2)t(1-2t)\), with squareclass \(-3cc' A_j(n)\). A nonsquare discriminant is exactly the single-root case: the cubic is separable and the odd Frobenius permutation is a transposition. The quadratic character sum bound for the squarefree polynomial \(A_j\) therefore gives \(\ell/2+O(j\sqrt\ell)\) single-root fibers. All other nonsingular fibers have either zero or three roots. Combining with the total point count and adding back the \(O(j)\) excluded residues proves an allowed count
\[
                              2\ell/3+O(j\sqrt\ell).
\]

## Row-dependent primes in the sieve

On the dyad choose \(Q_0=\max(X^{1/2},X^{2/3-\tau})\), up to constant rounding, and test primes \(\ell\asymp Q_0\) with \(\ell\le X\). There are \(\gg Q_0/\log Q_0\) good test primes uniformly in the allowed \(j\), since the omitted divisors of the derivative discriminant number \(O(j^2\log(2j)/\log Q_0)=o(Q_0/\log Q_0)\). Also \(j/\sqrt{Q_0}=o(1)\), so the allowed residue proportion is uniformly below, say, \(3/4\) for large \(X\).

Fix \(j,c,c'\) and select one witnessing pair for each exceptional row in a set \(\mathcal S\). The selected gap obeys \(h^2\le 4|d_0|\), hence at most \(O(j\log X/\log Q_0)\) test primes divide it. Counting incidences, only \(O(j\log X/\log Q_0)\) test primes can have more than a fixed small fraction, say \(1/20\), of the rows with \(\ell\mid h\). Discard those primes; almost all the test primes remain. At each remaining prime at least \(19/20\) of \(\mathcal S\) lies in at most \(3\ell/4\) residue classes. If \(N_a\) counts the full population in each residue class, additive orthogonality and Cauchy yield
\[
       \sum_{t=1}^{\ell-1}\left|\sum_{n\in\mathcal S}
            e^{2\pi i tn/\ell}\right|^2
       =\ell\sum_a N_a^2-|\mathcal S|^2
       \gg |\mathcal S|^2 .
\]
The additive large sieve for all the reduced fractions with these denominators gives \(|\mathcal S|\ll (X+Q_0^2)\log Q_0/Q_0\ll Q_0\log X\). Sum over the fixed shift set and \(j\le(2X)^{1/3-\tau}\). This proves the dyadic bound and the density-one conclusion. For fixed \(j\) take \(Q_0\asymp\sqrt X\) instead.


The lag menu can reach \(J=X^{1/3}/(\log X)^B\) in each dyad for every fixed \(B>2/3\). Use
\[
 Q_0=\max\!\left(\sqrt X,\ K J^2\log(2J),\ K J\log X\right)
\]
with a sufficiently large fixed \(K\). The omitted derivative-discriminant primes and the high-incidence primes now cost only a small fixed fraction of the tests, rather than necessarily \(o(1)\) of them. The uniform Weil error is still \(o(\ell)\) when \(J\) grows, since \(J/\sqrt{Q_0}\ll1/\sqrt{\log(2J)}\). Thus the same proof gives \(O(JQ_0\log X)=o(X)\) exceptional rows over the whole menu. Replacing \(X\) by \(n\) in the endpoint changes only fixed dyadic factors.

The equal-owner case would require \(P^2\mid d_0\), so it cannot occur at the factorial scale \(p\gg F^{1/4}\) used in the argument; the theorem makes no assertion about equal owners at smaller scales. Nor does it imply that either row is free of square divisors.

## Only one collision over a linear range of lags

There is a complementary pointwise sparsity assertion for long lags. Fix the two shifts \(c,c'\) and \(0<\epsilon<1/12\). For any sufficiently large earlier row \(n\), among
\[
                     (1/6+\epsilon)n\le j\le(1/3-\epsilon)n
\]
there is at most one \(j\) with a distinct-prime pair violating the gap bound. In fact the same uniqueness holds for the possible pairs over any lag menu with \(A_j(n)/N^{1/6}\to\infty\) uniformly, where \(N=n!\), if the smaller prime is at least a sufficiently large fixed multiple of \(A_j(n)\).

To see this, write \(A=A_j(n)\) and \(F=AN\). The integer \(D=2B'+3bh\) satisfies \(D(2p+h)=bh^2+4(s_2-s_1)\) by the exact square equations, so
\[
                       |D|\ll Fh^3/p^4+A/p .
\]
Here \(b/h=(2F/p^3)(1+O(h/p+p/(Nh)))\), by the real cofactor drop and the moving-shift error. Under the gap hypothesis and \(p\gg A\) with large constant, both terms in the bound for \(D\) are small, forcing \(D=0\). In the displayed linear lag band, \(h\ge1\) already forces \(p\gg F^{1/4}\), hence \(A/p=o(1)\) because \(A=N^{j/n+o(1)}\) there. Thus \(bh^2=4|c'-Ac|\), and the earlier owner \(P\) is the smaller prime if \(c>0\), the larger if \(c<0\).

Solving the cofactor-drop relation for the integer gap gives
\[
       h=(2|c|/N)^{1/3}P
                       +O_{c,c'}(h/A+h^2/p+P/N).
\]
Indeed \(h^3=2|c|p^3/N\) times \(1+O(1/A+h/p+p/(Nh))\), and replacing \(p\) by \(P\) introduces only an error of order \(h^2/p\). We have \(h\ll N^{1/6}\) and \(h^2/p\ll N^{-1/6}\), since \(P\le\sqrt{N+c}\). If \(A/N^{1/6}\to\infty\), the error is \(o(1)\). Thus \(P\) determines \(h\) uniquely, and the sign of \(c\) determines the later prime \(Q\).

The exact cubic then determines \(A\) as well. Put \(\sigma=+1\) if \(Q\) is smaller and \(-1\) otherwise, so \(P=Q+\sigma h\). Since \(2f(U)-1=(U+1)^2(2U-1)\), the equation \(F+c'=2(c'-Ac)f(\sigma Q/h)\) simplifies to
\[
       A\left(\frac{N+c}{P^2}h^3+c(\sigma\,2Q-h)\right)
                                      =c'(\sigma\,2Q-h).
\]
The right side is nonzero, giving uniqueness of \(A\), and also \(A\mid c'(\sigma\,2Q-h)\). The products \(A_j(n)\) are strictly increasing in \(j\). Finally, at such long lags the nonvacuous gap bound requires \(P\gg (AN)^{1/4}\), so two different eligible earlier primes would have the product of their squares larger than \(N+c\). There is at most one such earlier prime. This completes the pointwise uniqueness proof; it does not force the remaining possible pair to exist or to be absent.
