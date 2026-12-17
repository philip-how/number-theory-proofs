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
\min\!\left\{1,\ \left(\frac{10C}{(96/(1+\sigma))^{1/4}}\right)^{4/5}\right\}.
\]
For fixed \(e\) and \(Y\asymp X^A\), \(A>1\), this gives the positive-density threshold \(C_0<(96eA)^{1/4}/10\) at width \(w=C_0 X^{1/4}\log X\). For \(Y=\exp(\kappa X\log X)\), fixed \(e,\kappa>0\) with \(e\kappa<1\), the little-oh aperture becomes \(o(\sqrt X\log X)\) and the critical-width result gives a positive-density aperture with explicit constant at that scale.

Proof. At all widths in question \(w=o(X)\). The full prime interval has length \(O(X)\), so interval Brun–Titchmarsh gives \(M\ll X/\log X\), even if \(Y\) is exponentially large. More precisely for the vertical diameter \(W_p\),
\[
\sum_p W_p\le(4+o(1))wX/\log X .
\tag{1}
\]
To see this, put \(u=(p-L_X)/X\). In the curve range \(u\in[\phi(1),\phi(2)]\), uniformly \(W_p\le(2+o(1))w\,g(u)\), where \(g(u)=1/\phi'(\phi^{-1}(u))\). Apply interval Brun–Titchmarsh on each fixed partition interval \([u_j,u_{j+1}]\) of the curve range; it gives at most \((2+o(1))(u_{j+1}-u_j)X/\log X\) primes there. Bound the nonnegative continuous weight by the supremum on each subinterval, and take the infimum over fixed partitions after taking the limsup. Since \(\int_{\phi(1)}^{\phi(2)}g(u)\,du=1\), the weighted sum is at most \((2+o(1))X/\log X\). The prime interval wings within distance \(w\) of the curve endpoints contribute \(O(w(w+1))=o(wX/\log X)\), proving (1). No prime number theorem in short intervals is required.

For each prime use all sliding consecutive triples of actual \(p^e\) contacts. At most two contacts per prime are leftover, and the summed triple spans are at most \(2\sum_p W_p\). If the two gaps are \(h,k\), the triple gives a common root \(n\bmod p^e\) of \(A_h(T)\) and \(A_k(T+h)\), whose resultant \(R_{h,k}\ne0\) since they are distinct Schur irreducibles (if degrees agree, translation changes the next-leading coefficient). For any fixed \(p,h,k\), \(r\) different starts are distinct modulo \(p\), since \(0\le n<p\). Their evaluations give \(r\) rows each annihilating the Sylvester linear-map image modulo \(p^e\). They have a Vandermonde minor invertible modulo \(p\), so extend the row system to an invertible matrix modulo \(p^e\) and lift to an integral matrix of determinant prime to \(p\). The \(r\) rows of the composed Sylvester matrix are divisible by \(p^e\), proving \(er\le v_p(R_{h,k})\).

For spans \(h+k\le D\), the monic root product gives \(\log|R_{h,k}|\le hk\log(D+1)\): each root of either polynomial is within distance one of a corresponding negative integer (translated in the second polynomial), so all cross distances are at most \(h+k+1\). Since \(\sum_{h+k\le D}hk=D^4/24+O(D^3)\) and \(\log p=\log Y+O(1)\), the number \(F(D)\) of short triples is
\[
\ll D^4\log(2D)/(e\log Y).
\tag{2}
\]
Taking threshold \(D\) comparable to \((XQ)^{1/4}\) divided by an arbitrarily slowly diverging factor, small enough that \(w=o(D\log X)\), makes (2), the count of large spans \(\ll wX/(D\log X)\), and the leftovers all \(o(X)\). Here \(\log D=O(\log X)\) since \(Q=O(X)\). This proves the density-one assertion.

For the scale with explicit constant, \(T=t(XQ)^{1/4}\) gives uniformly \(D\le T\)
\[
F(D)\le\left(\frac{1+\sigma}{96Q}+o(Q^{-1})\right)D^4+O(D^3/Q).
\]
Use span weight \(\ell/T+(1-\ell/T)_+\); by (1) and integrating \(F(D)\) from \(0\) to \(T\), the owner proportion is at most \(8C/t+(1+\sigma)t^4/480+o(1)\). Optimize at \(t^5=960C/(1+\sigma)\), obtaining the claimed constant. This counts actual fixed-shift prime-power witnesses including isolated ones; nothing is asserted outside the translated windows.

## Uniform growing shift menus (even chosen separately for each prime)

For each eligible \(p\), let its target shifts be any list of at most \(H=H_X\) integers distinct modulo \(p\), independently chosen for each prime. A row is counted if any target in the list has a \(p^e\) owner. Group consecutive pairs or triples within each prime/target list separately. Total leftovers and gap/span sums grow by at most \(H\). Short-gap counts do **not** grow by \(H\): for fixed \(p\), each row can meet at most one of the target classes; in the triple method this keeps starts distinct modulo \(p\) for each \(p,h,k\), and in the rational pair method fixed \(p,m,h\) still specifies at most one start. The transfer polynomials are independent of the target. Classes divisible by \(p\) cannot hit because \(n<p\).

Keeping the stated restriction \(Q=O(X)\), the nonlinear translated theorem keeps its density-one conclusion for
\[
H=o(\log X),\qquad w=o\!\left(X^{1/4}Q^{1/4}\log X/H\right),
\]
and keeps its explicit critical constant at width \(w=C X^{1/4}Q^{1/4}\log X/H\). This covers, for example, all shifts \(1\le c\le H\) simultaneously, with uniform limits.

In the rational translated theorem write \(\gamma=\lim b_X H/(a\log X)\), if the limit exists and is finite. At width \(w=C X^{1/3}(\log X)^{2/3}/H^{2/3}\) the incidence/dyadic-length limsup is at most the same \(2\gamma+(36a)^{1/3}C\). Indeed use \(T=t(HX/\log X)^{1/3}\): the normalized total-gap sum is \(4C/t+o(1)\), while the unchanged short-gap estimate gives \(aCt^2/3+o(1)\); the \(H M\) leftovers give \(2\gamma+o(1)\). The hypotheses ensure \(H=O(\log X)\) and \(b_XT=o(X)\), so the size estimate for \(U_{m,h}\) still holds. For \(\gamma=0\), little-oh width gives density-one.

## Polynomial shifts in the translated corridors

Let \(f\in\mathbb Z[T]\) be a fixed nonzero polynomial, \(d=\deg f\), and define
\[
F_h(T)=f(T)\prod_{j=1}^h(T+j)-f(T+h).
\]
Then \(F_h(Z-h)\) and \(F_k(Z)\) have no common complex root for all \(h,k\) greater than a constant depending only on \(f\). These are the exact division transfers for contacts of \(n!+f(n)\): physical rows \(n,n+h<p\) both divisible by \(p^e\) imply \(F_h(n)\equiv0\pmod {p^e}\).

### Proof of coprimeness

Choose \(0<\rho<1/4\) so small that the distance between any root \(\zeta\) of \(f\) and any nonnegative integer \(j\) is greater than \(2\rho\) unless \(\zeta=j\). Such a choice is possible: \(f\) has finitely many roots, and only bounded \(j\)'s are close to them.

For sufficiently large \(h\), every root \(T\) of \(F_h\) lies within distance \(\rho\) of one of \(-1,\ldots,-h\) or a root of \(f\). Indeed outside the latter disks
\[
|f(T+h)/f(T)|\le(1+h/\rho)^d.
\]
Outside the disks at negative integers, \(\big|\prod_{j=1}^h(T+j)\big|\ge \rho\,(h-1)!/2^{h-1}\): sorting the \(h\) distances to the integers, the \(i\)-th distance for \(i\ge2\) is at least \((i-1)/2\), since an interval containing \(i\) distinct integers has length at least \(i-1\). The factorial lower bound eventually exceeds the polynomial upper bound, proving localization.

Now roots of \(F_h(Z-h)\) are near \(0,\ldots,h-1\) or near \(h+\zeta\), while roots of \(F_k(Z)\) are near \(-1,\ldots,-k\) or near \(\zeta\). For \(h,k\) large, the only possible overlapping disks are those centered at nonnegative integers \(j\) that themselves are roots of \(f\). Within such a disk,
\[
F_h(Z-h)=(Z-j)\left[
f(Z-h)\prod_{\substack{0\le i<h\\i\ne j}}(Z-i)-\frac{f(Z)}{Z-j}
\right].
\]
The fraction is a fixed polynomial bounded on this disk. The product term tends uniformly to infinity in modulus: \(|f(Z-h)|\gg_f h^d\), and the remaining product is bounded below by \((1-\rho)^{h-1}j!(h-1-j)!\). Thus \(F_h(Z-h)\) has only the root \(Z=j\) there. But \(F_k(j)=-f(j+k)\ne0\) for large \(k\). This proves the assertion.

### Application: no change in translated corridor widths or constants

Both translated corridor theorems above extend from \(n!+c\) to \(n!+f(n)\).

For nonlinear directions form sliding triples as there. Discard every triple adjacent to a fixed-bounded gap \(h<H_f\), where \(H_f\) is chosen for coprimeness. Such short pairs number \(O_f(1)\) per prime: \(F_h(T)\) has degree \(h+d\), and its leading coefficient is the leading coefficient of \(f\), nonzero modulo all sufficiently large primes. Each pair is in at most two sliding triples. Total discarded triples are \(O_f(M)\), negligible because \(M=O(X/\log X)\) in the translated nonlinear setting. For other triples use the nonzero resultant of \(F_h(T)\) and \(F_k(T+h)\). The Sylvester/Vandermonde multiplicity proof is identical. The root localization just proved gives cross distances \(O_f(D+1)\) for \(h+k\le D\), including the roots near the fixed roots of \(f\) or their translates. With the fixed leading coefficients in the resultant product, this gives
\[
\log|\operatorname{Res}(F_h(T),F_k(T+h))|
\le \big(hk+O_f(h+k+1)\big)\log(D+1)+O_f(hk+h+k+1).
\]
The main triangular sum is unchanged, and the summed errors are lower order \(O_f(D^4+D^3\log(2D))\). This proves all the same nonlinear density-one and constant results.

For rational translated directions set \(m=b_Xn-ap\) as in that note, and clear the denominator by \(U_{m,h}=b_X^{h+d}F_h(m/b_X)\), an integer divisible by \(p\) for every actual pair. In the relevant gap range \(h\le T=O(X^{1/3})\) (including the menu variant below), \(m/b_X=-(a L_X)/b_X+O(w/b_X)\) is far to the left of all localization disks, since \(L_X\ge3X\), \(b_X=O(\log X)\), and \(w=o(X)\). This applies to all sufficiently large \(h\); for the finitely many smaller \(h\), the finitely many roots are also avoided. Thus \(U_{m,h}\ne0\), and \(\log|U_{m,h}|\le(h+d)(\log Y+O_f(1))\) using its product formula. This changes the short-gap sum only by lower order; same width and explicit constant follow even when gap one is possible.

The growing-menu statement likewise extends to shifts of the form \(a_p f(n)\) where the list of multipliers \(a_p\bmod p\) is distinct: transfer polynomials do not change with the multiplier for any hitting class (multipliers divisible by \(p\) cannot hit), and a row with \(p\mid f(n)\) cannot hit any class. Thus starts still never duplicate across classes. This does not establish any global squarefree infinitude for a fixed or polynomial shift.
