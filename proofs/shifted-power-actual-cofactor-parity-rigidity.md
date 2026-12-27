# Generic actual cofactor parity rigidity for growing sparse binary recurrences

AI-assisted mathematical note, 27 December 2026. This is an unconditional **finite-window** restriction on the genuine digits of actual prime-power cofactors, including arbitrary high-complexity ordinary roots of polynomial height on density-one actual rows. It does not assume the Fourier frequencies are nonresonant, and it does not substitute a synthetic or random digit sequence. It forbids short sparse \(\mathbb F_2\)-linear descriptions, not unrestricted intricate singletons or the true square contacts themselves.

## 1. Statement

Fix \(c\ne0\), positive constants \(\kappa,B,\lambda,\eta\) with \(\kappa\le B\), and fixed positive integers \(u,E\). Work on \(X<n\le2X\). Consider at most \(u\) distinct genuine denominators \(D_i=p_i^{e_i}\mid2^n+c\) at odd primes, with
\[
 X^\kappa\le p_i\le X^B,\qquad 1\le e_i\le E,\qquad
                    \operatorname{ord}_{p_i}(2)\ge X^\lambda.
\]
The primes may coincide if the denominators are distinct. For large \(X\) write \(b^{(i)}_j\in\{0,1\}\) for the actual padded binary quotient digits of \((2^n+c)/D_i\), most significant first, indexed from zero (so the zeroth padded digit is the first bit of the corresponding fractional reciprocal word). Let \(J_0\) be any contiguous interval of integer indices of length \(t\ge X^\eta\).

Select \(s\ge1\) taps \((i_\nu,\ell_\nu)\) with all positions \(j+\ell_\nu\) admissible in the specified padded quotient, for all \(j\in J_0\). If two taps use the same denominator, require
\[
                   2^{\ell_\nu}\not\equiv\pm2^{\ell_\mu}\pmod {D_{i_\nu}}
                                         \quad(\nu\ne\mu).
\]
There is a constant \(C_0>0\), depending only on the fixed parameters, such that for large \(X\), uniformly in all these taps, rows, moduli and windows,
\[
  1\le s\le C_0\frac{\log X}{\log\log X}
  \quad\Longrightarrow\quad
 \left|\frac1t\sum_{j\in J_0}
       (-1)^{\sum_{\nu=1}^s b^{(i_\nu)}_{j+\ell_\nu}}\right|
                            \le 1-\frac{1}{64s^3}.            \tag{1}
\]
In particular every such parity sum takes both values 0 and 1, each on at least \(t/(128s^3)\) positions. The corresponding assertion holds on unpadded strings by translating offsets.

For odd \(s\) only, a separate argument gives the stronger bound \(o(1)\) in place of the right side of (1) whenever \(s\le C_1\log X/\log\log\log X\), for sufficiently small fixed \(C_1>0\); that odd-tap argument does not require the pairwise sign/equality exclusion.

These statements compare actual finite windows, not complete periods. The exponents \(e_i\) affect the uniformity constants but need not be one.

## 2. A universal parity gap on a connected torus

Let \(H\) be a connected compact torus, and let \(\chi_1,\ldots,\chi_s:H\longrightarrow\mathbb R/\mathbb Z\) be nonzero integer characters, distinct up to sign. Put \(f(x)=1\) for \(0\le\{x\}<1/2\), and \(-1\) otherwise, and \(G(x)=\prod_{\nu=1}^s f(\chi_\nu(x))\). Then normalized Haar measure satisfies
\[
                         \left|\int_H G\right|
                                      \le1-\frac1{32s^3}.     \tag{2}
\]
Here characters may have arbitrarily large coefficients and arbitrary higher linear relations. The bound is independent of both those coefficients and the torus dimension.

To prove this identify \(H\) with \(\mathbb R^r/\mathbb Z^r\) and its characters with integer vectors. Choose a real direction \(v\) on which none of the characters vanishes; choose one \(\chi_*\) maximizing \(|\chi_\nu(v)|\). In its rational direction write \(\chi_*=m\psi\), where \(m\ge1\) and \(\psi\) is a primitive integer character, changing its sign if necessary. Every other character in this rational direction is \(m_i\psi\) with \(0<|m_i|<m\), by the maximal choice and exclusion of equal or negative characters.

Set \(\varepsilon=1/(16s^2)\), and translate by the torus vector \(z=\varepsilon v/|\chi_*(v)|\). Every character changes by a real increment of absolute value at most \(\varepsilon\); \(\psi(z)=\pm\varepsilon/m\).

The discontinuities of \(f(m\psi)\) occur at \(\psi=k/(2m)\), \(k\bmod 2m\). For a smaller parallel character, exact coincidence at such a point is equivalent to \(q_i=m/\gcd(m,|m_i|)\) dividing \(k\); \(q_i\ge2\). Choose one prime divisor of each \(q_i\). These primes all divide \(m\), and the fraction of grid points avoiding divisibility by every selected prime is at least
\[
                  \prod_{j=1}^{r_0}(1-1/\ell_j)\ge\frac1{r_0+1}\ge\frac1s
\]
where \(\ell_1<\cdots<\ell_{r_0}\) are the distinct selected primes, using \(\ell_j\ge j+1\). Remove also the points with \(0<\|k|m_i|/m\|\le2\varepsilon\) for any smaller character. For each \(i\), the residues are uniform on the \(q_i\)-grid, so the removed nonzero proportion is at most \(4\varepsilon\). The remaining fraction of all \(2m\) boundaries is at least \(1/s-4\varepsilon(s-1)\ge1/(2s)\). Their distance from every smaller parallel discontinuity is \(>\varepsilon/m\): it is \(\|k|m_i|/m\|/(2|m_i|)\).

Take the intervals of \(\psi(x)\) of length \(\varepsilon/m\) immediately preceding each such isolated boundary in the direction of the translation. They are disjoint and have total Haar measure at least \(\varepsilon/s\), since \(\psi\) is uniform. Throughout these intervals, away from measure-zero endpoints, \(f(\chi_*)\) flips and no smaller parallel factor flips. A nonparallel character is jointly uniform with \(\psi\), because the two-dimensional torus map has full rank and is surjective. Thus conditional on these intervals its probability of flipping is \(2|\chi_i(z)|\le2\varepsilon\). The union bound shows that the product flips on a subset of measure at least
\[
             (\varepsilon/s)(1-2(s-1)\varepsilon)
                              \ge \varepsilon/(2s)=1/(32s^3).
\]
Finally translation preserves Haar law, and \(\Pr(G(x+z)\ne G(x))\le2\min(\Pr(G=1),\Pr(G=-1))=1-|\int G|\). This proves (2). The argument also covers \(s=1\).

## 3. Exact small-frequency comparison to a saturated torus

Let \(Q\) be the lcm of the denominators used by the taps, and put
\[
  x_{\nu,j}=\{2^{j+\ell_\nu}/D_{i_\nu}\},\qquad
  u_\nu=(Q/D_{i_\nu})2^{\ell_\nu}\pmod Q .
\]
Negative exponents are interpreted as modular inverses, which give the same actual digit values at the admissible positions. For an integer vector \(a\in\mathbb Z^s\), its empirical Fourier coefficient is the average of \(e_Q(2^j\sum_\nu a_\nu u_\nu)\). If \(\sum a_\nu u_\nu\equiv0\bmod Q\) this coefficient is exactly 1. Otherwise reduce the fraction to its nontrivial conductor \(Q'\mid Q\). It lies between \(X^\kappa\) and \(X^{BEu}\), its number of prime factors with multiplicity is bounded by \(Eu\), every prime factor is at least \(X^\kappa\), and the order of 2 modulo each such prime is at least \(X^\lambda\). Thus uniformly in **all** the nonzero frequencies after reduction,
\[
          \left|\frac1t\sum_{j\in J_0}e_Q(2^j\sum_\nu a_\nu u_\nu)\right|
                                \ll X^{-\delta}              \tag{3}
\]
for some fixed \(\delta>0\).

The input is [Bourgain--Chang, C. R. Acad. Sci. Paris 339 (2004), 463--466, Theorem 2.5](https://www.numdam.org/item/10.1016/j.crma.2004.08.007.pdf#page=4), for bounded total prime exponents, prime factors larger than a fixed power of the conductor, and multiplicative orders and interval length exceeding fixed powers of the conductor. Those conditions hold by choosing the exponent below \(\min(\lambda,\eta)/(2BEu)\) and the prime largeness parameter below \(\kappa/(2BEu)\). For prime conductor use the corresponding prime-modulus result of [Bourgain, C. R. Acad. Sci. Paris 339 (2004), 321--325, Theorem 3.2](https://www.numdam.org/item/10.1016/j.crma.2004.06.013.pdf#page=5), also recorded in the previous local digit-normality proof. Translating an interval only multiplies its reduced numerator by a unit. In particular \(\delta\) and the implicit constant do **not** depend on the number \(s\) of taps, as the reduced conductors always have at most \(u\) distinct prime factors and depth bounded by \(E\).

Fix an integer cutoff \(M\ge2\) (specified below). Take a maximal linearly independent collection of integer vectors of supremum size \(\le M\) satisfying the exact resonance \(\sum_\nu a_\nu u_\nu=0\bmod Q\). Let \(\Lambda\) be their rational span intersected with \(\mathbb Z^s\). It is a saturated lattice. If its rank is \(r_1>0\), choose a nonsingular \(r_1\times r_1\) coordinate minor of the independent vectors. Its nonzero integer determinant \(\Delta\) satisfies \(|\Delta|\le(\sqrt{s}M)^s\) by Hadamard; Cramer's rule on these coordinates shows that \(\Delta a\) is an integer combination of the selected resonance vectors for every \(a\in\Lambda\). (Rank zero is immediate.) Therefore if
\[
                                 (\sqrt{s}M)^s<X^\kappa,       \tag{4}
\]
then \(\Delta\) is a unit modulo \(Q\) and **every** vector of \(\Lambda\) is a genuine resonance. Conversely all genuine resonances within the chosen box belong to \(\Lambda\) by maximal independence. No unbounded coefficient or volume assertion is needed to pass to the saturated lattice.

Let \(H\subset\mathbb T^s\) be its annihilator. Saturation means \(H\) is connected (the quotient of \(\mathbb Z^s\) by \(\Lambda\) is torsion-free); its Haar Fourier coefficients are 1 on \(\Lambda\), zero outside. Thus (3) gives exact small-frequency comparison with this Haar measure. The coordinate characters of \(H\) are nonzero because each \(u_\nu/Q\) is a unit numerator over a nontrivial denominator. They are pairwise unequal up to sign: a relation \(e_\nu\pm e_\mu\in\Lambda\) would be a true equality up to sign of the reduced fractions \(2^{\ell_\nu}/D_{i_\nu}\) and \(2^{\ell_\mu}/D_{i_\mu}\) modulo 1. Their reduced denominators would be equal, contrary either to distinct denominators or the imposed sign/equality-period condition. Hence the universal gap (2) applies to this exact comparison torus. This step is what permits higher resonances, even many dependent ones, rather than silently assuming joint Haar uniformity on the full torus.

## 4. Finite-window comparison at growing tap counts

Let \(f_M\) be the Fejér convolution of \(f\) at degree \(M\). Its absolute value is at most 1, and its Fourier coefficient 1-norm is \(O(1+\log M)\) (the nonzero Fourier coefficients of \(f\) are \(2/(\pi i k)\) at odd \(k\)). At circular distance at least \(M^{-1/2}\) from the two discontinuities of \(f\), one has \(|f-f_M|\ll M^{-1/2}\) by the usual Fejér tail estimate; everywhere the difference is at most 2.

Each empirical coordinate has one-dimensional discrepancy \(O(M^{-1}+X^{-\delta}(1+\log M))\) by (3) and Erdős--Turán, since \(M<X^\kappa\) under (4) and no nonzero one-coordinate frequency up to \(M\) is a resonance. Its comparison marginal is exactly Haar. Consequently replacing the product of the \(s\) signs by the product of their Fejér convolutions in either average costs
\[
                O(s(M^{-1/2}+X^{-\delta/2})),
\]
absorbing the harmonic logarithm for sufficiently large \(X\). The telescoping product difference uses only that both sets of factors have absolute value \(\le1\). The resulting comparison of the two smoothed averages costs \(O(X^{-\delta}(C(1+\log M))^s)\) using (3)--(4). In total
\[
 \left|\frac1t\sum_{j\in J_0}\prod_\nu f(x_{\nu,j})
                    -\int_H \prod_\nu f(x_\nu)\,d\mu_H\right|
 \ll s(M^{-1/2}+X^{-\delta/2})
                       + X^{-\delta}(C(1+\log M))^s.          \tag{6}
\]
All constants before the explicit factors in \(s\) are absolute or fixed-parameter constants.

For sufficiently small fixed \(\alpha>0\), say \(\alpha<\kappa/8\), choose \(M=\lfloor X^{\alpha/s}\rfloor\). For \(1\le s\le C_0\log X/\log\log X\), choose \(C_0>0\) smaller than \(\alpha/32,\kappa/16,\delta/16\). Then \(M\ge\tfrac12(\log X)^{32}\), \((\sqrt{s}M)^s\le X^{\alpha+C_0/2+o(1)}<X^\kappa\), and the right side of (6) is \(o(s^{-3})\) uniformly: the first term uses \(s=O(\log X)\), and the Fourier product is at most \(X^{2C_0}\) for large \(X\) before the factor \(X^{-\delta}\). Thus (2) gives the asserted \(1/(64s^3)\) gap, allowing another negligible error below.

The actual quotient digit strings agree with the fractional digits of \(1/D_i\) through their padded prefix of length \(n-C_c\), \(C_c=\lceil\log_2(|c|+1)\rceil+1\): the perturbation in evaluating a prefix short of the end is \(c/(D_i2^{n-\ell})\) of magnitude \(<1/D_i\), which cannot change the integer part of \(2^\ell/D_i\) (its residue is a nonzero integer). With the zero-based convention, the \(j+\ell_\nu\)-th bit of the reciprocal fractional expansion is exactly the *next* fractional bit of \(\{2^{j+\ell_\nu}/D_{i_\nu}\}\). Thus \(f(x_{\nu,j})=(-1)^{b^{(i_\nu)}_{j+\ell_\nu}}\) except at the at most \(C_c\) final digits of each tap. For each tap at most \(C_c\) starts of the contiguous index interval are affected; the total normalized product error is \(O_c(s/t)=o(s^{-3})\). This proves (1) for actual digits throughout the admissible windows, not just reciprocal words.

### Odd-tap improvement

When \(s\) is odd, instead compare directly to the complete uniform additive parameter \(j'\bmod Q\) with coordinates \(j'u_\nu/Q\bmod1\). Its Fourier coefficients match the exact resonance indicator for every frequency, so no saturation is needed. Inversion \(j'\mapsto-j'\) negates the sign product except when at least one coordinate is zero; the exceptional fraction is at most \(\sum_\nu1/D_{i_\nu}\ll s X^{-\kappa}\). The complete sign correlation is therefore \(O(sX^{-\kappa})\), regardless of pairwise character coincidences. Its one-dimensional marginals are uniform grids of mesh \(1/D_{i_\nu}\); the Fejér marginal estimate just used applies to them with an additional \(O(1/D_{i_\nu})\) in the exceptional fraction. Choose \(M=\lfloor(\log X)^{12}\rfloor\). For a sufficiently small constant \(C_1>0\), \(s\le C_1\log X/\log\log\log X\) makes the corresponding comparison error \(o(1)\), since each Fourier factor has norm \(O(\log\log X)\). The same actual terminal-digit error is negligible. This proves the stronger odd-tap statement.

## 5. Actual finite-field rank and sparse cyclotomic multiples

For this density-one specialization assume also that \(|c|\) is not a power of 2, so that \(2\) and \(|c|\) are multiplicatively independent. The conditional on order theorem (1) itself required no such assumption, and holds for every fixed \(c\ne0\) under its stated actual-contact and order hypotheses. On a dyad \(X<n\le2X\), fix a bound \(p\le X^B\) for actual ordinary owners \(p>X\). Outside \(O_c(X^{1-3\epsilon/2}/\log X)\) rows, every such owner has \(\operatorname{ord}_p2>X^{2/3-\epsilon}\), for any fixed small \(\epsilon>0\). Indeed the elementary rank-two box of independent rational products \(2^u(-c)^v\), as in [the Mahler-saturated rank proof](shifted-power-mahler-saturated-local-rank.md), gives \(O(Z^{3/2}/\log X)\) distinct actual-support primes of order \(\le Z\); every ordinary prime has period \(p d_p>X\) and contributes at most one row. Thus (1) applies with a fixed positive order exponent on these same rows, without a restriction on the actual wild phase. For their square moduli actual tap indices within the row differ by \(<n\ll X\), while the ordinary lifted order \(p d_p\gg X^{5/3-\epsilon}\) is more than twice that length. Distinct taps in one quotient automatically satisfy the sign/equality exclusion. The statement also permits a fixed number of distinct actual ordinary square owners on one row, with taps spread arbitrarily over their quotients.

Let \(s_0=\lfloor C_0\log X/\log\log X\rfloor\). For any matrix over \(\mathbb F_2\) whose \(t\ge X^\eta\) rows are these consecutive positions and whose \(J\) columns are distinct admissible taps satisfying the pair condition, (1) says that there is no nonzero kernel vector of weight \(\le s_0\); it even excludes affine relations of those weights. If \(J\le s_0\) this gives full column rank. Otherwise the elementary binary sphere-packing bound on its kernel code gives
\[
             \operatorname{rank}_{\mathbb F_2}
               \ \ge\ \log_2\sum_{i=0}^{\lfloor s_0/2\rfloor}\binom Ji .
                                                               \tag{7}
\]
Indeed balls of radius \(\lfloor s_0/2\rfloor\) about its distinct kernel vectors are disjoint, all inside the \(2^J\) vectors of length \(J\). For \(J\ge X^\nu\) with fixed \(\nu>0\), (7) is \(\gg_{\nu}(\log X)^2/\log\log X\) by the usual binomial lower bound. This is a genuinely finite-window linear complexity restriction over \(\mathbb F_2\), including local Hankel matrices and matrices with columns from distinct actual quotients; it is not a bound only on complete-period complexity.

There is a further restriction on the remaining cyclotomic recurrence of a low rational-Hankel-rank cofactor block from the cited Mahler proof. Suppose its stable monic integral characteristic \(Q(T)=\prod_m\Phi_m(T)^{b_m}\) has degree \(r\), with binary matching length \(W\ge X^\nu\) for fixed \(\nu>0\) and low rank \(r\ll W(1+\log\log(3W))^3/(\log(3W))^4\). Reduce the recurrence coefficients modulo 2. Every nonzero polynomial multiple of its reduction with degree \(\le W-X^{\nu/2}\) must have more than \(s_0\) nonzero terms, since otherwise it supplies an exact prohibited parity recurrence on a contiguous matching interval of length at least \(X^{\nu/2}\) (take the constants for that window exponent).

In particular use the integral polynomial \(P(T)=\prod_m(T^m-1)^{b_m}\), which is a multiple of \(Q\). Its degree is \(\sum_m m b_m\ll r(1+\log\log(3r))=o(W)\) by the elementary inverse-totient bound as in the earlier cyclotomic proof. In characteristic 2 its number of terms is at most \(2^{\sum_m\mathrm{popcount}_2(b_m)}\), by the binary-expansion identity \((1+T^m)^b=\prod_{j:\,b_j=1}(1+T^{m2^j})\); cancellations only reduce support. Thus an actual low-rank cyclotomic branch at these ordinary owners must satisfy
\[
                    \sum_m\mathrm{popcount}_2(b_m)
                      \ge \log_2\log X-\log_2\log\log X-O(1). \tag{8}
\]
It is the sum of **binary population counts of multiplicities**, not just their sum, and the restriction requires no upper bound on the common period of the cyclotomic indices. In particular a fixed number of indices with bounded binary population counts, even arbitrarily large powers-of-two repetitions, is excluded in this regime. More generally any sparse polynomial multiple modulo 2 within the degree budget is excluded.

For example the exact cyclotomic period after reduction modulo 2 also gives a necessary period lower bound. Write each index as \(2^a m\) with \(m\) odd. Its reduction is \(\Phi_m(T)^{\rho_a}\), where \(\rho_0=\rho_1=1\), \(\rho_a=2^{a-1}\) for \(a\ge2\). This follows by the standard identities \(\Phi_{2m}(T)=\pm\Phi_m(-T)\) for odd \(m\) and substitution \(T^{2^{a-1}}\) for higher powers. Distinct odd indices have disjoint root sets in characteristic 2, and their factors are squarefree, as seen from \(T^m-1\) for odd \(m\). Put \(b'_m=\sum_{a\ge0}\rho_a b_{2^am}\), \(L_{\rm odd}=\operatorname{lcm}\{m:b'_m>0\}\), and \(L_2=L_{\rm odd}2^{\lceil\log_2(\max_m b'_m)\rceil}\). Then the reduction of \(Q\) divides \(T^{L_2}-1\), a two-tap annihilator. Consequently \(L_2>W-X^{\nu/2}\) in the same regime. This is not a claim that the full cofactor has this period, only a restriction on its low-rank stable annihilator.

All density-one assertions here have the same elementary small-tame-order deletion \(o(X/\log X)\), hence can be imposed on the previously constructed actual CRT-void rows of mass \(X(\log X)^{-o(1)}\), without extra hypotheses. The method provides finite-window parity and linear complexity restrictions on true ordinary square owners, but leaves unrestricted high-complexity singleton behavior and fixed-shift squarefree infinitude open.

## Exact finite consistency checks

The one-dimensional geometry of §2 was checked using exact rational interval integration for every nonempty subset of \(\{1,\ldots,12\}\) of size at most six (2,509 character sets, taking positive distinct multiples of one primitive character). The breakpoints are rational with denominator dividing a finite common grid, so both the entire sign-product integral and the measure of its flips under the translation of §2 can be evaluated by summing rational interval lengths; no floating quadrature was used. All 2,509 passed the exact lower bounds of (2). For example at \(s=2\) the smallest observed gap from unit correlation was \(2/3\) for multipliers \(1,3\); at \(s=4\) it was \(1/3\) for \(1,2,3,4\); at \(s=6\) it was \(2/5\) for \(1,2,4,5,8,10\). These are small consistency checks, not used as the general torus bound.

For an actual fixed \(+3\) square owner \(p=937,n=395\), the integer identity \(937^2\mid2^{395}+3\) was verified and the real padded binary quotient was computed exactly. On the tap menu
\[
                 \{0,1,2,3,5,7,11,31,117,118,234,235,300\},
\]
all 4,095 nonempty tap sets of size at most six were tested throughout their valid canonical-prefix starting positions. None had an interval of 64 consecutive starts with constant parity. The largest observed constant runs by tap count \(1,\dots,6\) were respectively \(19,18,20,19,17,16\). In particular the menu contains lags of the actual tame order \(117\) and its multiples, where nontrivial wild resonances must be permitted. This finite experiment is not an assertion that the asymptotic quantitative constants already apply at this small prime.

### Stronger cyclotomic diversity by rounding multiplicities to powers of two

In the actual low-rank cyclotomic setting of §5, the binary-popcount condition (8) admits a sharper index-diversity form, valid for arbitrary growing multiplicities. For each distinct index \(m\) with \(b_m>0\), round its multiplicity up to \(B_m=2^{\lceil\log_2 b_m\rceil}\le2b_m\). In characteristic 2 the binomial
\[
                        T^{mB_m}-1=(T^m-1)^{B_m}
\]
is a multiple of \(\Phi_m^{b_m}\) modulo 2 (without requiring the reductions of the different original indices to be disjoint). The product over the distinct indices is therefore a multiple of the full reduction of \(Q\): indeed before reduction the product \(\prod (T^m-1)^{B_m}\) is divisible by \(Q\) in \(\mathbb Z[T]\), allocating each original factor separately. Its degree is at most \(2\sum m b_m=o(W)\) and its support size is at most \(2^v\), where \(v\) is the number of distinct original indices, no matter how large their multiplicities. Consequently
\[
                   v\ge \log_2\log X-\log_2\log\log X-O(1).  \tag{9}
\]
In particular any bounded list of original cyclotomic indices, even with arbitrary multiplicities, is excluded in this low-rank regime.

More intrinsically merge the indices with the same odd part as in the period discussion after (8), with actual exponent \(b'_m\) in characteristic 2 for each odd \(m\). Associate the adjusted period \(L_m=m\,2^{\lceil\log_2 b'_m\rceil}\). The factor \(\Phi_m^{b'_m}\) divides the single binomial \(T^{L_m}-1\) over \(\mathbb F_2\), and these factors for distinct odd \(m\)'s are relatively prime. Thus if \(L_m\mid L_{m'}\) we can omit the former binomial: the latter already covers the full needed multiplicity at order \(m\). Keep one representative of each divisibility-maximal adjusted period and form the product of their binomials. It is still a multiple of \(Q\bmod2\), and its degree is at most
\[
        \sum_m L_m\le2\sum_m m b'_m
                         \le2\sum_{\ell}\ell b_\ell=o(W),
\]
where the last inequality uses the factors \(\rho_a\le2^a\) from the odd-part reduction. Therefore the number of divisibility-maximal adjusted periods itself must obey (9). More generally whenever a list of \(v'\) positive integers covers every \(L_m\) by divisibility and has total sum at most \(W-X^{\nu/2}\), the corresponding product of \(v'\) binomials is a prohibited sparse annihilator unless \(2^{v'}>s_0\). This is an exact sparse-cover capacity, including lcm grouping of several adjusted periods when the degree budget permits. It does not estimate the frequency of cyclotomic characteristics of large index diversity.

### Any integral recurrence: irreducible-factor order and degree diversity modulo 2

The sparse-cover obstruction does not in fact require a cyclotomic characteristic. Keep the actual ordinary-owner and window assumptions of §5, with matching length \(W\ge X^\nu\), the constant \(s_0\) chosen for window exponent \(\nu/2\), and suppose any monic integral characteristic \(Q\) of degree \(r<W\) annihilates the matching binary block on all consecutive valid windows. In characteristic 2 write
\[
  \overline Q(T)=T^a\prod_i F_i(T)^{b_i},
\]
where the \(F_i\) are distinct monic irreducibles other than \(T\), and put \(d_i=\deg F_i\). For each \(i\), let \(m_i\) be the odd multiplicative order of any root of \(F_i\) in \(\mathbb F_{2^{d_i}}\). All its roots have the same order, which divides \(2^{d_i}-1\). As the odd-order binomial is squarefree, with \(B_i=2^{\lceil\log_2 b_i\rceil}\) the factor \(F_i^{b_i}\) divides \(T^{m_iB_i}-1\) over \(\mathbb F_2\).

Keep the divisibility-maximal adjusted periods \(L_i=m_iB_i\), removing duplicate periods, and let their number be \(v\). The product of their binomials times \(T^a\) is a nonzero multiple of \(\overline Q\): each omitted period divides some retained period, and the distinct irreducible factors \(F_i\) are coprime. This polynomial has degree at most \(a+\sum_i L_i\le a+2\sum_i b_im_i\), and at most \(2^v\) terms. Thus whenever the first (or the weaker second) degree bound is at most \(W-X^{\nu/2}\), one has \(2^v>s_0\). The exact same conclusion applies to any other list of \(v\) covering periods whose sum plus \(a\) is at most \(W-X^{\nu/2}\). The transient factor \(T^a\) costs degree but does not increase support.

There is a useful unconditional cover by the degrees themselves. For every degree \(d\) present, let \(E_d=\max_{i:d_i=d}b_i\) and use a single binomial of period
\[
                  (2^d-1)2^{\lceil\log_2 E_d\rceil}.
\]
It covers all factors of that degree with their required multiplicities. If \(u\) is the number of distinct nonzero degrees and \(D=\max_i d_i\), the product with \(T^a\) has support at most \(2^u\le2^D\) and degree at most
\[
 a+2\sum_d (2^d-1)E_d
 \ \le\ a+2\frac{2^D-1}{D}(r-a).                 \tag{10}
\]
Here \(\sum_d dE_d\le\sum_i d_i b_i=r-a\), and \((2^d-1)/d\) is increasing in positive integers (its successive numerator difference after cross multiplication is \(2^d(d-1)+1>0\)). The case of no nonzero degrees, i.e. \(\overline Q=T^a\), is excluded whenever \(a\le W-X^{\nu/2}\), by the one-tap relation.

In particular in the low-rank scale
\[
              r\ll W\frac{(1+\log\log(3W))^3}{(\log(3W))^4}
\]
of the stable characteristic earlier in §5 (but with no condition here on its complex roots), the reduction modulo 2 must contain an irreducible factor of degree
\[
                 D > \lfloor\log_2 s_0\rfloor
                   =\log_2\log X-\log_2\log\log X-O(1).
                                                               \tag{11}
\]
Indeed otherwise (10) is \(O(r\log X/\log\log X)=o(W)\), using \(X^\nu\le W\le2X+O_c(1)\), while \(2^D\le s_0\); the product would be a prohibited sparse recurrence. More generally if (10) fits the window budget then the number \(u\) of distinct degrees itself must satisfy \(2^u>s_0\). This necessary finite-field spectrum restriction works also for noncyclotomic integral characteristics and repeated factors. It does not exclude characteristics with large irreducible degrees or unrestricted actual singleton square divisors.

### Polynomial-size parity rank on the actual ordinary tame grid

The fixed-dimensional torus proof has a stronger application to a large special family of taps. Keep a fixed nonzero shift \(c\), an actual ordinary prime-square divisor \(p^2\mid 2^n+c\), \(X<n\le2X\), \(X^\kappa\le p\le X^B\) and \(d=\operatorname{ord}_p2\ge X^\lambda\) for fixed positive exponents. Here ordinary means \(v_p(2^d-1)=1\), and we write \(\beta=(2^d-1)/p\bmod p\ne0\). Work with the canonical actual binary prefix of §1, before its bounded final correction. Fix \(\eta>0\). There exists a fixed \(\gamma>0\) such that, for all sufficiently large \(X\), for every integer \(1\le L\le X^\gamma\), every nonempty subset \(S\subseteq\{0,1,\ldots,L\}\), and every contiguous interval \(J\) of at least \(X^\eta\) nonnegative starting positions for which all needed bits \(i+jd\) with \(i\in J,\ j\in S\) fit the canonical prefix, the parity of those bits is nonconstant on \(J\). In fact with \(s=|S|\) the absolute average sign is at most \(1-1/(64s^3)\).

This improves the logarithmic tap budget of (1) on the ordinary tame-step grid to a polynomial budget. In particular, whenever the entire grid \(0,\ldots,L\) fits with these starting positions, its binary tap matrix on \(J\) has full column rank \(L+1\). The same statement holds after a common nonnegative bit-position offset, incorporated in the consecutive starting interval. The actual prefix length matters: to use all \(L+1\) columns on an interval of \(t\) starts inside a word of length \(W\), one needs \(t+Ld\le W\). No assertion is made about polynomial-size grids when \(d\) is so large that they do not fit.

**Proof.** The binomial identity \(2^{jd}\equiv1+j\beta p\pmod {p^2}\) is exact for each nonnegative \(j\). With \(f\) the half-interval sign function of §1, put
\[
 x_i=\{2^i/p^2\},\quad y_i=\{\beta 2^i/p\},\quad
 G(x,y)=\prod_{j\in S}f(x+jy).
\]
Then the actual sign product at each valid start is exactly \(G(x_i,y_i)\). The characters \((1,j)\) are nonzero and pairwise distinct up to sign. Hence on the connected Haar two-torus the geometric estimate (2) of §2 gives
\[
                      \left|\int G\right|\le1-1/(32s^3).
\]
Unlike for general tap configurations, this torus is fixed dimensional even if the number of taps grows polynomially.

The same Bourgain--Chang incomplete orbit estimate used in §3 supplies a fixed \(\delta>0\), depending only on \(\kappa,B,\lambda,\eta\), such that every nontrivial Fourier mode \(e(ax_i+by_i)\) with \(0<\max(|a|,|b|)\le M<p\) has normalized average over \(J\) of absolute value \(O(X^{-\delta})\). Indeed its coefficient modulo \(p^2\) is \(a+b\beta p\); if \(a\ne0\) then it is a unit modulo \(p\), whereas if \(a=0\), it is divisible by \(p\) but not \(p^2\). The reduced denominator is accordingly \(p^2\) or \(p\). All conditions of the prime-power Bourgain--Chang estimate remain uniform as in §3: its prime is a fixed power of the reduced modulus, the order of 2 is at least \(X^\lambda\), the interval length at least \(X^\eta\), and an arbitrary initial exponent is absorbed in the unit additive coefficient. The same bound separately holds for the one-dimensional marginal \(x_i+jy_i\), for all nonzero frequencies of absolute value at most \(M<p\): modulo \(p^2\) its coefficient is the frequency times \(1+j\beta p\), a unit. Decrease \(\delta\), if necessary, so \(0<\delta<\kappa\).

Let \(M=\lfloor X^{\delta/8}\rfloor\), \(h=M^{-1/2}\), and use normalized Fejér kernels of cutoff \(M\). Their mass at circle distances greater than \(h\) is \(O(1/(Mh))\). A union of at most two circle intervals of total length \(b\) therefore contains at most \(O(b+h+MX^{-\delta})\) empirical mass in any marginal \(x_i+jy_i\). To see this without an additional discrepancy theorem, enlarge the intervals by \(h\), convolve their indicator with the one-dimensional Fejér kernel, and note that the convolution at a point of the original intervals is at least \(1-O(1/(Mh))\). Its average is its Haar integral (the enlarged length \(\le b+4h\)) plus \(O(MX^{-\delta})\), by the Fourier bound and the fact that every convolution coefficient has absolute value at most 1. For large \(X\) the pointwise lower bound is at least \(1/2\). Intervals wrapping around the circle can equivalently be treated as circular arcs.

For a translation of each coordinate of distance at most \(h\), each sign \(f(x+jy)\) changes only when \(x+jy\) is within distance \((1+L)h\) of a half-interval boundary. For either empirical or Haar measure, the union bound over \(s\) signs gives \(O(s(1+L)h+sMX^{-\delta})\) for the empirical mismatch and the same or smaller Haar mismatch. Distances are circular; if an arc exceeds length one, the trivial bound still has the displayed form. Averaging these translations against the product Fejér kernel, and bounding the exceptional large translations by their tail mass, yields
\[
 \left|\mathbb E_J G-\mathbb E_J(G*K_M^{\otimes2})\right|
   \ll s(1+L)h+sMX^{-\delta}+\frac1{Mh}.
\]
The smoothed function has at most \((2M+1)^2\) Fourier modes, each coefficient bounded by 1. Its constant term is exactly \(\int G\). The above two-dimensional uniform Fourier estimate therefore bounds the difference between its empirical mean and Haar mean by \(O(M^2X^{-\delta})\). Combining,
\[
 \left|\mathbb E_J G-\int G\right|
 \ll s(1+L)X^{-\delta/16}
        +sX^{-7\delta/8}
        +X^{-\delta/16}
        +X^{-3\delta/4}.
\]
Constants are uniform for all \(S\) and \(L\). Choose \(\gamma=\delta/200\); since \(s\le L+1\), the error is \(o((L+1)^{-3})\). Thus the Haar gap above retains at least half its size for all allowed subsets, proving the parity statement. Full column rank follows because a nonzero binary kernel vector would impose constant zero parity on all starts (constant one also excluded).

A density-one specialization to the actual ordinary polynomial-height owners \(p>X\) on the fixed independent shifts \(|c|\) not a power of 2 follows by the same tame-order deletion as in §5. This is a local lower bound on the rank of tame-step decimated matrices at actual square owners, not a statement on the frequency of actual owners or full fixed-shift squarefreeness. In particular the higher-dimensional unrestricted tap parity bound (1) retains its original logarithmic budget.

As an exact small consistency check at the actual \(+3\) owner \(p=937,n=395\) above, the tame order is \(d=117\), \(\beta=191\), and the padded quotient differs from the canonical reciprocal prefix only at zero-based bit \(394\). For each \(L=1,2,3\), take every nonempty subset of the grid \(0,d,\ldots,Ld\) and every 24-position starting interval within the starts \(0\le i<395-Ld-5\). There are 1,921 such subset/interval pairs in total. No parity is constant on any of them; the largest run length observed among subsets for each \(L\) was 19. This check uses exact integer modular remainders, not floating approximations, and is not required for the asymptotic theorem.
