# A Dickson-polynomial hierarchy for square-divisor spacing

*AI-assisted proof note. Unconditional. The theorem separates two prime-square divisors of shifted factorials; it does not rule out either divisor individually.*

Fix a finite set \(\mathcal C\) of nonzero integer shifts. For each fixed integer \(k\ge1\) there are constants \(P_k,\eta_k>0\) such that, for all sufficiently large \(n\), the following holds. If \(F=n!\) and two distinct primes \(p<p+h\) satisfy \(p^2\mid F+c\), \((p+h)^2\mid F+c'\) with \(c,c'\in\mathcal C\), then
\[
  p\ge P_k F^{k/(2k+1)}
     \quad\Longrightarrow\quad
              h>\eta_k\left(\frac{p^{4k+4}}{F^{k+1}}\right)^{1/(2k+3)} .
\]
The first three cases were proved separately in the [matching-root spacing note](factorial-one-owner-matching-root-windows.md#pointwise-square-spacing-well-above-the-cube-root-centre). Here a uniform recurrence gives every fixed stage. The new bound improves the direct cofactor-drop estimate \(h\gg p^3/F\) in the band below \(p=F^{(k+2)/(2k+5)}\).

## Exact starting equations

Suppose the stated gap bound fails. Write \(d=c'-c,\ m=(c+c')/2,\ Z=2p+h\). With the earlier adaptive definitions, let \(b=(F+c)/p^2-(F+c')/(p+h)^2\), and let \(D=2B'+3bh\), where \(B'=2h(F+c')/(p+h)^2-b(p+h)\). The exact equations are
\[
 DZ=bh^2+4d,\qquad
 16h(F+m)=bZ(Z^2-3h^2)+D(Z^2+h^2),\qquad
       Kh=16d^2D^2+64d^3 b
\]
for an integer \(K\) when \(d\ne0\); the last equation and integrality follow by reducing the expanded average after eliminating \(Z\) with the first equation. These are the [centered identities used for the ratio sieve](factorial-one-owner-matching-root-windows.md#density-one-square-spacing-above-the-cube-root-threshold). The prior small-constant gap already makes \(h\gg(p^4/F)^{1/3}\), so \(h\) is factorial-scale. Also \(h=o(p)\) under the proposed upper bound since \(p^2\le F+O_{\mathcal C}(1)\). Taylor expansion and the first equation give
\[
                      b\asymp Fh/p^3>0,\qquad
                  D\asymp b h^2/p\asymp Fh^3/p^4>0 .
\]
If \(d=0\), then \(h\mid2D\) since the two owners are coprime primes (reduce \(DZ=bh^2\) modulo \(h\)). But the upper bound on \(h\) gives \(D/h\ll(F/p^4)^{1/(2k+3)}=o(1)\), impossible. We may assume \(d\ne0\).

## A recurrence on fixed rational lattices

Set \(Y_0=h,\ Y_1=D,\ Y_2=K/(16d^2)\), and use the recurrence
\[
               Y_{i-1}Y_{i+1}=Y_i^2+c_i,\qquad
                           c_i=4d\,b^{2i-1}\quad(i\ge1)
\]
until the first zero. The \(i=1\) relation is the exact equation for \(K\). Each particular index \(i\) lies in a fixed lattice \(M_i^{-1}\mathbb Z\), with \(M_i\) depending only on \(i,d\), not on the row or the owners.

There is a short way to see all the lattice bounds at once. Put \(m_0=16d^2\) and
\[
             L=\frac{Y_2+b^2 h}{D}
               =\frac{K+m_0 b^2 h}{m_0 D}.
\]
The exact starting equations give
\[
        h(K+m_0 b^2h)=m_0 D(D+bZ),\qquad \gcd(h,D)\mid4d .
\]
Thus the denominator of \(L\) divides \(m_0|4d|\). Generate the entries by the linear recurrence
\[
                          Y_{i+1}=L Y_i-b^2Y_{i-1}.
\]
It starts with the given \(Y_0,Y_1,Y_2\), and its determinant invariant is
\[
       Y_iY_{i+2}-Y_{i+1}^2=b^2(Y_{i-1}Y_{i+1}-Y_i^2).
\]
At the first index the right-hand difference is \(hY_2-D^2=4db\). Therefore the linear recurrence gives exactly the multiplicative recurrence above, up to the first zero, while denominators grow by at most one fixed factor per step. This proves every required lattice bound without making a coprimality assumption on the later entries.

If no zero has yet occurred, the nonzero entries under the proposed gap hypothesis are positive and have size \(Y_i\asymp D^i/h^{i-1}\), up to fixed constants depending on the stage. Indeed the positive main term \(Y_i^2/Y_{i-1}\) has that next size. The correction obeys
\[
             |c_i/Y_{i-1}|\ll F^i/p^{2i+1}\qquad(1\le i\le k),
\]
by the preceding size relations. Choosing \(P_k\) large makes this less than half the lattice spacing at every stage through \(k+1\). A nonzero result cannot be negative, and its positive main term is comparable to it, proving the size claim inductively. At the final step the main size is
\[
          D^{k+1}/h^k\asymp F^{k+1}h^{2k+3}/p^{4k+4}
                         \ll \eta_k^{\,2k+3}.
\]
Take \(\eta_k\) sufficiently small as well. Then \(Y_{k+1}=0\) if no earlier entry was zero.

## From the first zero to one fixed polynomial

Suppose the first zero is \(Y_{j+1}\), so \(1\le j\le k\). Then \(Y_j^2=-4d b^{2j-1}\), so \(d<0\), and \(W=Y_j/b^{j-1}\) is rational positive with \(W^2=-4db\). Normalize \(x_i=Y_i/(Wb^{i-1})\) for \(i\ge0\), and \(x_{-1}=bZ/W\). The recurrence is now
\[
          x_{i-1}x_{i+1}=x_i^2-1 ,
\]
including at \(i=0\) by the difference equation \(DZ=bh^2+4d\). We have \(x_j=1\). Set \(U=x_{j-1}\) and let \(S_0=1,\ S_1=U,\ S_{v+1}=U S_v-S_{v-1}\). The identity \(S_{v-1}S_{v+1}=S_v^2-1\) gives \(x_0=S_j(U)\), \(x_{-1}=S_{j+1}(U)\), and \(x_1=S_{j-1}(U)\) by backward recursion. Thus \(h=(W/b)S_j,\ Z=(W/b)S_{j+1},\ D=W S_{j-1}\).

Substitute these into the average equation. With \(G=S_{j+1}, V=S_j\) and \(S_{j-1}=UV-G\), the quotient simplifies to
\[
 F+m=-\frac d4 D_{2j+3}(U),\qquad
   D_{2j+3}(U)=U(G^2+V^2)-4GV .
\]
Here \(D_s\) is the monic Dickson polynomial defined by \(D_s(\lambda+\lambda^{-1})=\lambda^s+\lambda^{-s}\). The displayed identity follows directly from \(S_v(\lambda+\lambda^{-1})=(\lambda^{v+1}-\lambda^{-v-1})/(\lambda-\lambda^{-1})\); it also follows from the two polynomial recursions. The reduced denominator \(v\) of the rational \(U\) satisfies \(v^{2j+3}\mid |d|\), because the displayed monic equation has a right-hand denominator dividing \(|d|\).

## No such Dickson equation at factorial values

We use the following argument for every fixed odd degree \(s\ge5\). The target polynomial \(D_s(U)-A\), with \(A=-4m/d\ne\pm2\), is separable. Its roots are \(\lambda\zeta^i+\lambda^{-1}\zeta^{-i}\) for \(i\bmod s\), where \(\lambda^s+\lambda^{-s}=A\) and \(\zeta\) is a primitive \(s\)-th root of unity. Galois acts on these labels by affine transformations of \(\mathbb Z/s\mathbb Z\). A derangement gives, by Chebotarev, a fixed prime where the polynomial has no root; this already contradicts the factorial equation for all large \(n\), since the possible denominators are bounded.

If there is no derangement, project the affine group modulo each odd prime power \(\ell^a\Vert s\). The projection has no nontrivial pure translation, so it embeds into the cyclic unit group modulo \(\ell^a\). Its generator fixes a point, which is then common to that entire projected group. Combining these points by CRT and translating makes the full group act by multipliers. The group cannot be trivial: adjacent labels giving two rational roots would place \(\zeta\) in the compositum of two quadratic fields by using \(\lambda\) and \(\lambda\zeta\). This is impossible for odd \(s\ge7\) by degree, and for \(s=5\) because the cyclotomic quartic is cyclic.

Choose a prime power \(\ell^a\) with nontrivial action and the least \(w\ge1\) at which the multiplier action modulo \(\ell^w\) is nontrivial. At least half the group consists of elements nontrivial modulo \(\ell^w\), with \(v_\ell(\text{multiplier}-1)=w-1\). Every root fixed by one of these elements has label divisible by \(\ell^{a-w+1}\). Those labels constitute a stable factor of degree at most \(s/\ell\le s/3\). At least half the primes, excluding finitely many bad primes, have no possible rational residue root outside this factor. Hence their full factorial valuations must fall into that factor at \(U\), contributing at least \((1/2+o(1))\log F\). The factor's logarithmic size is at most \((1/3+o(1))\log F\), because \(U=O(F^{1/s})\) and the shift and coefficients are fixed. This final contradiction proves the hierarchy.

## Uniformity up to a growing number of levels

The constants in the hierarchy may in fact be chosen jointly for
\[
                      1\le k\le \kappa\,\frac{\log n}{\log\log n},
\]
with sufficiently small fixed \(\kappa>0\). More precisely, \(P_k,\eta_k\) in the theorem can be replaced by a sufficiently large \(P_*\) and a sufficiently small \(\eta_*\), both depending only on the finite shift set, throughout this range.

First, the linear invariant gives the grid \(Y_i\in M^{-(i-1)}\mathbb Z\) with \(M\) fixed. The estimates \(b\asymp Fh/p^3\), \(D\asymp Fh^3/p^4\) are uniform, since the assumed upper bound on \(h\) implies \(h/p\ll F^{-1/(4k+6)}=o(1)\). As long as earlier nonzero ratios \(Y_i/Y_{i-1}\) remain in \([D/(2h),2D/h]\), the next correction obeys
\[
           |c_i/Y_{i-1}|\ll C_0^i\, F^i/p^{2i+1}
                       \le C_1^i P_*^{-2i-1}
          \quad (1\le i\le k).
\]
Choose \(P_*\) so this is at most \(2^{-i-6}M^{-i}\). A nonzero next grid value is positive. The multiplicative correction to the next ratio, relative to the previous one, is \(1+O(2^{-i-6})\): the positive main term differs from that nonzero grid value by at most \(2^{-i-6}\) of a grid step. The product of these ratio corrections stays in \([1/2,2]\), establishing the induction with absolute constants. At index \(k+1\), the main term is at most \(C_2^{k+1}\eta_*^{2k+3}\), smaller than half a grid step for fixed sufficiently small \(\eta_*\). Thus the first zero still occurs by that stage. The terminal identity and bounded denominator are unchanged.

It remains to make the last Dickson argument uniform in its odd degree \(s=2j+3\). Put \(t=(A+\sqrt{A^2-4})/2\), take \(\lambda^s=t\), set \(E=\mathbb Q(t,\zeta_s)\), and let \(L=E(\lambda)\). The relative group \(\operatorname{Gal}(L/E)\) is cyclic of order dividing \(s\); if nontrivial, it contains a nonzero translation of the root labels and hence a derangement. The base field \(E\) is abelian over \(\mathbb Q\) of degree \(O(s)\), with conductor dividing a fixed multiple of \(s\). In particular \(\log|\Delta_E|\ll s\log(2s)\).

For the cyclic extension \(L/E\), let \(\mathcal Q\) be the largest norm of a character conductor. A local character conductor exponent is at most \(2d_{\mathrm{loc}}/e\): in the ramification-group formula for the Artin conductor, each contributing nontrivial group has order at most twice that order minus two, and \(d_{\mathrm{loc}}\) is the sum of the orders minus one. The local different bound gives \(d_{\mathrm{loc}}/e\le1+v_{\mathfrak p}(e)\), where \(e\mid s\) and \(v_{\mathfrak p}\) is normalized on \(E\). One can see this bound by passing to the maximal unramified local subfield and differentiating an Eisenstein polynomial of a uniformizer; valuations of derivative terms are distinct modulo \(e\), and the leading term has valuation \(e-1+e\,v_{\mathfrak p}(e)\). Only primes above rational divisors of \(s\) or a fixed finite set can ramify, since \(t\) is a unit at the other primes and \(X^s-t\) has separable reduction there. Summing the local conductor bounds with weight \(\log N\mathfrak p\) gives \(\log\mathcal Q=O([E:\mathbb Q]\log(2s))=O(s\log(2s))\).

The [Thorner–Zaman least-prime theorem, Theorem 1.1](https://arxiv.org/abs/1604.01750), applied to the conjugacy class of a nonzero translation and the abelian subgroup \(\operatorname{Gal}(L/E)\), bounds an unramified derangement prime by a fixed polynomial in \(|\Delta_E|,\mathcal Q\), and \([E:\mathbb Q]^{[E:\mathbb Q]}\). Its size is therefore \(\exp(O(s\log(2s)))\). If \(L=E\) and there is a derangement, the abelian conductor \(O(s)\) gives the same conclusion directly by Linnik. In either case the prime is at most \(\sqrt n\) for small enough \(\kappa\). It need not be a good reduction prime for the polynomial: unramified derangement Frobenius already forbids a root over \(\mathbb Q_q\). Scale \(U\) by a fixed integer clearing its denominator and the denominator of \(A\) to obtain a monic integral model, whose polynomial discriminant has log size \(O(s^2)\) by the coefficient height and resultant bound. The actual model value is an integer multiple of \(n!\), and \(v_q(n!)\gg\sqrt n\). The resultant identity and strong Hensel lemma thus force a local root, a contradiction.

In the derangement-free case the CRT argument gives a rational root of \(D_s(U)-A\). All its possible rational roots have uniformly bounded absolute value and denominator, the latter by monicity after clearing the fixed denominator of \(A\). Thus one may take \(\lambda\) in a finite list of fixed quadratic fields by using the rational root for \(\lambda+\lambda^{-1}\). The splitting field of the Dickson polynomial is then abelian of conductor \(O(s)\), as a subfield of the compositum of one such quadratic field and \(\mathbb Q(\zeta_s)\). Siegel–Walfisz applies uniformly to this modulus for primes above \(\exp((\log n)^{1/4})\): its size is a fixed power of the logarithm even at that lower endpoint. Summing over the residue classes representing the same favorable half of the Galois group as before, partial summation gives \((1/2-o(1))\log n!\) of factorial valuation mass. Omitted polynomial-discriminant primes above the lower endpoint cost \(o(\log n!)\), since their summed logarithms are \(O(s^2)\). The stable factor on the favorable classes still has degree at most \(s/3\), and log size at the actual \(U\) at most \((1/3)\log n!+O(s)\) using the uniformly bounded root sizes and the monic integral model. The contradiction is uniform. This proves the stated growing-level range; it does not improve the scope from pairs to single owners.
