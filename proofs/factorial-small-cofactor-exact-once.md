# Exact-once primes in small cofactors of actual factorial square divisors

Fix \(c\ne0\) and a constant \(0<b<3\). Write \(\mathcal L(n)=(\log n)^2/\log\log n\). For any fixed \(\theta\) with \(b/3<\theta<1\), the following holds for almost every \(n\): **every** square divisor \(u^2\mid n!+c\) with positive cofactor
\[
Q_u=(n!+c)/u^2\le\exp(b\mathcal L(n))
\]
leaves a prime \(p>\exp(\theta\mathcal L(n))\) occurring **exactly once in \(Q_u\)**. In particular no such small cofactor is powerful. This is a classical character-sum argument for a restricted cofactor range. It does not say \(p\) has valuation one in \(n!+c\), because \(p\) could also divide \(u\), and it says nothing about arbitrary isolated squares.

## The restricted parity inventory

Fix constants \(b_1>b\) and \(\theta_1>\theta\), with \(a\) chosen so that \(\theta_1<a<1\). Work on \(X\le n\le2X\) and set \(\mathcal L_X=(\log X)^2/\log\log X\), \(M=\lfloor\exp(a\mathcal L_X)\rfloor\). We show that the rows whose parity kernel is at most \(\exp(b_1\mathcal L_X)\) and has all its prime factors at most \(\exp(\theta_1\mathcal L_X)\) number \(o(X)\).

As in the [previous odd-prime packing](factorial-odd-prime-distance-smooth-packing.md), normalize by \(|c|\) and let \(\Delta=\operatorname{sgn}(c)\operatorname{sf}((n!+c)/|c|)\), with \(\operatorname{sf}\) the product of primes of odd valuation. For large \(n\), it is \(1\bmod8\), its prime divisors exceed \(n\), and the quadratic character \(\chi_\Delta\) is one on all \(X\)-smooth integers. The fixed primes dividing \(c\) can be ignored in the moving kernel restrictions. The \(s\)-th member of the inventory is just a signed squarefree integer \(\Delta_s\) with these properties. For two different members their product character is \(\chi_q\) (primitive nonprincipal) times the coprimality indicator of \(g=(|\Delta_i|,|\Delta_j|)\), where \(q=|\Delta_i\Delta_j|/g^2\). Both \(q\) and \(g\) are squarefree, with primes \(>X\); \(q\le\exp(2b_1\mathcal L_X)\) and \(P^+(q)\le\exp(\theta_1\mathcal L_X)\).

We bound a pair correlation through \(M\). Inclusion–exclusion at the shared \(g\) reduces it to sums of \(\chi_q\) of lengths \(M/d\) with \(d\mid g\). Choose a fixed \(\varepsilon_0>0\) so small that \(\theta_1<a(1-\varepsilon_0)\). Terms for \(d>M^{\varepsilon_0}\) contribute at most
\[
M^{1-\varepsilon_0/2}\prod_{p\mid g}(1+p^{-1/2})=O(M^{1-\varepsilon_0/2}),
\]
since \(\omega(g)\ll\mathcal L_X/\log X\) and all its primes exceed \(X\). In the other terms the interval length \(N=\lfloor M/d\rfloor\) is at least \(\exp((a(1-\varepsilon_0)-o(1))\mathcal L_X)\). If \(q\le N\), Pólya–Vinogradov gives \(O(\sqrt N\log N)\). Otherwise use [Cochrane–Granville–Zheng, Theorem 1](https://arxiv.org/html/2601.10927v1#Thmtheorem1), with \(f(x)=x\), \(g(x)=0\) in that theorem. Here is the required uniform choice of its parameters. The variable \(v=\log q/\mathcal L_X\) stays in a fixed compact positive interval. For every \(v\) choose a fixed \(\delta>0\) with
\(\theta_1<\delta v<a(1-\varepsilon_0)\); the inequalities then hold on a neighborhood with a positive margin. A finite cover gives finitely many \(\delta\)'s, and one fixed small \(\epsilon>0\) makes \((1+\epsilon)\delta v<a(1-\varepsilon_0)\) in the corresponding neighborhoods. Thus the hypotheses hold: the moduli are squarefree with prime factors below \(q^\delta\), the interval lengths satisfy \(q\ge N\ge(q^\delta)^{1+\epsilon}\), and the finitely many forbidden primes are eventually below \(X\). The character is primitive, so its induced conductor in that theorem is \(q\) itself. The bound is \(O(N\exp(-c_2\mathcal L_X))\) for a fixed \(c_2>0\).

Combining the two length regimes, and \(\sum_{d\mid g}1/d=1+o(1)\), gives pair correlations \(O(M\exp(-c_3\mathcal L_X))\). Now \(\Psi(M,X)/M=X^{-a+o(1)}\) by the same smooth-number estimate as in the [earlier packing](factorial-odd-prime-distance-smooth-packing.md#small-smooth-kernel-packing). Squaring the sum of all distinct candidate characters on these smooth integers, and using the diagonal bound \(M\) per character and the pair estimate off diagonal, bounds the number of classes by \(X^{a+o(1)}\). Each class gives only polylogarithmically many rows by the [common-class Gram count](factorial-squares-polylogarithmic-count.md#arbitrary-fixed-polynomial-width), whose height costs are \(O(\mathcal L_X)=o(X)\) in these short windows. Since \(a<1\), the number of rows is \(o(X)\).

## Deduction for actual cofactors

Dividing by \(u^2\) preserves the parity of every valuation, and \(Q_u\) bounds the magnitude of the parity kernel. On the complement of the density-zero exceptional set, uniform in \(u\), \(Q_u\) must therefore have an odd-valuation prime exceeding \(\exp(\theta\mathcal L(n))\) once \(Q_u\le\exp(b\mathcal L(n))\). The small slack between \(b,b_1\) and between \(\theta,\theta_1\) absorbs the difference between \(n\) and the dyadic parameter \(X\). This prime cannot occur to valuation at least three, because \(p^3>\exp(b\mathcal L(n))\). So its cofactor valuation is exactly one, as asserted.


For a **prime-square** divisor \(u^2=r^2\), the conclusion is also exact valuation one in \(n!+c\) itself: \(r^2=(n!+c)/Q_u\), so \(r>Q_u\) in this cofactor range for large \(n\). The prime just found divides \(Q_u\) and cannot be \(r\). The same interpretation holds for a composite \(u\) whenever \(\gcd(u,Q_u)\) is below the stated prime threshold. Without such a condition, only the cofactor valuation is claimed.
