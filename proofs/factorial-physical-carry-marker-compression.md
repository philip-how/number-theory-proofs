# A nonzero short carry marker for actual factorial square contacts

*AI-assisted proof note related to [Erdős #1102](https://www.erdosproblems.com/1102). The marker is for a true first-power contact and remains indexed by the prime. This is an arithmetic compression, not an incidence bound or a proof of fixed-shift squarefree infinitude.*

Fix a nonzero integer \(c\). In every large dyadic block \(P<p\le2P\), outside \(o(P/\log P)\) primes, there is a common integer \(D=D(P,c)\), coprime to those primes, with \(\log D=O_c(\log P\log\log P)\), such that at every genuine tame contact \(n! \equiv-c\bmod p\), \(n<p\) and \(n\) sufficiently large, one can construct an integer \(A_{p,n,c}>0\) satisfying
\[
                 p^2\mid n!+c \ \Longleftrightarrow\ p\mid A_{p,n,c},
 \qquad          \log A_{p,n,c}\ll_c\log P\log\log P .
\]
The construction uses rational representatives for the **actual** tame factorial orbit, not freely perturbed Fermat digits. The common denominator order is optimal up to constants for this divisor-based lifting format on long physical orbits.

## 1. An exact identity for the physical row

Choose rational \(p\)-unit representatives \(x_j=a_j/b_j\) of \(j!\bmod p\), \(0\le j\le n\), with \(x_0=1\) and \(x_n=-c\). Put
\[
 w_j=\frac{j x_{j-1}-x_j}{p x_j}.
\]
The denominator of \(w_j\) divides \(b_{j-1}a_j\): upon clearing that denominator, its numerator before the division by \(p\) is an integer divisible by \(p\), by the tame recursion. Multiplying the exact ratios gives
\[
 \prod_{j=1}^n(1+p w_j)=\frac{n!}{-c}.
\]
Thus the square contact occurs exactly when \(\sum_j w_j=0\bmod p\). Changing lifts with fixed endpoints adds a telescoping difference to the carries modulo \(p\), so changing representatives cannot manufacture a hit.

## 2. A short prime alphabet with a uniform spectral gap

Write \(L=\log P\), \(N=\lfloor L^2\rfloor\), \(A=\pi(N)\), and \(K=\lceil 2L/\log N\rceil\). For a real parameter \(t\) write
\[
 S_\chi(t)=\sum_{\ell\le N,\ \ell\ {\rm prime}}\chi(\ell)\exp(2\pi i t\log\ell).
\]
The coefficients of its \(K\)-th power are supported up to \(N^K\), each has absolute value at most \(K!\) by prime factorization, and their sum of absolute values is at most \(A^K\). The [multiplicative large sieve](https://personal.science.psu.edu/rcv4/571s25/Vol1.pdf) therefore bounds the sum of the \(2K\)-th moments over primes \(P<p\le2P\) and their nonprincipal characters by \(O((P^2+N^K)K!A^K)\), uniformly in each fixed real \(t\). It follows that the number of primes with some \(|S_\chi(t)|>Ae^{-\eta}\), for fixed \(0<2\eta<1-\log2\), is at most
\[
 O((N/A)^K K!e^{2\eta K})
 \ \le\ \exp\left(L-(1-\log2-2\eta+o(1))L/\log L\right).
\]
The last estimate uses \(K\log N=2L+O(\log N)\), \(\log(N/A)=\log\log N+o(1)\), and Stirling's formula. Since \(S_\chi(t)/A\) is \(2\pi\log N\)-Lipschitz, take a grid of spacing a fixed small multiple of \(1/\log N\) on \([-T,T]\), \(T=\exp(\tau L/\log L)\), for a sufficiently small fixed \(\tau>0\). A union bound and interpolation give a fixed uniform spectral gap below one for all surviving primes, all their nonprincipal characters, and \(|t|\le T\).

There is a **single** subset \(U\) of \(M\asymp L\) of the short primes preserving a slightly weaker spectral gap \(\rho<1\) under this entire set of tests. To see this, sample \(C L\) primes with replacement with a large absolute constant \(C\). Hoeffding's inequality in the real and imaginary coordinates and a union bound over \(O(P^2 T\log N)\) constraints preserve the gap with probability \(1-o(1)\). The expected number of duplicate pairs is \(O(L^2/A)=O(\log L)\), so deleting duplicates costs \(o(L)\) with probability \(1-o(1)\). Interpolation gives the asserted gap for all \(t\) in the range. The choice of \(U\) is shared over the block.

## 3. Short squarefree ratios, localized in real size

Let \(R=\lceil C_1 L\rceil\) with \(C_1\) sufficiently large for the gap, choosing the earlier constant \(C\) much larger than \(C_1\). Let \(\mathcal B\) be the products of exactly \(R\) distinct primes from \(U\), and \(B=|\mathcal B|=\binom M R\). For \(|t|\le T\), \(\chi\ne1\), set \(E_R(\chi,t)=\sum_{u\in\mathcal B}\chi(u)e^{2\pi i t\log u}\). By the elementary symmetric polynomial coefficient formula, on the Cauchy circle \(|z|=R/M\),
\[
 |E_R(\chi,t)|/B
   \le \exp\bigl(-(1-\rho)R+O(R^2/M+\log R)\bigr)
   \le e^{-\delta R}
 \tag{3}
\]
for fixed \(\delta>0\). Indeed use \(\log|1+w|\le\Re w+O(|w|^2)\) in the generating product, and use Stirling for \(\binom M R\). Taking \(C\) sufficiently large makes the quadratic loss small.

Every nonzero residue modulo a good \(p\) is a ratio \(u/v\) with \(u,v\in\mathcal B\) and \(|\log(u/v)|\le\omega=\exp(-\tau L/(3\log L))\). For the real localization, convolve \(2J\) symmetric probability boxes on \([-\omega/(2J),\omega/(2J)]\) with \(J=\lceil C_2\log L\rceil\), obtaining a nonnegative function \(f\) supported on \([-\omega,\omega]\). Its Fourier transform is nonnegative, \(\int|\widehat f|\le J/\omega\), and the integral for \(|t|>T\) is \(O(P^{-3})\) for sufficiently large \(C_2\) by the sinc-power formula. For any residue \(r\), the weighted number of representations is
\[
 \frac1{p-1}\sum_{\chi\bmod p}\overline{\chi(r)}
                         \int\widehat f(t)\,|E_R(\chi,t)|^2\,dt .
\]
The principal part is \(\gg B^2/(pR\log N)\), by restricting to \(|t|\le1/(100R\log N)\), where the product phases are close to one and \(\widehat f\) is bounded below. By (3), the other parts total at most \(B^2(e^{-2\delta R}J/\omega+O(P^{-3}))\), negligible after choosing \(C_1\) large. Thus the weighted count is positive.

## 4. The resulting marker and its limit

Use those real-localized lifts at \(j<n\), with the prescribed terminal lift \(-c\). Set \(Q=\prod_{\ell\in U}\ell\), \(D=|c|Q^2\), and \(A_{p,n,c}=D\sum w_j\). All denominators divide \(D\), independently of the chosen good prime and row. From the real localization,
\[
 \frac{p A_{p,n,c}}D
  = \frac{n(n-1)}2-n-\frac nc+O_c(\omega n^2).
\]
This is positive for large \(n\) (uniformly for large \(P\)); its magnitude and \(\log D=O(L\log L)\) give the asserted height. The proof works simultaneously for any fixed finite nonzero shift menu by incorporating their absolute product in \(D\).

For optimality in the divisor-based format, if \(a_j,b_j\mid D\) then they give at most \(\tau(D)^2\) distinct residue states. The actual orbit \(F=\{j!\bmod p:0\le j\le n\}\) has \(|F|^2\ge n\) because \(F/F\) contains the \(n\) consecutive ratios \(j\). For \(n\ge\epsilon p\), the usual divisor bound \(\log\tau(D)\ll\log D/\log\log D\) therefore requires \(\log D\gg_\epsilon\log p\log\log p\) in this format.

The shared small-factor alphabet does not make the integer \(A_{p,n,c}\) independent of \(p\): both the actual orbit and its representatives still depend on \(p\). In particular the height bound cannot be summed as the size of a common marker over candidate primes. Establishing true cancellation or a common-prime constraint for these varying numerators remains open.
