# Sparse factoradic divisors in polynomial factorial families

*AI-assisted proof note. This extends the [shifted-factorial divisor theorem](factorial-sparse-factoradic-divisors.md) to actual polynomial layers. It neither implies squarefreeness nor excludes a generic isolated squared prime.*

Fix a nonconstant \(F\in\mathbb Z[T]\) with \(F(0)\ne0\) and an integer \(K\ge2\). If a positive divisor \(D\mid F(n!)\) has at most \(K\) nonzero standard factoradic digits and top position
\[
 a\ \ge\ C_{F,K}\, n\left(\frac{\log\log n}{\log n}\right)^{1/(K-1)},
\]
then \(D\) contains the entire prime-to-\(n!\) part of \(F_i(n!)\) for some primitive irreducible factor \(F_i\) of \(F\). In particular, if \(F\) is separable, no such \(D\) has \(D^2\mid F(n!)\). For general \(F\), a power \(D^r\mid F(n!)\) requires the transferred layer to occur with polynomial multiplicity at least \(r\). For irreducible \(F\), the transferred divisor is \(\lvert F(n!)/F(0)\rvert\) for all sufficiently large \(n\).

The extraction is uniform for moving integer polynomials \(F_n\) of bounded degree, bounded nonzero constant coefficient, and logarithmic coefficient height \(o(n)\). If \(F_n\) is separable for every \(n\), the square-divisor exclusion remains true in this uniform version, although different factors can have primes in common at evaluation.

## 1. A common grid for the divisor and the target

Write the factoradic digits as \(D=\sum_i d_i i!\), \(0\le d_i\le i\), and write \(b=\deg F\). The top index satisfies \(a\le (b+1)n\) eventually. The lowest occupied index \(i_0\) is bounded because \(i_0<n\) and \(i_0!\mid F(0)\); if \(i_0\ge n\) then \(n!\mid F(0)\). Absorb that digit into the constant term. Put \(x=n/a\) and \(Q=\lceil C_b x\rceil\), with a sufficiently large constant.

Apply simultaneous Dirichlet approximation to the at most \(K-2\) interior ratios \(i/a\) with denominator \(t_0\le Q_0^{K-2}\), where \(Q_0\) is a sufficiently large fixed multiple of \(Q\). Multiply \(t_0\) by a fixed integer \(M_0\ge2(b+1)\), then by an integer \(\ell\in[1,J]\) with \(\|\ell M_0t_0n/a\|\le1/(J+1)\), where \(J\) is a large fixed constant. The last choice is just one-dimensional pigeonholing; it preserves the exponent \(K-2\) in the denominator bound. With \(t=\ell M_0t_0\), \(m=\lfloor a/t\rfloor\), and the nearest integer \(h\) to \(tn/a\), we have \(m\le n/2,\ h\ge2,\ tm=a+O(t)\), and for the digit exponents \(j_i\) and the target exponent \(h\),
\[
 |i-j_i m|\le m/Q+O(t),\qquad
 |n-hm|\le m/(J+1)+O(h).
\]
The digit endpoints have exponents \(0,t\). In the stated range \(t,n/m\) are polylogarithmic and \(m\ge\sqrt n\).

Write \(D=A(m!)\), with rational coefficients \(d_i i!/(m!)^{j_i}\) and the bounded bottom digit included as a constant. Clear their common denominator \(L\), supported on primes at most \(m\). Put
\[
 G=\gcd(n!,(m!)^h),\qquad W=n!/G,\qquad V=(m!)^h/G,\qquad
 B(T)=V^b F(WT^h/V).
\]
Then \(B(m!)=V^b F(n!)\). By Legendre's formula and the weighted prime sum, the same coefficient estimates as for the original grid give
\[
\begin{aligned}
 \log\|LA\|_2 &\le 2(m/Q+O(t))\log m+O(a(1+\log t)+\log n),\\
 \log\|B\|_2 &\le b(m/(J+1)+O(h))\log m+O_F(n(1+\log(n/m))).
\end{aligned}
\]
For clarity, for primes \(q\le m\) the factorial valuation difference for indices \(i,j_i\) is bounded by \(|i-j_i m|/(q-1)+O((t+1)(1+\log n/\log q))\), and its sum with weights \(\log q\) gives the first bound (twice the displacement term when clearing denominators). For \(n,h\) use the same estimate on \(\max(\log W,\log V)\) without this doubling. Above \(m\) there are no denominator primes, and the numerator contribution from \(n!\) costs \(O(n(1+\log(n/m)))\). A moving \(F\) adds only its logarithmic height to the second estimate.

The divisor \(D\) divides the integral resultant of \(LA,B\) by evaluation at \(m!\). If nonzero, its logarithm is at most \(bh\log\|LA\|_2+t\log\|B\|_2\). Its leading terms are at most \((2bn/Q+ba/(J+1)+o(a))\log m\), made \(<a\log a/4\) by the constants chosen above. The remaining terms are \(O_{F,K}(xt^2\log n+nt(1+\log(2xt))+xt\log n)\). Apart from polylogarithmic errors, their ratio to \(a\log a\) is \(O_{F,K}(x^{K-1}\log(2+x)/\log n)\), because \(t\ll_{F,K}Q^{K-2}\); the threshold constant makes the ratio arbitrarily small. Thus the bound is strictly below \(\log(a!)\le\log D\), so the resultant vanishes.

## 2. Irreducible layers and extraction of the actual large-prime part

For a primitive irreducible factor \(F_i\) of degree \(b_i\), let \(\theta\) be a root. Choose a rational prime \(p\in(3n/4,n]\) avoiding its leading and constant coefficients and its discriminant. Then \(p>m\), \(v_p(W)=1\), \(p\nmid V\); \(\theta\) is a unit at the unramified places over \(p\). Over \(\mathbb Q(\theta)\), the reciprocal binomial \(T^h-W/(V\theta)\) is Eisenstein at such a place. A root \(z\) of \(B_i(T)=V^{b_i}F_i(WT^h/V)\) generates its corresponding \(\theta=Wz^h/V\), so it has degree \(hb_i\) over \(\mathbb Q\). Thus each \(B_i\) is irreducible over \(\mathbb Q\).

Some \(B_i\) divides \(LA\) over \(\mathbb Q\) by the zero resultant. Its primitive part divides \(LA\) integrally by Gauss's lemma. Its content is supported on primes at most \(n\), because \(W,V\) have that support, the original factor is primitive, and the substitution puts its different coefficients at different positions. Evaluation at \(m!\) then gives \(v_q(D)\ge v_q(F_i(n!))\) for every \(q>n\).

For fixed \(F\), these layers are coprime to each other at every \(q>n\) for large \(n\), by their pairwise nonzero resultants. Their small-prime parts equal the corresponding parts of their constant terms. Each layer has a large prime divisor for large \(n\), since its magnitude grows and the small-prime part is bounded. If \(D^r\mid F(n!)\), the extracted layer therefore has multiplicity at least \(r\).

For moving bounded-degree polynomials, the factor heights have logarithm \(o(n)\): the roots are bounded by \(1+\|F_n\|_\infty\) and primitive factor leading coefficients divide the original leading coefficient, giving the assertion by elementary symmetric functions. This also gives a discriminant and leading/constant coefficient exclusion of log size \(o(n)\), so the Eisenstein prime can still be chosen in the stated interval. The additional resultant cost from the moving coefficients is \(o(nt)\). The factors have bounded nonzero constant terms, so again their small-prime parts are bounded. To exclude squares for separable \(F_n\), let \(a_i=v_q(F_i(n!))\) for the extracted layer. If \(D^2\mid F_n(n!)\), then \(a_i\le\sum_{j\ne i}a_j\) for \(q>n\), hence \(a_i\le\sum_{j\ne i}\min(a_i,a_j)\). Each minimum is at most \(v_q(\operatorname{Res}(F_i,F_j))\). The whole large-prime part of the extracted layer would divide a product of nonzero resultants of log height \(o(n)\), whereas that layer has logarithmic size \(b_i\log(n!)+o(n)\). This contradiction completes the moving case.

This applies, for example, to every fixed cyclotomic layer \(\Phi_s(n!)\), to \((n!)^b\pm1\), and to products of distinct fixed shifts. It only excludes square divisors of the specified sparse, large-index form.
