# An explicit prime-support density for exponent progressions

This is a local-solubility calculation, not a bound for individual square factors. Fix integers \(A\ge2\), \(c\ne0\), \(n_0\ge0\), and \(R\ge1\), and set \(C=-c/A^{n_0}\). Assume \(C\ne\pm1\) and that for every prime \(\ell\mid R\) at least one nonzero \(v_q(C)\) is coprime to \(\ell\), where \(q\) ranges over rational primes. Apart from finitely many primes, every prime divisor of any \(A^{n_0+Rt}+c\), \(t\ge0\), belongs to the primes for which \(X^R-C\) has a root modulo \(p\). Indeed \(A^t\) is such a root. The density below is exact for the **root condition**; the true prime support can be smaller.

For \(\ell^k\parallel R\), put
\[
d_{\ell,k}=1-\sum_{i=1}^k\ell^{1-2i}
          =1-\frac{\ell(1-\ell^{-2k})}{\ell^2-1}.
\]
If \(R\) is odd, or if \(R\) is even but the absolute fundamental discriminant \(D=|\operatorname{disc}\mathbb Q(\sqrt C)|\) does not divide \(R\), the root density is \(\prod_{\ell^k\parallel R}d_{\ell,k}\). When \(R\) is even and \(D\mid R\), it is
\[
\prod_{\ell^k\parallel R} d_{\ell,k}
+\prod_{\ell^k\parallel R}\bigl(d_{\ell,k}-b_\ell\bigr),
\qquad
b_\ell=\begin{cases}
1 & \ell>2,\ \ell\mid D,\\
1/2 & \ell=2,\ v_2(D)=2,\\
3/8 & \ell=2,\ v_2(D)=3,\\
0 & \text{otherwise}.
\end{cases}
\]
Empty products in the unentangled case are 1. For \(2^{Rt}+3\) the correction occurs exactly when \(6\mid R\), since the signed discriminant is \(-3\). In that case the two factors at 2 and 3 are replaced by \(2d_{2,k}(d_{3,j}-1/2)\). For odd squarefree \(R\), the unentangled product is \(\prod_{\ell\mid R}(1-1/\ell)\); taking more odd primes outside the finite excluded set makes the density arbitrarily small. Here \(R\) is fixed before taking the prime-density limit.

## Kummer image

Write \(F=\mathbb Q(\zeta_R)\), \(\alpha^R=C\), and \(K=F(\alpha)\). If \(e=[K:F]\), the translations over \(F\) form the subgroup of order \(e\) of the cyclic group of \(R\)-th roots of unity, so \(\alpha^e\in F\). No odd prime \(\ell\mid R\) can divide \(R/e\): otherwise \(F\) would contain an \(\ell\)-th root of \(C\), hence its real \(\ell\)-th root. The rational prime with \(v_q(C)\) coprime to \(\ell\) makes \(X^\ell-C\) irreducible by the single Newton-polygon slope (each factor's degree is divisible by \(\ell\)). Its real root would generate a nonnormal real field, impossible inside an abelian number field.

If \(4\mid R/e\), \(F\) must contain a fourth root of \(C\). An odd valuation likewise makes \(X^4-C\) irreducible. For positive \(C\) the real fourth root gives the same nonnormality. For negative \(C=-m\), \(m>0\) is not a rational square. If the quartic field \(\mathbb Q(\alpha_4)\) of a fourth root were normal, it would contain \(i\), and then \(\sqrt m\) from \(\alpha_4^2=\pm i\sqrt m\). It would equal \(\mathbb Q(i,\sqrt m)\). Writing \(\alpha_4=x+y\sqrt m\) with \(x,y\in\mathbb Q(i)\) gives \(x^2+my^2=0,\ 2xy=\pm i\), hence \((x/y)^2=-m\). A square in \(\mathbb Q(i)\) equal to a negative rational is the square of a pure imaginary rational multiple of \(i\), contradicting the nonsquareness of \(m\).

Consequently \(R/e\in\{1,2\}\). The second case occurs precisely when \(R\) is even and \(\sqrt C\in F\), i.e. \(D\mid R\) by the quadratic Dirichlet-character conductor criterion (see [Kedlaya, Kronecker–Weber](https://kskedlaya.org/cft/sec_kronweb.html)). In coordinates
\(\zeta_R\mapsto\zeta_R^a,\ \alpha\mapsto\zeta_R^b\alpha\), the Galois image is the full affine group in the first case. In the second it is the subgroup \((-1)^b=\chi(a)\) for the primitive quadratic character \(\chi\) of \(\mathbb Q(\sqrt C)\): the sign is forced by the action on \(\alpha^{R/2}\), and relative degree \(R/2\) and surjectivity to the unit group give equality.

## Frobenius count

Outside the ramified or bad-reduction primes the root condition is equivalent to a fixed point of Frobenius on the roots; Chebotarev gives the fraction of group elements with this property. A fixed point of \(x\mapsto ax+b\pmod R\) exists exactly when \(\gcd(a-1,R)\mid b\). For uniform units \(a\bmod\ell^k\) the local probability in \(b\) is \(\ell^{-\min(v_\ell(a-1),k)}\), whose average is \(d_{\ell,k}\) by \(\Pr(a\equiv1\bmod\ell^i)=1/\varphi(\ell^i)\).

When entangled, solvability requires \(b\) even (because \(a\) is odd), so the normalized subgroup count is the full-group expectation of the fixed-point indicator times \(1+\chi(a)\). CRT factors the signed term. At odd primes with a nontrivial local character, the difference from the constant weight 1 is supported on \(a\equiv1\bmod\ell\), where the character is 1. This gives the signed factor \(d_{\ell,k}-1\). At 2, a conductor-4 character is negative at \(a\equiv3\bmod4\), where the weight is \(1/2\), reducing the average by \(1/2\). For conductor 8, the two negative residue classes are 5 and one of 3 or 7, with weights \(1/4\) and \(1/2\) respectively; this reduces the average by \(3/8\).

Even arbitrarily small ambient density does not exclude large individual prime divisors, control their multiplicities, or prove squarefree infinitude on the progression. This is a direct Chebotarev/Kummer calculation; no priority claim.


## Several simultaneous root conditions

Let \(C_1,\ldots,C_m\) be nonzero rationals. Assume that for every \(\ell\mid R\) the valuation vectors \((v_q(C_i))_q\), \(1\le i\le m\), are independent modulo \(\ell\). Denote by \(E\) the zero subspace if \(R\) is odd; for even \(R\), let \(E\subseteq\mathbf F_2^m\) consist of \(\epsilon\) such that \(B_\epsilon=\prod_i C_i^{\epsilon_i}\) has a square root in \(F\). For \(\epsilon\ne0\), this means the absolute quadratic field discriminant \(D_\epsilon\) of \(B_\epsilon\) divides \(R\). The independence assumption ensures \(B_\epsilon\) is not a rational square. Put \(D_0=1\). Then the exact density of primes at which **all** \(X^R-C_i\) have roots is
\[
 \sum_{\epsilon\in E}\prod_{\ell^k\parallel R}
 \bigl(d_{\ell,k,m}-b_{\epsilon,\ell,m}\bigr),\qquad
 d_{\ell,k,m}=1-\sum_{i=1}^k
    \frac{\ell^{-m(i-1)}-\ell^{-mi}}{\varphi(\ell^i)},
\]
where \(b_{\epsilon,\ell,m}\) is 1 at each odd \(\ell\mid D_\epsilon\), \(2^{-m}\) at \(\ell=2\) if \(v_2(D_\epsilon)=2\), \((2^{-m}+2^{-2m})/2\) at \(\ell=2\) if \(v_2(D_\epsilon)=3\), and 0 otherwise. For example \(C_1=-3,C_2=2,R=24\) gives \(17/1152\), also obtained by direct enumeration of affine pairs.

To see that the prescribed quadratic characters are the only couplings, take any Kummer relation \(\prod_i C_i^{u_i}=\xi^R\) in \(F\). Set \(g=\gcd(R,u_1,\ldots,u_m)\), \(r=R/g\), and \(B=\prod_i C_i^{u_i/g}\). Multiplying \(\xi\) by a suitable \(R\)-th root of unity gives an \(r\)-th root of \(B\) in \(F\): \(\xi^r/B\) is a \(g\)-th root of unity and \(\mu_R^r=\mu_g\). For every \(\ell\mid r\) some coordinate of \((u_i/g)\) is nonzero modulo \(\ell\), so valuation independence gives an \(\ell\)-coprime valuation of \(B\). The pure-field argument above rules out every odd \(\ell\mid r\) and \(4\mid r\). Thus the only relations modulo \(R\) are \((R/2)\epsilon\) when \(R\) is even and \(\epsilon\in E\), besides the zero relation.

By the Kummer pairing the translation group is the annihilator of these relations. For fixed \(a\), the image consists of all \(b\in(\mathbf Z/R)^m\) satisfying \((-1)^{\epsilon\cdot b}=\chi_\epsilon(a)\) for every \(\epsilon\in E\); these sign equations follow from the action on the square roots, and the annihilator count gives equality. If \(R\) is even and every affine component fixes a root, then \(\gcd(a-1,R)\mid b_i\) forces all \(b_i\) even. Thus the full probabilistic weight of the fixed-point event, relative to the unrestricted coordinates, is multiplied by \(\sum_{\epsilon\in E}\chi_\epsilon(a)\): this is \(2^{\dim E}\) if all prescribed signs are 1 and zero otherwise. The same formula holds in the odd case with the zero subspace. For each \(\epsilon\), CRT now factors the average of \(\chi_\epsilon(a)\gcd(a-1,R)^{-m}\). At each prime power, use the preceding signed-average calculation with the local weight raised to the \(m\)-th power. This gives the formula.

For example this counts ambient support for simultaneous divisibility by one prime of several shifted powers evaluated on an exponent progression, whenever their rational constants meet the valuation independence assumption. It is not a count of actual common contacts, and does not constrain the first \(p\)-adic lift of an actual contact.
