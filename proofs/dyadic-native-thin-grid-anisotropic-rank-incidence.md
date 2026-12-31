# Anisotropic primitive grids and actual native target-order banks

This extends both the raw all-height and integrated log-harmonic private-grid incidence results from [comparable exponent ranges](dyadic-native-grid-integrated-rank-sieve-harmonic-scales.md) to genuinely thin actual grids. Under unweighted reciprocal-rank summability it forces private native primes with a large **target order**, and with an actual primitive target-power relation whose numerator-to-denominator ratio tends to zero at any fixed polynomial rate. It uses only the previous elementary one-variable sieve and an anisotropic shortest lattice vector chosen at the determinant scale; no global bank count, GRH or ABC.

Fix even \(a\ge2\), odd \(|b|>1\), \(\gcd(a,b)=1\), and \(S=\{p\text{ odd}:p\nmid ab,\ b\in\langle a\bmod p\rangle\}\). Write \(d_p=\operatorname{ord}_p(a)\), \(d_{b,p}=\operatorname{ord}_p(b)\), and assume finitely many primes \(E\subset S\) have unbounded individual \(p\)-adic contacts in \(a^n-b\). Each p∈S\E has native exact depth \(s_b(p)<s_a(p)\). Fix any real \(0<\theta\le1\). Let
\[
U=\lfloor T^\theta/3\rfloor,\qquad
\mathcal G_T^{(\theta)}=\{(n,r):1\le n\le U,\ T/2<r\le T,\ r\text{ prime}\}
\]
with the usual fixed E-stabilizing progressions. For sufficiently large T the pairs are primitive and the grid size is \(\asymp_{a,b,E,\theta}UT/\log T\). Its actual row integers are \(a^n-b^r\).

**Theorems.**
1. For every sufficiently large T and \(K\ge2\), either at least \(\eta UT/\log T\) distinct native primes p∈S\E hit actual grid rows and satisfy \(d_p>KUT\), or there is the explicit rank pressure
\[
 \sum_{\substack{p\in S\setminus E,\ \log p\le C_*T\\
 c_0(\log T)^{2/3}<d_p\le U}}\frac1{d_p}
 +K\sum_{\substack{p\in S\setminus E,\ \log p\le C_*T\\
 U<d_p\le KUT}}\frac{\log(2d_p)}{d_p}
 \ge\eta
\tag{1}
\]
for fixed positive \(c_0,\eta,C_*\) depending on a,b,E,\theta, uniform in K. In particular, under convergence of \(\sum \log(2d_p)/d_p\), choose \(K(T)\to\infty\); almost every actual thin grid row has a distinct native p with \(d_p>K(T)UT\), on every large T.
2. For dyadic \(T=2^J\), under the weaker unweighted rank convergence \(\sum_{p\in S\setminus E}1/d_p<\infty\), there is \(K_J\to\infty\) such that almost every actual thin grid row has such a distinct private native p with \(d_p>K_JUT\) on all dyadic scales outside a set of finite measure \(\sum_{J\ {\rm bad}}1/[J\log(2+J)]\). In particular a log-harmonically divergent set of dyadic scales without the indicated private rectangular-order branch would force unweighted rank divergence under finite E. The intermediate \(\sum\log\log(3d_p)/d_p\) hypothesis improves the exceptional scale measure to \(\sum_{J\ {\rm bad}}1/J<\infty\).
3. Every chosen private prime has r coprime to \(d_p\), and
\[
 d_{b,p}=d_p/\gcd(n,d_p)>K T,
\tag{2}
\]
where K is its threshold in either result. The actual grid relation \((n,r)\) is primitive and spans all tame congruence relations with \(|i|\le c K U,\ |j|\le c K T\) for sufficiently small absolute c. Since \(p>d_p>KUT>T\ge r\), its exact valuation in the grid row is \(s_b(p)\), and it is valuation one if the finite-depth-two-owner premise holds outside fixed exceptions. For \(\theta<1\), the actual relation has \(n/r=O(T^{\theta-1})\to0\).

These are incidence/necessary rank-pressure statements, not a proof of either weighted-rank convergence or general fixed-shift squarefree behavior.

## 1. Thin-grid native-contact necessity

The fixed E stabilization is unchanged from the previous prime grid. Choose fixed exponent progressions by fixing their valuations at a nonzero grid value with prime exponent r0 above all E primes. At these progressions the E prime product is constant, and the r progression is reduced. PNT in the fixed class gives grid size \(\asymp UT/\log T\) for \(U\to\infty\).

Use the growing freeze \(Z=\lfloor c_0(\log T)^{2/3}\rfloor\) for p∈S\E of tame rank at most Z. The established weighted collision bound \(\sum_{d_p\le Z}s_b(p)\log p\ll Z^{3/2}\) shows their possible product together with stabilized E is \(\le T^\gamma\) for \(c_0\) sufficiently small, where choose \(0<\gamma<\min(\theta,1/2)\). All frozen primes are \(p\le a^Z<T/2\), so their actual valuations at grid hits are exactly \(s_b(p)\). Every prime factor outside S of \(F_{n,r}=a^n-b^r\) is \(1\bmod r\), because b's coset in the unit group modulo \(\langle a\rangle\) has exact order r. If a grid row has no unfrozen native prime, its S-part V is an integer at most \(T^\gamma\), giving \(a^n\equiv b\pm V\bmod r\).

For all but \(o(T/\log T)\) prime r, \(\operatorname{ord}_r(a)>\sqrt T/(\log T)^2\) by the small-order numerator product. The \(O(T^\gamma)\) possible targets thus occupy at most
\[
 O(T^\gamma(U(\log T)^2/\sqrt T+1))=o(U)
\]
n-rows per retained prime r, because \(\gamma<1/2\) and \(\gamma<\theta\). Consequently all but o(grid) actual rows require an unfrozen native prime. Every row prime has \(\log p\le C_* T\), uniformly for fixed a,b.

## 2. Raw rectangular lattice bound

Use the actual tame relation lattice \(\Lambda_p=\{(i,j):a^i\equiv b^j\bmod p\}\), determinant \(d=d_p\), projection onto j-coordinate all integers. If \(d\le U\) the per-r progression bound gives \(O(UT/(d\log T))\) grid hits. Otherwise use the scaled norm \(\max(|i|/U,|j|/T)\), shortest nonzero primitive lattice vector v of norm \(\lambda\), complete to a basis v,w. A grid point \(iv+jw\) has \(|j|\le2\lambda UT/d\), and each fixed j line has \(O(1/\lambda+1)\) possible i.

If \(\lambda<1/2\), no central hit j=0 is possible: coprime coordinates would force the primitive grid row to equal ±v, whose r-coordinate has magnitude \(<T/2\). Thus for any actual hit in that case the line cutoff \(J_0=2\lambda UT/d\ge1\), and raw count is \(O(J_0/\lambda)=O(UT/d)\). If \(\lambda\ge1/2\), packing gives O(1) hits. Therefore uniformly for \(U<d\le KUT\), K≥2, raw primitive hits cost \(O(KUT/d)\). For \(d>KUT\), two independent grid rows cannot share p because their determinant magnitude is at most \(2UT<d\); dependent primitive positive rows must coincide. This proves one private prime per true row.

Summing the low and middle ranks above the growing freeze gives an upper coverage \(O(UT/\log T)\) times the rank mass on the left of (1), since \(d>U\asymp T^\theta\) implies \(\log(2d)\gg_\theta\log T\). If that mass is sufficiently small, almost-every-row native necessity forces the private branch. If the weighted rank sum converges, choose \(K(T)\to\infty\) slowly so \(K(T)\sum_{d>U}\log(2d)/d\to0\); also \(\sum_{d>Z}1/d\to0\). Hence almost every row is private, proving the all-scale assertions.

## 3. Fixed anisotropic determinant-scale basis for integrated incidence

For each fixed good actual p, write \(d=d_p\), and fix the natural determinant scale
\[
T_0=d^{1/(1+\theta)},\qquad U_0=d^{\theta/(1+\theta)},\qquad T_0U_0=d.
\]
Choose one shortest primitive lattice vector v in norm \(\max(|i|/U_0,|j|/T_0)\). By an elementary rectangle collision box of volume >d, its norm is \(O(1)\), so \(A=|v_1|\ll U_0\), \(m=|v_2|\ll T_0\). For sufficiently large d, m>0: otherwise a horizontal lattice vector has \(A\ge d\), contradicting \(A\ll U_0=o(d)\). The finitely many bounded ranks can be harmlessly absorbed in all estimates below. Complete v to a fixed basis v,w, with \(\gcd(m,w_2)=1\) by projection. A may be zero, in which case the expressions with U/A are interpreted as infinity and no first-dominant regime below occurs.

Consider all dyadic \(T=2^J\) with \(U<d\le KUT\), where K≥2 is fixed for the estimate. Then \(T\gg_{\theta,K}T_0\) and \(T\ll_\theta d^{1/\theta}\). Any grid point \(iv+jw\) satisfies
\[
|j|\le(AT+mU)/d.
\tag{3}
\]
For a fixed j line, the number of consecutive i candidates is \(O(1+L(T))\) with \(L(T)=\min(U/A,T/m)\). Since \(T\gg_{\theta,K}T_0\), this L is bounded uniformly below by a positive \((\theta,K)\)-dependent constant. Hence along a reduced line the elementary interval sieve yields
\[
\#\text{prime-r hits}\ll_{\theta,K}
 f(m)L(T)/\log(2+L(T)),\quad f(m)=m/\varphi(m).
\tag{4}
\]
For bounded L the raw count suffices; otherwise apply the one-variable interval sieve to O(L) consecutive i, with coefficient \(m\) and reduced residue iff \((j,m)=1\). Actual r>T/2 exceeds the small sieve primes because L≤O(T) and the sieve cutoff is a small fixed power of L. The uniform Selberg estimate is the same as in the previous integrated-grid theorem.

Central j=0 contributes at most one primitive grid pair, on one dyadic T, normalized weight \(1/(UT)\le K/d\). For a nonreduced noncentral line r prime divides m, so T<2m≤C T0. Together with \(T\gg_{\theta,K}T_0\), this is O_{\theta,K}(1) scales; (3) gives \(|j|=O_\theta(1)\), and \(L(T)\le T/m=O(1)\). Thus their total normalized contribution is \(O_{\theta,K}(1/d)\).

For reduced nonzero j, separate the two anisotropic regimes in (3):

- If \(AT\ge mU\), then \(A>0\), \(L(T)=U/A\), \(|j|\le2AT/d\), and \(T\ge |j|d/(2A)\). By (4), normalized hits are bounded by
\[
 \frac{C_{\theta,K} f(m)}{A T\log(2+T^\theta/A)}
\]
using \(U\asymp T^\theta\). Sum over dyadic T beyond \(|j|d/(2A)\), ignoring the other restrictions. The geometric sum gives at most
\[
 \frac{C_{\theta,K}f(m)}
 {|j|d\log(2+|j|^\theta d^\theta/A^{1+\theta})}
 \ll_{\theta,K}\frac{f(m)}{|j|d\log(2+|j|)}.
\]
Here \(A\ll d^{\theta/(1+\theta)}\) makes the logarithm denominator comparable below to \(\log(2+|j|^\theta)\), and constants may depend on fixed θ.

- If \(mU>AT\), then \(L(T)=T/m\) and \(|j|\le 2mU/d\), so \(T\gg_\theta(|j|d/m)^{1/\theta}\). By (4), normalized hits are bounded by
\[
 \frac{C_{\theta,K}f(m)}{m T^\theta\log(2+T/m)}.
\]
The same geometric dyadic summation (ratio \(2^{-\theta}<1\)) gives at most
\[
 \frac{C_{\theta,K}f(m)}
 {|j|d\log(2+|j|^{1/\theta} d^{1/\theta}/m^{1+1/\theta})}
 \ll_{\theta,K}\frac{f(m)}{|j|d\log(2+|j|)}
\]
because \(m\ll d^{1/(1+\theta)}\).

Equation (3) and \(T\ll_\theta d^{1/\theta}\) imply \(|j|\le O_\theta(d^{C_\theta})\) for a fixed finite exponent \(C_\theta\); only O_\theta(log d) dyadic j-size bands occur. Summing over coprime j via the established sieve bound
\[
 f(m)\#\{H\le j<2H:(j,m)=1\}\ll
 H(1+\log\log(3m)/\log(2H))
\]
gives \(\sum_j f(m)/(|j|d\log(2+|j|))\ll_\theta\log\log(3d)/d\), since the dyadic band sum is bounded by \(\sum_k 1/(k+1)+\log\log(3m)\sum_k1/(k+1)^2\).

Combining all lines proves the anisotropic integrated estimate
\[
\boxed{\displaystyle
\sum_{\substack{J\ge1,\ T=2^J\\ U<d_p\le KUT}}
\frac{h_p^{(\theta)}(T)}{UT}
\ll_{\theta,K} \frac{\log\log(3d_p)}{d_p},
}\tag{5}
\]
for each fixed K≥2, where \(h_p^{(\theta)}\) counts actual thin-grid hits (restriction to the fixed E progressions only decreases them). This per-prime estimate uses no finite-contact assumption. Bounded d are harmless because only finitely many T satisfy \(U<d\).

## 4. Harmonic and log-harmonic scale conclusions

For each fixed K, sum (5) over native p by Tonelli. Under \(\sum\log\log(3d)/d<\infty\), the per-scale high nonprivate normalized incidences
\[
H_J(K)=\frac1{UT}\sum_{p\in S\setminus E,\ U<d_p\le KUT}h_p^{(\theta)}(T)
\]
are summable in J. Under mere \(\sum1/d<\infty\), divide (5) by \(\log(2+J)\); since \(d\le KUT\le KT^{1+\theta}\), for fixed K and large d the index J is \(\gg_\theta\log d\), cancelling the loglog factor. Thus \(\sum_J H_J(K)/\log(2+J)<\infty\). The same two tail diagonals as in the earlier unweighted-logharmonic theorem select \(K_J\to\infty\) and a tolerance \(\epsilon_J\to0\) so that \(JH_J(K_J)\le\epsilon_J\) outside sets of respectively finite harmonic or log-harmonic measure. Low ranks above Z contribute \(o(UT/\log T)\) under plain rank summability on all sufficiently large T. Growing-freeze native necessity therefore gives the private incidence across almost every row on the indicated scales. This proves Theorem 2 without a global count bound.

Finally, for an actual grid owner let \(b\equiv a^{t_p}\bmod p\). Then \(n\equiv t_p r\bmod d_p\). If r divided \(d_p\) this would force r|n, impossible \(0<n<r\). Hence r is invertible modulo \(d_p\), so \(\gcd(t_p,d_p)=\gcd(n,d_p)\), proving (2) from \(d_{b,p}=d_p/\gcd(t_p,d_p)\) and \(n\le U\). Any tame lattice vector \((i,j)\) in the box \(|i|\le cKU,\ |j|\le cKT\) has determinant with the actual primitive row bounded by \(2cKUT<d_p\), so determinant zero; all such vectors are integer multiples of \((n,r)\). Distinct private primes have the exact native depth in the grid row as noted in Theorem 3 because \(p>d_p>KUT>T\ge r\).

For a fixed K, absence of the private \(d>KUT\) branch on a logarithmic-harmonically divergent set of dyadic T contradicts unweighted rank convergence by Theorem 2. Under finite E this is a rank-divergence-or-high-actual-incidence alternative in arbitrarily thin polynomial rectangles, with true target-order pressure. It still does not exclude either branch for unrestricted fixed shifts.
