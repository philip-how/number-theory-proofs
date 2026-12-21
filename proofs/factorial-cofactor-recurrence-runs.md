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

## 7. Genuinely growing orders, with an order-linear prohibited length

For polynomial-height owners the moving-recurrence theorem has a more general growing-order form. Fix \(K,A,C,c\) and assume \(P\le j^K\). Let \(J=\max(2,\max |b_k|)\) be the height of the integer recurrence (1), of order \(R\). Let its distinct characteristic roots have multiplicities \(m_1,\ldots,m_t\), and write \(m=\max_i m_i\). Both order and coefficient height can vary subject to
\[
                        t\,m\log(2RJ)=o(\log j).                     \tag{13}
\]
Then no suffix of length \(H\) satisfies that recurrence, where
\[
 s_i=\lceil K+A+m_i-1\rceil+3,\qquad D=\sum_i s_i,\qquad
 H=D+\max_i s_i+R+2=O_{K,A}(R).
\]
In particular, if the coefficients and the maximum root multiplicity are bounded, this handles orders \(R=o(\log j/\log\log j)\) on runs of length \(O(R)\). For a single root of multiplicity \(R\), the cost in (13) is also \(R\log(2RJ)\); the actual recurrence coefficient height \(J\) still matters (for example, \((X-1)^R\) has exponentially growing coefficients). Uniformity is in the little-\(o\) hypothesis. The proof is independent of the number-field degree, which may grow with \(R\).

### 7.1. Hermite interpolation with a degree-free denominator bound

Let \(a=b_0\) and \(L=1+J\), and let \(q\in\mathbb Z[X]\) be the primitive squarefree part of the characteristic polynomial \(f\). Thus \(q\) has the \(t\) distinct roots \(\lambda_i\), leading coefficient \(A_q\) dividing \(a\), and Mahler measure \(\mathcal M(q)\le\mathcal M(f)\le\sqrt{R+1}\,J\). Indeed \(q\) divides the primitive part of \(f\) over the integers, and Mahler measure is multiplicative, at least one on each nonzero integer factor. The last bound follows from the coefficient Euclidean norm. The discriminant formula and Hadamard's bound on the Vandermonde matrix give
\[
 \left|\operatorname{Res}(q,q')\right|
 =|A_q\operatorname{disc}(q)|,\qquad
 \log|\operatorname{Res}(q,q')|=O(t\log(2RJ)).
\]
For the latter estimate, bound the determinant using column norms at most \(\sqrt t\,\max(1,|\lambda_i|)^{t-1}\); the leading coefficient in the discriminant then combines with the product of these \(\max\)'s to give \(\mathcal M(q)^{2t-2}\). The resultant is a nonzero integer. At every embedding and each root,
\[
 \left|\prod_{l\ne i}(\lambda_i-\lambda_l)^{-1}\right|
 \le \exp(O(t\log(2RJ))).
\]
To see this, the full root Vandermonde has absolute value at least \(|A_q|^{-(t-1)}\) by the nonzero integer discriminant, while the Vandermonde excluding root \(i\) has norm bounded by Hadamard and the same Mahler measure. Their ratio gives the inequality. When \(t=1\) the product is empty and equal to one.

We will also need an integer of controlled size that clears the denominator of this product. The integer resultant identity \(\mathcal U q'+\mathcal V q=\operatorname{Res}(q,q')\), with \(\deg\mathcal U<t\), gives
\[
 \left(\prod_{l\ne i}(\lambda_i-\lambda_l)\right)^{-1}
                 = A_q\mathcal U(\lambda_i)/\operatorname{Res}(q,q').
\]
Each \(a\lambda_i\) is an algebraic integer, so \(|a|^t|\operatorname{Res}(q,q')|\) is a clearing integer. This uses only integer polynomial coefficients of the resultant identity, not a size bound on \(\mathcal U\).

To bound the inverse initial-value matrix, first use the ordinary derivative columns \(W_{\ell,(i,k)}=(\ell-1)_k\lambda_i^{\ell-1-k}\) for \(0\le k<m_i\) and \(1\le\ell\le R\), with the usual derivative convention that this is zero when \(k>\ell-1\). The dual polynomials of degree \(<R\) are Hermite interpolation polynomials. Explicitly, put
\[
 B_i(X)=\prod_{l\ne i}(X-\lambda_l)^{m_l},\qquad
 T_i(Y)=\prod_{l\ne i}\left(1+\frac{Y}{\lambda_i-\lambda_l}\right)^{-m_l}
\]
as a formal Taylor series at zero. The polynomial
\[
 H_{i,k}(X)=\frac{(X-\lambda_i)^k}{k!}
        \frac{B_i(X)}{B_i(\lambda_i)}
        \sum_{u=0}^{m_i-k-1} [Y^u]T_i(Y)\,(X-\lambda_i)^u
\]
has derivatives \(H_{i,k}^{(h)}(\lambda_l)=\delta_{i,l}\delta_{h,k}\) for \(0\le h<m_l\). This follows from the vanishing multiplicities at all other roots and the inverse Taylor truncation at \(\lambda_i\). Its ordinary coefficients therefore form the corresponding row of the inverse derivative-value matrix (with \(W\) as indexed above).

Each term in the inverse Taylor expansion has denominator \(\prod_{l\ne i}(\lambda_i-\lambda_l)^{h_l}\) with \(\sum h_l=u\le m_i-1-k\), multiplied by signed binomial coefficients of size \(\prod_{l\ne i}\binom{m_l+h_l-1}{h_l}\). Including \(B_i(\lambda_i)\) the powers of individual inverse differences are at most \(m_l+h_l\le2m\). Factor the common \((\prod_{l\ne i}(\lambda_i-\lambda_l)^{-1})^{2m}\) out of each term; the remaining inverse factors are replaced by positive powers of differences. The total degree in the roots of these positive factors and the numerator polynomials is at most \(2m(t-1)+R\le3tm\). It follows that a common integer
\[
 (|a|^t|\operatorname{Res}(q,q')|)^{2m}\, |a|^{3tm}\,m!
\]
clears the algebraic denominators of all the Hermite coefficients. Its logarithm is \(O(tm\log(2RJ))\). Their conjugate sizes satisfy the same exponential bound: use the unweighted inverse-product bound above to power \(2m\), bound the positive-root polynomial factors by \((2+2L)^{3tm}\), and sum binomial weights at fixed \(u\) using
\(\sum_{\sum h_l=u}\prod\binom{m_l+h_l-1}{h_l}=\binom{R-m_i+u-1}{u}\) when \(t>1\). This is at most \((2R)^{O(m)}\). For \(t=1\) the inverse series is simply one. The sum over \(u\le m\) and polynomial coefficient norms do not change the indicated order.

The original initial-value matrix \(M_{\ell,(i,k)}=\lambda_i^{\ell-1}(\ell-1)^k\) is obtained from \(W\) by the block-triangular Stirling transformation
\[
 (\ell-1)^k\lambda_i^{\ell-1}
       =\sum_{h=0}^k {k\brace h}\lambda_i^h W_{\ell,(i,h)} .
\]
The inverse transformation uses signed Stirling numbers and \(\lambda_i^{-h}\), of conjugate sizes \(\exp(O(m\log(2mJ)))\). Its denominators are cleared by \(|b_R|^m\) since \(b_R/\lambda_i\) is an algebraic integer by the reversed characteristic equation. Consequently the inverse \(M^{-1}\), at every embedding and for every multiplicity pattern, has all entries of magnitude at most \(\exp(O(tm\log(2RJ)))\) and a single positive rational integer clearing its denominators of logarithm \(O(tm\log(2RJ))\). The implied constants are absolute. This controls all initial coefficients in (5) by \(j^{A+o(1)}\) with a common clearing integer \(j^{o(1)}\), independent of the actual integer initial digits.

### 7.2. Uniform Euler reduction and nonuniform Charlier orders

The reduction (7) also has uniform bounds. For the \(k\)-th successive Euler derivative the coefficient polynomials of the \(g\) term and the polynomial part have degree at most \(k\) separately in \(j,\lambda\). Their combined coefficient \(\ell^1\) norm increases at most by a factor \(O(k+3)\) at each step, since differentiation multiplies each coefficient by its \(\lambda\)-degree at most \(k+1\), and the only new multipliers are \(j-\lambda\) and \(-1\). The boundary part is \(\lambda^{j-1}/j!\) times a polynomial of the same bounded \(j\)-degree and coefficient growth: differentiation of the monomial adds \(j-1\). Thus all these norms are \(\exp(O(m\log(2m)))\). Evaluations after (5) bound each \(g_{\lambda_i,j}\) coefficient \(B_i(j)\) by \(j^{A+m_i-1+o(1)}\), and the boundary by \(j^{A+m-1+o(1)}L^j/j!\). The previous clearing integer multiplied by \(|a|^m\) clears all the resulting \(Q_0,B_i\) coefficients and is still \(j^{o(1)}\). All little-oh bounds follow from (13), including the sum over the \(R\le tm\) terms.

Now choose the nonuniform multiple indices \(\boldsymbol\nu_0=(s_1,\ldots,s_t)\), \(\boldsymbol\nu_l=\boldsymbol\nu_0-\mathbf e_l\) in Section 2. The proof of the constant determinant is unchanged: the first entry of row 0 is monic of degree \(D=\sum_i s_i\), and the diagonal remainder of column \(i\) has leading order \(x^{-s_i}\), so their product is the unique order-zero term. The off-diagonal and row-0 remainders have one extra order of decay in their respective column.

We have \(L=j^{o(1)}\), \(D,H=O_{K,A}(R)=j^{o(1)}\), \(LD=j^{o(1)}\). In the beta-integral sum of Section 3, first-half ratios are at most \(2L(\nu_i+1)/(j-D)=o(1)\); second-half ratios are at most \(2L/(j-D-l)\). Until the final \(O(L)\) terms these ratios are at most \(1/2\). Those final terms can increase their predecessor by at most \(\exp(O(L\log(2L)))=\exp(j^{o(1)})\), dominated by the preceding geometric decay \(\exp(-\Omega(j))\). Thus the sum is bounded by a fixed multiple of its first term. The omitted reciprocal fringe is still negligible by the same Stirling bound, even after a factor \(\exp(O(j\log L))=\exp(o(j\log j))\). It follows that
\[
 |V_l(j)g_{\lambda_i,j}-U_{l,i}(j)|\le j^{-s_i+o(1)},\qquad
 |V_l(j)|\le j^{D+o(1)}
\]
uniformly: \((2L)^D(\max_i s_i)!\) has logarithm \(O(tm\log(2RJ))=o(\log j)\), and \((j-D)^{-s_i}\le j^{-s_i}\exp(O(s_iD/j))\). The factor \(|a|^{2D}\) clears Charlier row denominators and is likewise \(j^{o(1)}\).

The extended pattern at \(l<j\) has magnitude at most \(j^{A+m-1+o(1)}L^l\) from (5) and the uniform initial-value bounds. The tail of \(L^l/(j)_l\) after \(H\) is at most a fixed multiple of its first term by the same geometric-ratio proof, including the final \(O(L)\) factors. Because \(L^{H+1}=j^{o(1)}\) and \((j)_{H+1}=j^{H+1}\exp(O(H^2/j))\), the total prefix error is \(j^{A+m-1-H-1+o(1)}\). The Euler factorial boundary is negligible even after multiplication by \(j^{D+o(1)}P\), since \(D=j^{o(1)}\) and \(\log L=o(\log j)\).

Multiply the exact-equation errors of Section 4 by the common clearing integer of size \(j^{o(1)}\). Each residual summand in column \(i\) has conjugate magnitude at most \(j^{K+A+m_i-1-s_i+o(1)}\), at most \(j^{-3+o(1)}\); summing \(t=j^{o(1)}\) such terms still tends to zero. The prefix-error term is at most \(j^{K+A+m-1+D-H-1+o(1)}=o(1)\) by the choice of \(H\). Factorial boundary errors vanish as above. The norm again forces exact equations, and the nonzero determinant yields \(k_j/P=Q_0(j)\). The clearing integer of this polynomial value is \(j^{o(1)}<P\), contradicting (3).

Thus the order-linear forbidden run length and (13) hold even with unbounded field degree and arbitrary multiplicities. This strengthens the fixed-order digit complexity obstruction but still does not force a generic cofactor to possess a prohibited pattern.

## 8. Quantitative exclusion of approximate recurrence windows

The exact exclusions are complemented by a uniform local count for *approximate* recurrent patterns, with a growing range of orders, coefficient heights, residual tolerances and owner sizes.

Fix \(0<\alpha<1\), \(C>0,A\ge0,\epsilon>0\). At a late factorial row \(n\) retain a rough divisor \(P>1,\ P\le n^K\) of \(n!+c\). Consider all signed integer factorial representations with \(|a_i|\le C n^A\) for \(i<n\). Allow \(K\ge1\) and an order bound \(R\ge1\) to vary with \(n\). Put
\[
 s=\lceil K+A+4\rceil,\qquad D=(R+1)(s-1),\qquad
 H=\lceil K+A+D+5\rceil,\qquad T=D+H+2 .
\]
Let \(J\ge2\) bound the integer recurrence coefficient heights and \(E\ge1\) be a residual tolerance. There is a sufficiently small constant \(\xi>0\), depending only on the fixed parameters, such that if
\[
                 T^3\log(2TJ)+(D+1)s\log(2E)\le\xi\log n,           \tag{14}
\]
then at most \(O(n^\epsilon)\) terminal indices \(\alpha n\le j\le n\) have the following property: **some** such representation has a length-\(H\) suffix making every internal residual of some recurrence of order \(1\le R'\le R\), integer coefficients \(|b_v|\le J\) with \(b_0b_{R'}\ne0\), at most \(E\) in absolute value. That is, in reversed order the condition is
\[
              |b_0a_{j-l}+\sum_{v=1}^{R'}b_v a_{j-l+v}|\le E
                         \quad(R'<l\le H).
\]
Both the recurrence and even the signed representation can vary freely between terminal positions for the fixed actual \(n,P\); the bound counts their union of possible positions.

For example, with fixed \(K\) and bounded recurrence coefficients, the order may grow subject to \(R^3\log(2R)=o(\log n)\), and one can still take \(E=\exp(\xi'\log n/R)\) for a sufficiently small fixed \(\xi'>0\). Thus for polynomial-height owners, at nearly every terminal, every such small-coefficient recurrence has a large residual on a length-\(O(R)\) window. This includes large finite differences even for growing period and polynomial degree patterns whose expanded recurrence coefficients meet (14).

For an approximation interpretation, if the suffix is within \(F\) termwise of any real sequence satisfying such an exact integer-coefficient recurrence, then its residuals are at most \((R+1)JF\). Substituting this value of \(E\) gives a bound for approximate recurrence fits with arbitrary real initial values; there is no assumption that the approximating digits are integers. For fixed \(K,R\), both the allowed coefficient height and termwise error may grow as a sufficiently small positive power of \(n\). The proof also covers rational recurrence coefficients by clearing their bounded denominators and using the resulting integer height.

### Simultaneous rational approximation certificate

Use the exact prefix congruence (3). For a witness recurrence at a terminal \(j\), take the rational sequence \(\widetilde d_l\) solving the homogeneous reversed recurrence \(b_0 d_l+\sum_{v=1}^{R'} b_v d_{l-v}=0\) with its first \(R'\) values exactly \(u_h=a_{j-h}\). Let \(b_l^{(h)}\) be the corresponding solution with initial values the \(h\)-th coordinate vector, up to length \(H\). Then \(\widetilde d_l=\sum_h u_h b_l^{(h)}\). Set \(M=|b_0|^H\). The quantities \(M b_l^{(h)}\) are integers of magnitude at most \((2RJ)^{O(H)}\), by induction on the rational recurrence. The actual error \(a_{j-l}-\widetilde d_l\) satisfies the same linear recurrence with inhomogeneous forcing of magnitude at most \(E\) and with zero initial values. Consequently
\[
 e'_l=M(a_{j-l}-\widetilde d_l)\in\mathbb Z,\qquad
                    |e'_l|\le (2RJ)^{O(H)}E .
\]
For the integrality of both assertions, each new step divides by the nonzero integer \(b_0\), and the forcing is an integer; there are fewer than \(H\) such steps. For the size, each new value is bounded by \(RJ\) times the preceding maximum plus at most \(E\) for the forced version, before multiplying by \(M\). These bounds are independent of the possibly large initial values \(u_h\).

Define fixed-length rational functions
\[
 T_h(x)=\sum_{l=1}^H M b_l^{(h)}/(x)_l\quad(1\le h\le R'),\qquad
 T_0(x)=\sum_{l=1}^H e'_l/(x)_l .
\]
All have common monic denominator \(B_0(x)=(x)_H\) and integer numerators \(A_h(x)\) of degree at most \(H-1\). The numerator coefficient heights and Laurent coefficients through order \(D+s\) are at most \(\exp(O(T\log(2TJ)))\) for \(h\ge1\), and at most \(E\) times this bound for \(h=0\). For the numerator estimate use the integer polynomials \((x)_H/(x)_l\), with coefficient norm at most \(H!\). For the Laurent estimate expand the factors \((1-v/x)^{-1}\) of each reciprocal falling factorial: a coefficient up to order \(D+s\) is a sum of at most \(\binom{D+s+H}{H}\) monomials of degree bounded by \(D+s\) in integers at most \(H\). All constants in these logarithmic bounds are absolute.

Find a nonzero integer polynomial \(V\) of degree at most \(D\) so that the coefficients of \(x^{-1},\ldots,x^{-s+1}\) in \(V T_h\) vanish for every \(h=0,\ldots,R'\). These are at most \((R'+1)(s-1)\le D\) homogeneous integer linear equations in \(D+1\) unknowns. The maximal-rank minor construction gives a nonzero integer solution. There is a useful sharper height estimate than bounding each entry by the maximum: at most \(s-1\) rows belong to the error template \(T_0\), so any minor pays the extra factor \(E\) at most \(s-1\) times. Thus
\[
                     \log\operatorname{height}(V)
            \le O(D T\log(2TJ)+s\log(2E)).
\]
For \(U_h\) the polynomial part of \(V T_h\), the coefficients are integers and
\(\deg(A_hV-B_0U_h)\le H-s\). Polynomial division by the monic denominator, or multiplication by the truncated Laurent coefficients, shows that the coefficient heights of the \(U_h\), residual numerators, \(B_0\), and \(M\) satisfy the same logarithmic bound (with an absolute larger constant). In particular the extra factor \(E\) in the error numerator or its polynomial part adds only \(\log E\) to this bound.

Choose \(\gamma=\min(1/4,\epsilon/(4(D+1)))\). With (14) and sufficiently small \(\xi\), these heights are at most \(n^\gamma\). At \(j\ge\alpha n\) the falling-factorial denominator satisfies \(B_0(j)\ge j^H/2\) for late rows, since \(H^2/j=o(1)\). By evaluating the bounded-height polynomials of degree at most \(D\) and \(H-s\),
\[
 |V(j)|\le 2n^\gamma j^D,\qquad
                  |V(j)T_h(j)-U_h(j)|\ll n^\gamma j^{-s}.
\]
Neither evaluation bound needs \(V(j)\ne0\).

The exact prefix identity (3)-(4) gives
\[
 M k_j/P=\sum_{h=1}^{R'}u_h T_h(j)+T_0(j)
                  +O(M n^A/(j)_H)+O(|Mc|/(Pj!)),
\]
by bounding the preceding digits. Multiply by \(P V(j)\). Subtract the simultaneous polynomial approximations; the resulting integer
\[
                 M k_j V(j)-
 P\left(\sum_{h=1}^{R'}u_h U_h(j)+U_0(j)\right)
\]
has absolute value \(o(1)\). In detail, \(|u_h|\le C n^A\), so the residual contribution is \(O(R n^{K+A+\gamma}(\alpha n)^{-s})\), the omitted prefix contributes \(O(n^{K+A+2\gamma}\alpha^{-O(T)} n^{D-H})\), and the factorial boundary is negligible. All exponent margins are strictly negative by the choices of \(s,H,\gamma\), while \(R,T,\alpha^{-O(T)}=n^{o(1)}\) by (14).

Hence the integer is zero. From (3), and \((M,P)=1\) since \(M\) is a power of an integer of magnitude at most \(J<p\) for every \(p\mid P\), we obtain \(P\mid V(j)\). Choose one prime \(p\mid P\) once for the entire given cofactor. Each possible nonzero \(V\) has coefficients of absolute value at most \(n^\gamma<p\), so it is a nonzero polynomial modulo \(p\) with at most \(D\) roots; the indices \(j\le n<p\) are distinct modulo \(p\). There are at most \((3n^\gamma)^{D+1}\) possibilities for \(V\), so altogether there are \(O(n^\epsilon)\) indices, since \(D,3^{D+1}=n^{o(1)}\) by (14). This pool of polynomials depends only on the bounds and \(n\), not on the chosen representation, recurrence, or initial values. This proves the union assertion.

This count is uniform for a fixed actual owner \(P\) and its cofactor, not a count of original factorial rows or their possible owners. No generic cofactor is guaranteed to violate the restriction.
