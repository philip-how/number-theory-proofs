# Factorial valuation mass in actual cofactor residual rays

*AI-assisted proof note, 19 December 2026. Unconditional. The residual itself need not be small. This is a restriction on one specified shape of cofactor, not an exclusion of arbitrary prime-power divisors.*

Fix an integer \(c\ne0\) and write \(F=n!\). Let \(R\ge2\) be even, \(p>n\) a prime with \(p^R\mid F+c\), and \(q=(F+c)/p^R\). For any positive integers \(a,b,k\) with \(\Delta=aq-bk^R>0\), set
\[
          S=(bpk)^R-a b^{R-1}F=b^{R-1}(ac-p^R\Delta).
\]
Write \(T\) for the signed squarefree part of \(S\), when \(S\ne0\). All estimates below are uniform in \(R,a,b,k\). In the given owner ranges \(S<0\) for large \(n\), so \(T\ne1\).

* For each fixed \(\epsilon>0\) there is \(\eta>0\) such that if \(p^R/a\ge F^{1/2+\epsilon}\), then \(|T|>n^\eta\). In particular even subpolynomial signed kernels are excluded. For \(R=2,a=b=1\) this works for \(p\ge F^{1/4+\epsilon}\), after rescaling \(\epsilon\).
* For each fixed \(0<\epsilon<4\sqrt{\mathrm e}\) there is \(\lambda>0\) such that if \(p^R/a\ge F^{1-\lambda}\), then \(|T|>n^{4\sqrt{\mathrm e}-\epsilon}\).
* For every \(\epsilon>0\) and fixed \(B>0\), there are at most \(O_{B,\epsilon}((\log n)^{C_{B,\epsilon}})\) possible \(T\)'s with \(|T|\le n^B\) among all the rays at a given \(n\) satisfying \(p^R/a\ge F^{1/2+\epsilon}\).
* For each fixed nontrivial \(T\), a more precise upper bound is \(p^R/a\le\sqrt F\exp(-C_T n+o_T(n))\) along any such rays with that \(T\), where \(C_T\) is given below.

Earlier [near-square residual estimates](factorial-near-square-residual-kernels.md) and [kernel inventories](factorial-residual-kernel-inventory.md) constrain the magnitude of \(S\). The statements here have no bound on \(|S|\) or on its square factor: they use the actual small center \(bk^R\) rather than a small residual. They also allow the multipliers \(a,b\) to vary arbitrarily subject to the stated coefficient \(p^R/a\).

## Where primes must go

For an odd prime \(\ell\le n\), call it bad if \(v_\ell(S)\ge v_\ell(a b^{R-1}F)\). If it is not bad, the congruence
\[
             S\equiv(bpk)^R\bmod \ell^{v_\ell(a b^{R-1}F)}
\]
holds with precision strictly greater than \(v_\ell(S)\). Its valuation is even and its unit part is a square, because \(R\) is even. Consequently \(\chi_T(\ell)=1\), where \(\chi_T\) is the primitive character of the fundamental discriminant of \(T\). In particular every inert odd prime up to \(n\) is bad, as are odd primes at which \(\chi_T\) is zero.

For a bad prime, since \(p>n\), the same congruence at the full modulus instead gives
\[
          v_\ell(b)+R v_\ell(k)\ \ge\ v_\ell(a)+v_\ell(F).
\]
Thus the single integer \(bk^R\) is divisible by the full factorial valuation product of *all* bad odd primes. In particular
\[
 \sum_{\ell\ {\rm bad},\ 2<\ell\le n}v_\ell(F)\log\ell
                 \le\log(bk^R)<\log\!\left(a(F+c)/p^R\right).
 \tag{1}
\]
There is no need to divide out common factors of \(a\) and \(b\). Also, whenever \(p^R/a\) exceeds a positive power of \(F\), positivity and integrality of \(\Delta\) imply \(ac-p^R\Delta<0\) for fixed \(c\) and all sufficiently large \(n\).

## Half the factorial mass from small nontrivial kernels

For \(T\ne1\) and \(|T|\le n^\eta\), apply [Thorner–Zaman, Theorem 1.4](https://arxiv.org/abs/1803.02823) to the nonidentity class of the quadratic field. Its exceptional-zero main term, if present, is additive. For any fixed \(\delta>0\) and target error \(\tau>0\), choosing \(\eta\) sufficiently small relative to \(\delta,\tau\) yields
\[
              \theta_-(x,T):=\sum_{\substack{\ell\le x\\\chi_T(\ell)=-1}}
                                 \log\ell\ \ge\ (1/2-\tau)x
                   \qquad(n^\delta\le x\le n)
\]
for all sufficiently large \(n\). Indeed the theorem first gives the bound for \(\pi_-(x,T)\) with a small relative error; the contribution below \(x/(\log x)^2\) can be discarded using the prime number theorem upper bound, and all other primes have weight at least \((1-o(1))\log x\). With \(|T|\le n^{o(1)}\) the relative error tends to zero for every fixed \(\delta>0\).

Partial summation, with an \(O(1)\) boundary term, gives
\[
         \sum_{\substack{n^\delta<\ell\le n\\\chi_T(\ell)=-1}}
                   \frac{\log\ell}{\ell}
              \ \ge\ (1/2-\tau)(1-\delta)\log n-O(1).
\]
As \(v_\ell(F)\ge n/\ell-1\), the total inert factorial mass is at least \((1/2-\tau)(1-\delta)n\log n-O(n)\). Given \(\epsilon\), take \(\tau,\delta\) small enough relative to it. This contradicts (1) if \(p^R/a\ge F^{1/2+\epsilon}\).

For fixed \(T\), define \(f_T(\ell)=1_{\chi_T(\ell)=-1}-1/2\) for odd primes and \(f_T(2)=-1/2\) (since 2 is not counted). Set
\[
                    C_T=\sum_{\ell\ {\rm prime}}
                           \frac{f_T(\ell)\log\ell}{\ell-1}.
\]
This converges by the prime number theorem in fixed progressions. The inert odd prime product has logarithm \(\frac12\log F+C_T n+o_T(n)\). For a verification, expand \(v_\ell(F)=\sum_{j\ge1}\lfloor n/\ell^j\rfloor\). The \(j\ge2\) terms divided by \(n\) converge absolutely by domination. For \(j=1\) truncate at \(U\), take the limit for the finitely many primes, and bound the tail uniformly: \(A(x)=\sum_{\ell\le x} f_T(\ell)\log\ell=O_T(x\exp(-d_T\sqrt{\log x}))\) by the fixed-modulus prime number theorem for some \(d_T>0\). The tail equals
\[
          \frac1n\sum_{m\le n/U}(A(n/m)-A(U)),
\]
whose absolute value is \(o_T(1)\) as \(U\to\infty\), uniformly for \(n\ge U\). This follows by bounding \(|A(U)|/U\) and grouping \(n/m\) in dyads beginning at \(U\): each dyad has bounded harmonic mass in \(m\), and the errors decrease like \(\exp(-d_T\sqrt{\log(2^j U)})\). Substituting the product into (1) proves the fixed-\(T\) bound.

## Larger powers of \(n\): a sieve bound and an inventory

The [earlier rough-test sieve and Burgess argument](factorial-near-square-residual-kernels.md#good-primes-and-rough-tests) has the following input form: for a nonprincipal quadratic \(\chi_T\) of signed kernel \(|T|\le n^{4\sqrt{\mathrm e}-\epsilon}\), any set of good primes through \(n\) on which \(\chi_T=1\) must omit primes of reciprocal mass at least \(\rho_\epsilon>0\) in \(n^{\beta_\epsilon}<\ell\le n\), for some fixed \(\beta_\epsilon>0\). In that proof the residual-height hypothesis was used only to bound the omitted reciprocal mass in equation (2). If the mass were sufficiently small, a positive majority of the rough tests up to \(n^u\), \(u<\sqrt{\mathrm e}\), would use only good primes, and the lower bound would contradict the displayed Burgess cancellation. Thus the input form applies to the good primes just defined, independently of \(|S|\). Now \(v_\ell(F)\ge n/(2\ell)\) at every \(\ell\le n\), so (1) gives
\[
                    \log(bk^R)\ \ge\ 
                    \tfrac12\beta_\epsilon\rho_\epsilon n\log n.
\]
Choosing \(\lambda<\tfrac12\beta_\epsilon\rho_\epsilon\) proves the second bound.

For the inventory, use the [earlier shell and larger-moment argument](factorial-residual-kernel-inventory.md#a-sparse-inventory-up-to-polynomial-height). Its only size input is an upper bound \((\kappa+o(1))\log n\) for \(\sum_{\ell\ {\rm bad}}\log\ell/\ell\) in a fixed subrange \([n^{u_0},n^{u_1}]\), with \(0<u_0<u_1<1\), \(u_1-u_0>2\kappa\), and \(\kappa<1/2\). This follows now from (1) and \(v_\ell(F)\ge(1-o(1))n/\ell\) in that subrange, taking \(\kappa=1/2-\epsilon/2\) when \(0<\epsilon<1/2\). One predetermined shell must have positive mean \(\chi_T\) bounded below by a fixed amount. A fixed high even moment of the shell character sum and the multiplicative large sieve then leave at most a fixed power of \(\log n\) candidates across the shells for \(|T|\le n^B\), as in the linked argument. If \(\epsilon\ge1/2\), the bound follows by decreasing \(\epsilon\) first.

The divisibility in (1) uses the actual \(p^R\)-cofactor and controls its specified center only. None of these restrictions rules out a lone arbitrary square divisor of a fixed translated factorial.
