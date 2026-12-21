# Linear-recurrence digit runs in actual shifted-factorial cofactors

*AI-assisted proof note for Erdős #1102. This is an unconditional restriction on the actual integer cofactor of an isolated prime-square divisor; it does not assert that the unrestricted cofactor has a recurrent digit pattern. The earlier [factorial cofactor digit note](factorial-cofactor-digit-complexity.md) treated power-height digit slopes and single polynomial runs.*

Fix \(c\in\mathbb Z\setminus\{0\}\). Let \(P>1\) divide \(n!+c\), with every prime factor of \(P\) exceeding \(n\), and \(m=(n!+c)/P\). Write a finite signed factorial representation \(m=\sum_{i\ge1} a_i i!\), with integer \(a_i\). At a terminal \(j\le n\) assume \(|a_i|\le C j^A\) for \(i<j\), where \(A\ge0,C>0\) are fixed. The canonical digits have \(0\le a_i\le i\). All assertions are for sufficiently large \(j\).

## Results

1. **Fixed recurrences, even exponentially large owners.** Fix a nonzero recurrence
\[
 \sum_{k=0}^{R} b_k a_{i+k}=0,\qquad b_k\in\mathbb Z,\quad b_0b_R\ne0,\quad R\ge1.
 \tag{1}
\]
Let \(t\) be the number of distinct roots of the characteristic polynomial \(b_0X^R+b_1X^{R-1}+\cdots+b_R\), and \(r\) their largest multiplicity minus one. There are constants \(B>1,\eta>0,h_0\ge1\), depending only on the fixed data, such that if an integer \(1\le s\le\eta j\) satisfies
\[
 P\ \le\ \frac{j^{s-A-r}}{B^s s!},\qquad H=(t+1)s+h_0,                 \tag{2}
\]
then the coefficients in the suffix \(a_{j-H},\ldots,a_{j-1}\) cannot satisfy (1) at every position within the suffix. In particular, for any fixed recurrence, polynomial-size owners \(P\le j^K\) prohibit a fixed length of run, and even \(P\le\exp(\varepsilon j)\) for a sufficiently small fixed \(\varepsilon>0\) prohibit runs of a specified proportional length. No restriction on the signs of the digits is imposed.

   A quasipolynomial pattern of specified period \(t_0\) and degree at most \(r_0\) (a different polynomial on each residue class) is annihilated on the suffix by \((T^{t_0}-1)^{r_0+1}\), where \(T\) is the forward shift on indices. Thus (2) applies with \(t=t_0,r=r_0\) and arbitrary varying amplitudes and polynomial coefficients. For these unit-modulus characteristic roots one may take \(\eta=1/[4(t_0+1)]\). In particular nonconstant periodic patterns as well as single polynomial runs are excluded.

2. **Moving recurrences of small power height.** Fix \(K\ge1,A,C\) and an order bound \(R_*\ge1\). There are constants \(\delta>0,H_*\ge1\) such that if \(P\le j^K\), no suffix of length \(H_*\) satisfies any recurrence (1) with \(1\le R\le R_*\), \(b_0b_R\ne0\), and \(0<\max_k |b_k|\le j^\delta\). The recurrence coefficients may be chosen anew at each terminal for each cofactor. They need not be primitive. This is a local theorem at every index of an actual cofactor, not a row-count or a density claim.

For both statements the proof relies only on the prefix congruence and simultaneous Padé denominators, explicitly constructed below. We give the fixed-recurrence proof with uniform estimates for growing \(s\), then the small-height uniform extension.

## 1. Prefix congruence and backward recurrence

At every \(j\le n\), the prefix \(S_j=\sum_{i<j}a_i i!\) satisfies
\[
 P S_j=c+k_j j!,\qquad k_j\in\mathbb Z,\quad (k_j,P)=1,                \tag{3}
\]
by reducing \(Pm=n!+c\) modulo \(j!\) and then modulo every prime of \(P\). These primes exceed both \(n\) and \(|c|\) on late rows. Put \((x)_l=x(x-1)\cdots(x-l+1)\). We have the exact relation
\[
 k_j/P=\sum_{l=1}^{j-1}\frac{a_{j-l}}{(j)_l}-\frac{c}{Pj!}.             \tag{4}
\]

If (1) holds on the alleged suffix, write \(d_l=a_{j-l}\), \(1\le l\le H\). Then \(b_0d_l+b_1d_{l-1}+\cdots+b_Rd_{l-R}=0\) for \(R<l\le H\). Since \(b_0\ne0\), extend it beyond \(H\) as a rational linear recurrence. Over a finite splitting field \(E\) for its characteristic polynomial there is the standard expression
\[
 d_l=\sum_{i=1}^{t}\lambda_i^{l-1}\sum_{k=0}^{m_i-1}\alpha_{i,k}(l-1)^k,          \tag{5}
\]
with distinct nonzero roots \(\lambda_i\) of multiplicities \(m_i\). The usual characteristic-root formula follows, for example, by considering the solutions \(\lambda^{l-1}(l-1)^k\) for \(0\le k<m_\lambda\), which form a basis of the order-\(R\) solution space: their generating functions have distinct poles for distinct roots and successive pole orders for each repeated root. Therefore the matrix at the initial \(R\) indices is invertible. The \(\alpha_{i,k}\) are fixed linear combinations of the \(R\) integer initial digits with coefficients in \(E\). For a fixed recurrence their magnitudes at every conjugate are \(O(j^A)\), and a fixed integer clears their algebraic denominators, independent of the initial integer values.

## 2. Multiple Charlier denominators and a constant determinant

For a nonzero algebraic \(\lambda\) define the formal Laurent series and the finite value
\[
 g_\lambda(x)=\sum_{l\ge1}\frac{\lambda^{l-1}}{(x)_l},\qquad
 g_{\lambda,j}=\sum_{l=1}^{j-1}\frac{\lambda^{l-1}}{(j)_l}.
\]
The formal coefficient of \(x^{-k-1}\) is \(M_k(\lambda)=\sum_{h=0}^k {k\brace h}\lambda^h\). Indeed the reciprocal falling-factorial expansion has coefficient \({k\brace l-1}\), the Stirling numbers of the second kind. Define the linear functional \(\mathcal L_\lambda(X^k)=M_k(\lambda)\); then \(\mathcal L_\lambda((X)_k)=\lambda^k\), by the inverse Stirling transform.

For a multi-index \(\boldsymbol\nu=(\nu_1,\ldots,\nu_t)\) of nonnegative integers, \(D=|\boldsymbol\nu|\), introduce the monic multiple Charlier polynomial
\[
 C_{\boldsymbol\nu}(x)=\sum_{0\le k_i\le\nu_i}
       \prod_i\binom{\nu_i}{k_i}(-\lambda_i)^{\nu_i-k_i}\,(x)_{\sum_i k_i}.
\]
Let \(U_{\boldsymbol\nu,i}\) be the polynomial part of \(C_{\boldsymbol\nu}g_{\lambda_i}\). The multi-generating series of the \(C\)'s is
\[
 \sum_{\boldsymbol\nu} C_{\boldsymbol\nu}(x)\prod_i z_i^{\nu_i}/\nu_i!
 =\exp(-\sum_i\lambda_i z_i)(1+\sum_i z_i)^x.
\]
Applying \(\mathcal L_{\lambda_h}((X)_k\,\cdot)\) to this yields
\[
 \lambda_h^k(1+\sum_i z_i)^k\exp(\sum_i(\lambda_h-\lambda_i)z_i).
\]
The coefficient of \(z_h^{\nu_h}\) vanishes for \(k<\nu_h\). At \(k=\nu_h\), extracting coefficients gives exactly \(\nu_h!\lambda_h^{\nu_h}\prod_{i\ne h}(\lambda_h-\lambda_i)^{\nu_i}\ne0\). Replacing the factorial moment powers by ordinary powers preserves the lower zero moments and this first nonzero moment. By the moment expansion, the negative Laurent remainder \(C_{\boldsymbol\nu}g_{\lambda_h}-U_{\boldsymbol\nu,h}\) therefore starts with this nonzero coefficient at order \(x^{-\nu_h-1}\).

Take \(\boldsymbol\nu_0=(s,\ldots,s)\) and \(\boldsymbol\nu_l=\boldsymbol\nu_0-\mathbf e_l\) for \(1\le l\le t\). Form the \(t+1\) rows
\[
  (V_l,U_{l,1},\ldots,U_{l,t}),\qquad V_l=C_{\boldsymbol\nu_l},\
 U_{l,i}=U_{\boldsymbol\nu_l,i}.
\]
Their polynomial determinant is identically a nonzero constant. Subtract \(g_{\lambda_i}\) times the first column from column \(i+1\) in the Laurent field. The row-0 first entry begins with \(x^{ts}\); other first entries have degree \(ts-1\). The last \(t\) columns are negative remainders, order \(x^{-s}\) on the diagonal of rows \(1,\ldots,t\), order \(x^{-s-1}\) elsewhere. The determinant has a unique leading order-zero permutation, using row 0 and the diagonal remainders, with nonzero coefficient. Every other term has negative order. As the original determinant is a polynomial, it is this nonzero constant. In particular evaluation at any integer \(j\) gives an invertible matrix, even though parameters \(\lambda_i\) may move. This handles repeated characteristic roots by the reduction in Section 4 rather than requiring repeated parameters in the matrix.

## 3. Uniform finite residual for fixed characteristic roots

Choose \(L\ge1\) bounding \(|\lambda_i|\) at every embedding of \(E\). The identity
\[
 (j)_k g_{\lambda,j}
   =\sum_{l=1}^k\lambda^{l-1}(j-l)_{k-l}+\lambda^k g_{\lambda,j-k}
\]
holds for \(j>k+1\); its first sum is the formal polynomial part. Thus \(C_{\boldsymbol\nu}(j)g_{\lambda_i,j}-U_{\boldsymbol\nu,i}(j)\) is a sum of \(A_{\mathbf k}\lambda_i^{|\mathbf k|}g_{\lambda_i,j-|\mathbf k|}\), where \(A_{\mathbf k}=\prod_h\binom{\nu_h}{k_h}(-\lambda_h)^{\nu_h-k_h}\). We have \(\sum|A_{\mathbf k}|\le(1+L)^D\).

For reciprocal indices \(1\le l\le j-D-1\), present in every summand, use
\[
 1/(j-k)_l=\frac1{(l-1)!}\int_0^1 u^{j-k-l}(1-u)^{l-1}\,du .
\]
Summing the integrand over \(\mathbf k\) produces \(\prod_h(\lambda_i/u-\lambda_h)^{\nu_h}\). The \(h=i\) factor is bounded by \((L(1-u)/u)^{\nu_i}\); the others by \((2L/u)^{\nu_h}\). Including the external \(\lambda_i^{l-1}\), the magnitude of the common contribution from \(l\) is bounded by
\[
 (2L)^D\,T_l,\qquad
 T_l=L^{l-1}\frac{(l+\nu_i-1)!}{(l-1)!(j-D+\nu_i)_{l+\nu_i}} .
\]
Put \(Q=j-D\). The successive ratio is \(L(l+\nu_i)/(l(Q-l))\). If \(D\le j/(16L)\), for \(l\le Q/2\) this is at most \(2L(\nu_i+1)/Q<1/2\) for large \(j\). In the second half \(l>Q/2\), it is at most \(2L/(Q-l)\): up to \(l\le Q-4L\) this is at most \(1/2\), and the final \(O_L(1)\) ratios are bounded by \(2L\). Hence the sum is \(O_L(T_1)\), since the last bounded number of terms can contribute at most a fixed multiple of a preceding term of the geometric decay. If \(L=1\) a larger range \(D\le j/4\) is possible: the ratios up to \(Q/2\) are at most \(2/3+o(1)\), and in the second half they are at most \(5/6\), using \(Q-l\ge2\) whenever a next term exists.

The remaining reciprocal indices \(l>j-D-1\) have in total magnitude at most
\[
 D(1+L)^D L^j\,D!/(j-D)! .
\]
Indeed each summand has at most \(D\) such indices and each reciprocal is at most \(D!/(j-D)!\). Compared to \((2L)^D\nu_i!/(j-D+\nu_i)_{\nu_i+1}\), this bound tends to zero uniformly in \(D\le j/4\): after dividing, it is bounded by \(\exp(O_L(j))\,j^{D+1}D'/(j-D)!\) with \(D'\le j\), using \(D!/\nu_i!\le j^{D-\nu_i}\) and \((j-D+\nu_i)_{\nu_i+1}\le j^{\nu_i+1}\). Stirling gives decay since \(D\le j/4\). The case \(D=0\) has no tail.

Thus for the \(t+1\) rows above, with \(D\le ts\) and \(\nu_i\in\{s-1,s\}\), there is a constant \(C_1>1\) depending only on \(t,L\) such that
\[
 |V_l(j)g_{\lambda_i,j}-U_{l,i}(j)|\le C_1^s s!j^{-s},\qquad
 |V_l(j)|\le (1+L)^{ts}j^{ts}.                                      \tag{6}
\]
This holds simultaneously at every embedding if \(s\le j/[16L(t+1)]\); for \(L=1\), \(s\le j/[4(t+1)]\) suffices. For the first bound, use each falling factor in \((j-D+\nu_i)_{\nu_i+1}\) at least \(j-D\), and absorb the resulting exponential-in-\(s\) constant. No convergence of the formal Laurent series is required.

## 4. Polynomial weights and completion of the fixed recurrence proof

The finite Euler derivative identity
\[
 \lambda\,\partial_\lambda g_{\lambda,j}
     =(j-\lambda)g_{\lambda,j}-1+\lambda^{j-1}/j!                    \tag{7}
\]
follows by telescoping \((j-l)/(j)_l=1/(j)_{l-1}-1/(j)_l\). Repeated application of \(\lambda\partial_\lambda\) proves that a weighted series \(\sum_{l=1}^{j-1}(l-1)^k\lambda^{l-1}/(j)_l\) equals an integer polynomial in \(j,\lambda\) plus a polynomial multiple of \(g_{\lambda,j}\), with polynomial degrees in \(j\) at most \(k\), and an endpoint contribution \(O_{k,L}(j^k L^j/j!)\) for fixed \(k\). More precisely this follows inductively: derivatives act only on the coefficients in \(\lambda\), multiplication by \(j-\lambda\) can increase the \(j\)-degree by one, and differentiating or multiplying the boundary monomial by such polynomials gives the stated bound. For the formal series the same identity has no endpoint contribution.

Extend the sequence (5) beyond the matched suffix when taking (4). All its coefficients for \(1\le l<j\) have magnitude \(O(j^{A+r}L^l)\) at every embedding, by the linear initial-value bound in Section 1, and the actual earlier digits satisfy the assumed bound. For \(H<j/2\), the difference from this extension in the sum (4) is
\[
 O_L\left(\frac{j^{A+r}L^{H+1}}{(j)_{H+1}}+\frac{|c|}{Pj!}\right).
\]
To see the tail bound, the positive terms \(L^l/(j)_l\) have successive ratio \(L/(j-l)\le1/2\) until the last \(O_L(1)\) terms; the remaining ratios are bounded constants, so the sum after \(H\) is bounded by a fixed multiple of its first term.

Apply (7) to (5). We obtain at the terminal
\[
 k_j/P=Q_0(j)+\sum_{i=1}^t B_i(j)g_{\lambda_i,j}
     +O\left(\frac{j^{A+r}L^{H+1}}{(j)_{H+1}}+\frac{j^{A+r}L^j}{j!}
                        +\frac{|c|}{Pj!}\right),                   \tag{8}
\]
where \(Q_0,B_i\in E[X]\) depend linearly on the integer initial digits, and \(\deg Q_0,\deg B_i\le r\), \(|B_i(j)|\ll j^{A+r}\) at every embedding. A fixed integer \(M_0\) clears their algebraic denominators for every choice of those digits. Likewise fix a positive integer \(M\) such that \(M\lambda_i\) are algebraic integers; \(M^{2D}\) clears the denominators of \(V_l,U_{l,i}\) for any row of degree \(D\). The latter follows from the explicit formula for \(V_l\), and the moment expressions for the polynomial parts (each moment used has degree at most \(D\) in its root).

Multiply (8) by \(P V_l(j)\). By (6), the difference
\[
 E_l=(k_j-P Q_0(j))V_l(j)-P\sum_i B_i(j)U_{l,i}(j)
\]
has, after multiplying by the clearing integer \(M_0 M^{2ts}\), at every embedding, magnitude at most
\[
 O\left(P j^{A+r} C_2^s s!j^{-s}
 +P j^{A+r} C_3^s j^{ts}L^{H+1}/(j)_{H+1}
 +(P j^{A+r}L^j+1)C_3^s j^{ts}/j!\right),                         \tag{9}
\]
for fixed constants (absorbing all fixed denominators). Choose \(h_0\ge R+1\), \(H=(t+1)s+h_0\), \(\eta\) as in Section 3. Then \(H\le j/2\) eventually. Under (2) the first term is less than \(1/2\) for every \(s\ge1\) when \(B\) is sufficiently large (including its implied constant). The second tends uniformly to zero: \((j)_{H+1}\ge(j/2)^{H+1}\) and substituting (2) leaves a fixed constant to the power \(s\) divided by \(B^s s!\), times \(O(j^{-h_0-1})\). The third is uniformly \(o(1)\), since \(\log P=O(j)\) by (2) and Stirling, and \(ts\le j/4\). Therefore the algebraic integer \(M_0 M^{2ts} E_l\) has every conjugate of absolute value less than one and is zero by the integral norm.

Invertibility of the evaluated matrix in Section 2 forces \(k_j-P Q_0(j)=0\) (and all \(P B_i(j)=0\)). The resulting rational number \(M_0 k_j/P=M_0 Q_0(j)\) is an algebraic integer, hence an integer. By (3) this requires \(P\mid M_0\), impossible on late rows. This proves the first statement. Choosing fixed \(s>K+A+r\) handles \(P\le j^K\); for the exponential case use \(s=\lfloor\eta' j\rfloor\) with fixed sufficiently small \(\eta'>0\), \(\eta'<\eta\), and \(\log(1/\eta')-\log B+1>0\). Stirling gives a positive multiple of \(j\) for the logarithm of the right side of (2).

## 5. Slowly moving recurrences

We now prove the second result with order bounded by \(R_*\) and moving integer coefficients \(b_k\) of height \(J=\max_k|b_k|\le j^\delta\). All root fields have degree at most \(R_*!\). The absolute logarithmic heights of the roots are \(O_{R_*}(\log(2+J))\) (the standard root height bound from the Mahler measure of the characteristic polynomial); their conjugates and nonzero inverse differences have magnitude at most \((2+J)^{O_{R_*}(1)}\). The initial-value matrix in Section 1 has fixed dimensions and entries formed by bounded powers of these roots and small integers. Its inverse entries, using cofactors and determinant, have height \(O_{R_*}(\log(2+J))\), since the determinant is nonzero and \(h(1/z)=h(z)\). This also bounds the integer needed to clear their algebraic denominators. For clarity, for any element \(\gamma\) of a number field of bounded degree, one may use the leading coefficient of its primitive minimal polynomial to clear its denominator, at most \(\exp([\,\mathbb Q(\gamma):\mathbb Q\,]h(\gamma))\); there are only boundedly many such elements here. It follows that there exist integers \(M,M_0\le (2+J)^{O_{R_*}(1)}\) clearing the root and the \(Q_0,B_i\) coefficient denominators described in Section 4. This latter bound is **independent of the initial digit magnitudes**, since all coefficients are linear combinations of integer initial digits with fixed-length rational expressions in the roots as multipliers.

For a fixed precision \(s>K+A+R_*+3\), put \(H_*=(R_*+1)s+h_0\), \(h_0\ge R_*+1\). In every case \(t\le R_*, r<R_*\); the Charlier rows have bounded degree \(D\le R_*s\) and their coefficients and the clearing integer \(M_0 M^{2R_*s}\) have heights or logarithmic magnitudes \(O_{R_*,s}(\log(2+J))\). In particular for \(\delta\) small their conjugate sizes and this clearing integer are \(O(j^{O_{R_*,s}(\delta)})\). The coefficients from the initial-value decomposition and (7) are linear combinations of the initial digits, so \(|B_i(j)|\le O(j^{A+r+O_{R_*}(\delta)})\) at every embedding.

We detail the uniform finite Laurent step to avoid using a growing-\(s\) estimate when the parameters move. With \(\max(1,|\lambda|)\le O(j^{C_* \delta})\) at a conjugate, take \(\delta\) initially so small that \(C_*\delta<1/4\). For any fixed truncation \(T\), the finite series satisfies
\[
 g_{\lambda,j}=\sum_{k=0}^{T-1} M_k(\lambda) j^{-k-1}
                          + O_{R_*,T}(j^{-T-1+O_{R_*,T}(\delta)}).
\]
Indeed truncate the reciprocal sum at \(l=T\) and Taylor-expand each of these finitely many denominators in \(1/j\) through order \(T\); the coefficient polynomials in \(\lambda\) have degree bounded by \(T\), and the Taylor remainder has the displayed form. For indices \(T<l\le j/2\), successive absolute-term ratios are at most \(O(j^{C_*\delta-1})\), so their sum is at most a fixed multiple of the first. For \(l>j/2\), the reciprocal denominator contains at least \(\lfloor j/2\rfloor\) factors each at least \(j/2\); the numerator at most \(O(j^{C_*\delta j}\exp(O(j)))\). These terms are negligible at every fixed polynomial scale. This proves the finite expansion uniformly. Take \(T\ge R_*s+s+1\); using the exact formal order proved in Section 2 and the polynomial coefficient bounds gives
\[
 V_l(j)g_{\lambda_i,j}-U_{l,i}(j)=O(j^{-s+O_{R_*,s}(\delta)})
\]
uniformly at every embedding.

Replacing the prefix by (5) similarly costs \(O(j^{A+r-H_*-1+O_{R_*,H_*}(\delta)})\): for its tail use the same ratio argument on \(j^{A+r}|\lambda|^l/(j)_l\), starting at \(H_*+1\), and the negligible \(l>j/2\) bound. The factorial-boundary term from (7) is negligible by the same estimate on \(|\lambda|^j/j!\). These statements hold for all the finitely many root multiplicity patterns of orders at most \(R_*\).

Now \(P\le j^K\), so the analogue of \(M_0 M^{2R_*s} E_l\) in (9) has conjugate bounds \(O(j^{K+A+r-s+O(\delta)})\) for the residual and \(O(j^{K+A+r+R_*s-H_*-1+O(\delta)})\) for the prefix error; boundary terms decay faster than any fixed power. The constants in these \(O(\delta)\) exponents depend only on the fixed data, after \(s,H_*\) are chosen. Both exponents are strictly negative for sufficiently small \(\delta>0\). Norm therefore forces every equation to be exact, and the constant-determinant construction again implies \(k_j=P Q_0(j)\). Choose \(\delta\) smaller if necessary to ensure the denominator-clearing integer \(M_0<j\). As before \(M_0k_j/P\) is integral, which contradicts (3) and \(P>n\ge j\). This proves the moving recurrence theorem.




## 6. Periods growing as any fixed sublinear power of the digit index

The full set of roots of unity makes a stronger uniform result possible. Fix \(c,A,C,r\) only. There are constants \(B>1,h_1\ge1\) depending on these parameters such that for positive integers \(t,s\), allowed to vary, if
\[
 H=2(t+1)s+t(r+1)+h_1\le j/2,\qquad
 P\le\frac{j^{s-A-r}}{B^s t^{s+2}s!},                                 \tag{10}
\]
then the suffix of length \(H\) cannot coincide, within each residue class modulo \(t\), with any real polynomial of degree at most \(r\) evaluated at the corresponding indices. Both \(P\) and the class polynomials may vary arbitrarily subject to these assumptions.

**Consequently**, for each fixed \(K>0\) and \(0<\tau<1\), there is a constant \(C_*\) so that, at every sufficiently late terminal with \(P\le j^K\), every period \(t\le j^\tau\) is excluded on a run of length \(C_*t\) of such residue-wise polynomial profiles. This includes arbitrary period amplitudes and degrees up to any fixed \(r\). Choose a fixed integer \(s\) with \(s(1-\tau)>K+A+r+2\tau\); then (10) holds uniformly and its length is \(O(t)\).


There is also a near-linear period version with proportional-length runs. For each fixed \(K,A,C,r,c\) there exist \(\kappa>0\) and \(0<\eta<1/8\) such that \(t\le\kappa j/\log j\) and \(P\le j^K\) are excluded by (10) on a run of length \(H=2(t+1)\lfloor\eta j/(t+1)\rfloor+t(r+1)+h_1\le j/2\). Indeed choose \(\eta<1/(2B)\) and \(s=\lfloor\eta j/(t+1)\rfloor\). Since \(s!\le s^s\) and \(ts\le\eta j\), the logarithm of the right side of (10) is at least
\[
 s\log(1/(B\eta))-(A+r)\log j-2\log t.
\]
For late \(j\), uniformly in \(1\le t\le\kappa j/\log j\), one has \(s\ge\eta\log j/(4\kappa)\). Choose \(\kappa\) sufficiently small to make the displayed lower bound exceed \(K\log j\). The term \(t(r+1)+h_1=o(j)\) uniformly, so the claimed bound on \(H\) follows.

### 6.1. Sharper uniform residual at all roots of unity

Take \(\omega_1,\ldots,\omega_t\) all \(t\)-th roots of unity as the Charlier parameters. The coefficient generating polynomial for each row is
\[
 A_{\boldsymbol\nu}(z)=\sum_{\mathbf k}A_{\mathbf k}z^{|\mathbf k|}
                      =\prod_i(z-\omega_i)^{\nu_i}.
\]
For row 0 it is \((z^t-1)^s\), of coefficient norm at most \(2^s\). For row \(l>0\) it is \((z^t-1)^{s-1}(z^t-1)/(z-\omega_l)\), of coefficient norm at most \(t2^{s-1}\), since the quotient is a geometric polynomial with unit-modulus coefficients. Thus \(|V_l(j)|\le t2^s j^{ts}\), uniformly in the field degree and all embeddings.

In the beta integral of Section 3 use the same collapsed product evaluated at \(z=\omega_i/u\). For row 0 it has magnitude \(u^{-ts}(1-u^t)^s\le u^{-D}t^s(1-u)^s\); for row \(l>0\), dividing by \(|\omega_i/u-\omega_l|\ge(1-u)/u\) gives an upper bound \(u^{-D}t^s(1-u)^{s-1}\). Here \(1-u^t\le t(1-u)\). Use effective beta exponent \(\nu=s\) for row 0 and \(\nu=s-1\) for every other row, uniformly in \(i\). As \(D\le j/4\) by (10), the same ratio computation as in Section 3 with \(L=1\) bounds the finite common sum by \(O(t^s\nu!/(j-D)^{\nu+1})\) with an absolute constant. The fringe reciprocal terms have magnitude at most \(D\,t2^s D!/(j-D)!\). Their ratio to the preceding bound without its constant is at most \(D\,t2^s j^{D+1}/(j-D)!\), tending uniformly to zero by Stirling since \(D\le j/4\) and \(t,s\le j\). If \(D=0\) there is no fringe and \(g_{\omega,j}=O(1/j)\) directly. Consequently for an absolute \(C_4>1\),
\[
 |V_l(j)g_{\omega_i,j}-U_{l,i}(j)|\le C_4^s t^s s!j^{-s}.               \tag{11}
\]
The determinant calculation of Section 2 is valid for every such pair \(t,s\). Its nonzero constant requires no lower magnitude bound as the parameters move.

### 6.2. Uniform interpolation and exact equations

Let \(M=t^r r!\), and interpolate the polynomial of each residue class using \(r+1\) nodes in the suffix; (10) provides enough. Multiplication by \(M\) makes its coefficients integers, since the integer step differences are the coefficients in the Newton basis
\[
 \binom{(X-i_0)/t}{k}
 =\frac{\prod_{v=0}^{k-1}(X-i_0-tv)}{t^k k!},\qquad 0\le k\le r.
\]
The resulting integer coefficient heights are \(O_{r,C}(j^{A+r})\) uniformly in \(t\le j\): the \(k\)-th contribution is at most a constant times \(j^A t^{r-k}j^k\). Their evaluations at indices \(1\le i<j\) also have the same uniform bound by the displayed basis. Actual coefficients multiplied by \(M\) obey this bound as well. Relabel the residue classes by the reversed index \(l=j-i\).

For \(\rho\bmod t\) put \(f_{\rho,j}=\sum_{1\le l<j,\ l\equiv\rho\bmod t}1/(j)_l\). The weighted class sum with additional factor \((j-l)^k\) reduces to an integer polynomial in \(j\) plus a fixed integer linear combination of the \(f_{\rho',j}\) at shifts \(\rho'\in\{\rho,\rho-1,\ldots,\rho-k\}\), with coefficients depending only on \(k\), and an error \(O_r(1/j!)\). To prove this, for \(k\ge1\) use
\[
 \frac{(j-l)^k}{(j)_l}
 =\frac{(j-l)^{k-1}}{(j)_{l-1}}
  -\frac{(j-l)^{k-1}}{(j)_l}.
\]
In the first sum put \(v=l-1\), expand \((j-v-1)^{k-1}\) by the binomial theorem, and use the residue \(\rho-1\). The \(v=0\) endpoint, if present, contributes \((j-1)^{k-1}\); extending \(v\le j-2\) to \(v\le j-1\) adds at most \(1/j!\) from the original combined coefficient \(0^{k-1}\) (with \(0^0=1\)). Induction, using the combined endpoint before expansion, gives the uniform assertion. Each resulting \(B_\rho\) receives terms from at most \(r+1\) original residue classes, counting possible coincidences. With (4) the extended pattern therefore gives
\[
 M k_j/P=Q(j)+\sum_{\rho=1}^t B_\rho f_{\rho,j}
       +O_{r,C,c}\!\left(\frac{j^{A+r}}{(j)_{H+1}}
                        +\frac{t j^{A+r}}{j!}
                        +\frac{M|c|}{Pj!}\right),                  \tag{12}
\]
where \(Q\in\mathbb Z[X]\), \(B_\rho\in\mathbb Z,\ |B_\rho|\ll_{r,C}j^{A+r}\), uniformly. Here the prefix replacement uses the positive reciprocal tail bound with factor at most 3, and the finite-boundary cost sums over the \(t\) class polynomials.

Fourier inversion gives \(t\sum_\rho B_\rho f_{\rho,j}=\sum_i D_i g_{\omega_i,j}\), where \(D_i=\sum_\rho B_\rho\omega_i^{-(\rho-1)}\) are algebraic integers with \(\sum_i|D_i|\ll_{r,C} t^2 j^{A+r}\) at every embedding. Put \(Z=tM k_j-tP Q(j)\). Since all the Charlier coefficients for roots of unity are algebraic integers, the row differences \(ZV_l(j)-P\sum_i D_i U_{l,i}(j)\) are algebraic integers. By (11)–(12), their conjugates have magnitude bounded by
\[
 O_{r,C,c}\left(
     P t^{s+2} j^{A+r} C_4^s s! j^{-s}
     +\frac{P t^2 j^{A+r}2^s j^{ts}}{(j)_{H+1}}
     +\frac{(P t^3 j^{A+r}+t^2 M)2^s j^{ts}}{j!}
          \right).
\]
The first term is less than \(1/2\) after choosing \(B\) sufficiently large in (10). Using \((j)_{H+1}\ge(j/2)^{H+1}\), the middle term is bounded by a constant times
\[
 \frac{2^{s+H+1}}{B^s t^s s!}\,j^{(t+1)s-H-1}=o(1)
\]
uniformly, since \(H\ge2(t+1)s\). The last term is uniformly \(o(1)\) by \(M\le r!j^r,\ ts\le j/4,\ \log P=O(j)\) from (10), and Stirling. The norm argument applies irrespective of cyclotomic degree, so all equations are exact. Invertibility now forces \(M k_j=P Q(j)\), incompatible with (3) because the primes of \(M=t^r r!\) are at most \(n\) on late rows. This proves (10) and the stated consequence for variable periods.

These restrictions rule out specified recurrent digit patterns, some with both moving coefficients and growing periods. They apply to genuine isolated square-owner cofactors; the proof does not imply that arbitrary cofactors must satisfy such a pattern, so no fixed-shift squarefree infinitude follows.
