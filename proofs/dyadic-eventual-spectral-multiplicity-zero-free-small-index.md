# Nonabelian multiplicity zero-free gap and explicit severe-field count

This is an unconditional strengthening (with the same cited Ogarko arithmetic input) of the refined severe spectral obstruction. It does not use any recent uniform zero-free theorem. The key is the exact growing multiplicity of the nonabelian factor's zeros in the full Kummer Dedekind zeta. The classical Hecke zero-free region gives a comparable gap; here a direct elementary standard log-derivative zero-sum bound using growing Artin multiplicity gives a zero-free gap of order \(1/(\ell\log\ell)\), rather than the much smaller discriminant-scale \(1/(\ell^2\log\ell)\).

Let \(\ell\) be odd prime, \(K_\ell=\mathbb Q(\zeta_\ell,2^{1/\ell})\), \(F_\ell=\mathbb Q(\zeta_\ell)\), \(L_\ell\) the entire nonabelian Artin factor, with \(\zeta_{K_\ell}=\zeta_{F_\ell}L_\ell^{\ell-1}\) as before. Set \(\alpha_1=.49881,\beta_1=.501189\), and
\[
T_0(X)=\frac{\log X}{(\log\log X)^3}.
\]

**Theorem.** If a positive eventually-good dyadic shift exists, then for every sufficiently large \(X\), the lower bound
\[
\sum_{\substack{T_0(X)<\ell<(11X)^{\alpha_1}\\
\exists L_\ell(\beta+i\gamma)=0,\ \beta>\beta_1,\ .3/\log X<|\gamma|\le.46}}
\frac1\ell >2\cdot10^{-5}
\]
holds. Consequently there are \(\gg \log X/(\log\log X)^3\) distinct such fields in every one of these bands. In particular the field-intrinsic set
\[
E^\dagger=\{\ell:\exists L_\ell(\beta+i\gamma)=0,\quad
\beta>\beta_1,\quad
.03/(\ell(\log\ell)^3)<|\gamma|\le.46\}
\]
satisfies the actual counting lower bound
\[
\boxed{\displaystyle
\#\{\ell\le Y:\ell\in E^\dagger\}
\gg \frac{\log Y}{(\log\log Y)^3}}
\]
for every sufficiently large \(Y\). This is a stronger quantitative restriction than reciprocal divergence alone, without the additional constant-width zero-free input previously used for a logarithmic-density theorem.

## 1. Multiplicity yields an elementary zero-free gap

We use the standard Hadamard log-derivative identity for the completed Dedekind zeta function of a number field \(A\). For \(s=\sigma+it,\ 1<\sigma\le2\), with \(n_A=[A:\mathbb Q]\), its real-part form is
\[
\sum_{\rho}\Re\frac1{s-\rho}
=\frac12\log|\Delta_A|+\Re\left(\frac1s+\frac1{s-1}
+\frac{\Gamma_A'}{\Gamma_A}(s)+\frac{\zeta_A'}{\zeta_A}(s)\right).
\]
Here the sum ranges over nontrivial zeros with multiplicity and converges in the real-part formula; \(\Gamma_A\) is the usual archimedean gamma product including the fixed powers of \(2,\pi\). This identity follows directly by differentiating the Hadamard factorization of the entire completed function, using the functional-equation symmetry to cancel the real Hadamard constant; the same identity is the starting point of standard Dedekind zero-free proofs. Uniformly in \(1<\sigma\le2\), the archimedean term has real part \(O(n_A\log(|t|+3))\) by the usual digamma bound. Each zero term on the left is nonnegative because \(\Re\rho<1\).

At real \(s=\sigma=1+\delta\), \(0<\delta\le1\), this implies
\[
-\frac{\zeta_A'}{\zeta_A}(\sigma)
\ll\log|\Delta_A|+n_A+\frac1\delta,
\]
keeping the pole coefficient exactly \(1/\delta\), since the sum on the left is nonnegative. The Euler-product Dirichlet series of \(-\zeta_A'/\zeta_A\) has nonnegative coefficients, so for every real \(t\),
\[
\Re\frac{\zeta_A'}{\zeta_A}(\sigma+it)
\le -\frac{\zeta_A'}{\zeta_A}(\sigma).
\]
Substitution into the first identity gives the uniform estimate
\[
\sum_\rho\Re\frac1{\sigma+it-\rho}
\le H_A(t)+\frac2\delta,\qquad
H_A(t)=C_0(\log|\Delta_A|+n_A\log(|t|+3)+1)
\]
for a sufficiently large absolute constant \(C_0\). Increasing it if necessary ensures \(H_A(t)\ge n_A\).

Suppose \(L_\ell\) has a nontrivial zero \(\beta+i\gamma\), for \(\ell\ge5\). Its multiplicity in \(\zeta_{K_\ell}\) is at least \(m=\ell-1\), since the cyclotomic factor is holomorphic in the open critical strip and cannot cancel a zero. Taking \(A=K_\ell,t=\gamma,\delta=m/(4H_A(\gamma))\le1\), the corresponding \(m\) zero terms yield
\[
\frac{m}{\delta+1-\beta}\le H_A(\gamma)+\frac2\delta
=H_A(\gamma)(1+8/m)\le3H_A(\gamma).
\]
Rearranging proves
\[
1-\beta\ge\frac{m}{3H_A(\gamma)}-\frac{m}{4H_A(\gamma)}
=\frac{m}{12H_A(\gamma)}.
\]
The degree is \(\ell(\ell-1)\) and the logarithmic discriminant is \(O(\ell(\ell-1)\log\ell)\) by the explicit cyclotomic-radical discriminant bound. Hence for an absolute \(c_0>0\),
\[
1-\beta\ge
\frac{c_0}{\ell\log(\ell(|\gamma|+3))}
\qquad(\ell\ge5). \tag{1}
\]
No exceptional-zero exclusion or GRH is assumed, and (1) holds for real as well as nonreal zeros of this one nonabelian factor. It does not assert a fixed-width zero-free region.

## 2. All indices up to \(T_0(X)\) are negligible without the recent uniform zero-free input

Take a single fixed positive smooth log-Gaussian test \(\psi(t)=C_1e^{-(\log t)^2/4}\ge1\) on \([1,11]\), with entire Mellin transform \(C_1\sqrt{4\pi}e^{s^2}\). Use this fixed test for all \(\ell\le T_0(X)\); it has uniform Gaussian vertical decay and bounded peak. Subtract the explicit formulas for \(K_\ell\) and \(F_\ell\) and normalize by degree \(\ell(\ell-1)\), exactly as in the earlier nonabelian spectral proof. Pole terms cancel, zero multiplicities differ by \(\ell-1\), and each resulting normalized error is \(O(1+\log\ell)\), uniformly in this range. The standard unit-height zero count, with that Artin multiplicity cancellation, bounds the normalized zero-count factor by \(O(1+\log\ell+\log(|t|+3))\).

For \(\ell\le T_0(X)\) and \(|\gamma|\le(\log X)^2\), (1) gives
\[
(1-\beta)\log X\gg
\frac{\log X}{T_0(X)\log\log X}
=(\log\log X)^2 .
\]
Thus the total normalized nonabelian zero contribution per field at those heights is
\[
O\big(Xe^{-c_2(\log\log X)^2}(1+\log\ell)\big).
\]
The fixed Gaussian Mellin weight handles the unit-height sum, and the remaining heights above \((\log X)^2\) have superpolynomially decaying Gaussian tail, even using \(X^\beta\le X\). Both totals summed over all \(\ell\le T_0(X)\) are \(o(X)\). The finitely many fields with \(\ell<5\) need not be included because medium indices have fixed cutoff \(Z\ge5\).

The cyclotomic prime-ideal sum is bounded unconditionally with this fixed smooth weight, as in the preceding companion: degree-one \(p\equiv1\bmod\ell\) above \(\sqrt X\) cost \(O(X/\ell)\) before cyclotomic multiplicity by BT and dyadic-bin summation of the log-Gaussian; below \(\sqrt X\) use bounded peak and Chebyshev, giving \(O(\sqrt X)\); higher rational prime powers cost \(O(\sqrt X\log X)\), by the ordinary higher-power counting bound and smooth dyadic moments. The ramified prime \(\ell\) is absorbed in the small term. After normalization this is
\[
O\left(X/\ell^2+\sqrt X\log X/\ell\right).
\]
Summing for \(Z<\ell\le T_0(X)\) gives \(O(X/Z)+o(X)\). The normalized smoothed complete-split count is an upper bound for the log-weighted rational completely split primes in \((X,11X)\), because \(\psi\ge1\) there. We have thus shown their union over these small medium indices costs less than \(0.0001 X/\log X\) for sufficiently large fixed \(Z\) and every sufficiently large \(X\).

## 3. Local and global arithmetic conclusion

Use the refined ordinary-compatible bank \(>0.0015X/\log X\) and cutoff \(\alpha_1\) as before. For indices above \(T_0(X)\) the asymmetric signed explicit formula shows that fields without a nonreal severe zero \(\beta>\beta_1,\ .3/\log X<|\gamma|\le.46\) cover fewer than \(0.0002X/\log X\) for large fixed \(Z\). This is the previous direct moderate-population elimination with the smaller cutoff \(\alpha_1\), unchanged by restricting the index range.

Under eventual goodness every compatible ordinary prime must split in a medium field. Deleting the small-index and controlled fields leaves more than \(0.0012X/\log X\) requiring one of the indicated severe fields above \(T_0(X)\). Individual BT union cost \(50X/(\ell\log X)\) implies their reciprocal sum \(>2\cdot10^{-5}\). Since each reciprocal is at most \(1/T_0(X)\), there are more than \(2\cdot10^{-5} T_0(X)\) such distinct indices.

For all \(\ell>T_0(X)\) and large \(X\), \(\log\ell\ge(\log\log X)-3\log\log\log X>\frac12\log\log X\). Thus
\[
\log X<\ell(\log\log X)^3<8\ell(\log\ell)^3,
\quad
.3/\log X>.0375/(\ell(\log\ell)^3)>.03/(\ell(\log\ell)^3).
\]
Every retained field belongs to the field-intrinsic set \(E^\dagger\). Put \(Y=(11X)^{\alpha_1}\) and express \(T_0(X)\asymp \log Y/(\log\log Y)^3\); this proves the asserted counting lower bound for every large \(Y\).

The same reasoning with the separately named Cureton–Thorner 31/32 input and the previous positive-density theorem makes the lower cutoff \(X^{.0312}\), yielding a polynomial count \(\# E_*(Y)\gg Y^{.0312/.49881}\) in addition to the logarithmic-density assertion. This last polynomial-count version depends explicitly on that additional preprint theorem; the logarithmic-count theorem above does not.

The result gives stronger unavoidable growth of the exceptional nonreal inventory under the hypothetical good-shift premise. It does not independently prove scarcity contradicting that premise, nor address fixed-shift squarefree infinitude.


---

## Small-index cutoff with loglog-square denominator

The preceding multiplicity-gap theorem improves its field-count denominator from \((\log\log Y)^3\) to \((\log\log Y)^2\), at the cost of an unspecified absolute positive constant. This is a short optional refinement of that proof.

By the established gap for nonabelian zeros,
\[
1-\beta\ge c_0/(\ell\log(\ell(|\gamma|+3)))\qquad(\ell\ge5).
\]
For fixed sufficiently small absolute \(\kappa>0\) let
\[
T_1(X)=\kappa\log X/(\log\log X)^2 .
\]
If \(\ell\le T_1(X)\) and \(|\gamma|\le(\log X)^2\), then for all large \(X\), \(\log(\ell(|\gamma|+3))\le4\log\log X\). Hence
\[
(1-\beta)\log X\ge c_0\log\log X/(4\kappa).
\]
Choose \(\kappa\le c_0/16\) and \(\kappa\le1\). Then \(X^\beta\le X/(\log X)^4\). The fixed smooth zero-sum estimates in the preceding proof give per normalized field cost \(O(X(1+\log\ell)/(\log X)^4)\) plus negligible Gaussian high-height tail. Summing even over all \(\ell\le T_1(X)\le\log X\) gives \(o(X)\). The cyclotomic subtraction and pole/error bounds are unchanged.

Thus the entire local severe-field bank theorem remains true with \(T_1(X)\) replacing \(T_0(X)=\log X/(\log\log X)^3\). Under the hypothetical eventually-good shift, reciprocal mass \(>2\cdot10^{-5}\) above \(T_1(X)\) forces more than \(2\cdot10^{-5}T_1(X)\) distinct severe indices in each band. For every retained \(\ell\),
\[
\log X<\kappa^{-1}\ell(\log\log X)^2
<4\kappa^{-1}\ell(\log\ell)^2
\]
for large \(X\) (since \(\log\ell>\frac12\log\log X\)). The signed phase lower bound \(|\gamma|>.3/\log X\) therefore implies \(|\gamma|>.075\kappa/(\ell(\log\ell)^2)\). Set \(\eta=.07\kappa>0\).

With \(Y=(11X)^{.49881}\), the intrinsic index set carrying some nonreal zero
\[
\beta>.501189,\qquad
\eta/(\ell(\log\ell)^2)<|\gamma|\le.46
\]
has actual counting lower bound
\[
\#\{\ell\le Y:\ell\text{ in the intrinsic set}\}
\gg \frac{\log Y}{(\log\log Y)^2}
\]
for every sufficiently large \(Y\), under the hypothetical good-shift assumption. No additional analytic theorem is used. The gap order itself is also available from classical Hecke zero-free estimates, as noted in the preceding derivation; the conclusion applies it to the actual arithmetic-compatible split-prime bank.
