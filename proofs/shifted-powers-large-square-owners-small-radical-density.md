# Sparse smooth predecessors of large prime-square factors of shifted powers

AI-assisted partial theorem, 1 January 2027.

**Scope.** An unconditional density-zero result for a structured high-prime sector of fixed shifted powers. It uses the classical quantitative Subspace Theorem and linear forms in logarithms, not ABC or GRH. It does not establish squarefree infinitude for any fixed shift in Erdős #1102.

A stronger [elementary determinant refinement](shifted-power-square-owner-elementary-determinant-height-gap.md) eliminates the quantitative Subspace Theorem and reaches still lower heights for fixed sparse smooth supports.

## Theorem

Fix an integer \(b\ge2\), a nonzero integer \(c\), and \(0\le\gamma<1\). Let \(R\to\infty\), and let \(f(R)>0\) be any function tending to infinity. Consider integers \(R<n\le2R\) for which an actual prime \(p\) satisfies
\[
p^2\mid b^n+c,\qquad \log p\ge \frac{n f(R)}{\log R},\qquad
p-1=tV,
\]
where \(V\) is supported on the primes dividing a squarefree integer \(U\) with
\[
 U\le R^\gamma.
\]
For \(\gamma=0\), any fixed bound on \(U\) may replace \(R^\gamma\).

1. For any fixed \(\beta\ge0\), if \(1\le t\le R^\beta\), the number of such distinct \(n\) is at most \(R^{\gamma+o(1)}\).
2. For fixed \(0<\delta<1-\gamma\), if \(1\le t\le\exp(R^\delta)\), the number is at most \(R^{\gamma+\delta+o(1)}\).

There is no additional restriction on the number of prime factors of \(U\), no restriction on the prime factors of \(t\), no coprimality restriction on \(b,c,U\), and no restriction to prime exponents. The estimates are uniform over the support and all allowed factorizations. In particular both sectors have density zero. They also have relative density zero on prime exponents. The density-zero conclusion continues to hold if \(f(R)\) is replaced by a sufficiently large fixed constant, depending on \(b\) and the available gap \(1-\gamma-\delta\) (with \(\delta=0\) for the polynomial residual).

For ordinary divisors \(p\mid b^n+c\), the same bound holds after removing the explicit inherited factor profiles
\[
 b^n=-c(-Y)^d,\qquad Y=p-1,\quad 1\le d=O(1+\log R/f(R)).
\]
If \(\gcd(b,c)=1\), or \(|c|\) is a nonnegative integral power of the primitive integer base of \(b\), these profiles themselves have only \(R^{o(1)}\) exponents, and the ordinary-divisor bound holds without exception.

## 1. Primitive coordinates

Put \(X=b^n\), \(Y=p-1\), \(x=\log X\), \(y=\log Y\). For large \(R\), \(p\) exceeds all fixed primes dividing \(bc\) and all primes dividing \(U\). Actual divisibility gives \(p\le X+|c|\); hence \(x\asymp R\), \(y\ll R\) and \(y\gg R f(R)/\log R\). Choose
\[
 J=\max\{4,\lceil K\log R/f(R)\rceil\},\qquad D=2J+1,
\]
with fixed \(K\) sufficiently large in terms of \(b\) that \(Jy\ge4x\). Then \(J=o(\log R)\) (if there are no candidates the bound is immediate). The following \(D\) rational coordinates are integers:
\[
 z_{0j}=\frac{(-Y)^j-1}{p}\quad(1\le j\le J),\qquad
 z_{1j}=\frac{-X(-Y)^j-c}{p}\quad(0\le j\le J).
\]
Indeed \(-Y\equiv1\) and \(-X\equiv c\pmod p\). In particular \(z_{01}=-1\). The vector \(z\) is primitive; every finite maximum norm is one, and its projective height \(\mathcal H\) satisfies
\[
 \log\mathcal H=x+Jy-\log p+O_c(1).
\]
This follows from the largest monomial \(XY^J\), whose coordinate dominates all the others in magnitude for sufficiently large \(R\).

At infinity take the coordinate forms. At each finite place \(q\mid bU\), take the independent forms
\[
 z_{0J},\quad z_{0j}-z_{0J}\ (1\le j<J),\quad
 z_{1j}-z_{1J}\ (0\le j<J),\quad z_{1J}-cz_{0J}.
\]
Their determinant is \(\pm1\), as one can recover the original coordinates by integer additions starting with \(z_{0J}\). Their coefficients have height bounded in terms of \(c\). The zero-row differences are divisible in \(\mathbb Z_q\) by \(Y^j\); the one-row differences are divisible by \(XY^j\). The final form is
\[
 z_{1J}-cz_{0J}=\frac{-X-c}{p}(-Y)^J
\]
and is divisible by \(Y^J\). The reference form is integral. Thus the finite product saves the valuations of all the original monomials except \(XY^J\). The archimedean product is at most a fixed constant to the power \(D\), times the product of original monomial magnitudes divided by \(p^D\mathcal H^D\).

All prime factors of \(X\) are included among the finite places. The missing logarithmic mass of \(Y\) is at most \(\log t\). Summing the finite and infinite bounds therefore gives, for the normalized local forms,
\[
 \log\prod_{v,i}\frac{|L_{iv}(z)|_v}{\|z\|_v}
 \le -D\log\mathcal H+x+Jy-D\log p+
 O_{b,c}(D+J^2\log t).
\]
The bound is immediate if some form evaluation is zero. Otherwise the error term is \(o(R)\) for either allowed residual. Using \(M=x+Jy\), \(\log p\ge y\), and \(Jy\ge4x\),
\[
 M-D\log p+\tfrac12\log\mathcal H
 \le 1.5x-(J/2+1)y+O(1)\le -x/2+O(1).
\]
The product is consequently at most \(\mathcal H^{-D-1/2}\).

## 2. An economical quantitative subspace count

Use Evertse–Ferretti, [*A further improvement of the Quantitative Subspace Theorem*](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf), Ann. Math. 177 (2013), Theorem 3.1, pp. 523–524. In our rational setting, determinant modulus one, bounded coefficient height, \(O(D)\) distinct forms and nonpositive exponents \(d_{iv}\) summing to \(-D-1/4\) give at most \(\exp(O(D))\) proper rational subspaces per fixed system of inequalities
\[
 \frac{|L_{iv}(z)|_v}{\|z\|_v}\le \mathcal H^{d_{iv}}.
\]
The explicit bound and cutoff in (3.9)–(3.10) have field degree one, \(\varepsilon=1/4\), and height threshold at most the maximum of a fixed coefficient-height bound and \(D^{4D}\). This threshold holds because \(\log\mathcal H\gg R\gg D\log D\).

It is important to discretize only a few scalar parameters, not all form evaluations independently. Let \(H=\log\mathcal H\), let \(s\) be the number of places for this fixed \(U\), and define
\[
 u=x/H,\quad v=y/H,\quad w=\log(p)/H,\quad
 u_q=v_q(X)\log q/H,\quad v_q'=v_q(Y)\log q/H .
\]
They are nonnegative and bounded. In particular \(\sum_q v_q'\le v\le4/J\), using \(H=x+Jy-\log p+O(1)\) and \(J\ge4\). Only the fixed number of primes dividing \(b\) can have \(u_q>0\). At infinity the normalized exponents have upper bounds
\[
 \min\{0,iu+jv-w-1+O_c(1/H)\}
\]
for coordinate \(z_{ij}\), excluding \((0,0)\). Use one positive constant in the error bound. At finite places the reference has bound zero, zero-row differences have bounds \(-jv_q'\), one-row differences have bounds \(-u_q-jv_q'\), and the cross-row form has bound \(-Jv_q'\). These explicit upper bounds themselves sum to at most \(-D-1/2\) for large \(R\), by the product computation in Section 1 (without the cap at infinity the same upper bound holds).

Choose mesh \(\tau=1/(M_0sJ^2)\) for a sufficiently large fixed absolute constant \(M_0\). Round \(u,v\) upwards and \(w\) downwards; bound the archimedean error term by \(\tau\). Round all \(u_q,v_q'\) downwards. This preserves upper bounds on the normalized exponents. The sum increases by \(O(sJ^2\tau)=O(1/M_0)\) (since the coefficients have index sum \(O(J^2)\) per place), so it remains at most \(-D-1/4\). These bounds are still nonpositive, retaining the cap at zero at infinity. Deterministically relax the entries towards zero until their sum equals exactly \(-D-1/4\).

There are at most \((CsJ^2)^{O_b(1)}\) grid choices for the three archimedean parameters and the fixed number of nonzero \(u_q\). The grid indices of \(v_q'\) sum to at most \(4M_0sJ\), so there are at most
\[
 \binom{(4M_0J+1)s}{s}\le(C_0J)^s
\]
choices by stars and bars, with fixed \(C_0\). Zero evaluations can be handled by their corresponding rational hyperplanes; there are only \(O(D)\) distinct forms. The number of subspaces for fixed \(U\) is thus at most
\[
 \exp(O(J))(CsJ^2)^{O_b(1)}(C_0J)^s.
\]
Here \(s=\omega(U)+O_b(1)=O(\log R)\) (each prime factor is at least two), so the polynomial factor and the fixed \(O_b(1)\) part of the exponent are \(R^{o(1)}\), uniformly. Also \(\tau\gg(\log R)^{-3}\gg1/H\), as required above.

Choose a nonzero rational linear equation for each subspace. Substitution and multiplication by \(p\) give
\[
 A(Y)X+B(Y)=0,\qquad \deg A,\deg B\le J.
\]
The polynomial in \(X,Y\) is nonzero: the original coordinate numerators have distinct nonconstant monomials \(Y^j\) and \(XY^j\), so no nontrivial linear combination can cancel them all.

## 3. Counting without coefficient-height estimates

Fix one such equation. A value of \(Y\) fixes \(p\). Since \(p\nmid bc\), all suitable \(n\) for that \(p\) lie in one residue class modulo \(\operatorname{ord}_p(b)\), and
\[
 \operatorname{ord}_p(b)>\log_b p\gg R f(R)/\log R.
\]
Thus any fixed \(Y\) has \(O_b(1+\log R/f(R))\) exponents in the interval. If one of \(A,B\) vanishes identically, or both evaluate to zero at a candidate \(Y\), the remaining nonzero polynomial has at most \(J\) roots; these cases are already subpower. For the rest, take \(A(Y)B(Y)\ne0\).

Write \(U=\prod_{i=1}^k\ell_i\) and \(Y=t\prod_i\ell_i^{a_i}\). The coefficients \(a_i\) are \(O(R)\). Use Matveev, [*An explicit lower bound for a homogeneous rational linear form in the logarithms of algebraic numbers. II*](https://doi.org/10.1070/IM2000V064N06ABEH000314), Izv. Math. 64 (2000), 1217–1269, Corollary 2.3, p. 1219, (2.6). In the rational field its bound for a nonzero linear form in \(m\) real logarithms permits
\[
 -\log|\Lambda|<2^{6m+20}\log(eB_*)\prod_{i=1}^m H_i,
\]
where \(B_*\) bounds the integral coefficients and \(H_i\ge1\) bounds the logarithmic height and absolute logarithm of each positive rational argument. Omit arguments equal to one and zero coefficients; no independence hypothesis is needed.

Both comparisons below involve at most \(k+2\) arguments (support primes, possibly \(b\), and \(t_1/t_2\)), and coefficient magnitude \(O(RJ)\). The fixed base contributes constant height, and the residual ratio height is \(O(\log R)\) for polynomial residual, or \(O(R^\delta+\log R)\) in the second case. For the support primes, the product of height bounds is at most
\[
 \prod_{i=1}^k\max\{1,\log\ell_i\}\le(C\log R/k)^k
\]
when \(k>0\), by AM–GM and \(\log U\le\gamma\log R\) (the empty product is one). Since \(U\ge(k+1)!\), we have \(k=O(\log R/\log\log R)\). Uniformly in this range,
\[
 k\log(C\log R/k)
 =O\left(\frac{\log R\,\log\log\log R}{\log\log R}\right)=o(\log R).
\]
Together with \(2^{6(k+2)+20}=R^{o(1)}\), this bounds the negative logarithm of any nonzero comparison form by \(R^{\delta+o(1)}\), with \(\delta=0\) for polynomial residual. Choose a common width \(W=R^{\delta+o(1)}\) larger by a factor tending to infinity than this scale. For example, for large fixed \(C_2\) one can take
\[
 W=R^\delta\exp\left(C_2\frac{\log R\,\log\log\log R}{\log\log R}\right).
\]
Then any nonzero comparison form has absolute value much greater than \(Je^{-W}\). This width is uniform, even when the support has the maximal possible number of primes.

For every nonzero complex root \(\rho\) of \(A\) or \(B\), mark the interval \(|\log Y-\log|\rho||\le W\). Also set aside candidates satisfying \(|Y-\rho|\le Y e^{-W}\) for any root. There is at most one distinct \(Y\) for each such root: two distinct ones would have \(|\log(Y_1/Y_2)|=O(e^{-W})\), contrary to the nonzero logarithmic lower bound applied to their supported ratio. These exceptions have only a polylogarithmic number of exponents, by the fixed-\(Y\) count.

Consider two nonexceptional values \(Y_1,Y_2\) in any one marked interval, so \(|\log(Y_1/Y_2)|\le 2W\). For every root \(\rho'\) of either polynomial, the quotient \(|Y_1-\rho'|/|Y_2-\rho'|\) has logarithm of absolute value \(O(W+1)\). Indeed, for a root of modulus at least twice \(\max(Y_1,Y_2)\) the ratio is between \(1/3\) and \(3\); otherwise the numerator is at most \(3\max(Y_1,Y_2)\), and the denominator is at least \(Y_2e^{-W}\), with the reverse quotient bounded identically. Zero roots obey the same bound. Factor both polynomials over \(\mathbb C\), including multiplicities; leading coefficients cancel when comparing ratios. Hence
\[
 |(n_1-n_2)\log b|
 =\left|\log|B(Y_1)/A(Y_1)|-\log|B(Y_2)/A(Y_2)|\right|
 \ll JW.
\]
Each marked interval contains \(O(1+JW)\) distinct exponents, and there are at most \(2J\) such intervals.

Outside the marks, on any connected component of the complement, every root factor \(Y-\rho\) is either \(Y(1+O(e^{-W}))\) or \(-\rho(1+O(e^{-W}))\), according to its modulus. Therefore
\[
 X=|B(Y)/A(Y)|=K_*Y^d(1+O(Je^{-W}))
\]
with \(K_*>0\) fixed on that component and integer \(|d|\le J\). Comparing two candidates eliminates \(K_*\). The logarithmic form
\[
 (n_1-n_2)\log b
 -d\sum_i(a_{i,1}-a_{i,2})\log\ell_i
 -d\log(t_1/t_2)
\]
has magnitude \(O(Je^{-W})\). By the lower bound it must vanish. Thus all actual candidates on the component satisfy an *exact common rational relation*
\[
 X/Y^d=K_0>0.
\]

## 4. Exact relation and the depth-two obstruction

If the component is nonempty, take a representative candidate to see that the ordinary rational logarithmic height of \(K_0\) is \(O((J+1)R)\). At every candidate \(p\), \(K_0\) is a \(p\)-adic unit (since \(X,Y\) are), and reducing the exact relation modulo \(p=Y+1\) gives
\[
 K_0(-1)^d+c\equiv0\pmod p.
\]
If the rational number on the left is nonzero, every candidate \(p\) divides its nonzero integer numerator, of logarithmic size \(O_{b,c}((J+1)R)\). Each has \(\log p\gg R f(R)/\log R\), so there are \(O_{b,c}((J+1)\log R/f(R))\) distinct candidate primes. Multiplying by the fixed-\(Y\) exponent count proves a polylogarithmic bound for that component.

Otherwise \(K_0=-c(-1)^d\), and \(d>0\) because \(X\to\infty\), \(Y>1\) and \(|K_0|=|c|\) is fixed. Then
\[
 b^n+c=K_0(Y^d-(-1)^d).
\]
As \(Y=-1+p\), its second factor is \(d(-1)^{d-1}p\pmod{p^2}\). For large \(R\), \(p\nmid c d\) because \(c\) is fixed and \(1\le d\le J\ll p\). Thus \(v_p(b^n+c)=1\), **contrary to actual square ownership**. There is no exceptional resonance for a repeated prime, even when the support contains every prime dividing \(b\).

For ordinary divisibility this resonance is exactly the inherited profile in the statement. If \(\gcd(b,c)=1\) it forces \(|c|=1\), since \(b^n=|c|Y^d\). More generally, if \(b=b_0^e\) with \(b_0\) not a perfect power and \(|c|=b_0^a\) for fixed \(a\ge0\), comparing valuations and using the gcd-one primitive exponent vector gives \(Y=b_0^u\) with \(u=(en-a)/d\) a positive integer. Primality of \(Y+1\) forces \(u\) a power of two (any nontrivial odd divisor gives a proper algebraic factor), so there are \(O(\log R)\) values of \(Y\). Each has only polylogarithmically many exponents. This proves the ordinary-divisor supplement.

## 5. Sum over all radicals and limitations

There are at most \(2J+1\) complementary components. Together with marked intervals and exceptional roots, each rational subspace contributes at most \(R^{\delta+o(1)}\) exponents, with \(\delta=0\) for polynomial residual. The per-support subspace count in Section 2 can be summed without imposing a cardinality cutoff on the support. Put \(A=C_0J\ge1\) and \(\sigma=1+1/\sqrt{\log\log R}\). Rankin's inequality and the Euler product give
\[
 \sum_{\substack{U\le R^\gamma\\ U\ \mathrm{squarefree}}} A^{\omega(U)}
 \le R^{\gamma\sigma}\prod_{q\ \mathrm{prime}}(1+A/q^\sigma).
\]
If the allowed support inventory is fixed, the same subpower bound is immediate. For arbitrary \(U\le R^\gamma\), bound the logarithm of this product above by the sum over integers \(m\ge2\) of \(\log(1+A/m^\sigma)\). Splitting at \(M=A^{1/\sigma}\), the initial sum is \(O(M+\log(2+A))\) by the factorial bound (use \(\log(1+A/m^\sigma)\le\log 2+\sigma\log(M/m)\) for \(m\le M\)). The remaining sum is \(O(M/(\sigma-1))\) by \(\log(1+x)\le x\) and the integral estimate for the power tail. Uniformly for \(A=O(\log R)\) this is \(o(\log R)\), since at the largest scale \(M\ll\log R\exp(-c_0\sqrt{\log\log R})\) for an absolute \(c_0>0\); smaller \(A\) only improves the bound. Consequently
\[
 \sum_{U\le R^\gamma,\ U\ \mathrm{squarefree}}(C_0J)^{\omega(U)}
 \le R^{\gamma+o(1)}.
\]

The additional EF factor \(\exp(O(J))\) is \(R^{o(1)}\) because \(f(R)\to\infty\); the other factors in Section 2 are uniformly subpower. Multiplying by the per-subspace count gives \(R^{\gamma+\delta+o(1)}\), as asserted. For fixed \(f(R)=F>0\), \(J\le K\log R/F+O(1)\) gives instead \(R^{\gamma+\delta+O_b(1/F)+o(1)}\). Thus taking \(F\) sufficiently large gives density zero (also relative density zero among prime exponents) in this case. All other bounds remain valid at \(J=O(\log R)\). For the fixed \(F\) statement, the inherited profiles in the ordinary-divisor supplement have \(d=O(\log R)\).

The key ingredients are that the exceptional subspaces require no coefficient-height estimates, the weighted support count is subpower apart from the radical inventory, and the exact monomial resonance cannot have square depth. The resulting theorem applies very close to the logarithmic height scale \(n/\log n\), even with an arbitrary number of prime factors of the small radical and a subexponential residual. It leaves lower owner heights, unrestricted predecessor factorizations, and therefore the fixed-shift squarefree-infinitude problem open.
