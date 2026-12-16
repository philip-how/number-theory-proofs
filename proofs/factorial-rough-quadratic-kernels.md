# Rough quadratic kernels of fixed factorial shifts

*AI-assisted proof note.* Fix a positive squarefree \(c\), and for large \(n\) write
\[
 U_n=n!/c+1=d_n y_n^2,\qquad d_n\ \text{squarefree}.
\]
The kernel of \(n!+c\) itself is \(c d_n\). All prime factors of \(d_n\) are greater than \(n\), \(d_n\equiv1\bmod8\), and its quadratic character equals 1 on every integer all of whose prime factors are at most \(n\). These facts follow from \(n!/c\equiv0\) at all primes up to \(n\) and from \(U_n\equiv1\bmod8\). The results below constrain **small kernels**, not squarefreeness.

## Pointwise restriction on prime shape

Fix \(1<v<\sqrt e\) and \(\delta>0\). For all large \(n\), no \(d=d_n>1\) can have largest prime \(P\le n^{2v}\), every other prime at most \(n^v\), and
\[
 \omega(d)-1\le (1-\delta)\log_2\log n.
\]
In particular this rules out the indicated prime shape throughout any fixed polynomial kernel height, and even when \(\log d\le(1-\delta)\log n\log\log n/\log2\).

Choose \(v<u<\sqrt e\) and \(N=\lfloor n^u\rfloor\). The character sum through \(N\) is at least \(2\Psi(N,n)-N=(1-2\log u+o(1))N\gg N\). This smooth-number estimate in the present range follows directly by summing \(\lfloor N/p\rfloor\) over \(n<p\le N\), since \(u<2\) and a nonsmooth integer has exactly one such prime factor.

Apply [Cochrane–Granville–Zheng, Proposition 7](https://arxiv.org/html/2601.10927v1#S6.SS2) to remove the \(k=\omega(d)-1\) prime factors \(q_i\ne P\) one by one, leaving modulus \(P\). The shift ranges \(H_i=\lfloor(N/q_i)^{2/3}\rfloor\) are bounded below by a fixed power of \(n\) and are smaller than \(n<P\). For distinct pairs of shifts at each step, the final polynomial is the product of \(2^k\) shifted linear factors. It is nonsquare modulo \(P\): its root multiplicities modulo two are the coefficients, up to a monomial, of
\[
 \prod_{i=1}^k\bigl(T^{q_i h_{i,0}}+T^{q_i h_{i,1}}\bigr)
 \pmod{T^P-1}
\]
over \(\mathbb F_2\). Evaluation at a primitive \(P\)-th root shows this product is nonzero, since every shift difference is nonzero modulo \(P\). This handles collisions between individual shifted roots. Weil and completion bound the last normalized sum by \(O((2^k+1)\log P(P^{-1/2}+\sqrt P/N))=n^{-\kappa+o(1)}\) for some \(\kappa>0\). Proposition 7 bounds the original normalized sum by \(4\sum_i H_i^{-2^{-i}}\) plus four times the terminal average to the power \(2^{-k}\). As \(2^k\le(\log n)^{1-\delta}\), this is \(o(1)\), a contradiction. The case \(k=0\) uses the same completion estimate directly.

## Density-one restriction at log-squared kernel height

Put \(L=\log X\), \(l=\log\log X\). Fix \(b>0,\lambda>0\) with \(2b\log2+\lambda<1\). Then at most
\[
 O_\epsilon(X^{2b\log2+\lambda+\epsilon})
\]
rows \(X<n\le2X\) have \(d_n\le\exp(b L^2)\) and all prime factors of \(d_n\) at most \(\exp(\lambda L^2/l)\). With **any fixed polynomial cap** on the largest factor, the same formula holds with \(\lambda=0\). This enlarges the log-height scale in the structured case; it is not an improvement to the [unrestricted kernel bound](factorial-squares-polylogarithmic-count.md).

Write \(V=\exp(bL^2)\), choose \(a_0\in(2b\log2+\lambda,1)\), and test the candidate characters at integers \(m\le N=\lfloor\exp(a_0 L^2/l)\rfloor\). Every row supplies a character equal to 1 on the support \(S\) of \(X\)-smooth test integers. By [Hildebrand's estimate](https://doi.org/10.1016/0022-314X(86)90013-2), applicable since \(\log X\) dominates any fixed power of \(\log\log N\), and the Dickman estimate, \(|S|=N X^{-a_0+o(1)}\).

For two different characters with kernels \(d,d'\le V\), their product is the primitive character of conductor \(D=dd'/g^2>1\) times \(1_{(m,g)=1}\), where \(g=(d,d')\). Dropping this indicator costs \(O(NL/X)=o(|S|)\), since all prime factors exceed \(X\). Choose \(\gamma>\lambda/a_0\) (small positive for polynomial cap) and \(\sigma>0\) so that \(2b\log2<a_0(1-\sigma-\gamma)\). Every prime factor of \(D\) is at most \(N^\gamma\). Fix \(\gamma<\beta<1\); if \(D\le N^\beta\), Pólya–Vinogradov gives \(o(|S|)\). Otherwise greedily select a product \(R\mid D\) between \(N^{\beta-\gamma}\) and \(N^\beta\). Group the remaining factors into coprime blocks \(q_i\le N^{1-\sigma}\), each but the last greater than \(N^{1-\sigma-\gamma}\). It follows that
\[
 k\le (2b/(a_0(1-\sigma-\gamma))+o(1))l,\qquad 2^k\le L^{1-\xi}
\]
for some fixed \(\xi>0\). The shift lengths \(H_i\) in Proposition 7 satisfy \(H_i\ge N^{2\sigma/3+o(1)}\).

At a prime \(p\mid R\), the parity-polynomial proof above still makes the terminal polynomial nonsquare unless \(p\) divides some \(h_{i,0}-h_{i,1}\). By CRT, Weil and [completion as in Lemma 5 of Cochrane–Granville–Zheng](https://arxiv.org/html/2601.10927v1#S6), the average terminal normalized sum is bounded by a constant times
\[
 (1+R\log R/N)\,B^{\omega(R)}R^{-1/2}\,
 \mathbb E_h\prod_{\substack{p\mid R\\p\mid\prod_i(h_{i,0}-h_{i,1})}}\sqrt p,\qquad B=O(2^k+1).
\]
The average is the distinct-pair subprobability with denominator \(\prod_i H_i^2\). For each squarefree \(s\mid R\), assign every prime of \(s\) to a witnessing shift index. The count of ordered distinct pairs congruent modulo \(s_i\) is at most \(H_i^2/s_i\) (Lemma 7 of the same paper). Thus the probability of divisibility by \(s\) is at most \(k^{\omega(s)}/s\). Expanding the product with factors \(\sqrt p-1\) bounds the expectation by \(\prod_{p\mid R}(1+k/\sqrt p)=1+o(1)\), since the primes are greater than \(X\). Moreover \(B^{\omega(R)}=R^{o(1)}\). The terminal expression therefore decays exponentially in \(\log N\), and after taking the \(2^k\)-th root in Proposition 7 the entire normalized sum is \(O((k+1)\exp(-c_0 L^{1+\xi}/l))=o(|S|/N)\). All these bounds are uniform in the candidate pair.

If there are \(J_0\) candidate characters, their Gram matrix has top eigenvalue at least \(J_0|S|\), using the constant columns on \(S\). The diagonal is at most \(N\) and the off-diagonal entries are \(o(|S|)\). Hence \(J_0\le (1+o(1))N/|S|=X^{a_0+o(1)}\). The trivial kernel \(d=1\) can simply be counted separately.

## Passing from kernels to rows

For any fixed kernel \(d\), there are \(O_c(\log^2 X)\) rows in the dyad, with no height dependence. Here is a version of the split-prime argument explaining that uniformity. Work in \(M\le i\le M+H\), \(H=\lfloor hM/\log(2M)\rfloor\) for small fixed \(h\). Set \(z_i=\sqrt{1+i!/c}=y_i\sqrt d\), \(v_p=v_p(M!/c)\) for odd primes \(p\le M\), and \(v_2=v_2(M!/c)-1\) in the weight at 2. Write \(W=\log(M!/(2c))\). At one place above each \(p\le M\), choose the sign for which \(z_i\) is congruent to that sign modulo \(p^{v_p}\); all these primes split if \(d>1\), and the sign choice follows from \((z_i-1)(z_i+1)=i!/c\). At 2 the smaller of the two valuations is one. Form unit sign vectors with squared coordinate weights \(v_p\log p/W\).

For \(i<j\), put \(P=j!/i!\). For signs \(s,t\), the integer of \(\mathbb Q(\sqrt d)\)
\[
 E_{st}=(z_j-t)^2-P(z_i-s)^2
\]
is nonzero: if zero then \(z_j-\sqrt P z_i=t-\sqrt P s\), whose left side is \((1-P)/(z_j+\sqrt P z_i)=o(1)\) whereas the right side has modulus at least \(\sqrt P-1\). In both embeddings \(|E_{st}|\ll P z_i\) by cancellation of the factorial terms, so \(\log|\mathrm{Norm}\,E_{st}|\le W+3H\log(2M)+O_c(1)\), independently of \(d\). The norm for \(s=t=1\) is divisible by \(p^{2v_p}\) at all agreeing signs (use the conjugate place for two negative signs), and the mixed-sign norm similarly tests disagreeing signs. The resulting off-diagonal absolute inner product is at most \((3H\log(2M)+O_c(1))/W\). For \(d=1\), use each of the four rational integers \(E_{st}\) without taking a quadratic norm, and add each pair of quadrants, giving the same bound.

The squared 2-coordinate weight is asymptotic to \(\log2/\log M\); choose \(h\) so the off-diagonal bound is at most half this. Comparing the coordinate lower bound for the top Gram eigenvalue to its row-sum upper bound gives \(O_c(\log M)\) rows per window. There are \(O(\log X)\) windows. Multiplying by the kernel count and letting \(a_0\) approach \(2b\log2+\lambda\) proves the stated result.
