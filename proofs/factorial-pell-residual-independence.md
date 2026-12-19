# Independence of neighboring Pell residuals for factorial cofactors

*AI-assisted proof note. Unconditional. This restricts near-midpoint cofactor residues; it does not assert that these residues are usually squarefree or that the original factorial shifts are squarefree.*

Fix a nonzero integer \(c\), and use the [canonical nonprincipal factorial normalization](factorial-canonical-midpoint-and-cofactor-exclusions.md)
\[
    N=n!/|c|=a b^2,\qquad N+\operatorname{sgn}(c)=D y^2,\quad a,D>1.
\]
Here \(a,D\) are coprime squarefree and the totally positive norm-one unit
\(\varepsilon=(y\sqrt D+b\sqrt a)^2\) is fundamental in \(\mathbb Q(\sqrt{aD})\). Set \(m=\min(a,D)\), \(M=\max(a,D)\), and fix \(J\ge1\).

Let \(I\subset [1,J\sqrt{M/m}]\) be an interval of integer width \(L\), with
\[
                     (L+1)\log((J+1)^2 M)<\log\varepsilon.
\]
For \(z\in I\), retain only those residual magnitudes \(|r_z|=|m z^2-M|\) which are squarefree and whose prime factors all exceed \(\max(2,L)\). Then the retained magnitudes are independent over \(\mathbb F_2\) in the rational squareclass group: no nonempty subcollection has square product.

For example, when \(1<D<a\), \(\log M=(\log 2+o(1))n\) and \(\log\varepsilon=(1+o(1))n\log n\), so the allowed width is \((1/\log2-\eta)\log n\) for each fixed \(\eta>0\). The kernel estimate for \(\log a\) follows by summing the logs of primes in \((n/(2j+2),n/(2j+1)]\) above \(\sqrt n\) and bounding the small-prime contribution; the resulting alternating harmonic constant is \(\log 2\).

## Cancelling valuations between opposite roots

For each \(z\ge1\) in the interval set
\[
                         U_z=\frac{(z\sqrt m+\sqrt M)^2}{|r_z|}.
\]
It is an element of \(\mathbb Q(\sqrt{mM})\) of norm one, totally positive, and satisfies \(1<U_z\le (J+1)^2M\). The numerator is algebraically integral, so nonzero finite valuations can occur only over primes dividing \(r_z\). A norm-one element has valuation zero at each inert or ramified prime, and opposite valuations at the two places over a split prime.

Suppose a nonempty subcollection has square product. Any prime \(\ell\) in that product occurs in at most two residuals: it exceeds \(L\), so the \(z\)'s are distinct modulo \(\ell\), and the equation \(m z^2=M\bmod\ell\) has at most two roots. It occurs in exactly two, by squarefreeness and even multiplicity in the product. Such a shared prime divides neither \(m\) nor \(M\): divisibility by \(m\) would make the equation impossible, and divisibility by \(M\) would leave only one root. It splits, and the two coordinate residues are opposites. At the two split places the numerator \(m z^2+M+2z\sqrt{mM}\) vanishes at one place and is a unit at the other, since on the latter its reduction is \(4M\ne0\). By its norm \(r_z^2\), the two valuations before division are \(2,0\); after division they are \(1,-1\). Opposite \(z\)'s exchange the places, so all valuations cancel in the product of the selected \(U_z\)'s. This is a totally positive integral unit of norm one, strictly between 1 and \(\varepsilon\) by the width hypothesis. That contradiction proves independence.

## A paired restriction not requiring squarefree residuals

Take the two neighboring integers \(z=\lfloor\sqrt{M/m}\rfloor\) and \(z+1\). If
\[
                     M-mz^2=\ell^u,\qquad m(z+1)^2-M=\ell^v
\]
are positive powers of the same prime, then \(\ell\) is odd, divides neither \(m\) nor \(M\), and divides \(2z+1\), by subtracting the signed residuals. Thus the roots are again opposite, and the two \(U\)'s have split valuations \(\pm u\) and \(\mp v\), respectively. With \(g=\gcd(u,v)\), the product with positive powers \(v/g,u/g\) is an integral totally positive unit greater than one. The numerator bounds are each at most \(9M\), so
\[
  \log\varepsilon\le\frac{(u+v)\log(9M)-2uv\log\ell}{g}.
\]
In addition \(\ell^{\min(u,v)}\) divides \(2z+1\), and \(\ell^{\max(u,v)}\le m(2z+1)\), since their sum is \(m(2z+1)\) and \(\ell\) is odd. These yield
\[
         \frac{u+v}{g}\ge \frac{\log\varepsilon}{\log(9M)},\qquad
         g\log\ell\le \frac{(\log(9M))^2}{\log\varepsilon}.
\]
In particular if \(D<a\), the reduced exponents cannot stay bounded along large factorial rows; their sum is at least \((1/\log2+o(1))\log n\). Neither of the two auxiliary elements needs to be integral individually. No lower bound on the number of eligible squarefree-rough residuals in a given interval is needed for this statement.
