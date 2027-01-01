# A uniform bounded two-part of a noncritical factorial trace unit index

This supplements the noncritical quadratic trace theorem and removes its even-index exceptional hypothesis if one seeks a bounded, rather than necessarily trivial, unit index. It gives no general exterior prime-square owner exclusion.

Let \(F=\lambda n!\), where \(\lambda>0\) is fixed rational, and let \(C\) be a fixed integer with \(C^2-4>0\) nonsquare. For sufficiently large \(n\), let
\[
\eta_n=\frac{F+C+\sqrt{(F+C)^2-4}}2=\epsilon_n^{m_n},
\]
where \(\epsilon_n>1\) is the fundamental unit of the real quadratic maximal order, allowing either norm. The trace is integral for large \(n\), and this quadratic discriminant is positive and nonsquare (for integer trace \(t>2\), \((t-1)^2<t^2-4<t^2\)). Set \(K=\mathbb Q(\sqrt{C^2-4})\), \(\beta=(C+\sqrt{C^2-4})/2\), and \(\gamma=|\beta|\), both viewed in the chosen real embedding. Here \(\gamma\) is a positive unit distinct from \(1\). If \(\gamma=\upsilon^j\) for the positive fundamental generator \(\upsilon>1\) of \(K\), then \(j\ne0\). Put \(v=v_2(|j|)\).

**Claim.** For all sufficiently large \(n\), \(v_2(m_n)\le v+1\). Combined with the small odd-divisor exclusion in the previous general trace theorem, this implies that when \(\log d_n\ge Bn\log\log n\) (absolute field discriminant and sufficiently large fixed \(B\)), the index \(m_n\) is a power of 2 at most \(2^{v+1}\), without any condition on whether \(C\pm2\) are squares.

**Proof.** Fix \(k=v+2\) and \(M=2^k\). We first show that \(\beta\) is not an \(M\)-th power in \(K_0=K(\zeta_{2M})\). Suppose it were. The positive real \(M\)-th root \(\alpha=\gamma^{1/M}\) would belong to \(K_0\): indeed a root of \(\beta\) differs from \(\alpha\) by a root of unity of order dividing \(2M\). The extension \(K_0/K\) is abelian, so its intermediate field \(K(\alpha)\) would be Galois over \(K\). It lies inside \(\mathbb R\); every \(K\)-conjugate of \(\alpha\), being a real root of \(Z^M-\gamma\), is either \(\alpha\) or \(-\alpha\). Consequently \([K(\alpha):K]\le2\), and \(\alpha^2\in K\). But \(\gamma=(\alpha^2)^{M/2}\), and \(\alpha^2\) is an algebraic unit because it is a root of a monic power equation with unit constant (its inverse is integral as well). Since \(\alpha^2>0\), \(\gamma\) would have exponent divisible by \(M/2=2^{v+1}\) in the positive unit group of \(K\), contradictory.

Adjoin an \(M\)-th root \(\rho\) of \(\beta\) to \(K_0\), obtaining \(L=K_0(\rho)\). It is a Galois extension of \(K_0\), containing all \(M\)-th roots of \(\beta\). As \(\beta\) is not an \(M\)-th power, its Galois group contains a nontrivial translation \(\rho\mapsto \rho\zeta_M^a\), \(a\not\equiv0\bmod M\). In fact \(L/\mathbb Q\) is Galois since \(K_0/\mathbb Q\) is Galois and the only other possible image of \(\beta\) is \(\beta^{-1}\), whose roots already lie in \(L\).

For each \(\delta\in\{1,-1\}\) define the integer Dickson trace polynomial \(T_M(Y,\delta)\) by
\[
T_M(Z+\delta/Z,\delta)=Z^M+(\delta/Z)^M=Z^M+Z^{-M}.
\]
The last equality uses even \(M\). All roots of \(T_M(Y,\delta)-C\) are the \(M\) distinct numbers
\[
x_i=\rho\zeta_M^i+\delta(\rho\zeta_M^i)^{-1}\quad(0\le i<M).
\]
To see distinctness, equality \(z+\delta/z=w+\delta/w\) for distinct \(z,w\) implies \(zw=\delta\); raising to \(M\) would imply \(\beta^2=1\), impossible. A nontrivial translation cyclically shifts those \(M\) roots by the same nonzero \(a\), hence has no fixed root, for either choice of \(\delta\). By Chebotarev for the fixed Galois extension, choose a rational prime \(q\) with Frobenius in its conjugacy class, outside the finite bad primes at which either polynomial has repeated reductions. Then both trace polynomials have no root over \(\mathbb F_q\). Here the requisite no-fixed-point property is invariant under conjugation, and away from bad primes a root over the residue field would be a Frobenius-fixed root.

If \(M\mid m_n\), the unit \(u=\epsilon_n^{m_n/M}\) has integral trace \(y=u+u'\) and norm \(\delta=\pm1\), while \(u^M=\eta_n\). Hence \(T_M(y,\delta)=F+C\). For every sufficiently large \(n\), the fixed \(q\) divides the integer \(F=\lambda n!\), contradicting the no-root statement mod \(q\). Thus \(M\nmid m_n\), proving the bound.

Finally \(\log\epsilon_n\ge \frac12\log d_n-O(1)\) using the difference of a quadratic integer and its conjugate. If \(\log d_n\ge Bn\log\log n\), then \(m_n=O((\log n)/(B\log\log n))\). The already proved odd-prime cutoff \(b\log n/\log\log n\) forces no odd prime factor when \(B\) is sufficiently large. The two-part bound gives the assertion. In the norm-minus-one trace problem \(\eta_n\) itself has norm \(-1\), so its index is odd automatically and the previous stronger primitivity statement already applies.

A further elementary sharpening in a specified case: if \(\gamma^{1/2^{v+1}}\notin K(\zeta_{2^{v+2}})\), use \(k=v+1\) in the same translation proof to obtain \(v_2(m_n)\le v\). This condition is a finite fixed-field test; the main unconditional bound does not require it.

The result is only a restriction on quadratic unit index. It does not exclude owner prime-square divisibility in \(n!+c\), nor resolve a fixed-shift squarefree-infinitude question.