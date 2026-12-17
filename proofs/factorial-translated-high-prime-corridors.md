# Unrestricted high-prime factorial corridors at translated centers

*AI-assisted proof note.* Fix a nonzero integer \(c\) and consider physical rows \(X\le n\le2X\). These are exclusion theorems for all prime owners in the indicated windows, not for the entire range of primes at the same scale. In particular, the large additive translate is essential: the swept prime interval is much shorter than its distance from zero.

## Arbitrarily translated rational directions

Let \(a\ge1\) be a fixed integer, and \(b_X\ge1\) integral, with \(b_X/(a\log X)\to\gamma\ge0\). Let \(L_X\ge3X\) be any real translate and impose
\[
\left|p-L_X-(b_X/a)n\right|\le w .
\]
Then no prime owner \(p\mid n!+c\) occurs for a density-one set of rows if \(b_X=o(\log X)\) and \(w=o(X^{1/3}(\log X)^{2/3})\). At \(w=C X^{1/3}(\log X)^{2/3}\) the limsup proportion of rows having even a simple owner is at most
\[
\min\!\left\{1,\ 2\gamma+(36a)^{1/3}C\right\}.
\]
Taking fixed \(b_X\) gives the density-one conclusion at **any high prime scale**, including \(L_X\asymp X^{1+\delta}\) for any fixed \(\delta>0\); the same conclusions hold for square owners. The prime shape, residue classes, and lift digits are completely unrestricted.

Proof. All candidate primes are in one interval of length \((b_X/a)X+2w\). [Montgomery–Vaughan's interval Brun–Titchmarsh inequality, Theorem 2](https://doi.org/10.1112/S0025579300004708) gives
\[
M\le (2+o(1))\frac{(b_X/a)X}{\log X}.
\]
Here \(w=o(X)\), \(b_X\ge1\), \(a\) fixed, and \(b_X=O(\log X)\). For each prime order all physical owner rows and use their consecutive pairs, with at most one leftover per prime. Their summed gaps are at most the eligible row diameter \(2aw/b_X\), so the total gap length is at most \((4+o(1))wX/\log X\).

For a starting row \(n\) and gap \(h\), set \(m=b_Xn-ap\). Eligibility gives \(|m+aL_X|\le aw\). Dividing the two factorial congruences yields
\[
p\mid U_{m,h}=\prod_{j=1}^h(m+b_Xj)-b_X^h .
\]
There is no gap \(1\), as it would imply \(n+1\equiv1\bmod p\) for \(1\le n<p\). For \(h\ge2\), \(U_{m,h}\ne0\): \(A_h(T)=\prod_{j=1}^h(T+j)-1\) is irreducible over \(\mathbb Q\) by Schur's argument (two nonconstant monic integral factors would have sum vanishing at all \(h\) roots of \(A_h+1\) but degree less than \(h\)), and \(U_{m,h}=b_X^h A_h(m/b_X)\). Fixed \(m,h,p\) determine the row uniquely.

Put \(Y=L_X+b_X X\), to which each candidate \(p\) is comparable. For \(T=t X^{1/3}(\log X)^{-1/3}\) with fixed \(t>0\), uniformly for \(h\le T\), all factors in \(U_{m,h}\) are \(O_a(Y)\); hence \(\log|U_{m,h}|\le h(\log Y+O_a(1))\). Thus at most \((1+o(1))h\) candidate primes divide each such number. There are at most \(2aw+O(1)\) integers \(m\), so the number \(F(D)\) of consecutive pairs of gap at most \(D\le T\) is at most \((1+o(1))awD^2+O_a((1+w)D+D^2)\). For a gap \(\ell\), use \(1\le\ell/T+(1-\ell/T)_+\); summing the second term gives \(T^{-1}\int_0^T F(D)\,dD\). At the critical width, after dividing by \(X\), the resulting bound including leftovers is
\[
2\gamma+4C/t+aCt^2/3+o(1).
\]
Take \(t=(6/a)^{1/3}\). For the little-oh-width conclusion, use the same fixed \(t\), for which gap lengths, low-gap count and leftover count are all \(o(X)\).

## Translated nonlinear directions and very high prime scales

Let \(\phi:[1,2]\to\mathbb R\) be fixed and continuously differentiable with \(\phi'>0\). Let \(L_X\ge(3+\|\phi\|_\infty)X\), \(Y=L_X+X\), and let \(e=e_X\ge1\) be an integer. Put \(Q=e\log Y/\log X\). Consider
\[
\left|p-L_X-X\phi(n/X)\right|\le w,\qquad p^e\mid n!+c.
\]

1. There are \(o(X)\) owner rows if \(w=o(X^{1/4}Q^{1/4}\log X)\) and \(Q=O(X)\). At higher magnitudes \(Q>(2+\epsilon)X\) the equation is already impossible whenever \(w=o(Y)\), by \(p^e\le|n!+c|\); the stated restriction on \(Q\) discards no nontrivial prime sizes.
2. For the explicit critical width \(w=C X^{1/4}Q^{1/4}\log X\), suppose \(Q=O(X)\) and \(\log Q/\log X\to\sigma\in[0,1]\). The limsup proportion of rows with owners is at most
\[
\min\!\left\{1,\ \left(\frac{10C}{(48/(1+\sigma))^{1/4}}\right)^{4/5}\right\}.
\]
For fixed \(e\) and \(Y\asymp X^A\), \(A>1\), this gives the positive-density threshold \(C_0<(48eA)^{1/4}/10\) at width \(w=C_0 X^{1/4}\log X\). For \(Y=\exp(\kappa X\log X)\), fixed \(e,\kappa>0\) with \(e\kappa<1\), the little-oh aperture becomes \(o(\sqrt X\log X)\) and the critical-width result gives a positive-density aperture with explicit constant at that scale.

Proof. At all widths in question \(w=o(X)\). The full prime interval has length \(O(X)\), so interval Brun–Titchmarsh gives \(M\ll X/\log X\), even if \(Y\) is exponentially large. More precisely for the vertical diameter \(W_p\),
\[
\sum_p W_p\le(4+o(1))wX/\log X .
\tag{1}
\]
To see this, put \(u=(p-L_X)/X\). In the curve range \(u\in[\phi(1),\phi(2)]\), uniformly \(W_p\le(2+o(1))w\,g(u)\), where \(g(u)=1/\phi'(\phi^{-1}(u))\). Apply interval Brun–Titchmarsh on each fixed partition interval \([u_j,u_{j+1}]\) of the curve range; it gives at most \((2+o(1))(u_{j+1}-u_j)X/\log X\) primes there. Bound the nonnegative continuous weight by the supremum on each subinterval, and take the infimum over fixed partitions after taking the limsup. Since \(\int_{\phi(1)}^{\phi(2)}g(u)\,du=1\), the weighted sum is at most \((2+o(1))X/\log X\). The prime interval wings within distance \(w\) of the curve endpoints contribute \(O(w(w+1))=o(wX/\log X)\), proving (1). No prime number theorem in short intervals is required.

For each prime use all sliding consecutive triples of actual \(p^e\) contacts. At most two contacts per prime are leftover, and the summed triple spans are at most \(2\sum_p W_p\). If the two gaps are \(h,k\), the triple gives a common root \(n\bmod p^e\) of \(A_h(T)\) and \(A_k(T+h)\), whose resultant \(R_{h,k}\ne0\) since they are distinct Schur irreducibles (if degrees agree, translation changes the next-leading coefficient). For any fixed \(p,h,k\), \(r\) different starts are distinct modulo \(p\), since \(0\le n<p\). Their evaluations give \(r\) rows each annihilating the Sylvester linear-map image modulo \(p^e\). They have a Vandermonde minor invertible modulo \(p\), so extend the row system to an invertible matrix modulo \(p^e\) and lift to an integral matrix of determinant prime to \(p\). The \(r\) rows of the composed Sylvester matrix are divisible by \(p^e\), proving \(er\le v_p(R_{h,k})\).

For spans \(h+k\le D\), Hadamard bounds \(\log|R_{h,k}|\le 2hk\log(D+1)+(h+k)\log 2\), from the coefficient norms of the two translated product polynomials. Since \(\sum_{h+k\le D}hk=D^4/24+O(D^3)\) and \(\log p=\log Y+O(1)\), the number \(F(D)\) of short triples is
\[
\ll D^4\log(2D)/(e\log Y).
\tag{2}
\]
Taking threshold \(D\) comparable to \((XQ)^{1/4}\) divided by an arbitrarily slowly diverging factor, small enough that \(w=o(D\log X)\), makes (2), the count of large spans \(\ll wX/(D\log X)\), and the leftovers all \(o(X)\). Here \(\log D=O(\log X)\) since \(Q=O(X)\). This proves the density-one assertion.

For the scale with explicit constant, \(T=t(XQ)^{1/4}\) gives uniformly \(D\le T\)
\[
F(D)\le\left(\frac{1+\sigma}{48Q}+o(Q^{-1})\right)D^4+O(D^3/Q).
\]
Use span weight \(\ell/T+(1-\ell/T)_+\); by (1) and integrating \(F(D)\) from \(0\) to \(T\), the owner proportion is at most \(8C/t+(1+\sigma)t^4/240+o(1)\). Optimize at \(t^5=480C/(1+\sigma)\), obtaining the claimed constant. This counts actual fixed-shift prime-power witnesses including isolated ones; nothing is asserted outside the translated windows.
