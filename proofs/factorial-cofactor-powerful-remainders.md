# Powerful remainders in power approximations to factorial cofactors

AI-assisted proof note, 22 December 2026. This uses checked [truncated Vojta](https://math.mit.edu/~drew/vojta/), fixed-field abc and polynomial abc. It treats a cofactor shape, not unrestricted prime-square divisibility.

Fix \(c,a\ne0\) integers and positive integers \(d<s\), \(r\ge2\), with \((s,r)\ne(2,2)\). Let \(x=n!\), \(N=x+c>0\), \(R\mid N\) be powerful (possibly \(1\)), and \(A=N/R\). For all sufficiently large \(n\), there is **no** positive integer \(q\) such that
\[
 E=A^d-aq^s
\]
is zero or its absolute value is \(r\)-full (every prime divisor occurs at exponent at least \(r\), with \(1\) allowed). There is no size-comparability restriction on \(q\). In particular for \(d\ge2\), the remainder from any power of strictly higher exponent is never powerful, even after removing an arbitrary powerful divisor from the shifted factorial.

## The resolved height and a radical penalty at common primes

Write \(F=\log x\). Checked abc on \(x+c\) gives \(\log\operatorname{rad}N=(1-o(1))F\), so \(\log R=o(F)\) and the sum of \(v_p(N)\log p\) over primes with \(v_p(N)\ge2\) is \(o(F)\). This is uniform over \(R\). Compare
\[
 t=x+c=N,\quad y=aR^d q^s,\quad
 \Delta=t^d-y=R^d E,\quad M=\max(dF,\log|y|).
\]
Assume first \(\Delta\ne0\). Use the fixed resolved surface with graph \(y=t^d\) in the [cofactor Roth proof](factorial-cofactor-roth-vojta.md#1-a-resolved-graph-and-its-height). The infinity height correction there is more generally \(\min(dF,\log|y|)+O(1)\): with coordinates \(b=1/y\), \(z=1/t\), its \(j\)-th local correction is \(\min(F,\max(0,\log|y|-(j-1)F))+O(1)\); sum over \(1\le j\le d\). This holds for either sign of \(y\). Since \(y\) is integral, its height is \(\log|y|\). Thus the log canonical height is \(M-\sum C_p\log p+O(1)\), where \(C_p=\max(0,\min(dv_p(N),v_p(y))-v_p(N))\) when both valuations are positive, and zero otherwise.

Put \(L=\log\operatorname{rad}\gcd(A,q)\). Primes dividing \(aR\), or having \(v_p(N)\ge2\), contribute only \(o(F)\) to the correction: \(a\) is fixed, such valuations of \(N\) have total weight \(o(F)\), and \(R\) cannot contain a prime at valuation one in \(N\). At any unexceptional common prime, \(v_p(N)=v_p(A)=1\) and \(v_p(y)\ge s>d\), so \(C_p=d-1\). Consequently \(\sum C_p\log p\le(d-1)L+o(F)\). The truncated count is at most
\[
 \log\operatorname{rad}(x a R)+\log\operatorname{rad}q+
     \log\operatorname{rad}|E|-L+o(F),
\]
since the prime supports of \(q\) and \(E\) overlap on the support of \(\gcd(A,q)\), up to the fixed primes dividing \(a\). The first term is \(o(F)\). It follows that outside a fixed Vojta exceptional locus, for arbitrarily small fixed height slack,
\[
 M\le \log\operatorname{rad}q+\log\operatorname{rad}|E|+(d-2)L
          +o(F)+O(\epsilon M).                                   \tag{1}
\]
The auxiliary big height is \(O(M)\) (pullback of the bidegree \((1,1)\) height).

At an unexceptional prime common to \(A,q\), \(v_p(E)=d\) exactly. If \(r>d\), there can be no such prime and \(L=o(F)\); then the right side of (1) is at most \((1/s+1/r)M+o(F)+O(\epsilon M)\). Here \(\log q\le M/s+O(1)\) and \(\log |E|\le M+O(1)\). If \(2\le r\le d\), the actual common valuations refine the bound to
\[
 \log\operatorname{rad}|E|\le \frac{\log|E|}{r}-(d/r-1)L+o(F).
\]
Since \(L\le\log q\) and \(d-1-d/r\ge0\), the right side of (1) is then at most
\[
 \left(\frac1r+\left(1-\frac1r\right)\frac d s\right)M
      +o(F)+O(\epsilon M).
\]
Both coefficients are strictly less than one. Thus all proposed solutions for large \(n\) lie on the fixed exceptional locus.

## Eliminating the fixed polynomials

By the denominator-free factorial curve argument of the linked surface proof, an infinite sequence in that locus must give \(y=G(x)\) for one fixed rational function. Both \(G(x)\) and \(J(x)=(x+c)^d-G(x)=R^d E\) are integers at these factorials, so \(G,J\) are polynomials (the evaluated numerator-denominator gcd of a fixed reduced rational function is bounded). They are nonzero.

The fixed-function valuation argument from the same note yields \(G=C U^s\), \(U\in\mathbb Q[T]\), \(C\ne0\), using \(G(x)=aR^d q^s\) and ignoring the fixed support of \(a\). Also every finite root of \(J\) has multiplicity at least \(r\). At zero use a Bertrand prime of valuation one on \(x\) and outside \(R\) and fixed bad primes. At a nonzero root \(\xi\) of multiplicity less than \(r\), outside the fixed support and primes of \(R\) any positive valuation of \(x-\xi\) would have to be at least two, since \(J(x)=R^d E\). Its normalized log radical would then be at most \(\tfrac12 F+o(F)\), contradicting fixed-field three-term abc on \(x,-\xi,\xi-x\). The primes of \(R\) contribute \(o(F)\) to this radical.

Write \(w=T+c\). If \(U(-c)\ne0\), the relation \(w^d=G+J\) is a pairwise-coprime polynomial sum. If \(M_0\) is its maximum degree, [Mason–Stothers](https://isa-afp.org/entries/Mason_Stothers.html) gives \(M_0\le M_0/s+M_0/r<M_0\), using the single root of \(w^d\), contradiction. If \(U(-c)=0\) of order \(k\ge1\), then \(sk>d\) and \(J\) has order exactly \(d\) there. Divide by \(w^d\) to obtain \(1=C w^{sk-d}U_0^s+J_0\) with nonconstant other terms, \(U_0(-c)\ne0\), and with all roots of \(J_0\) of multiplicity at least \(r\). For their common degree \(M_1>0\), polynomial abc now gives
\[
 M_1\le \frac{M_1-(sk-d)}{s}+\frac{M_1}{r}<M_1,
\]
again impossible. Finally if \(E=0\) for infinitely many rows, the directly fixed graph \(G=(T+c)^d\) would have to have all finite orders divisible by \(s\), contradicting \(0<d<s\). This proves the assertion, including residuals much larger than \(A^d\).
