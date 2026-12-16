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
