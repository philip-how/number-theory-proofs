# Exact Pell units and square-divisor cofactors of \(2^n+1\)

*AI-assisted proof note. The exclusion applies to actual cofactors with a short Pell certificate. It does not bound all Wieferich square witnesses.*

Write \(2^n+1=D y^2\) with \(D\) positive squarefree. Put \(e=n\bmod 2\), \(E=2^eD\), \(x=2^{\lceil n/2\rceil}\), and \(\alpha=x+y\sqrt E\). For every \(n\ge4\), the fundamental totally positive norm-one unit of the maximal order of \(\mathbb Q(\sqrt E)\) is exactly
\[
 \varepsilon=\alpha^2/2^e,\qquad \log\varepsilon=(n+2)\log2+O(2^{-n}).
\]
For even \(n\), the positive generating unit modulo signs is \(\alpha\) of norm \(-1\). For odd \(n\), there is no unit of norm \(-1\), so the generator is \(\varepsilon\) itself.

## Exact generation

One has \(D\equiv1\bmod8\) for \(n\ge3\) and \(D>1\) for \(n\ge4\): if \(D=1\), the two factors \(y-1,y+1\) are powers of 2 with difference 2, yielding only \(n=3\).

When \(n\) is even, 2 splits in the quadratic field with discriminant \(D\). The quotient modulo 2 of its maximal order has trivial unit group. Thus every integral unit belongs to \(1+2\mathcal O_K\subset\mathbb Z[\sqrt D]\). Write \(\alpha=\alpha_0^u\), where \(\alpha_0=x_0+y_0\sqrt D>1\) is the fundamental generator modulo signs. The norm of \(\alpha\) is \(-1\), so the generator has norm \(-1\) and \(u\) is odd. The rational coefficient gives
\[
 \frac{x}{x_0}=\sum_{h=0}^{(u-1)/2}
 {u\choose 2h}(x_0^2)^{(u-1)/2-h}(Dy_0^2)^h .
\]
It is an odd positive integer: \(Dy_0^2=x_0^2+1\), so exactly one endpoint term survives modulo 2. Since \(x\) is a power of 2, the quotient is 1. If \(u>1\) the final term is at least \(u\), a contradiction. Hence \(\alpha=\alpha_0\).

When \(n\) is odd, \(\mathcal O_K=\mathbb Z[\sqrt E]\) and \(\alpha^2/2=x^2+1+xy\sqrt E\) is an integral totally positive norm-one unit. It is not a square in \(K\) because \(\sqrt 2\notin K\). Write \(\alpha^2/2=\varepsilon^u\) with \(\varepsilon\) the fundamental totally positive norm-one unit. Then \(u\) is odd, and \(\varepsilon\) cannot be a square in \(K\), so a norm-\(-1\) unit is impossible. The integer \(\alpha_0=\alpha\varepsilon^{-(u-1)/2}=x_0+y_0\sqrt E=\sqrt{2\varepsilon}\) has norm \(-2\) and positive coefficients, with \(x_0\) even. Now \(\alpha=\alpha_0^u/2^{(u-1)/2}\). Its rational coefficient divided by \(x_0\) is given by the same binomial sum, with \(x_0^2/2\) in place of \(x_0^2\) and \(Ey_0^2/2=x_0^2/2+1\) in place of \(Dy_0^2\). Again this is odd and at least \(u\) if \(u>1\), so \(u=1\).

The parity kernels \(D\) are consequently distinct within each parity class, by strict growth of the stated fundamental unit. They also differ across parities: a common odd prime divisor would force equal 2-adic depths of the two exponents from the order of 2 at that prime. The small rows \(n=1,2,3\) have kernels \(3,5,1\), distinct from all kernels of the rows under consideration.

## Sharp certificate exclusion

For any \(Q^2\mid2^n+1\), put \(z=y/Q\) and \(M=2^e(2^n+1)/Q^2=Ez^2\). If positive integers \(A,B\) satisfy
\[
 \ell=A^2-MB^2\ne0,\qquad \ell\mid4A^2,
\]
then \(B\ge Q\), and equality is possible only at \((A,B,\ell)=(x,Q,-2^e)\). More strongly, for \(B<x/2^e\), all certificates are precisely scalar multiples \((Jx,JQ,-2^eJ^2)\) satisfying the displayed range. The next boundary \(B=x/2^e\) is attained by the primitive certificate
\[
 (A,B,\ell)=(Dzy,\ x/2^e,\ Dz^2).
\]
In particular \(Q>1\) makes it impossible that \(M=A^2+j\) for any nonzero \(j\mid4A^2\). No restriction on the size of \(Q\) is used.

Indeed, \(\delta=(A+B\sqrt M)^2/|\ell|\) has norm one, is totally positive and greater than 1, and has integer trace \(4A^2/|\ell|-2\operatorname{sgn}(\ell)\). Thus it is integral and equals \(\varepsilon^u\), \(u\ge1\).

- For even \(n\), \(A+Bz\sqrt E=\sqrt{|\ell|}\,\alpha^u\). Writing \(\alpha^u=U+V\sqrt E\), the radical is in \(K\), so it is \(J\) or \(J\sqrt E\), \(J\) a positive integer. The irrational coordinate says \(Bz=JV\) or \(Bz=JU\), with \(U\ge x\), \(V\ge y\).
- For odd \(n\) and even \(u\), the same alternatives hold with \(U+V\sqrt E=\varepsilon^{u/2}\), so \(U\ge x^2+1\), \(V\ge xy\).
- For odd \(n\) and odd \(u\), write \(U+V\sqrt E=\alpha\varepsilon^{(u-1)/2}\). The factor is now \(\sqrt{|\ell|/2}\in K\), either \(J\) or \(J\sqrt E/2\) with \(J\) a positive integer, because \(E=2D\) is squarefree with \(D\) odd. Thus \(Bz=JV\) or \(Bz=JU/2\). Here \(U\ge x\), \(V\ge y\), and \(x/2>y\).

All these inequalities give \(B\ge Q\). In the irrational-radical cases, \(V\) is a multiple of \(y\), and the underlying \(U+V\sqrt E\) has norm \(\pm1\) or \(-2\). Since \(z\) is odd, \(\gcd(U,z)=1\) (and the same for \(U/2\) when used). Hence \(z\mid J\), and \(B\ge x/2^e\). In the rational-radical cases other than the first \(\alpha\) itself, \(V/y\ge x\), as is seen already at \(\alpha^2\), \(\varepsilon\), or \(\alpha\varepsilon\) in the respective sequences; subsequent positive powers only increase the coefficients. Thus again \(B\ge x/2^e\). Below this threshold only the rational factors times \(\alpha\) remain, giving the stated classification. The boundary certificate follows by multiplying \(\alpha\) by \(z\sqrt E/2^e\); its first coefficient is odd and its second a power of 2, so it is primitive.
