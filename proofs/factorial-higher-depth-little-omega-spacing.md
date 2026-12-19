# Little-omega spacing for higher-power owners of shifted factorials

*AI-assisted proof note. Unconditional. This concerns two owners, not the occurrence of an isolated square or higher power.*

Fix nonzero integer shifts \(c,c'\), and a power depth \(r\ge3\). For every fixed \(H>0\), all sufficiently large \(n\) have no distinct positive integers \(p,p+h\), \(h>0\), such that
\[
          p^r\mid n!+c,\qquad (p+h)^r\mid n!+c',
          \qquad h\le H(p^{r+2}/n!)^{1/3}.
\]
Thus any two owners are separated by more than every fixed multiple of the local scale. In contrast to the square-depth part of the earlier [scale-independent spacing](factorial-one-owner-matching-root-windows.md), primality is not needed here.

For \(r\ge4\) the same conclusion applies to owners in \(n!+c\) and \((n+j)!+c'\), for any \(j=o(n)\), using the later factorial for the scale and taking the smaller owner as \(p\). For \(r=3\) and any fixed positive lag \(j\), it applies on almost every row unless \(j=2,\ c'/c=-1/4\), or \(j=4,\ c'/c=-1\). The claim for those two exceptional shift ratios is not made here.

## The centered expansion

Write \(F\) for the common factorial base, \(s_1,s_2\) for the two shifts ordered by their owners, \(d=s_2-s_1\), \(m=(s_1+s_2)/2\), and \(q=(F+s_1)/p^r,\ q'=(F+s_2)/(p+h)^r\). For different indices use \(F=(n+j)!\) and shifts \(c\prod_{i=1}^j(n+i),c'\). Define
\[
 b=q-q'>0,\quad B'=rhq'-b(p+h),\quad z=p+h/2,\quad t=h/2,\quad
              \delta=B'+b(r+1)t.
\]
In a hypothetical sequence with the stated gap, \(p\to\infty,\ h/p=o(1)\), and the same Taylor comparison as before shows that \(\delta\) is bounded, with values on a fixed half-integer lattice: \(b\ll Fh/p^{r+1}\) and \(b t^2/z=O(1)\). The shift errors are negligible at these scales since \(|s_i|\le \exp(o(\log F))\) for \(j=o(n)\). On passing to a subsequence we may fix \(\delta\). The case \(\delta=0\) is impossible by the earlier third-coefficient comparison (for \(r\ge3\), its magnitude dominates \(|d|\) even at the moving shifts just described).

The exact difference equation is
\[
 2rt\,d=(bz+\delta)\big((z+t)^r-(z-t)^r\big)
                      -brt\big((z+t)^r+(z-t)^r\big).
\]
Put
\[
 C_r=(r^2-1)/3,\quad x=t^2/z,\quad \Delta=\delta z-C_r b t^2,\qquad
 a_i=\frac1r {r\choose 2i+1},\quad
 e_i=\frac1r {r\choose 2i+1}-{r\choose 2i},
\]
with binomial coefficients beyond range interpreted as zero. In particular \(e_1=-C_r\). Divide the difference by \(2rt z^{r-2}\) and expand:
\[
 \frac{d}{z^{r-2}}=\Delta
       +(\delta a_1 x+b e_2 x^2)
       +\frac{\delta a_2 x^2+b e_3 x^3}{z}
       +O_r\big((|\delta|+bx)x^3/z^2\big).
\]
The lattice for \(\Delta\) has fixed denominator (one may use 12).

If \(b\to\infty\), then \(x=o(1)\), \(bx=O(1)\), and the expansion forces \(\Delta=0\) for all sufficiently large members of the sequence. Substituting \(bx=\delta/C_r\) shows
\[
                     d\sim \frac{r^2-4}{15}\delta\,t^2 z^{r-3},
\]
where the error relative to the leading nonzero term is \(O_r(t^2/z^2)\). For \(r\ge4\) this contradicts \(d=F^{o(1)}\) at factorial-sized \(z\). For \(r=3\) the equation is exact, \(d=\delta t^2/3\); in particular, for fixed shifts it forces a bounded \(t\).

If \(b\) stays bounded, pass to a subsequence with fixed \(b\). The expansion makes \(\Delta\) bounded, so pass again to fixed \(\Delta\), and put \(x_0=\delta/(C_rb)>0\). Then \(x=x_0-\Delta/(C_rb z)\), and taking the limit forces
\[
 \Delta=-K_1\delta x_0,\qquad K_1=a_1+e_2/C_r=(r^2-4)/15.
\]
The coefficient of \(1/z\) after substitution is
\[
 \delta x_0^2
 \big(a_2+e_3/C_r+K_1(a_1+2e_2/C_r)\big)
       =\delta x_0^2\frac{(r^2-4)(4r^2-1)}{1575}>0 .
\]
Hence for \(r\ge4\), \(d\) has order \(z^{r-3}\), a contradiction again. For \(r=3\) it stays bounded, already impossible when the shifts come from a positive factorial lag. With fixed shifts and \(r=3\), the relations give
\[
             z=\frac{8b}{3\delta} t^2-\frac{\delta}{8b}.
\]
The average equation is
\[
 6t(F+m)=b(z^4-6z^2t^2-3t^4)+\delta(z^3+3zt^2).
\]
Its right side, after substituting \(z\), is a fixed rational polynomial in \(t\) with nonzero constant term \(z_0^3(7\delta/8)\), \(z_0=-\delta/(8b)\). Substitute \(t=h/2\), clear the fixed denominators, and reduce modulo the integer \(h\). This forces \(h\) to divide a fixed nonzero integer, contradicting \(t^2\sim x_0 z\to\infty\).

## The bounded-gap quintic at depth three

The only same-index case left is \(r=3,\ b\to\infty\), with fixed nonzero \(d=\delta t^2/3\) and fixed \(t\). In the average equation substitute \(b=3\delta z/(8t^2)\), and set \(U=z/t\). This gives
\[
                   3U^5-10U^3+15U-\frac{16m}{d}=\frac{16F}{d}.
\]
The left polynomial is fixed and separable: its derivative is \(15(U^2-1)^2\), and the constant target \(16m/d\ne\pm8\) since both shifts are nonzero. It has exactly one real root, and its discriminant has squareclass 5, by taking the resultant with this derivative. Also \(U\) lies in a rational lattice of fixed denominator.

If this quintic is irreducible, its transitive group has a 5-cycle, giving a fixed prime with no local root and contradicting the factorial equation at large \(n\). If it factors as an irreducible quadratic times an irreducible cubic, the quadratic is not the cubic's quadratic resolvent (otherwise the quintic discriminant would be square). The two splitting fields are disjoint over \(\mathbb Q\), and simultaneous derangements again give a fixed contradictory prime by Chebotarev. If it has a linear factor, the other factors are an irreducible quartic or two irreducible quadratics, since there is just one real root. The quartic's derangements have proportion at least \(1/4\): if \(k\) is the fixed-point count in its transitive permutation group, Burnside gives \(\mathbb E k=1\), \(\mathbb E k(k-1)\ge1\), and \(k(k-1)\le4(k-1)_+\). Two quadratic factors are simultaneously inert at a proportion at least \(1/4\), whether their fields are equal or distinct. At these primes outside a fixed bad set, the factorial equation forces the full valuation into the linear factor. Their logarithmic factorial mass is at least \((1/4+o(1))\log F\), but the linear factor has log size only \((1/5+o(1))\log F\). This contradiction proves the fixed-shift theorem.

## Depth three across a fixed positive lag

In the remaining \(b\to\infty\) case the exact condition \(12d=\delta h^2\), with \(\delta\) on a bounded lattice, requires \(c'-c A_j(n)\) to have one of finitely many fixed squareclasses. Unless \(A_j(n)-c'/c\) is a scalar square as a polynomial, each of these squareclass conditions occupies at most \(\ell/2+O_j(\sqrt\ell)\) residues modulo large good primes \(\ell\), by the quadratic character sum bound. The [additive large sieve](factorial-below-root-prime-owner-ratio-sieve.md#sieve-on-the-ratio-integer) bounds the exceptional rows by \(O_{j,c,c',H}(\sqrt X\log X)\). The argument by subsequences causes no extra exceptions: taking \(b\) above a sufficiently large fixed threshold forces \(\Delta=0\) by the lattice and expansion, and the finitely many smaller \(b\)'s were already excluded for growing \(d\).

A scalar square is impossible for odd \(j\). For even \(j\), all roots of \(A_j-\kappa\) have multiplicity at most two by Rolle, and a square would require all \(j/2\) negative minima of \(A_j\) to have the same value \(\kappa\) (there are only \(j/2-1\) positive maxima). For \(j\ge6\) the minima in \((-4,-3)\) and \((-2,-1)\) have different depths: shifting any point of the former interval by two strictly increases \(|A_j|\), by twice applying \(|A_j(x+1)/A_j(x)|=|(x+j+1)/(x+1)|>1\). For \(j=2,4\) the respective square cases follow from \(A_2+1/4=(n+3/2)^2\) and \(A_4+1=(n^2+5n+5)^2\). This leaves exactly the two shift ratios stated above.
