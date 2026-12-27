# Unconditional prime-to-class-deficit restrictions in actual square projections

For the compatible fixed odd nonsquare shift setup, let \(F=2^n\), \(c=s^2c_0\) fixed as before, \(x\) an actual odd square divisor of \(F+c\) with \(2\le x\le n^A\) for some constant \(A>0\), \(y=(F+c)/x\), and \(\sigma=\pm1\) with \(c\mid L=y+\sigma x\). Put
\[
\lambda=(L+\sqrt\Delta)/2,\quad
\alpha=\lambda-\sigma x,\quad
\Delta=L^2-4\sigma c=Dw^2,\quad K=\mathbb Q(\sqrt D).
\]
For sufficiently large labels, the earlier unconditional discriminant floor ensures \(D\ne c_0\) and \(D>1\). The unit \(\varepsilon=\lambda^2/c=u^k\) is global, with \(u>1\) fundamental. The exponent \(k\) is odd (an even exponent would force \(\sqrt{c_0}\in K\)); hence \(Nu=+1\). The two split-two valuations of \(\alpha\) are \(n-t,t\), where \(t=v_2(c-\sigma x^2)=O_c(\log n)\) and \(N=n-2t>0\). Indeed \(c-\sigma x^2\ne0\) and the discriminant is a 2-adic square as shown in the earlier algebraic projection calculation. Orient \(Q_2\) toward the larger valuation, so
\[
(\alpha/2^t)=Q_2^N.
\]
Let \(r\) be its ordinary class order, a divisor of \(N\). Define the positive integer deficit \(j=N/r\).

## 1. Effective unconditional saturation of the 2-part

For all sufficiently large compatible polynomial-height actual square factors as above,
\[
2\nmid j,\qquad v_2(r)=v_2(N). \tag{1}
\]
If \(N\) is odd, this is immediate. Otherwise \(n\) is even, say \(n=2m\). Suppose \(j\) even. Since \(Q_2^{N/2}\) is principal there is an integral generator \(\rho\) for it, and
\[
\alpha/2^t=\pm\rho^2u^b
\]
for some integer \(b\). If \(\sigma=+1\), the norm of the left side is negative (\(N\alpha=-\sigma F\)), whereas every unit has norm +1 and the square has positive norm, contradiction. Thus \(\sigma=-1\), \(\alpha\) has both embeddings positive for large \(n\) (the conjugate is \(x-c/\lambda>0\)), and the sign in this equation must be positive. In \(K^\times/K^{\times2}\), \(u\) has the same class as \(\varepsilon\), since \(k\) is odd; the latter has the squareclass of \(c_0\). It follows that
\[
\alpha=d\xi^2,\qquad d\in\{1,2,c_0,2c_0\},\quad \xi\in K^\times .
\]
The integer \(d\) is positive squarefree. Write \(x=q^2\), \(q\) integer. As \(N(\alpha)=F=2^{2m}\) and \(\operatorname{Tr}\alpha=y+x\),
\[
\operatorname{Tr}\alpha+2dN(\xi)=d(\operatorname{Tr}\xi)^2,\qquad dN(\xi)=\pm2^m.
\]
Multiply by \(x\) and use \(xy=F+c\). This gives
\[
(2^m\pm x)^2+c=d W^2,\qquad W=q\operatorname{Tr}\xi\in\mathbb Q.
\tag{2}
\]
In fact \(W\) is integral: if \(W=a/b\) in lowest terms, \(b^2\mid d\), which is squarefree. Both choices \(Z=2^m\pm x\) are positive for large \(n\), and \(Z=2^m(1+O(x/2^m))\).

For \(d=1\), \(Z^2+c=W^2\) is impossible for large \(Z\) by consecutive-square gaps. For the remaining fixed nonsquare \(d\)'s, choose \(W\ge0\). Equation (2) says the integral element \(Z+W\sqrt d\) has norm \(-c\) in the fixed field \(\mathbb Q(\sqrt d)\). There are finitely many integral ideals of norm \(c\), and each principal such ideal has a fixed generator. Choose generators \(\gamma>0\) at the specified embedding, changing sign if needed, and a fixed fundamental unit \(v>1\) of that field. Thus \(Z+W\sqrt d=\gamma v^a\) for some integer \(a\), with \(\gamma\) from a fixed finite set and \(a=O_c(m)\) in absolute value, since the left side is positive and \(\asymp2^m\).

By (2),
\[
Z+W\sqrt d=Z+\sqrt{Z^2+c}
=2^{m+1}(1+O_c(x/2^m)).
\]
The real logarithmic form \(\Lambda=(m+1)\log2-\log\gamma-a\log v\) is nonzero: equality would give an element of negative norm equal to a positive rational number of positive norm. The ordinary fixed-number-field logarithm bound (e.g. [Matveev 2000, Corollary 2.3](https://doi.org/10.1070/IM2000v064n06ABEH000314), nonzero form without independence assumption) gives \(-\log|\Lambda|=O_c(\log m)\), as the numbers are fixed and the coefficients \(O_c(m)\). But the displayed approximation gives \(|\Lambda|\ll_c x/2^m\) with \(x\le n^A\), contradiction for sufficiently large \(m\). All bounds here are effective for fixed \(c,A\), since the fixed ideals, units and logarithm bounds can be computed. This proves (1).

In particular for \(c=3\), \(t=1\) on odd rows, \(t=2\) on even rows, and the class order has exactly the same 2-part as \(n-4\) on even rows for any actual polynomial-height prime-square divisor \(x=p^2\). If \(N\) is a power of two the ordinary class order is exactly \(N\), without the conditional ABC discriminant-height theorem. No occurrence or absence of the original square owner is inferred.

## 2. Fixed actual prime-square labels: no bounded odd deficit prime

Now specialize to \(c=3\) and a fixed odd prime \(p\ne3\), \(x=p^2\). Let \(n\) range over the actual rows \(p^2\mid 2^n+3\), with automatic compatible sign \(\sigma=(-1)^{n+1}\). By the unconditional primitivity screen, \(\varepsilon=\lambda^2/3\) is fundamental for all sufficiently large such rows. For every fixed odd prime \(\ell\), we claim
\[
\ell\nmid j=N/r\qquad\text{on all sufficiently large such rows}. \tag{3}
\]
The threshold may depend on \(p,\ell\), and the classical subspace-theorem proof is ineffective.

Suppose contrariwise infinitely many such rows have \(\ell\mid j\). Since \(Q_2^{N/\ell}\) is principal choose an integral generator \(\rho\). Then \(\alpha/2^t=\pm\rho^\ell\varepsilon^a\). Because \(\ell\) is odd, the sign can be absorbed by \(\rho\); multiplying the generator by a power of \(\varepsilon\) changes \(a\) by a multiple of \(\ell\). Hence we may write
\[
\alpha/2^t=\rho^\ell (\lambda^2/3)^b,\qquad
-(\ell-1)/2\le b\le(\ell-1)/2.
\tag{4}
\]
Pass to an infinite subsequence with fixed \(b,\sigma,t\) and residue \(s_0=n\bmod\ell\). These have only finitely many possibilities. The trace \(T=\rho+\bar\rho\) is an integer.

We give the exact shape of its large-\(F\) expansion. With fixed \(x,\sigma\),
\[
\lambda=F/x+3/x+\sigma x+O(F^{-1}),\quad
\alpha=F/x+3/x+O(F^{-1}),\quad
\bar\lambda=3\sigma x/F(1+O(F^{-1})),\quad
\bar\alpha=-\sigma x(1+O(F^{-1})).
\]
These expressions have convergent real Laurent series near \(1/F=0\), with rational coefficients, from the square-root formula and the norm identity. Equation (4) then gives
\[
\begin{aligned}
\rho&=C_1 F^{a_1/\ell}(1+d_1/F+O(F^{-2})),&
a_1&=1-2b,& C_1^\ell&=2^{-t}3^b x^{2b-1},\\
\bar\rho&=C_2 F^{a_2/\ell}(1+d_2/F+O(F^{-2})),&
a_2&=2b,& C_2^\ell&=(-\sigma)2^{-t}3^{-b} x^{1-2b}.
\end{aligned}
\tag{5}
\]
Here \(d_1,d_2\) are fixed rational numbers (the first-order coefficients of the relevant binomial expansions), and \(C_i\) are the unique real \(\ell\)-th roots of the displayed nonzero rational numbers, using \(\ell\) odd. In particular this accounts for the possible negative conjugate. The first real embedding is positive by \(\alpha>0\); it also follows directly from the positive radicand in (5).

The integers \(a_1,a_2\) have sum 1. Their maximum \(a_*\) is in \([1,\ell]\), and their minimum is nonpositive. If \(b=0\) then \(a_*=1\), the other exponent is zero, and its contribution to the trace is \(C_2+O(F^{-1})\). If \(b=-(\ell-1)/2\) then \(a_*=\ell\), the first expansion contributes \(C_1 F+C_1d_1+O(F^{-1})\), and the other embedding decays exponentially. In all other cases the maximum is less than \(\ell\) and the smaller exponent is strictly negative, so all corrections to the growing leading term decay exponentially. Therefore along our fixed residue subsequence
\[
T=\beta\,2^q+\gamma+O(2^{-\delta n}),\qquad
q=a_*\lfloor n/\ell\rfloor\to\infty,
\tag{6}
\]
for some fixed real algebraic \(\beta\ne0,\gamma\) and \(\delta>0\). Here \(\beta=C_i 2^{a_*s_0/\ell}\) for the dominating embedding \(i\), and \(\gamma\) equals \(C_2\) in the zero-exponent case, \(C_1d_1\) in the exponent-one case, or zero otherwise. The number \(\beta\) is irrational: if \(b\ne0\), its \(\ell\)-th power has 3-adic valuation \(b\) or \(-b\), nonzero and of absolute value less than \(\ell\) since \(p\ne3\); if \(b=0\), it has \(p\)-adic valuation \(-2\), also not divisible by the odd prime \(\ell\). Rational \(\beta\) would make those valuations multiples of \(\ell\).

For completeness apply the classical [\(p\)-adic Subspace Theorem of Schlickewei](https://doi.org/10.1515/crll.1976.288.86), in the precise integral-vector formulation given by [Evertse, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1). For the primitive integer vectors \(X=(T,2^q,1)\) choose independent forms \(X_1-\beta X_2-\gamma X_3,X_2,X_3\) at infinity and coordinate forms \(X_1,X_2,X_3\) at 2. The product over these places is at most
\[
|T-\beta 2^q-\gamma|_\infty\cdot 2^q\cdot |T|_2\cdot 2^{-q}
\ll 2^{-\delta n}\ll \|X\|^{-\delta'}
\]
for some \(\delta'>0\), since \(\|X\|\asymp 2^q\) by \(\beta\ne0\), and \(q\asymp n\). The theorem places the vectors in finitely many proper rational linear subspaces. An infinite subsequence would lie in one with a fixed nontrivial rational relation \(aT+b'2^q+c'=0\). Dividing by \(2^q\) and taking the limit gives \(a\beta+b'=0\); irrationality forces \(a=b'=0\), then \(c'=0\), contradiction. This proves (3).

Combining (1),(3), for every fixed \(p\ne2,3\) the deficit at its actual square projection is either 1 or has least prime factor tending to infinity with the row. This is an unconditional constraint on class orders, not a proof that the deficit is always 1, and not an exclusion of the actual square owner.
