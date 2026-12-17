# An explicit critical-width factorial prime-power exclusion

*AI-assisted proof note.* Fix an integer \(e\ge1\) and a fixed nonzero integer \(c\). Let \(\phi\) be a continuously differentiable function on \([1,2]\) with \(\phi'(u)>0\) and \(\phi(u)>u\) throughout. The linear case \(\phi(u)=\lambda u\) permits every fixed \(\lambda>1\). For \(C>0\), \(X\le n\le2X\), use the window
\[
|p-X\phi(n/X)|\le w,\qquad w=C X^{1/4}\log X,
\]
where \(p\) is prime. Then the proportion of rows with at least one \(p^e\mid n!+c\) in the window has limsup at most
\[
\min\left\{1,\left(\frac{5C}{(96e)^{1/4}}\right)^{4/5}\right\}.
\]
In particular there is a positive proportion of clear rows whenever \(C<(96e)^{1/4}/5\), independently of the specified curve. For \(e=1\) the threshold is about \(0.626\); for actual squares \(e=2\) it is about \(0.744\). The result is only about the chosen corridor.

## Full proof

For each eligible prime, list its physical contacts in increasing order, and form all *sliding* consecutive triples. There are at most two leftover contacts per prime. Each actual span \(\ell=h+k\) of a triple is the sum of two consecutive gaps, so the total of these spans for one prime is at most twice the diameter of its eligible row fiber.

Write \(W_p\) for that diameter. Put \(a=\phi(1), b=\phi(2)\). For \(p/X\in[a,b]\), the mean value theorem and uniform continuity of \(\phi'\), together with its positive minimum, give
\[
W_p\le (2+o(1))w/\phi'(\phi^{-1}(p/X))
\]
uniformly. Truncated edge fibers satisfy the same upper bound when their center is inside \([a,b]\). If \(p/X\) is outside \([a,b]\), at most \(O(w+1)\) possible integers \(p\) can occur and each fiber has span \(O(w)\); this contributes \(O(w(w+1))=o(wX/\log X)\). The prime number theorem and Riemann approximation for the continuous weight \(g(v)=1/\phi'(\phi^{-1}(v))\) give
\[
\sum_{aX\le p\le bX}g(p/X)
=(1+o(1))\frac{X}{\log X}\int_a^b g(v)\,dv
=(1+o(1))\frac{X}{\log X}.
\]
The last step is change of variable \(v=\phi(u)\). Thus the sum of all triple spans is at most \((4C+o(1))X^{5/4}\), and the leftover contacts are \(O(X/\log X)\). Since \(\phi(u)>u\) on a compact interval, all eligible \(p\) exceed their physical rows for large \(X\).

For any triple \(n,n+h,n+h+k\), invert factorials modulo \(p^e\) and obtain
\[
A_h(n)\equiv A_k(n+h)\equiv0\pmod{p^e},\qquad
A_h(T)=\prod_{j=1}^h(T+j)-1.
\]
Schur's simple argument shows every \(A_h\) irreducible: two nonconstant monic integer factors would have sum zero at all \(h\) integer roots of \(A_h+1\), hence their lower-degree sum would be the zero polynomial, contradicting monicity. Moreover \(A_k(T+h)\ne A_h(T)\): if \(h\ne k\) degrees differ, and otherwise translation changes the next-to-leading coefficient. So \(R_{h,k}=\operatorname{Res}(A_h(T),A_k(T+h))\ne0\).

For fixed \(p,h,k\), if there are \(r\) starts then they are distinct modulo \(p\) because \(0\le n<p\). Evaluation at these \(r\) points has a Vandermonde minor invertible modulo \(p\), hence also modulo \(p^e\), and its \(r\) rows can be extended to an invertible matrix modulo \(p^e\). In the Sylvester linear map \((U,V)\mapsto U A_h+V A_k(T+h)\) with degree bounds \(k,h\), these \(r\) evaluation rows annihilate the image modulo \(p^e\). Lift the extended matrix to integers; its determinant is coprime to \(p\). Its product with the Sylvester matrix has \(r\) rows divisible by \(p^e\), proving \(er\le v_p(R_{h,k})\). Summing over eligible \(p\) bounds their collective starts by \(\log |R_{h,k}|/(e(\log X+O(1)))\).

For \(h+k\le D\), the root product gives
\[
\log |R_{h,k}|\le hk\log(D+1).
\]
Indeed a root of \(A_h\) lies within distance one of some \(-j\), because its product of distances to \(-1,\ldots,-h\) has modulus one. Roots of \(A_k(T+h)\) are similarly within distance one of some \(-h-j\). Every cross distance is at most \(h+k+1\), proving the bound for the monic resultant. Now \(\sum_{h,k\ge1,\ h+k\le D}hk=D^4/24+O(D^3)\) (the sum for \(h+k=s\) is \((s^3-s)/6\)). Let \(F(D)\) be the number of sliding triples of span at most \(D\). For fixed \(t>0\) and \(T=tX^{1/4}\) we obtain uniformly for \(1\le D\le T\),
\[
F(D)\le \left(\frac1{96e}+o(1)\right)D^4+O_e(D^3).
\]
Here \(\log(D+1)\le\log(T+1)=(1/4+o(1))\log X\).

Finally \(1\le\ell/T+(1-\ell/T)_+\) for each span \(\ell\), and summing the second term is \(T^{-1}\int_0^T F(D)\,dD\). Consequently the count of triples, divided by \(X\), is at most
\[
4C/t+t^4/(480e)+o(1).
\]
The omitted leftovers are \(o(X)\). Minimize with \(t^5=480eC\); the minimum equals \((5C/(96e)^{1/4})^{4/5}\). The owner row count is bounded by incidences, proving the theorem.

This sharpens the [earlier little-oh-width result](factorial-moving-corridor-prime-incidences.md) to an explicit universal positive-density aperture. The count bound is not asserted to have an optimal constant for actual factorials.

## Explicit constant in the larger rational corridor

For a fixed rational slope \(\lambda=b/a>1\) in lowest terms, use horizontal width \(w=C X^{1/3}(\log X)^{2/3}\). The limsup proportion of rows having even a simple owner in \(|p-\lambda n|\le w\) is at most
\[
\min\{1,\ (3a)^{1/3} C\}.
\]
Thus positive-density clearance holds for \(C<(3a)^{-1/3}\). This bound also applies to \(p^e\) for every \(e\), without an asserted extra \(e\)-gain.

Indeed use the successive *pairs* within each prime's eligible contact list. All but one per prime appear, and the cumulative gap length summed over primes is at most \(\sum_p W_p\le (2+o(1)) w X/\log X\) by the preceding linear-curve estimate. For a pair with gap \(h\), set \(m=bn-ap\), so \(|m|\le aw\) and
\[
p\mid U_{m,h}=\prod_{j=1}^h(m+bj)-b^h.
\]
Gap one cannot occur since it would require \(n+1\equiv1\bmod p\) for \(1\le n<p\). For \(h\ge2\), Schur's argument makes \(U_{m,h}\ne0\); fixed \(m,h,p\) determines \(n\) uniquely. Take \(T=t X^{1/3}(\log X)^{-1/3}\) with \(t>0\) fixed. Uniformly for \(h\le T\), \(\log|U_{m,h}|\le (1/3+o(1))h\log X\) since each factor is \(O(X^{1/3}(\log X)^{2/3})\). So each \(m,h\) contributes at most \((1/3+o(1))h\) primes, and the number \(F(D)\) of pairs of gap at most \(D\le T\) is at most \((1+o(1))a w D^2/3+O(wD)\). Weighting each gap \(\ell\) by \(\ell/T+(1-\ell/T)_+\) as above gives an incidence/dyadic-length bound \(2C/t+aCt^2/9+o(1)\). Optimize at \(t=(9/a)^{1/3}\), obtaining \((3a)^{1/3}C\).

## Unrestricted prime windows at the \(n\log n\) scale

The same argument retains a nonnegligible leftover term instead of discarding it. In the general curve theorem replace \(X\phi(n/X)\) by \(B_X X\phi(n/X)\), where \(B_X\to\infty\), \(B_X/\log X\to\gamma<\infty\), \(\phi>0\), and \(\phi'>0\). For \(w=C X^{1/4}\log X\), the limsup proportion is at most
\[
\min\left\{1,\ 2\gamma\big(\phi(2)-\phi(1)\big)+
\left(\frac{5C}{(96e)^{1/4}}\right)^{4/5}\right\}.
\]
Indeed prime count over the curve range is \((\gamma(\phi(2)-\phi(1))+o(1))X\). Its scaled PNT is valid at \(B_XX\), with \(\log(B_XX)\sim\log X\). The fiber span bound is divided by \(B_X\), exactly canceling the increased prime measure in the weighted total; edge contribution \(O(w(w+1)/B_X)\) is still negligible. Resultant denominators are again \(\log X+o(\log X)\). Thus only the two leftovers per prime change.

Likewise in the rational pair theorem allow a fixed denominator \(a\), and integral numerators \(b_X\) with \(b_X/(a\log X)\to\gamma>0\). The limsup at \(w=C X^{1/3}(\log X)^{2/3}\) is at most
\[
\min\{1,\ \gamma+(3a)^{1/3}C\}.
\]
There is one leftover per prime, prime count \((\gamma+o(1))X\), and the same weighted total span bound (or simply multiply \(2w/(b_X/a)\) by the prime count). For short gaps the factor bound becomes \(a w+b_XT=O(X^{1/3}(\log X)^{2/3})\), so the logarithmic height constant \(1/3\) is unchanged. The proof needs no additional approximation or congruence. In particular take integer \(b_X=\lfloor\gamma\log X\rfloor\), \(a=1\); for every \(0<\gamma<1\) and \(0<C<(1-\gamma)3^{-1/3}\), a positive proportion of rows have no prime owner (hence no square owner) in the indicated wide window centered at \(b_X n\). This is an unrestricted prime family at the \(n\log n\) scale, not a theorem at a fixed-power superlinear scale.
