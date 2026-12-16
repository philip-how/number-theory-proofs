# Polynomial-width factorial exclusions at thirds, quarters, and sixths

*AI-assisted proof note, December 2026. No priority claim.*

Let \(F\) be a fixed nonzero integer polynomial. For
\[
 \lambda\in\{1/6,1/4,1/3,2/3,3/4,5/6\},\qquad
 n=\lambda(p-1)+s
\]
with integer \(s\) and prime \(X<p\le2X\) for which the nominal anchor is integral, the number of actual contacts \(p\mid n!+F(n)\) with \(|s|\le S\) is
\[
 \ll_F \sqrt X\left(S+1+\frac{S^2\log(2+S)}{\log X}\right)
 \qquad (0\le S\le X^{1/4}).
\]
The same holds for a fixed finite menu of such polynomials and anchors. In particular the whole signed window \(|s|\le n^{1/4-\varepsilon}\) is free of these primes for a density-one set of rows. The result excludes the underlying primes, so it bounds actual square contacts as well, without any assumption about Wilson quotients. It does not count generic square contacts away from the six anchors.

This extends the offset windows in the [classical-coefficient Jacobi tests](factorial-cubic-quartic-sextic-anchors.md) and the [earlier polynomial-shift tests](factorial-polynomial-jacobi-anchor-repulsion.md). The useful change is to sum over one bounded norm coordinate **before** bounding prime divisors of the marker. The marker itself need not be smaller than \(p\). The [general rational-width theorem](factorial-polynomial-width-prime-gaps.md) already reaches wider density-one windows for bounded constant shifts; the gain here is a power-saving incidence count without its first-hit \(X/\log X\) term, and it also applies to fixed polynomial shifts.

## Lower anchors

Write \(p=e m+1\), \(n=m+s\) with \(e=3,4,6\). Let \(R_s=A_s/B_s\ne0\) be the rational factorial transfer, the product of \(j-1/e\) for \(1\le j\le s\) if \(s\ge0\), or the inverse of the product for \(s+1\le j\le0\) if \(s<0\). All these factors are \(p\)-units for the indicated windows, and \(n!\equiv R_s m!\bmod p\). Put \(x=s-1/e\), \(c_s=F(x)\). Its denominator divides a fixed power of \(e\). If \(c_s=0\), there is no contact, since \(n<p\). Otherwise
\[
 m!\equiv -c_s B_s/A_s\pmod p .
\]
The known Jacobi congruences give the following necessary tests (the notation \(T,D,g,h\) denotes the usual signed norm coordinates):
\[
\begin{array}{c|c|c}
 e & \text{anchor and norm} & \text{integer marker modulo }p\\
 3 &T(m!)^3\equiv1,\quad 4p=T^2+27D^2
   &A_s^3+c_s^3 B_s^3 T\\
 4 &4g^2(m!)^4\equiv-1,\quad p=g^2+h^2
   &A_s^4+4g^2 c_s^4 B_s^4\\
 6 &T^4(m!)^6\equiv(-1)^{m+1},\quad 4p=T^2+27D^2
   &c_s^6 B_s^6 T^4-(-1)^{m+1}A_s^6 .
\end{array}
\]
The markers are understood after clearing the fixed rational denominators. For completeness the tame sixth identity can also be deduced from the cubic one by writing \(F_i=(im)!\). Reflecting odd factors in \(F_2\) gives \(F_2^2\equiv(-4)^mF_1F_3\bmod p\). Combine \(T F_2^3\equiv1\) and \(F_3^2\equiv(-1)^{m+1}\) and raise the reflection identity to the sixth power.

For each fixed \(s\), there are \(O(\sqrt X)\) possibilities for the coordinate \(T\) or \(g\) in its marker. Also \(\log (2+|A_s|+|B_s|)=O(1+|s|\log(2+|s|))\), and the log height of \(c_s\) is \(O_F(\log(2+|s|))\). Each nonzero marker can therefore have at most
\[
 O_F\left(1+\frac{|s|\log(2+|s|)}{\log X}\right)
\]
prime divisors in \((X,2X]\). A zero marker fixes \(T\) to one value (cubic) or to at most two real values per sign (sextic), so the norm equation leaves only \(O(\sqrt X)\) primes; the quarter marker is positive and never vanishes. Since each \((p,s)\) fixes the row, summing proves the bound for the lower anchors.

## Reflection and sparse offset menus

For an upper-anchor row \(n=(e-1)m+s\), its complement is \(k=p-1-n=m-s\). Wilson reflection converts \(n!\equiv-F(n)\bmod p\) into \(k!\equiv(-1)^n/F(n)\bmod p\). At the lower reflected offset \(-s\), this is a signed reciprocal of the fixed rational polynomial value \(F(-1-x)\) with \(x=-s-1/e\). A zero value again gives no original hit. Clear its denominator, now allowed to grow polynomially with \(|s|\); this still costs only \(O_F(\log(2+|s|))\) in the log height and the same proof applies.

The stated \(X^{1/4}\) range is not a restriction of the coordinate count: it holds for any \(|s|=o(X)\) with the same sum over the tested offsets. In particular for a prescribed sparse set \(\mathcal S\subset[-S,S]\), replace the bracket by
\[
 \sum_{s\in\mathcal S}\left(1+|s|\log(2+|s|)/\log X\right).
\]
For example, if \(|s|\) runs through the values of a fixed positive-leading polynomial of degree \(k\), the tested square contacts are \(o(X)\) whenever \(S=o(X^{k/(2(k+1))})\), since the sum of those values through \(S\) is \(O(S^{1+1/k})\). Degree two therefore extends the density-one strip for those sampled offsets to \(o(n^{1/3})\), not for all offsets. None of these estimates controls a prime square at an unrestricted ratio \(n/p\).


## The midpoint has a larger window except for its zero markers

For \(m=(p-1)/2,\ n=m+s\), Wilson gives \((m!)^2\equiv\sigma=(-1)^{m+1}\bmod p\). With the same definitions at \(e=2\), an actual contact forces
\[
 p\mid c_s^2B_s^2-\sigma A_s^2
\]
after clearing denominators. No norm coordinate needs to be summed. Thus, after removing the fixed offsets at which \(|R_s|=|F(s-1/2)|\), the actual contact count for \(|s|\le S=o(X)\) is
\[
 O_F\left(S+1+\frac{S^2\log(2+S)}{\log X}\right).
\]
The excluded equality has at most finitely many offsets for a fixed nonzero polynomial: \(|R_s|\) grows faster than any fixed polynomial as \(s\to+\infty\) and decays faster than any negative power as \(s\to-\infty\).

For a nonzero integer constant \(c\), the only possible zero markers are \(s=0,\ |c|=1\) and \(s=-1,\ |c|=2\), and only when \(\sigma=1\). Indeed for positive \(s\) the reduced denominator of \(R_s\) is \(2^s\); for \(s=-h\le-2\) the reduced denominator includes the factor \(3\). Thus if \(|c|\notin\{1,2\}\), almost every row avoids all actual prime contacts in \(|n-(p-1)/2|\le o(\sqrt n)\). If the shift has a zero marker, no claim is made at that fixed exceptional offset.


At the midpoint, for a sparse menu of offsets one can use the same sum over the individual offsets as above, **without** the \(\sqrt X\) factor. Apart from the same finite fixed zero markers, a degree-\(k\) polynomial menu is therefore cleared on a density-one set through \(o(n^{k/(k+1)})\); for example square offsets to \(o(n^{2/3})\) and cubic offsets to \(o(n^{3/4})\).

## Moving thin sectors at eighths and twelfths

A related bound applies on the \(1/8,1/12,5/12\) anchors and their reflections \(7/8,11/12,7/12\), if one of the two relevant norm coordinates is small. For the eighth test use the two representations \(p=A^2+2B^2=C^2+D^2\), and for the twelfth tests use \(p=a^2+b^2\) and \(4p=T^2+3B^2\) (here \(B\) is the cubic coordinate). One may choose either coordinate of each representation. If either chosen coordinate has size at most \(X^\beta\), \(0\le\beta<1/2\), the contact count through \(|s|\le S=o(X)\) is
\[
 O_{F,\varepsilon}\left(X^{1/2+\beta+\varepsilon}
      \left(S+1+\frac{S^2\log(2+S)}{\log X}\right)\right).
\]
It is power-saving at \(S\le X^\delta\) if \(\beta+2\delta<1/2\). The full sectors are not claimed here.

Indeed, with the signed rational target \(u/v\) at the nominal anchor, the [eighth test](factorial-eighth-anchor-wild-gates.md) has an integer marker of the form \(8A^2D u^4\pm v^4\), and the [twelfth tests](factorial-twelfth-anchor-square-sieve.md) have markers \(8b^3T^2u^6\pm v^6\) at \(1/12\), and \(8b^3u^6\pm T^2v^6\) at \(5/12\). The signs and fixed rational denominators do not affect the count. For the first norm coordinate of the eighth test one can replace \(A^2\) by \(-2B^2\bmod p\); for the other, square first and replace \(D^2\) by \(-C^2\). For the twelfths one can replace \(T^2\) by \(-3B^2\), or switch the Gaussian coordinate by squaring and replacing \(b^6\) by \(-a^6\).

In all cases a nonzero marker in a fixed coordinate pair has \(O_F(1+|s|\log(2+|s|)/\log X)\) prime factors in \((X,2X]\), and there are \(O(X^{\beta+1/2})\) pairs. A zero marker fixes the other coordinate to \(O(1)\) values for each small coordinate. For a fixed such pair, subtraction of the norm equations in the two representations leaves a split or a fixed real-quadratic norm equation in the two remaining coordinates. Its right side is nonzero, or a zero right side would force one of the original prime norms to be a square (the differing nonsquare coefficients cannot give a nontrivial rational ratio). A nonzero norm of size \(O(X)\) has \(O_\varepsilon(X^\varepsilon)\) such pairs in the \(O(\sqrt X)\) box, by the divisor bound for ideals and the logarithmic count of generators in a real quadratic unit orbit, or by the integer difference-of-squares factorization in the split case. This also treats the zero markers. The target-height argument and Wilson reflection from the preceding sections apply unchanged.
