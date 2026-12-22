# Uniform \(r\)-free tuple counts at a sharper explicit growth constant

*AI-assisted proof note. This extends the earlier [uniform squarefree-tuple asymptotic](squarefree-tuple-uniform-asymptotics.md) to every fixed power \(r\ge2\), improves its explicit squarefree growth constant \(16\) to any number larger than \(2+4\sqrt{e+1}<9.714\), and extends the short-interval estimate to each \(r\). It concerns varying translates of a finite prefix (property Q), not fixed-shift squarefree infinitude.*

Let \(B\subset[1,2X]\cap\mathbb Z\) be finite and \(r\)-admissible, meaning that its residue set modulo \(p^r\) misses at least one class for every prime \(p\). Write
\[
 K=|B|,\quad d_p=|B\bmod p^r|,\quad
 D(B)=\prod_p(1-d_p/p^r).
\]
Here \(r\)-free means divisible by no prime \(r\)-th power. Set
\[
 C_r=\frac{r}{r-1}\bigl(r(e+1)^{1/r}+1\bigr).
\]

**Theorem.** Fix \(C>C_r\). Uniformly for \(K\le(\log X/C)^r\),
\[
 \#\{1\le t\le X:\ t+b\text{ is }r\text{-free for all }b\in B\}
 =(1+o(1))XD(B).
\]


For every fixed \(0<\epsilon<r/(r+1)\) there is \(\delta_{r,\epsilon}>0\) such that the same uniform asymptotic holds in any consecutive interval \(I\subset[X,2X]\) of length \(H\ge X^{1/(r+1)+\epsilon}\), for \(B\subset[1,2X]\) and \(K\le\delta_{r,\epsilon}(\log X)^r\), with \(H D(B)\) in place of \(XD(B)\). For an \(r\)-admissible \(A\) with \(|A\cap[1,2X]|\) at most that same bound, the varying-prefix count on \(I\) is asymptotic to \(\sum_{t\in I} D(B_t)\), with \(B_t=A\cap[1,t)\).

In particular any \(r\)-admissible increasing sequence with \(\log a_j\ge C j^{1/r}\) on infinitely many indices has infinitely many property-Q witnesses for \(r\)-free integers.

## 1. Parameters and singular-series size

Write \(L=\log X\) and \(\kappa=C^{-r}\). Choose a fixed \(\lambda>e+1\) sufficiently close to \(e+1\), put \(\alpha=(\lambda\kappa)^{1/r}\), and choose \(\beta>r\kappa^{1/r}/(r-1)\) such that
\[
 r\alpha+\frac{r\lambda\kappa}{(r-1)\alpha^{r-1}}+\beta<1.
 \tag{1}
\]
These choices exist by the definition of \(C_r\). In particular \(1-r\kappa^{1/r}>1/r\), since \(C>C_r>r^2/(r-1)\).

Admissibility gives the uniform bound
\[
 \log D(B)\ge-rK^{1/r}-o(L),\qquad
 D(B)\ge X^{-r/C-o(1)}. \tag{2}
\]
Indeed, for \(p\le(1+\eta)K^{1/r}\), each factor is at least \(p^{-r}\); its total logarithmic cost is at most \((r+r\eta+o(1))K^{1/r}\) by the PNT. Beyond this cutoff the total cost is \(O_{r,\eta}(K^{1/r}/\log K)\), since \(d_p\le K\). Let \(\eta\) decrease after the limit. Bounded \(K\) contributes a uniformly bounded cost, so this estimate is uniform in the indicated size range.

Take \(y=\alpha L\), \(M=\prod_{p\le y}p^r\), and \(P=L^{r+1}\). Write \(D_y=\prod_{p\le y}(1-d_p/p^r)\). The number of residue classes modulo \(M\) avoiding all restrictions through \(y\) is exactly \(M D_y\), and \(\log M=(r\alpha+o(1))L\).

## 2. Independent medium-prime bands

Partition \(y<p\le P\) into dyadic bands \((y_j,2y_j]\), with the last truncated, where \(y_j=2^j y\). The number of bands is \(J=O_r(\log L)\). Ignore empty bands. Let \(N_j\) be the number of primes in band \(j\), and put
\[
 a_p=d_p/p^r,\quad \mu_j=K\sum_{p\text{ in band }j}p^{-r},
 \quad D_j=\prod_{p\text{ in band }j}(1-a_p).
\]
Since every \(p>y\), \(a_p\le\kappa/\alpha^r=1/\lambda\). Therefore
\[
 D_j\ge\exp(-c_\lambda\mu_j),\qquad
 c_\lambda=-\lambda\log(1-1/\lambda).
\]
The choice \(\lambda>e+1\) is exactly the strict inequality
\(\lambda\log(\lambda/e)>c_\lambda\).

Let \(R_j\) be the least even integer at least \(\lambda\mu_j+20\log L\). If \(R_j\ge N_j\), use full inclusion–exclusion as both bounds for this band. Otherwise, use the even and odd Bonferroni truncations at degrees \(R_j\) and \(R_j-1\); call them \(U_j\) and \(L_j\). For any vector of bad-class indicators, the exact survivor indicator \(F_j\) lies between \(L_j\) and \(U_j\), with \(U_j\ge0\). In the independent Bernoulli model with means \(a_p\), the expected gap obeys
\[
 \mathbb E(U_j-L_j)\le \frac{\mu_j^{R_j}}{R_j!}
 \le(e/\lambda)^{R_j}
 =O(L^{-6}D_j),
\]
using the strict inequality above and \(20\log(\lambda/e)>6\). When the bounds are exact, the gap is zero.

Combining separate bands does not require the lower polynomials to be nonnegative. The pointwise bracket is
\[
 \prod_jU_j-\sum_j(U_j-L_j)\prod_{i\ne j}U_i
 \ \le\ \prod_j F_j\ \le\ \prod_jU_j.
 \tag{3}
\]
It follows from telescoping the difference between \(\prod U_j\) and \(\prod F_j\) and using \(0\le F_j\le U_j\). In the independent model, both sides of (3) have expectation \((1+o(1))D_{\rm mid}\), where \(D_{\rm mid}=\prod_jD_j=X^{-o(1)}\). The last assertion follows from \(\sum_j\mu_j=O_{r,C}(L/\log L)\).

## 3. CRT error with the band-dependent truncation

For a set \(S\) of medium primes, CRT counts the integers \(t\) in a consecutive interval \(I\) of length \(H\) passing every restriction through \(y\) and failing all primes in \(S\):
\[
 H D_y\prod_{p\in S}a_p
   +O\left(MD_y\prod_{p\in S}d_p\right).
 \tag{4}
\]
There is at most one endpoint error per allowed residue class. Importantly, the error retains the factor \(D_y\).

The total coefficient-weighted error factor from one band is bounded by
\[
 E_j=\sum_{\ell\le\min(R_j,N_j)}\binom{N_j}{\ell}K^\ell.
\]
For \(R_j<N_j\) and \(K\ge1\), the usual binomial bound gives
\(E_j\le(R_j+1)(eN_jK/R_j)^{R_j}\), since \(u\log(eN_jK/u)\) is increasing for \(u\le N_jK\). Also
\[
 \frac{N_jK}{R_j}\le\frac{N_j}{\lambda\sum_{p\text{ in band }j}p^{-r}}
 \le(2y_j)^r/\lambda.
\]
If \(R_j\ge N_j\), then \(E_j=(1+K)^{N_j}\le\exp(rR_j\log(2y_j)+O_r(R_j))\), since \(K\le\kappa L^r\le y^r\). Empty \(B\) is trivial. Thus the bound \(\log E_j\le rR_j\log(2y_j)+O_r(R_j+\log(R_j+1))\) is valid in every nonempty band.

Because \(R_j=\lambda\mu_j+O(\log L)\), we obtain
\[
\begin{aligned}
 \log\prod_j E_j
 &\le r\lambda K\sum_{p>y}\frac{\log(2p)}{p^r}+o(L)\\
 &\le\left(\frac{r\lambda\kappa}{(r-1)\alpha^{r-1}}+o(1)\right)L.
\end{aligned}
\]
The first bound uses \(y_j<p\) and \(\log(2y_j)\le\log(2p)\); the \(O(J(\log L)^2)\) rounding cost is \(o(L)\). The second uses partial summation and the PNT. Summing (4) in the polynomials (3) costs at most \(O((J+1)MD_y\prod_j E_j)\), since each band polynomial has coefficient-weighted absolute mass at most \(E_j\) (the gap has mass at most \(2E_j\)). Hence, with \(E=\prod_j E_j\),
\[
 S_{\le P}(I,B)=(1+o(1))HD_yD_{\rm mid}
       +O((J+1)MD_y E). \tag{5}
\]

## 4. Two remaining prime ranges

Put \(Z=X^\beta\). If \(P<q\le Z\), insert the additional bad-\(q\) condition in (4); its main term is multiplied by \(a_q\) and its error by \(d_q\). Using the upper polynomial in (3), the total count of such bad-\(q\) incidences among the survivors of the preceding sieve is at most
\[
 o(HD_yD_{\rm mid})+O(KZ MD_y E),
\]
since \(\sum_{q>P} a_q\le K\sum_{q>P}q^{-r}=o(1)\). This also gives \(D(B)=(1+o(1))D_yD_{\rm mid}\). For \(H=X\) the additive errors in this range and (5) are \(o(XD_yD_{\rm mid})\) by (1), in view of the retained factor \(D_y\).

The remaining prime divisors at depth \(r\) have \(q>Z\) but \(q\le(3X)^{1/r}\) for \(1\le t\le X\). Direct counting gives the total number of bad pairs at most
\[
 O_r(K(X/Z^{r-1}+X^{1/r})).
\]
This is \(o(XD(B))\) by (2), the strict inequality for \(\beta\), and \(1-r/C>1/r\). The long-interval theorem follows.

This proves the fixed-tuple result at the stated constant. For the sharper long-interval range, we do not assert the varying-prefix formula: the retained factor \(D_y\) suffices for a fixed tuple, but across very short early prefix intervals it need not be comparable to the global main sum. The short-interval version below does allow varying prefixes with the smaller cardinality constant.

## 5. Short intervals and varying prefixes

Fix \(0<\epsilon<r/(r+1)\). Choose fixed \(\alpha>0,\kappa>0\) sufficiently small that \(\kappa/\alpha^r\le1/\lambda\), \(r\alpha+r\lambda\kappa/((r-1)\alpha^{r-1})<\epsilon/2\), and \(r\kappa^{1/r}<\epsilon/4\), with any fixed \(\lambda>e+1\). Use \(\beta=1/(r+1)\). Steps 1–4 through \(Z\) apply and their errors are \(o(HD_yD_{\rm mid})\).

For \(q>Z\) in an interval \(I\subset[X,2X]\), fix a shift \(b\) and write \(t+b=dq^r\), \(1\le d\le4X/Z^r\). For fixed \(d\), differentiation of \(u^{1/r}\) shows that the interval of possible \(q\) has length \(O_r(H/(d^{1/r}X^{1-1/r}))\). Summing this length plus one over \(d\) gives \(O_r(H/Z^{r-1}+X/Z^r)\), valid even counting all integers \(q\). Hence after multiplication by \(K\) the bound is \(o(HD(B))\) by \(H\ge X^{1/(r+1)+\epsilon}\) and (2). This proves the short-interval fixed-tuple formula. For varying prefixes on \(I\), partition into at most \(K+1\) consecutive intervals on which \(B_t\) is constant and sum (5) and the medium-large prime bound. Dropping \(D_y\le1\) from the additive errors here is harmless: their sum is \(X^{1/(r+1)+\epsilon/2+o(1)}\), whereas \(\sum_{t\in I}D(B_t)\ge X^{1/(r+1)+3\epsilon/4-o(1)}\). The large-tail inversion bound applies globally using all members of \(A\cap[1,2X]\), independently of the partition. This proves the stated varying-prefix formula.


## 6. Larger shift heights

The inversion argument also proves a height-uniform variant. Fix \(A>0\), let \(a=\max(1,A)<r+1\), and fix \(0<\epsilon<1-a/(r+1)\). For some sufficiently small fixed \(\delta>0\), the same fixed-tuple asymptotic holds for \(r\)-admissible \(B\subset[1,X^A]\) with \(K\le\delta(\log X)^r\), in every interval \(I\subset[X,2X]\) of length \(H\ge X^{a/(r+1)+\epsilon}\).

In Section 5 replace \(\beta=1/(r+1)\) by \(\beta=a/(r+1)\); choose the same two small-constant inequalities with an additional margin \(r\kappa^{1/r}<(r-1)\beta/2\). The medium-sieve proof does not depend on the shift height. For \(q>Z\), fixed \(b\), replace \(X\) in the derivative estimate by \(X+b\); all values of \(t+b\) lie between \(X+b\) and \(2(X+b)\). The inversion count is therefore \(O_r(H/Z^{r-1}+(X+b)/Z^r)\). Summing over the shifts costs \(O_r(K(H/Z^{r-1}+X^a/Z^r))\), and \(X^a/Z^r=X^{a/(r+1)}\). This is negligible against \(HD(B)\) by the chosen margins.

For example, the single dyadic branches and the single signed-factorial branches in Erdős #1102 are individually \(r\)-admissible and have \(O(\log X)\) points through \(X^A\); hence for every \(0<\eta<r+1\), there are unbounded positive translates \(t\) for which all terms up to \(t^{r+1-\eta}\) in one such branch give \(r\)-free sums. For the dyadic branches, odd primes miss the shift of zero, while for the factorial branches the residue set stabilizes at the fixed sign at index \(rp\) and has at most \(rp\) entries modulo \(p^r\); \(p=2\) is checked directly for the small indices and all later values. The combined positive and negative dyadic branches are not admissible modulo \(9\); they are not asserted together here. For squarefree factorial and dyadic sequences the [specialized short-shift estimates](squarefree-factorial-and-dyadic-prefixes-short-shifts.md) already give stronger height ranges for particular choices of intervals and menus; this variant is for arbitrary admissible tuples and all fixed \(r\).

References: [van Doorn–Tao](https://arxiv.org/abs/2512.01087), especially their Section 4; [prior squarefree-tuple proof](squarefree-tuple-uniform-asymptotics.md). No fixed-shift property-P case is resolved by these finite-prefix estimates.
