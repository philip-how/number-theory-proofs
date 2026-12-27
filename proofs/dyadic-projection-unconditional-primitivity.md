# Unconditional primitivity screen for actual small dyadic projections

This strengthens the unconditional regulator floor: it rules out proper fundamental-unit powers at sufficiently small actual compatible factors, and gives an effective lower bound on every prime factor of a proper unit exponent at larger heights. The result is about real quadratic projections, not squarefree values of the original shift.

Fix a positive odd nonsquare \(c=s^2c_0\), \(c_0>1\) squarefree, and \(0<\eta<1/2\). Let \(F=2^n\), \(2\le x\le F^\eta\) an actual odd factor of \(F+c\), and suppose some sign \(\sigma=\pm1\) satisfies \(c\mid L=(F+c)/x+\sigma x\). Put
\[
\Delta=L^2-4\sigma c=Dw^2,\quad
K=\mathbb Q(\sqrt D),\quad
\lambda=(L+\sqrt\Delta)/2,\quad
\varepsilon=\lambda^2/c=u^k .
\]
Here \(u>1\) is the fundamental unit at the chosen embedding, \(k\ge1\), and \(\lambda/s\) is integral of norm \(\sigma c_0\). All these conclusions, including \(\varepsilon\) a unit, are unconditional by the earlier weighted Matveev projection floor. For the following asymptotic consequences assume \(x\le n^A\) for some fixed \(A>0\). This ensures \(D\to\infty\) by that floor. In particular \(D\ne c_0\) for all sufficiently large labels. No even \(k\) can occur, as \(\lambda^2/c=u^{2j}\) would give \(\lambda/(s u^j)=\sqrt{c_0}\in K\). Since \(\varepsilon\) has norm +1, odd \(k\) also forces \(N u=+1\).

Let \(X=1+\log x\). We prove that if \(k>1\), every prime \(\ell\mid k\) satisfies
\[
\log n\ll_c \ell^2+\ell X. \tag{1}
\]
The earlier weighted Matveev estimate is \(k\ll_{c,\eta} X\log(1+X)\). Combining it with (1) gives
\[
k>1\quad\Longrightarrow\quad
\log n\ll_{c,\eta} X^2\log^2(1+X). \tag{2}
\]
Thus for every polynomial-height compatible family with
\(\log x=o(\sqrt{\log n}/\log\log n)\), the projection unit is exactly fundamental for all sufficiently large labels. Equivalently a sufficiently small effective constant \(\kappa_{c,\eta}>0\) in
\[
x\le \exp\left(\kappa_{c,\eta}\frac{\sqrt{\log n}}{\log\log n}\right)
\]
suffices for primitivity (when \(n\) is large). For \(c=3\), the sign \(\sigma=(-1)^{n+1}\) is compatible for every actual factor, so the screen applies to actual prime-power projection \(x=p^e\), including all fixed powers.

More precisely, if \(x=n^{o(1)}\) and \(k>1\), the least prime factor of \(k\) tends to infinity, by (1). For any fixed \(0<\delta<2/3\), if \(X\le(\log n)^\delta\), then for sufficiently large labels either \(k=1\) or \(k\) is a single odd prime. If \(\delta<1/2\), only \(k=1\) is possible. Indeed (1) implies
\[
\ell\gg_c\min(\sqrt{\log n},\log n/X)
\]
for every prime \(\ell\mid k\). A composite \(k\) would be at least the square of its least prime divisor, whereas \(k\ll X\log(1+X)\); the exponents \(2\min(1/2,1-\delta)>\delta\) exclude this for \(\delta<2/3\). For \(\delta<1/2\) even one such divisor exceeds the upper bound for \(k\).

## Proof of the proper-power bound

Fix a prime \(\ell\mid k\). It is odd and at least 3. Put \(v=u^{k/\ell}\), and \(\nu=(\lambda/s)/v^{(\ell-1)/2}\). This is integral, since \(\lambda/s\) is integral and \(v\) a unit. It has norm \(\sigma c_0\), and
\[
\nu^2=c_0v,\qquad \lambda/s=\nu^\ell/c_0^{(\ell-1)/2}.
\]
Let \(T=\operatorname{Tr}(\nu)\in\mathbb Z\). The trace polynomials \(P_j(Z)\) with parameter \(a=\sigma c_0\) obey
\[
P_0=2,\quad P_1=Z,\quad P_j=ZP_{j-1}-aP_{j-2}.
\]
Then \(P_\ell(T)=\nu^\ell+\bar\nu^\ell\), so taking traces gives
\[
sP_\ell(T)=c_0^{(\ell-1)/2} L.
\]
Use \(xL=F+\sigma x^2+c\). This is the exact exponential polynomial equation
\[
f(T)=b\,2^n,\quad
f(Z)=s x P_\ell(Z)-c_0^{(\ell-1)/2}(\sigma x^2+c),\quad
b=c_0^{(\ell-1)/2}. \tag{3}
\]
The integer polynomial \(P_\ell\) is monic of degree \(\ell\), its coefficient at \(Z^{\ell-1}\) is zero, and that at \(Z^{\ell-2}\) is \(-\ell a\ne0\), by its recurrence. Since \(\ell\ge3\), subtracting the constant in (3) leaves both coefficients unchanged up to the common multiplier. Therefore \(f\) has at least two distinct complex roots: a pure power of a linear polynomial with zero next-to-leading coefficient would have to be a monomial, contrary to its nonzero degree-\((\ell-2)\) coefficient. The coefficient sum of \(P_j\) in absolute value is bounded by \(2(1+c_0)^j\), by the same recurrence and induction. Thus the absolute multiplicative height of the integral polynomial \(f\) is bounded by \(\exp(O_c(\ell+X))\).

For (3) apply [Bérczes, Bugeaud, Győry, Mello, Ostafe and Sha, *Explicit bounds for the solutions of superelliptic equations over number fields*, Theorem 2.2](https://arxiv.org/pdf/2310.09704), the Schinzel–Tijdeman exponent bound with repeated roots permitted. It applies with \(K=\mathbb Q\), \(S=\{\infty\}\) (so \(s=1\) in their notation, \(D_K=P_S=1\)), \(y=2\) neither zero nor an \(S\)-unit, and our nonzero integer \(b\). In this case its bound is
\[
n\le 2C\log C,\qquad
C=4^{12\ell^2}(10\ell^2)^{38\ell} H(f)^{12\ell}\log^*|b|.
\]
The polynomial degree is \(\ell\); the unknown exponent in the source is our dyadic row \(n\). We use only the stated exponent theorem, not a fixed-exponent height estimate or a simple-root-only result. Taking logarithms and substituting the coefficient height and \(\log |b|=O_c(\ell)\) proves \(\log n\ll_c \ell^2+\ell X\), yielding (1).

## Consequence: unconditional cross-label injection in the primitive range

Fix a finite menu of positive odd nonsquare shifts. For compatible factors in the tiny-height range above, the earlier cross-shift injection argument becomes unconditional. The fundamental unit is now known exactly, \(u=\lambda^2/c\) and \(R=2\log\lambda-\log c=(2-o(1))\log F\). If two such fields coincide, the positive fundamental units agree. For squarefree parts \(c_0,d_0\), the traces' normalized generators \(\lambda_c/s,\lambda_d/t\) are both positive square roots of \(c_0u,d_0u\); their ratio \(\sqrt{c_0/d_0}\) cannot belong to fields with \(D\to\infty\) unless \(c_0=d_0\). Then the normalized generators, signs and traces agree. The earlier exact trace comparison uses only \(L/s=F^{1-o(1)}\) and subexponential factor heights, not the conditional discriminant height: writing the shifts \(s^2c_0,t^2c_0\) and rows \(F, BF\), its equations force \(t z=B s x\), then \((t^2-Bs^2)(c_0-\sigma B x^2/t^2)=0\). Nonsquare odd \(c_0\) makes the second factor nonzero by odd-prime valuations; odd \(s,t\) and \(B\) a nonnegative power of 2 force \(B=1,s=t,z=x\). Thus all distinct such labels have distinct fields. No unconditional exact class-order conclusion follows without the stronger discriminant criterion.
