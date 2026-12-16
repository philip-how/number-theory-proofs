# Quadratic roots modulo prime squares near short rational approximations

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

Fix a positive integer \(D\). For \(P\) large, let \(B,H\ge1\). The number of primes \(P<p\le2P\) for which some root \(x^2\equiv-D\bmod p^2\) has
\[
 1\le b\le B,\qquad |b x-a p^2|\le P H
\]
for integers \(a,b\), is
\[
 \ll_D B H+H^2.
\]
The bound can be replaced by the trivial prime count when it is larger. A doubled root \(2^j x\) can use the same result with \(B\) replaced by \(2^jB\). The proof depends on the actual square lift, not just the existence of a root modulo \(p\).

## The norm lattice

Exclude the finitely many primes dividing \(2D\) and any bounded norm constants below. The lattice
\[
 \mathcal L_x=\{(r,b)\in\mathbb Z^2:r\equiv b x\bmod p^2\}
\]
has determinant \(p^2\), and every norm \(r^2+D b^2\) is a multiple of \(p^2\). Minkowski in an ellipse gives a nonzero \(z_0=r_0+b_0\sqrt{-D}\) of norm \(k p^2\), with \(1\le k\ll_D1\). Both \(z_0\) and \(\sqrt{-D}z_0\) belong to the lattice; the determinant of their coordinate vectors is \(k p^2\), so their sublattice has index \(k\). Every element \(z=r+b\sqrt{-D}\) can therefore be written \(z=(u+v\sqrt{-D})z_0\) with \(u,v\in k^{-1}\mathbb Z\).

It is enough to consider \(B\le P H\). If \(B>P H\), the asserted bound is larger than \(P\). The given rational approximation yields such a vector with \(r=b x-a p^2\), \(0<b\le B\), \(|r|\le P H\). Since \(|z_0|\asymp_D P\), its coefficients satisfy \(|u|+|v|\ll_D H\), and are not both zero.

## Turning each strip into a primitive lattice count

In \(K=\mathbb Q(\sqrt{-D})\), reduction at one prime \(\mathfrak p\mid p\) sends \(\sqrt{-D}\) to \(-x\bmod p^2\). Thus \((z_0)=\mathfrak p^2\mathfrak a\), with \(\mathfrak a\) an integral ideal of bounded norm \(k\). This remains true when \(D\) is not squarefree: pass to the maximal order, whose index over \(\mathbb Z[\sqrt{-D}]\) is fixed and prime to \(p\). Choose one fixed integral ideal \(\mathfrak t\) in each inverse ideal class. Then \(\mathfrak p\mathfrak t=(\pi)\), \(\operatorname N(\pi)=p\operatorname N(\mathfrak t)\), and \(z_0=\gamma\pi^2\) for one of finitely many \(\gamma\). Indeed \(z_0/\pi^2\) generates the fixed fractional ideal \(\mathfrak a\mathfrak t^{-2}\), and the imaginary quadratic field has finitely many units.

For fixed nonzero \((u,v)\) of size \(s=\max(|u|,|v|)\), the bound on the coefficient of \(\sqrt{-D}\) in \((u+v\sqrt{-D})z_0\) forces \(\arg\pi\) into a bounded number of arcs of width \(O_D(B/(P s))\), or the full circle when this bound is already constant. This follows from \(|(u+v\sqrt{-D})z_0|\asymp_D P s\) and \(\arg z_0=2\arg\pi+\arg\gamma\). In fixed integral coordinates for the maximal order each arc is contained in a centered rectangle or parallelogram of length \(O_D(\sqrt P)\), width \(O_D(B/(\sqrt P s))\), and area \(O_D(B/s)\). In the full-circle case use a centered box of area \(O_D(P)\), which satisfies the same bound.

The two integral coordinates of \(\pi\) have bounded gcd: its norm is \(p\) times a fixed positive integer, and a common coordinate factor contributes its square to that norm. A centered convex region of area \(A\) has \(O(1+A)\) primitive lattice points. To see this, in each half-open semicircle order the nonzero primitive points by angle. No two have the same ray; each consecutive pair with the origin forms a triangle of area at least \(1/2\), with disjoint interiors. Removing the bounded coordinate gcd keeps a point in a centered region, so the count for \(\pi\) is \(O_D(1+B/s)\). Summing over the coefficient grids of bounded denominator, in shells of \(O_D(s)\) pairs up to \(s\ll_D H\) (with a fixed lower bound on nonzero size), gives \(O_D(BH+H^2)\). Every prime counted has such a generator, so this overcount suffices.

## Application to actual shifted powers

Fix integers \(A\ge2\) and \(c>0\). At an actual square hit \(p^2\mid A^n+c\) away from the primes dividing \(2 A c\), take \(x=A^{n/2},D=c\) for even \(n\), and \(x=A^{(n+1)/2},D=A c\) for odd \(n\). In both cases \(x^2\equiv-D\bmod p^2\) holds. In a band \(P<p\le2P\), the result applies to the genuine hits for which this root has the stated approximation. For example \(B=P^{3/4}\) and \(H=P^{1/8}\) give an \(O_{A,c}(P^{7/8})\) count. If \(p>X\) is non-Wieferich to base \(A\), its order mod \(p^2\) is \(p\operatorname{ord}_p(A)\), so at most one exponent \(n\le X\) can hit that prime. The same count then bounds early rows in the band.

Ordinary rational approximation alone gives no saving over an entire band: its usual guarantee here permits \(B H\asymp P\). No theorem puts all early square hits in the shorter strips. This is a restricted actual square-divisor exclusion, not squarefree infinitude.
