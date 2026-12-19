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

For \(Y_3\), use \(hY_2=D^2+4db\) and \(DZ=bh^2+4d\). Squaring the former modulo \(D\) and using the latter gives
\[
                           D\mid 4d(Y_2^2+4db^3)
\]
after clearing the fixed denominator of \(Y_2\), so \(Y_3=(Y_2^2+4db^3)/D\) has bounded denominator. For the general step take a common fixed denominator \(M\) of the previous four entries \(Y_{i-2},\ldots,Y_{i+1}\), and put \(T_j=MY_j\). Reducing the two preceding relations modulo \(T_i\) gives
\[
 T_{i-1}T_{i+1}\equiv M^2c_i,\qquad
                  T_{i-1}^2\equiv -M^2c_{i-1}\pmod{T_i}.
\]
Square the first and use \(c_i^2=c_{i-1}c_{i+1}\). It follows that
\[
            T_i\mid M^2c_{i-1}(T_{i+1}^2+M^2c_{i+1}).
\]
The fixed factor and the power of \(b\) in front can cost only a bounded factor in the eventual denominator of \(Y_{i+2}\). To see this, \(\gcd(T_i,b)\) is bounded at each fixed stage. Outside fixed primes dividing \(2d\) and the denominators, a prime dividing \(b\) sees units starting with \(D\) and \(Y_2\) by the exact initial equations, and units propagate by the recurrence. At any fixed prime dividing \(2d\) or a denominator, either the valuation of \(b\) is bounded, or it is large enough that \(DZ=bh^2+4d\) bounds \(v(D)\) and \(hY_2=D^2+4db\) bounds \(v(Y_2)\). In the latter case all subsequent valuations at fixed stages remain bounded, by the no-cancellation formula \(v(Y_{i+1})=2v(Y_i)-v(Y_{i-1})\) while the term \(c_i\) has larger valuation. This proves the lattice claim.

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
