# Positive-density full wreath Galois groups at even factorial degrees

AI-assisted proof note, 21 December 2026.

Fix \(c\in\mathbb Z\setminus\{0\}\). On a positive lower density of odd integers \(d\), the polynomial \(\prod_{i=1}^{2d}(T-i)+c\) has Galois group \(C_2\wr S_d\) in its action on roots. This is the largest permitted group because reflection pairs are invariant. Together with the [odd-degree positive-density \(S_n\) theorem](factorial-galois-blocks-symmetric-density.md) this identifies maximal possible groups on positive densities, but does not concern the squarefreeness of \(n!+c\).

Use the centered variable \(Y=T-(2d+1)/2\) and the monic pair polynomial
\[
Q_d(Z)=\prod_{j=1}^d (Z-(j-\tfrac12)^2)+c,\qquad f(Y)=Q_d(Y^2).
\]
The [exact block-moment theorem](factorial-galois-blocks-symmetric-density.md) makes the action on the \(d\) pairs primitive for all sufficiently large \(d\). We first show that this pair action is \(S_d\) on a positive density in each reduced residue class \(d\equiv d_0\bmod M\) consistent with odd \(d\). We may enlarge \(M\) by adjoining 2 and choosing an odd reduced lift of \(d_0\).

Choose an odd auxiliary prime \(s\ge5\) not dividing \(2Mc\). Choose a fixed reduced progression for primes \(\ell\) by requiring \(\ell\equiv1\pmod {4M|c|}\) and choosing a generator class modulo \(s^2\). The first congruence implies \(({-c}/\ell)=1\) by quadratic reciprocity. As in the odd-degree argument take \(\ell\in[X^a,X^b]\), \(1/2<a<b<1\), \(d=\ell k\le X\), \(k=s^2t\), with \(t\) in a fixed reduced progression giving \(d\equiv d_0\pmod M\) and odd \(d\), and with \((t,\ell-1)=1\). Because \(\ell\bmod s^2\) generates, \(s\nmid\ell-1\), so \((k,\ell-1)=1\). The progression for \(t\) is independent of \(\ell\) since \(\ell\equiv1\pmod M\), and reduced. These conditions select \(\gg_{M,c,a,b}X\) distinct \(d\): impose \(t\)-coprimality up to fixed \(Z\), use CRT and PNT in the indicated fixed prime progression, then send \(Z\to\infty\) using a tail \(O_{M,c,a,b}(X/Z)\) as before. Explicitly, finitely many primes dividing the progression modulus are forced, forbidden, or already excluded by the reduced \(t\) progression; imposing their tests leaves a positive fixed relative proportion. At all other primes \(q\), the reciprocal prime average of the local \(t\)-density multiplier is \(1-1/[q(q-1)]\). For \(q>Z\) the number of \(t\)'s divisible by \(q\) is at most \(X/(s^2\ell q)\), and the prime sum \(\sum\ell^{-1}\) over the progression intersected with \(\ell\equiv1\bmod q\) is \(O_{M,c,a,b}(1/q)\) by dyadic Brun–Titchmarsh, since \(q\ll X^{1-a}\). Uniqueness of \(\ell>X^{1/2}\) removes multiplicity.

Over \(\mathbb F_\ell\) the centered reduction is \((Y^\ell-Y)^{2k}+c\), separable. Its Frobenius acts on the label \(\beta=Y^\ell-Y\), with \(\beta^{2k}=-c\). Let \(E\) be the least common multiple of its orbit sizes on the \(2k<\ell\) labels. There are exactly two labels \(\pm\beta_0\in\mathbb F_\ell^\times\) by coprimality and splitting of \(-c\), and on their fibers Frobenius to the \(E\)-th power acts by nonzero translations. The two fibers are exchanged by \(Y\mapsto-Y\) and therefore give one \(\ell\)-cycle on pairs. The primitive \(s^2\)-th roots \(\zeta\) give a single label orbit \(\beta_0\zeta\) of length \(s(s-1)\) whose trace is zero, since the coefficient of next-to-leading degree in \(\Phi_{s^2}\) is zero. Its labels are disjoint from their negatives because \(s\) is odd; they and their negatives give at least \(s(s-1)\ell\) fixed pairs. All remaining cycles have length 1 or \(\ell\), with at most \(k=o(\ell)\) nontrivial cycles. Manning puts \(A_d\) in the pair group.

To upgrade to \(S_d\), we show the pair discriminant \(D_Q\) is nonsquare on density one among odd \(d\). For any odd prime \(p\nmid c\) with \(d=pk\), \(p\nmid k\), the centered pair reduction is \(B(Z)^k+c\), with \(u=(p-1)/2\),
\[
B(Z)=Z(Z^u-1)^2,\qquad B'(Z)=1-Z^u.
\]
It is separable (if \(B'\) vanishes then \(B=0\)). Because \(k\) is odd and \(\operatorname{Res}(Q_d,B')=(-1)^{du+d}c^u\), the discriminant squareclass modulo \(p\) is
\[
(-1)^{d(d-1)/2}k(-1)^{u+1}c^u .
\]
For each fixed odd class of \(d\bmod4\), exactly half the nonzero residues \(k\bmod p\) make it nonsquare. Finite CRT over such primes followed by divergence of their reciprocal sum shows density-zero exceptions. This proves the pair \(S_d\) assertion, in particular inside each prescribed reduced class.

Next \(D_f=\operatorname{disc}(Q_d(Y^2))\) has rational squareclass
\[
((2d-1)!!)^2+(-1)^d4^d c
\]
by pairing roots \(\pm\sqrt{\beta_i}\) and taking products of root differences. This is nonsquare for all large \(d\), as the fixed-\(c\) perturbation is nonzero and smaller in absolute value than the preceding gap between squares. Moreover \(D_f\) and \(D_Q\) have distinct squareclasses on a density-one subset of odd \(d\). Restrict the preceding local \(D_Q\)-nonsquare tests to odd primes \(p\nmid c\) split in the quadratic character of \(-c\). Their reciprocal sum diverges (e.g. restrict to primes \(p\equiv1\bmod4|c|\)). Since \(p\mid d\), the double factorial includes \(p\) and the displayed representative of \(D_f\) reduces to \(-4^d c\), a nonzero square. One local test suffices to distinguish the rational squareclasses: both actual discriminants are \(p\)-units because their reductions are separable, and multiplication by a rational square cannot change their unit residues' squareclass. Finite CRT gives that such a test exists for density-one odd rows.

It remains to supply a positive-density compatible local congruence on \(d\) forcing two fixed pairs with opposite swap behavior in some Galois element. We give it at the single prime 5 for all \(c\).

* If \(5\nmid c\), write \(d=5m+1\), requiring \(m\equiv0\pmod5\). The centered reduction is
\[
 (Y^5-Y)^{2m}(Y^2-\tfrac14)+c,
\]
whose derivative is \(2Y(Y^5-Y)^{2m}\) and hence whose roots are simple. Work in \(\mathbb F_5[z]/(z^4+2)\), a field because a root in \(\mathbb F_{25}\) would satisfy \(z^{24}=3^6=4\) instead of 1, and every reducible quartic has a factor of degree at most two. Squaring Frobenius sends \(z\) to \(z^{25}=-z\). For \(c\equiv1,2\bmod5\) take \(m\equiv20\bmod24\), equivalently \(d\equiv101\bmod600\) given \(m\equiv0\bmod5\); for \(c\equiv3,4\bmod5\) take \(m\equiv14\bmod24\), equivalently \(d\equiv551\bmod600\). The two roots in each row are verified by substituting with \(z^4=3\), \(\tfrac14=4\) in the residue field:
\[
\begin{array}{c|c|c|c}
c\bmod5&m\bmod24&Y_+\ (Y_+^{25}=Y_+)&Y_-\ (Y_-^{25}=-Y_-)\\\hline
1&20&4z^2&4z+4z^3\\
2&20&3z^2&2z+4z^3\\
3&14&3z^2&4z+4z^3\\
4&14&4z^2&2z+4z^3
\end{array}
\]
The exponent reduction modulo 24 for \((Y^5-Y)^2\) is valid since it is a nonzero element of \(\mathbb F_{25}\) at each listed root. These nonzero roots belong to distinct pairs, so Frobenius squared gives the required different swap behavior. Both progressions for \(d\) are reduced modulo 600.

* If \(5\mid c\), put \(e=v_5(c)\), write \(d=5m+1\) with \(m\equiv1\pmod5\) and \(2^A\mid m\) for any fixed \(A>v_2(e)\). These conditions give an odd reduced progression modulo \(25\cdot2^A\). In the centered \(Y\)-coordinates, the five residue clusters have size \(2m\) except that the reflected classes \(\pm1/2\) have size \(2m+1\). Both sizes are 5-units. The reduction in characteristic 5 has exactly those multiplicities, and Hensel factorization gives those cluster sizes among actual roots. For a class centered at a fixed rational representative \(\lambda\), the roots \(Y\) have \(v_5(Y-\lambda)=e/b\) for \(b\) the cluster size and large \(m\). Indeed if that valuation were at least one, the local \(b\) factors at the root would force total valuation at least \(b>e\); otherwise all those factors have the same valuation, with the off-class factors units. Write \(e/b=u_b/v_b\) in lowest terms. In the tame extension adjoining a \(v_b\)-th root of 5 choose \(\pi_b\) of valuation \(u_b/v_b\). With \(Y=\lambda+\pi_b Z\), divide the polynomial by \(5^e\); its reduction is a nonzero constant times \(Z^b\) plus a nonzero constant. It is separable, so the roots lift in an unramified extension of this tame field. For all clusters together one can work in a common finite tame Galois extension obtained also by adjoining the requisite roots of unity in the unramified part. Its inertia is cyclic of order the least common multiple of the \(v_b\)'s; the only even denominator among the cluster sizes is the common \(v_{2m}\), so its 2-part is the full 2-part of the inertia order. In the centered class \(\lambda=0\) the even \(v_{2m}\) makes the unique inertia involution send \(\pi_{2m}\) to \(-\pi_{2m}\); it fixes the scaled residues, so it changes the residue label of \(Y/\pi_{2m}\) to its negative. By simple lifting and the exact identity \(f(Y)=f(-Y)\), it therefore sends every root in the center class to its negative. On each exceptional class \(v_{2m+1}\) is odd, so the involution fixes its scale and its roots. It thus swaps a center pair and fixes an exceptional pair pointwise. Its action on the splitting field is a global Galois element via a decomposition group.

Finally identify the full wreath product as \(V\rtimes S_d\), \(V=\mathbb F_2^d\) recording swaps. Let \(G\) be the global group and \(K=G\cap V\), an \(S_d\)-invariant linear subspace. If \(K\) lay in the diagonal span of the all-ones vector, choose the special \(g\in G\) just constructed and choose \(h\in G\) lifting the transposition of its two quotient-fixed pairs of unequal behavior. Their quotient images commute. Thus \([g,h]\in K\) and has even total swap parity (which is a character on the whole wreath group). Since \(d\) is odd, the diagonal subspace has trivial intersection with even parity, so \(g\) and \(h\) commute. But conjugation by \(h\) exchanges the two fixed pairs, forcing identical swaps, contradiction. Thus \(K\) contains a nonconstant vector. Subtracting its image under a transposition of two unequal coordinates gives a vector \(e_i+e_j\), so \(K\) contains the entire even subspace.

If \(K\) were exactly the even subspace, total swap parity on \(G\) would factor through \(S_d\), necessarily as the trivial character or the sign. As a character on the action on all \(2d\) roots it equals the full root-permutation sign, since exchanging two pairs is even; its squareclass is \(D_f\). The pair sign has squareclass \(D_Q\). The two established discriminant facts rule out both possibilities. Hence \(K=V\), and together with the surjective quotient this gives \(G=V\rtimes S_d\).

For either 5-adic construction, its fixed reduced progression for \(d\) was allowed in the positive-density pair-\(S_d\) count. Removing the density-zero discriminant exceptions leaves positive lower density and completes the result.