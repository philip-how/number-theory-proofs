# A fixed-coefficient odd class-deficit exclusion for moving polynomial-height square labels

This unconditional supplement uses only the classical \(p\)-adic Subspace Theorem over rational vectors, not any hypothetical effective or variable-degree theorem. It excludes one specific unit-twist residue for a fixed odd prime divisor of the maximal class deficit; it does not rule out all such divisors or actual prime squares.

Fix \(A>0\) and an odd prime \(\ell\). Let \(x=p^2\le n^A\) be an actual odd prime-square divisor of \(F+3\), \(F=2^n\), and use the \(+3\) projection notation \(K,\lambda,\alpha,\kappa=\alpha/2^t, N=n-2t,\sigma=(-1)^{n+1}\). Let \(r\) be the ordinary maximal-order split-two class order, \(j=N/r\), and write \(\varepsilon=\lambda^2/3=u^k\) with \(u>1\) the maximal-order fundamental unit. By the [unconditional discriminant floor](dyadic-projection-unconditional-primitivity.md) \(D\ne3\) eventually, so \(k\) is odd and \(Nu=+1\).

Suppose \(\ell\mid j\) and \(\ell\nmid k\). Since the ideal \(Q_2^{N/\ell}\) is principal, choose an integral generator \(\rho\). The quotient \(\kappa/\rho^\ell\) is a unit; absorb any sign by changing \(\rho\) because \(\ell\) is odd. Since multiplication of exponents by \(k\) is invertible mod \(\ell\), adjusting \(\rho\) by a power of \(u\) gives
\[
\kappa=\rho^\ell\varepsilon^b,
\qquad -(\ell-1)/2\le b\le(\ell-1)/2.
\tag{1}
\]
The residue \(b\bmod\ell\) is well-defined, independent of the initial generator. The claim is that
\[
b\ne-(\ell-1)/2
\tag{2}
\]
on all sufficiently large such labels. The threshold is ineffective and may depend on \(A,\ell\).

Indeed suppose infinitely many such labels have the indicated boundary residue. Pass to an infinite subsequence with fixed parity of \(n\), hence fixed \(t\in\{1,2\},\sigma\). Put \(B=(\ell-1)/2\), and keep \(b=-B\). From (1),
\[
\rho^\ell=2^{-t}3^b\alpha\,\lambda^{-2b}.
\]
For the larger real embedding, using the exact quadratic identities and \(x\le n^A\),
\[
\begin{aligned}
\lambda&=\frac F x\left(1+\frac{3+\sigma x^2}{F}+O(x^2/F^2)\right),\\
\alpha&=\frac F x\left(1+\frac3F+O(x^2/F^2)\right).
\end{aligned}
\]
The odd real \(\ell\)-th root expansion therefore gives
\[
\rho=\frac{C_0 F}{x}
\left(1+\frac{d_1}{F}+O_{A,\ell}(n^{C_A}/F^2)\right),
\quad C_0^\ell=2^{-t}3^b,\quad
d_1=\frac{3-2b(3+\sigma x^2)}{\ell}=3-\frac{2b\sigma}{\ell}x^2 .
\]
Here and below \(C_A\) denotes any sufficiently large fixed constant, enlarged if necessary. The conjugate embedding has exponent \(2b/\ell=-(\ell-1)/\ell\) in \(F\), from \(\bar\lambda=(3\sigma x/F)(1+O(x^2/F))\), \(\bar\alpha=-\sigma x(1+O(F^{-1}))\); its prefactor has polynomial size in \(x\). Thus for the integer trace \(T=\operatorname{Tr}\rho\),
\[
\ell xT=C_0(\ell F+3\ell-2b\sigma x^2)+O_{A,\ell}(n^{C_A}F^{-(\ell-1)/\ell}).
\tag{3}
\]
The fixed coefficient \(C_0\) is irrational because its rational \(\ell\)-th power has 3-adic valuation \(b\not\equiv0\bmod\ell\).

Apply the classical [Schlickewei \(p\)-adic Subspace Theorem](https://doi.org/10.1515/crll.1976.288.86), in the primitive rational integer form [Evertse, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1), to
\[
X=(\ell x T,F,x^2,1)\in\mathbb Z^4.
\]
At infinity take the four independent forms \(X_1-C_0(\ell X_2-2b\sigma X_3+3\ell X_4),X_2,X_3,X_4\), and at 2 take the coordinate forms. All coefficients are fixed algebraic numbers, and \(X\) is primitive since its last coordinate is 1. By (3) the product of all selected absolute values is bounded by the approximation error times \(F x^2\) at infinity and at most \(F^{-1}\) at 2 (the other coordinates are integers), hence by \(F^{-\delta}\) for some fixed \(\delta>0\) and sufficiently large \(n\). The maximum norm of \(X\) is comparable to \(F\) by (3) and the polynomial bound on \(x\). Thus the Subspace theorem places all such vectors in finitely many proper rational linear subspaces.

An infinite subsequence in one such subspace has a fixed nontrivial relation \(a\,\ell xT+b'F+c'x^2+d'=0\) with rational coefficients. Dividing by \(F\) and taking limits gives \(a\ell C_0+b'=0\), so \(a=b'=0\) by irrationality. The remaining nontrivial relation forces \(x\) fixed on the infinite subsequence. But then the [fixed-\(p\) odd-deficit theorem](dyadic-square-class-deficit-prime-saturation.md) proved earlier excludes infinitely many rows with \(\ell\mid j\) (or apply the same Subspace theorem in dimension 3 to (3) with this now fixed \(x\)). This contradiction proves (2).

This argument uses the exact boundary twist so the growing leading coefficient in \(\rho\) has the factor \(1/x\), removable by multiplication by \(x\). For other twists the coefficient can involve nonintegral powers of the varying prime \(p\); no classical fixed-coefficient Subspace argument for them is being asserted. In particular a proper odd class deficit with another twist, or with \(\ell\mid k\), remains possible under the scope of this result.
