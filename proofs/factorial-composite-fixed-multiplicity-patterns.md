# Fixed prime-multiplicity patterns in actual shifted-factorial divisors

AI-assisted proof note, 22 December 2026. These unconditional results concern a restricted part of the composite-divisor count in Erdős #1073 and actual row–divisor incidences for fixed shifts. They do not count all isolated prime-square owners or prove fixed-shift squarefree infinitude for #1102. No priority claim is made. See [Jain's recent preprint](https://zenodo.org/records/25141004) for the related composite-divisor census and earlier bounds, and our [global composite-divisor upper bound](factorial-composite-divisor-count.md) and [excess-multiplicity estimate](factorial-divisor-excess-multiplicity.md).

Fix an integer \(c\ne0\) and a multiset of \(k\ge2\) positive exponents \(e_1,\dots,e_k\). Count divisors \(u\le x\) of some nonzero \(n!+c\), with every prime factor of \(u\) larger than \(n\), and with precisely this multiset of prime exponents. Finitely many initial rows can be omitted from the asymptotic estimates. Put \(t=\sum e_i\), \(r=\min e_i\).

**Distinct values.** If the exponents are not all equal, then their number is
\[
 O_{c,(e_i)}\left(\frac{x^\beta}{(\log x)^{4/5+6r\beta/5}}\right),
 \qquad \beta=\frac{k+3/5}{t+3r/5}.
\]
In particular actual divisors \(p^2q\), for distinct primes \(p,q\), number \(O_c(x^{13/18}/(\log x)^{5/3})\). If the exponents are all \(r\), the earlier global bound on the squarefree support gives \(O_c(x^{1/r}/\log x)\).

**Physical row incidences.** For exactly one squared prime and \(k-1\) simple primes, the total number of actual pairs \((u,n)\) in this family is at most
\[
 O_{c,k}\left(
 \frac{x^{[k+(6/5)/(k+4/5)]/(k+1)}}
 {(\log x)^{[k(k-1/5)+3/5]/(k+4/5)}}\right).
\]
For \(p^2q\) this is \(O_c(x^{17/21}/(\log x)^{3/2})\).

## 1. Distinct-value bound

Use the previously proved [prime-averaged factorial fibre theorem](factorial-average-residue-multiplicity-resultants.md). For any primes in a dyadic band \(Y\le p<2Y\), the total number of actual ordinary contacts \(p\mid n!+c\), \(1\le n<p\), is \(O(Y^{8/5}/(\log Y)^{4/5})\): the number of primes is \(O(Y/\log Y)\), and the theorem bounds their sum of physical occupancies by \(O(M+(MN)^{4/5})\) on windows \(N\le2Y\). Its statement is uniform over the selected unit target at each prime. For large enough \(n\), all rough prime factors are coprime to \(c\), and their number is at most \(n+O_c(1)\) by the size of \(n!+c\).

Designate the least prime \(p\) of \(u\), with \(p\asymp Y\). At each actual contact there are therefore \(O_k(Y^{k-1})\) choices of the remaining prime support. This gives the contact bound
\[
 D_Y\ll_{c,k}Y^{k+3/5}/(\log Y)^{4/5}.
\]
On the other hand the product \(v\) of the other \(k-1\) distinct primes is itself an actual rough divisor. Using the fact that all these primes are at least \(Y\), one has
\[
 v^r\le x/Y^{t-r(k-1)}.
\]
Put \(T=x^{1/r}Y^{k-1-t/r}\). If \(k=2\), there are \(O(T/\log T)\) possible \(v\) by prime counting; if \(k\ge3\), the [fixed-shift composite-divisor bound](factorial-composite-divisor-count.md) gives the same upper bound (with the rough exterior restriction for nonzero \(c\)). Multiplying by \(O(Y/\log Y)\) primes gives
\[
 D_Y\ll_c \frac{x^{1/r}Y^{k-t/r}}{\log Y\log T}.
\]
Feasible ranges have \(T\ge Y^{k-1}\). For polynomial-size \(Y\) the logarithms are therefore comparable to \(\log x\). The two bounds cross at
\[
 Y_*=x^{1/(t+3r/5)}(\log x)^{-6r/(5t+3r)}.
\]
The first increases and the second decreases geometrically on dyadic scales, because \(t>kr\); small, subpolynomial scales are power-smaller by the first bound. Their sum is the claimed distinct-value estimate.

A recursive log refinement is possible. Start with all occurrences of the minimum exponent \(r\), and restore the larger exponents in increasing order. After each restoration let \(\beta_j=(k_j+3/5)/(t_j+3r/5)\), with \(\beta_0=1/r\). Put \(\mu_0=1\). After restoring \(e\) to a smaller pattern with bound \(O(X^\beta/\log^\mu X)\), designate its prime \(p\asymp Y\). The rough remaining pattern at size \(X=x/Y^e\) gives a count
\[
 O\bigl(x^\beta Y^{1-e\beta}/[(\log Y)(\log X)^\mu]\bigr).
\]
Since \(e>r\) and \(e\) is maximal, \(e\beta>1\). Balance against the same contact bound \(Y^{k+3/5}/\log^{4/5}Y\). This proves the refined exponent
\[
 \mu_j=4/5+(\beta_j/\beta_{j-1})(\mu_{j-1}+1/5).
\]
The balancing scale is strictly interior between \(1\) and \(x^{1/e}\); the small and large endpoint bands have a power saving by the respective monotone bounds, so no endpoint logarithm is needed.

## 2. Row-incidence tail within a prime box

Fix a dyadic box of increasing distinct prime scales \(Y=Y_1\le\cdots\le Y_k\) with the exponent assignment fixed. Let \(D\le\prod_i\pi(2Y_i)\) be an upper bound for the number of possible supports in this box, and \(T_u\) the number of actual rough witness rows at a given \(u\). Every such row is below \(2Y\).

If \(T_u\ge s\), a positive fraction of the consecutive witness pairs have span \(h\ll Y/s\). Put \(H\asymp Y/s\), with bounded \(s\) treated trivially. For each actual pair \(n,n+h\), cancellation of the fixed unit \(c\) gives
\[
                       u\mid \prod_{i=1}^h(n+i)-1.
\]
The product minus one has at most \(h\) prime-factor occurrences exceeding \(n+h\), so after designating the smallest prime \(p\), at most \(O_k(H^{k-1})\) companion supports can occur per pair of \(p\)-contacts.

For a prime in the band let \(m_p(W)\) be the maximal occupancy of a unit target in a physical \(W\)-row window. The same [local exceptional-tail theorem](factorial-average-residue-multiplicity-resultants.md#consequences-for-prime-averaged-and-local-multiplicity) gives
\[
 \#\{p\asymp Y:m_p(W)\ge v\}\ll W^4/v^5
\]
for \(W\le2Y\), all \(v\) above an absolute constant (the log ratio in that theorem is bounded). Together with the trivial bound \(M\) for the number of band primes, layer integration gives
\[
 \sum_{p\asymp Y}m_p(W)^2\ll M+M^{3/5}W^{8/5}.
\]
Every short pair is counted by \(m_p(2Y)m_p(H+1)\); Cauchy and \(M\ll Y/\log Y\) therefore bound their total across the designated primes by
\[
 O\left(\frac{Y^{8/5}}{(\log Y)^{4/5}}
              +\frac{Y^{7/5}H^{4/5}}{(\log Y)^{3/5}}\right).
\]
Multiply by the companion-support count and divide by the \(\gg s\) short pairs per qualifying divisor. This yields the actual witness multiplicity tail
\[
 \#\{u:T_u\ge s\}\ll
 \frac{Y^{k+3/5}}{(\log Y)^{4/5}s^k}
 +\frac{Y^{k+6/5}}{(\log Y)^{3/5}s^{k+4/5}}.
\]
Both terms can be integrated against the trivial bound \(D\); summing over \(s\) proves
\[
 I_{\rm box}\ll D+A_1+A_2,
\]
where
\[
 A_1=\frac{Y^{(k+3/5)/k}D^{(k-1)/k}}{(\log Y)^{4/(5k)}},\qquad
 A_2=\frac{Y^{(k+6/5)/(k+4/5)}D^{(k-1/5)/(k+4/5)}}{(\log Y)^{3/(5k+4)}.
\]
The \(D\) term may be absorbed using the direct contact bound \(I_{\rm box}\ll C_0=Y^{k+3/5}/(\log Y)^{4/5}\): for \(D\le C_0\), \(A_1\ge D\); for \(D\ge C_0\), \(A_1\ge C_0\). Thus \(I_{\rm box}\ll\min(C_0,A_1+A_2)\).

For the single-square pattern \(t=k+1\), the dyadic maxima of both \(A_j\) occur strictly at the balanced scale \(Y_i\asymp x^{1/t}\). To verify this, put \(A_j=Y^{a_j}D^{d_j}\) ignoring log denominators and write \(\log Y_i=\log Y+\sum_{\ell=2}^i\Delta_\ell\), \(\Delta_\ell\ge0\). The coefficient-to-cost ratio of the common scale is \((a_j+k d_j)/t\), whereas for every proper suffix of primes it is at most \(d_j\). In both terms the former is strictly larger than \(d_j\); the constraints are \(\sum e_i\log Y_i\le\log x+O_k(1)\). Therefore deviations from balance and size slack are geometrically summable, with polynomially remote boxes power-smaller. At balance \(\log Y_i\asymp\log x\), \(D\ll x^{k/t}/(\log x)^k\). The power in \(A_2\) dominates \(A_1\) because
\[
 k+\frac{6/5}{k+4/5}>k+\frac{3/5}{k}\quad(k\ge2).
\]
This gives the displayed row–divisor incidence bound.

The estimates are about fixed multi-prime divisor patterns. In the singleton case \(k=1\), the underlying combinatorial integration and distinct-support multiplicity argument do not give a useful improvement for \(p^2\) itself. A generic row can have a squared prime with no small composite companion, so neither bound rules out a square cover of actual rows.
