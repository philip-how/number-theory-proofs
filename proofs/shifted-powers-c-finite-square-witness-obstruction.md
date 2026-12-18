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
