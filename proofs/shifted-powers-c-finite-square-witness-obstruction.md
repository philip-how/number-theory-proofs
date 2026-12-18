# Density-zero square-witness selectors among nonconstant linear recurrences

*AI-assisted proof note. A C-finite selector is an integer sequence satisfying a fixed constant-coefficient linear recurrence. The conclusions concern the restricted format of the selector, not the existence of arbitrary prime-square divisors.*

Fix \(a\ge2\) and nonzero integers \(A,B\), and let \(U_n\) be any integer C-finite sequence. Partition its eventual Binet formula by a common period of all characteristic roots which are roots of unity and of all root-of-unity quotients of distinct characteristic roots. On each class the surviving formula is nondegenerate or identically zero.

**Integer rows.** On every class on which \(U_n\) is not eventually constant, the indices with
\[
                    |U_n|\ge2,\qquad U_n^2\mid Aa^n+B
\]
have relative natural density zero. On constant classes the condition is exactly periodic for all sufficiently large \(n\). In particular the covering proportion of a C-finite selector is accounted for entirely by its eventually constant classes.

**Prime rows.** If \(Aa+B\ne0\), the same statement holds relative to primes on all reduced classes. Moreover, for any fixed squarefree Fermat seed \(F_s=2^{2^s}+1\), every C-finite selector \(U_r\) can select a nontrivial square divisor of \(2^{2^s r}+1\) on only a relative density-zero set of prime \(r\). Here even the constant classes contribute zero. None of these conclusions establishes that the terms themselves are squarefree on a density-one set.

## 1. Polynomial selectors: a finite-sieve upper bound

First let the selector on a fixed progression \(n\equiv b\bmod M\) be a nonconstant polynomial \(Q(n)\in\mathbb Q[n]\) which is integer valued there. Clear its fixed denominators. There is a positive-density set of odd primes \(p\nmid aABM\) at which \(Q\) has a root \(u_p\bmod p\), by taking primes that split completely in the splitting field of any nonconstant irreducible factor. Discard its denominators and the finitely many relevant bad primes. For the prime-row version choose a factor other than \(n\) so that \(u_p\ne0\), after discarding primes dividing that factor's nonzero constant term. The case \(Q(n)=K n^j\) on prime rows will be treated separately.

Put \(d_p=\operatorname{ord}_p(a)\). The square contact \(p^2\mid Aa^n+B\) is either impossible or a single congruence class modulo \(\operatorname{ord}_{p^2}(a)\), which is \(d_p\) or \(p d_p\). Combining with \(n\equiv u_p\bmod p\) therefore gives at most one congruence modulo \(p d_p\), even when the order has not lifted. Its relative density is at most \(M/(p d_p)\) among the given integer progression, and at most \(\varphi(M)/\varphi(p d_p)\) among primes in that progression, by the Chinese remainder theorem and Dirichlet's theorem. A nonreduced class among primes contributes zero limiting density. Both upper bounds are summable over \(p\), since \(d_p\gg_a\log p\), \(\varphi(d_p)\gg\sqrt{d_p}\), and \(\sum_p 1/(p\sqrt{\log p})<\infty\) by Chebyshev and partial summation.

For any cutoff \(Z\), take a finite set \(\mathcal P\) of the indicated root primes above \(Z\). Every successful row avoids **all** the selected root classes, or belongs to one of their simultaneous root-and-square classes. For the first alternative the limiting relative proportion is exactly \(\prod_{p\in\mathcal P}(1-1/p)\) on integer rows, or \(\prod_{p\in\mathcal P}(1-1/(p-1))\) on prime rows, by counting admissible classes modulo the finite product. Positive prime density of the root supplies makes the reciprocal sum diverge; choose \(\mathcal P\) to make the avoidance proportion as small as desired. The limiting upper proportion of the second alternative is at most the summable tail above \(Z\). Let \(Z\) tend to infinity. No uniform error for an infinite sieve and no distribution assumption on Wieferich primes is used.

For the prime-row monomial \(Q(n)=K n^j\), \(j\ge1\), at every sufficiently large prime \(r\) with \(Q(r)\) integral, \(r\mid Q(r)\). A successful row therefore requires \(r\mid Aa^r+B\), forcing \(r\mid Aa+B\) by Fermat. Under the stated hypothesis there are only finitely many such \(r\).

## 2. Passing from polynomials to C-finite sequences

An integer C-finite sequence has an eventual Binet expression over algebraic integers (the transient from a zero characteristic root vanishes). Take a common power that removes all root-of-unity quotients and sends all root-of-unity roots to 1, and restrict to each residue class. Surviving bases and their polynomial coefficients are closed under Galois conjugacy, by uniqueness of a reduced exponential-polynomial representation of the integer sequence on that class. If the maximal modulus of the surviving roots is at most 1, Kronecker's theorem makes every root of unity; nondegeneracy and integrality then give a rational polynomial, equivalently after a further finite residue refinement. This covers the polynomial part.

If the maximal modulus is greater than 1, the nondegenerate linear-recurrence growth theorem of van der Poorten–Schlickewei and Evertse (see [Fuchs–Heintze, Theorem A.1](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/E943178F7F93BE4A4D4015DCF6153B35/S0004972720001094a.pdf/on_the_growth_of_linear_recurrences_in_function_fields.pdf)) gives \(\log |U_n|\gg n\) for all large \(n\) in that class. On the other hand, the [checked classical abc theorem](https://math.mit.edu/~drew/abc/) applied to the primitive triple formed from \(Aa^n,B,Aa^n+B\) gives
\[
 \log\frac{|Aa^n+B|}{\operatorname{rad}(|Aa^n+B|)}=o(n).
\]
The sign adjustment and the bounded common divisor change the logarithmic radical bound by \(O_{A,B,a}(1)\). If \(U_n^2\mid Aa^n+B\), every prime exponent \(j\) in \(U_n\) contributes at least \(j\) to that defect, since the target exponent is at least \(2j\). Thus \(\log|U_n|=o(n)\) on successful rows. This excludes all sufficiently large successes on an exponential class. The same argument applies to any fixed power $U_n^m$, $m\ge2$: the local intersection modulus only becomes at least as large and a successful witness still contributes its logarithmic size to the defect. On a constant class the remaining finite-modulus test is periodic, since \(a^n\bmod U_n^2\) is eventually periodic.

For a fixed squarefree Fermat seed, apply the result to \(a=2^{2^s}\), \(A=B=1\). A fixed prime \(p\) that divides a square on a large prime row must have order for base 2 exactly \(2^{s+1}r\), by [the rank reduction](fermat-squarefree-rank-reductions.md), aside from finitely many exceptional \(r\) dividing the seed. There is at most one such \(r\) per \(p\). Thus no constant \(U_r\) with \(|U_r|\ge2\) can contribute infinitely many prime rows. The same argument with order \(r\) handles \(2^r-1\).

## 3. Factorial contrast

There is also a simple pointwise obstruction for factorials, not requiring abc. If an integer C-finite sequence \(U_n\ne0\) satisfies \(U_n^2\mid n!+c\) for every sufficiently large integer \(n\), for a fixed nonzero integer \(c\), then \(U_n^2\mid c\) for all sufficiently large \(n\). Discard the transient and choose a recurrence with nonzero trailing coefficient \(C_0\). For every prime \(p\nmid C_0\) the companion matrix is invertible modulo \(p\); divisibility of even one \(U_n\) by \(p\) therefore recurs at arbitrarily large indices. If \(p\nmid c\), that contradicts \(n!+c\equiv c\pmod p\) for \(n\ge p\). So beyond the transient all prime factors of the selector belong to the finite set dividing \(C_0c\). For all sufficiently large \(n\) the valuation of \(n!+c\) at each prime in that set equals \(v_p(c)\), which proves the claim. In particular for squarefree \(c\) there is no nontrivial C-finite selector at all sufficiently large rows even if arbitrary square witnesses should exist there.

For a nonconstant polynomial selector on factorial rows one also gets density zero from the finite root sieve: each fixed prime root class with (p\nmid c) is forbidden once (n\ge p). This works on integer rows, and on prime rows when the polynomial has a factor other than (n). A monomial of positive degree on prime rows fails because (r!+c\equiv c\bmod r) for prime (r) outside the fixed support.

A related classification of C-finite common divisors of two multiplicatively independent exponential sequences is due to [Nguyen-Dang](https://doi.org/10.1016/j.jnt.2026.08.011). The finite root sieve here is different: it controls square divisibility of a single fixed shift via a density-zero result, including sampling only prime indices.


## 4. Polynomial-sampled exponents and a separate exponential selector

The polynomial part of the finite root sieve also works for targets \(Aa^{P(n)}+B\), with a fixed nonconstant integral polynomial \(P\) of degree \(d\) and eventually positive exponents. A nonconstant integer-valued polynomial selector \(Q(n)\) has zero-density square successes on integer rows, and also on prime rows if \(Q\) has a factor other than \(n\). For the prime-row monomial \(Q(n)=K n^j\), the same conclusion holds if \(Aa^{P(1)}+B\ne0\) as a rational number, since \(P(r)\equiv P(1)\bmod(r-1)\) for prime \(r\). This statement does not claim to exclude arbitrary exponential-root C-finite selectors on polynomial-sampled exponents.

To prove the finite-sieve assertion, a necessary condition for a square contact at \(p\) is \(P(n)\equiv v_p\bmod d_p\) for some tame residue \(v_p\), with \(d_p=\operatorname{ord}_p(a)\). The count of roots of \(P(x)-v_p\bmod m\) is
\[
                      O_{P,\varepsilon}(m^{1-1/d+\varepsilon})
\]
uniformly in the target. For a prime power \(\ell^j\), let \(e=v_\ell(\operatorname{lc}P)\). If \(j>e\), the roots occupy at most \(d\) distinct classes modulo \(\ell^{\lceil(j-e)/d\rceil}\). Otherwise \(d+1\) such nodes would give, by Lagrange interpolation for the leading coefficient, a sum whose terms all have valuation at least \(j-d(\lceil(j-e)/d\rceil-1)>e\), a contradiction. When \(j\le e\), the trivial bound is covered by a constant depending only on the fixed leading coefficient. The Chinese remainder theorem finishes the root estimate, using \(d^{\omega(m)}\ll_{d,\varepsilon}m^\varepsilon\). The simultaneous tame-and-selector root congruences therefore have total relative measure \(O_{P,\varepsilon,M}(1/(p d_p^{1/d-\varepsilon}))\) on integer rows, and the same bound times \(O_\varepsilon(d_p^\varepsilon)\) on prime rows. Both are summable for small enough \(\varepsilon\). The finite-primes avoidance/union argument in Section 1 now applies verbatim, without any hypothesis on wild lifting.

A different argument excludes a natural exponential selector for these sampled exponents. Fix an integer polynomial \(P\) of positive degree and positive leading coefficient, and a fixed \(q\ge1\). Then
\[
                  \Phi_q(2^n)^2\nmid A2^{P(n)}+B
\]
for all sufficiently large \(n\). To see this put \(X=2^n\), \(P(n)=P(0)+nm\), and absorb the fixed rational factor \(2^{P(0)}\) into \(A\), clearing fixed denominators; clearing denominators is a sufficient test for exclusion. For large \(n\), \(m>0\) is an integer of polynomial size. Write \(m=qk+r\), \(0\le r<q\), and \(H_q(X)=(X^q-1)/\Phi_q(X)\). Modulo \(\Phi_q(X)^2\), the numerator is
\[
                    A X^r+B + A k X^r\Phi_q(X)H_q(X).
\]
For each of the finitely many \(r\), first divide \(A X^r+B\) by \(\Phi_q(X)\) as a monic polynomial. A nonzero remainder has absolute value strictly between zero and \(\Phi_q(X)\) at large \(X\), so already fails the first divisibility. In the zero-remainder cases, a primitive qth root raised to \(r\) must be rational and so equal \(1\) or \(-1\). If \(r=0\), \(B=-A\), and the quotient modulo \(\Phi_q\) is \(A k H_q\), nonzero in the polynomial quotient as \(X^q-1\) is separable. If \(q\) is even and \(r=q/2\), \(B=A\). Put \(L_q=(X^{q/2}+1)/\Phi_q\). In the polynomial quotient \(X^r=-1\) and \(H_q=(X^r-1)L_q=-2L_q\), so the relevant quotient becomes \(A(2k+1)L_q\), again nonzero because \(X^r+1\) is separable. In either case the evaluated remainder is nonzero for all large \(X\) and has absolute value \(O_{A,q}((k+1)X^{\varphi(q)-1})<\Phi_q(X)\); the polynomial-size bound on \(k\) gives the strict inequality. This excludes a square of the **whole** cyclotomic selector, not a squared individual prime factor of it.


## 5. Uniform density-zero bound for bounded-degree selectors of growing height

Here use the [independently checked Dedekind ERH theorem](https://math.mit.edu/~drew/erh/) for uniform prime counting. Fix the target \(Aa^{P(n)}+B\) of the preceding section, a progression modulus \(M\), an integer \(D\ge1\), and \(0<\delta<1\). Let \(L_2=\log\log X\), \(L_3=\log\log\log X\). For each \(X\), a different integer polynomial selector \(Q_X(n)\) of degree in \([1,D]\) may be chosen, with coefficient height at most
\[
                             H=\exp(\exp(L_2^\delta/10)).
\]
One polynomial is used on the entire block \([X,2X]\). Uniformly over these choices, when $P$ is affine the relative success proportion on the progression is
\[
            O\!\left(L_2^{-(1-\delta)/D}+L_2^{-\delta}L_3\right).
\]
The same bound holds on prime rows in a reduced progression, excluding the monomial case \(Q_X(n)=K n^j\) if \(Aa^{P(1)}+B=0\). If this latter expression is nonzero, the monomial case has no large prime successes. In particular, using \(\delta=1/(D+1)\) gives a uniform bound \(O(L_2^{-1/(D+1)}L_3)\).

Choose \(Z=\exp(L_2^\delta)\) and \(T=(\log X)/100\). A nonconstant irreducible factor \(f\) of \(Q_X\) over \(\mathbb Q\) can be taken primitive of height \(H^{O_D(1)}\), by the standard factor bound from Mahler measure (or expanding factors in terms of the at most \(D\) bounded complex roots). On prime rows choose \(f\ne n\) unless in the separately treated monomial case. Its splitting field has degree at most \(D!\) and logarithmic discriminant \(O_D(\log(2H))\): multiply each root by the leading coefficient to make it integral, then adjoin the at most \(D\) roots successively, using the discriminant of their fixed-degree monic polynomial to bound each relative discriminant. Its Galois action on the roots is transitive, so the mean number of fixed roots is 1 by orbit counting; the density \(\theta_f\) of elements with at least one fixed root is therefore at least \(1/\deg f\ge1/D\).

Uniform Chebotarev in bounded degree under the checked hypothesis (the [smoothed cyclic explicit formula argument for the ordinary support theorem](dyadic-every-fixed-shift-recurring-squares.md) also gives the unsmoothed bound with additional fixed log powers) gives, by partial summation,
\[
 \sum_{\substack{Z<p\le T\\f\text{ has a usable root mod }p}}\frac1p
 \ \ge\ \theta_f\log(\log T/\log Z)-o(1)
 \ \ge\ \frac{1-\delta}{D}\log L_2-O(1).
\]
Indeed the square-root error times any fixed powers of logarithms of the prime cutoff and the discriminant is harmless here in the usual Chebotarev bound, which is linear in \(\log|\mathrm{disc}|\) in bounded degree, with fixed extra powers of \(\log p\). At the lower endpoint we have \(\log(2H)=O(Z^{1/10})\); the partial-summation error for the bound \(O_D(\sqrt y(\log(2H)+\log y)\log^{O_D(1)} y)\) is \(o(1)\). Excluding primes dividing the leading coefficient, discriminant, and the nonzero constant term in the prime-row case costs \(O_D(\log(2H)/Z)=o(1)\). For good primes, the Frobenius fixed-root condition is exactly the residue root condition. Select one such root at each usable prime.

The total CRT modulus is at most \(M\prod_{p\le T}p\le X^{1/10}\) for large \(X\), by the prime number theorem. Thus the integer avoidance count equals its periodic main proportion up to \(O(X^{-9/10})\) in relative measure. On prime rows the same holds with a power-small error by summing the checked Dirichlet GRH prime-counting error \(O(\sqrt X\log^{O(1)}X)\) over at most \(X^{1/10}\) reduced classes. In both cases the avoidance proportion is \(O(L_2^{-(1-\delta)/D})\).

For the simultaneous contact term, use the root-count estimate of Section 4 with a fixed exponent loss small enough that the probability bound is \(O_{A,a,B,P,M}(1/(p(\log p)^\nu))\) for some \(\nu>0\). On \([X,2X]\) the finite sieve can be counted with power-small total error: each modulus is at most \(M p d_p\ll_M(\log X)^2\), with at most \(d_p\) selected classes, and the same elementary or prime progression count applies. This proves a uniform bound \(O(L_2^{-\delta\nu})\) for polynomial exponent samples. For affine \(P(n)=an+b\) the stronger individual bound is \(O_{a,M}(1/(p d_p))\) on integers and \(O_{a,M}(1/(p\varphi(d_p)))\) on primes, since a linear congruence has at most \(\gcd(a,d_p)\le a\) roots. In that affine case partial summation gives \(O((1+\log\log Z)/\log Z)=O(L_2^{-\delta}L_3)\), as in the displayed bound. For nonlinear \(P\) use the weaker exponent \(\delta\nu\) in its place.
