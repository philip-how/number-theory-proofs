# Synchronized valuation windows for factorial cofactor signatures

*AI-assisted proof note, 19 December 2026. This is a local signature restriction on products of actual residuals across different rows. It does not rule out unrestricted square divisors.*

Fix \(U>1\), a prime \(d\), and a finite nonzero shift menu. Let \(N\le n_1,\ldots,n_j\le UN\) and \(R\ge2\) be divisible by \(d\). Put \(Q=\lceil16RU\rceil\) and \(\mathcal B=\log(2R)+(j+1)\log Q\). Both the number of rows and the depth may grow, subject to \(\mathcal B\le\kappa\sqrt{\log N}\) for a sufficiently small positive constant depending only on \(U,d\). At each row use a decomposition
\[
         N_i=n_i!/|c_i|=a_i b_i^R,\qquad
        N_i+s_i=D_i y_i^R,\quad s_i=\operatorname{sgn}c_i,
\]
with \(a_i\) \(R\)-power-free. The rows need not be close enough for their top-half prime intervals to intersect.

A forward residual at row \(i\) has the form \(u_i=A_i D_i-B_i a_i k_i^R\) and signature \(\sigma_i=A_i s_i\). A reverse residual has the form \(u_i=A_i a_i-B_i D_i k_i^R\) and signature \(\sigma_i=-B_i s_i\). Use nonzero residuals, with positive \(A_i,B_i\le N^{1/2}\). Any assignment of residuals to the listed rows is permitted, including multiple residuals from one row. In the reverse direction take nonzero centers and require the sum of \(\log(1+|k_i|)\) over all used reverse centers to be at most
\[
                         \kappa_{U,d}\,N/(R^2Q^{2j}),
                        \tag{1}
\]
for a sufficiently small positive constant. There is no center-size restriction in a forward residual. Then for any integral exponents \(e_i\), if the signed rational \(d\)-power class of
\[
                                \prod_i (u_i/\sigma_i)^{e_i}
\]
has a nontrivial \(d\)-power-free integer representative \(T\), its height obeys
\[
                             \log(2|T|)>\eta_{U,d}\,\frac{\log N}{\mathcal B} .   \tag{2}
\]
For odd \(d\) the sign is absorbed into the rational \(d\)-th power. The constants are independent of the number of residuals and the exponents. In particular a product with a small power class must have exactly its predicted multiplier-signature class, rather than only a lower bound on the absolute height. When \(R,j\) are fixed, the threshold in (2) is polynomial.

## A shared interval with prescribed factorial valuations

Write \(\lambda_i=n_i/N\). Partition \([0,1)^j\) into \(Q^j\) boxes and apply pigeonholing to \(Q^j+1\) simultaneous fractional part vectors. There is an integer \(1\le q\le Q^j\) with \(\|q\lambda_i\|\le1/Q\) for every \(i\). Put \(x_0=Rq\), \(\delta=1/(4U)\). If \(x_0-2\delta\le x\le x_0-\delta\), then
\[
      \lambda_i x = Rm_i+R(q\lambda_i-m_i)-\lambda_i(x_0-x)
\]
with \(m_i\) a nearest integer to \(q\lambda_i\); the last two terms together are strictly between \(-1\) and \(0\). Hence \(\lfloor\lambda_i x\rfloor\equiv-1\bmod R\) for every \(i\). In the prime interval
\[
          J=\bigl[N/(x_0-\delta),\,N/(x_0-2\delta)\bigr],
\]
this gives \(v_\ell(n_i!)=\lfloor n_i/\ell\rfloor\equiv-1\bmod R\). Indeed \(\ell\gg_{U,R}N/Q^j\), which is \(>\sqrt{UN}\) by the bound on \(\mathcal B\). Thus there are no higher powers in Legendre's formula here, and the fixed shifts do not change these valuations. In particular every \(a_i\) is divisible by every prime in \(J\). The interval length is \(\asymp_U N/x_0^2\), itself independent of congruence assumptions on the rows.

## Applying the common interval to the residuals

For any prime in \(J\), \(D_i y_i^R\equiv s_i\bmod\ell\). A forward residual then satisfies \(u_i y_i^R\equiv A_i s_i\), so \(u_i/\sigma_i\) is a unit \(d\)-th power modulo \(\ell\). For a reverse residual \(u_i y_i^R\equiv-B_i s_i k_i^R\), so the same holds as long as \(\ell\nmid k_i\). The coefficient bound prevents any multiplier from being zero modulo these primes. Nonzero prime divisors of the used reverse centers remove at most \(O(\sum\log(1+|k_i|)/\log N)\) primes from \(J\). A center \(k_i=0\) must be omitted in the reverse direction (no unit assertion for that center).

If (2) fails, choose a derangement prime class for \(Z^d-T\). For \(d=2\) use the inert quadratic class. For odd prime \(d\), the extension over \(\mathbb Q(\zeta_d)\) has degree \(d\), by the norm and \(\gcd(d,d-1)=1\), so a nonidentity relative translation gives a Frobenius class on which there is no root. Use [Thorner–Zaman, Theorem 1.4](https://arxiv.org/abs/1803.02823), with that relative cyclic subgroup; the field degree is fixed, and the log conductor parameter is \(O_d(1+\log|T|)\) as in the [power-core conductor argument](factorial-two-sided-power-cofactor-rays.md#finding-a-derangement-prime-within-the-factorial-interval). At the two endpoints the relative error is
\[
          O_d\!\left(\exp(-c_d\log N/(1+\log|T|))
                                     +\exp(-c_d\sqrt{\log N})\right).
\]
With the constants in the height threshold and in \(\mathcal B\le\kappa\sqrt{\log N}\) sufficiently small, each error term is smaller than any required small constant times \(\exp(-\mathcal B)\). The quadratic inert exceptional term is additive, so cannot reduce the interval increment; for odd \(d\) the relative characters are of odd order and there is no variable real exceptional character (a fixed relative base-field term, if present, is negligible here). Hence the increment contains \(\gg_{U,d}N/(x_0^2\log N)\) unramified derangement primes. By (1), one remains after removing the divisors of the reverse centers. At such a prime the entire normalized residual product is a unit \(d\)-th power by the local equations, which contradicts the Frobenius class. This proves (2).

## A simple rank consequence

For any collection of such rows and decompositions, select forward residuals at arbitrary chosen centers, with their \(A_i\)'s distinct positive primes through \(Y=\kappa'\log N/\mathcal B\) and their \(B_i\)'s fixed, using each \(A_i\) once and a small enough constant \(\kappa\). None of the residuals can vanish, since their forward congruences on \(J\) are units. The signed residuals have full power-class rank modulo \(d\)-th powers, even if they use different rows. Indeed a putative nonzero relation would give the inverse product of \((A_i s_i)^{e_i}\) as the normalized class. That class is nontrivial by the distinct prime factors. Its \(d\)-power-free height is at most \(\exp((d-1)\vartheta(Y))\) and falls in the exclusion range (2). The associated count is of order \(\log N/(\mathcal B\log\log N)\) throughout the displayed growing range. This result is independent of the size of the corresponding \(D_i\)'s and does not require those residuals to share an owner.
