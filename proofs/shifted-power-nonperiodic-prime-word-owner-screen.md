# Nonperiodic automatic prime-word owner screen beyond the square-root rank cap

AI-assisted mathematics, 27 December 2026. For a fixed odd integer \(c\), \(|c|>1\), this note excludes actual high ordinary square owners under a broader binary rank-deficiency test than [the eventually periodic prime-word screen](shifted-power-automatic-prime-word-owner-screen.md). The new argument does not infer an eventually periodic sequence or use an alphabet-propagation length quadratic in the rank. It derives a short affine representation directly from a long polynomial coefficient gap and then applies [the previously checked affine Padé owner theorem](shifted-power-affine-dyadic-pade-depth.md). In particular the ordinary-owner rank cap grows almost as \(\frac12\log X/\log\log X\), rather than the square root of the word length, for polynomial-height primes. This is an actual low-rank owner exclusion, not a proof against unrestricted high-complexity singletons.

All \(\log\)'s below are natural except when explicitly \(\log_2\).

## 1. Short rational-affine representations without eventual periodicity

Let \(p\) be an odd prime with binary bit length \(L=\lfloor\log_2p\rfloor+1\), digits \(a_0,\ldots,a_{L-1}\in\{0,1\}\) in decreasing significance, and \(a_0=1\). Fix an integer \(1\le R<L\), set \(M=L-R\), and form the entire-word rectangular Hankel matrix
\[
 {\cal H}_{p,R}=(a_{u+v})_{0\le u<M,\ 0\le v\le R}.
\]
Define the coefficient bound
\[
                         K_R=2(R+1)^{(R+3)/2}.
\]
Suppose
\[
        \operatorname{rank}_{\mathbf Q}{\cal H}_{p,R}\le R,\qquad
                        2^M>K_R,\qquad p>K_R .                 \tag{1}
\]
Then there is an **exact** representation
\[
 D2^k=wp+r,\quad D,w\ge1\text{ odd},\quad r\ne0\text{ odd},
 \quad (D,|r|)=1,\quad k\ge1,
 \qquad \max(D,w,|r|)\le K_R .                                \tag{2}
\]
In particular \(\log(D|r|w)=O(R\log(2+R))\) and
\(|k-L|=O(R\log(2+R))\). There is no \(R^2\le L\) condition.

To prove (2), let \(t\le R\) be the first index for which the initial columns numbered \(0,\ldots,t\) are dependent. Since \(a_0=1\), \(t\ge1\). Choose \(t\) rows on which the first \(t\) columns have nonzero minor. Cramer's rule gives an integer dependence
\[
           \sum_{i=0}^{t}c_i a_{j+i}=0
                    \quad(0\le j<M),\qquad c_t\ne0,
\]
where each coefficient is, up to sign, a \(t\times t\) binary determinant. Every such determinant has absolute value at most
\[
                          H_t=(t+1)^{(t+1)/2}/2^t .
\]
Indeed border a binary \(t\times t\) matrix \(A\) by a first row and column of ones and replace its block with \(1-2A\). Subtracting the first row from every other row gives absolute determinant \(2^t|\det A|\), while Hadamard gives \((t+1)^{(t+1)/2}\) for the bordered \(\pm1\) matrix.

Put \(P(z)=\sum_{j=0}^{L-1}a_jz^j\), and reverse the recurrence as \(B(z)=\sum_{i=0}^{t}c_i z^{t-i}\). This polynomial has degree at most \(t\) and nonzero constant coefficient \(c_t\); the coefficients of \(BP\) at indices \(t,\ldots,M+t-1\) are all zero by the dependence.

The possible vanishing of \(B(1/2)\) can be dealt with entirely integrally, **without differentiating a high-degree power**. If \(B(1/2)=0\), divide off \(2z-1\) in \(\mathbf Z[z]\) (Gauss's lemma). Its quotient coefficients are bounded by the same \(H_t\): starting from the high-degree end, coefficient comparison in \(B=(2z-1)B_1\) gives \(b_j=2d_{j-1}-d_j\), so by descending induction \(|d_{j-1}|\le (H_t+|d_j|)/2\le H_t\). Pad by zero coefficients as needed. If \(Z=B_1P\), the long zero gap in \((2z-1)Z\) says \(Z_j=2Z_{j-1}\) for each index in that gap. All coefficients of \(Z\) are integers of absolute value at most \((t+1)H_t\). Since \(2^M>K_R\ge(t+1)H_t\), the integer before the gap must be zero (otherwise its absolute value grows by a factor \(2^M\) across the gap). Thus \(Z\) vanishes throughout the gap and at the preceding index. Repeat this division, keeping the same coefficient bound on the quotient polynomial. After all \(s\ge0\) such factors have been removed, \(B_0(1/2)\ne0\); writing \(\ell=t-s\), its degree is at most \(\ell\), and the product \(B_0P\) has zero coefficients at \(\ell,\ldots,M+t-1\). In this earliest-dependent-column construction one in fact has \(s=0\): a first division would already produce a nonzero order-\((t-1)\) dependence on all \(M\) rows, contradicting minimality of \(t\). The integral division argument also works without that minimality convention. In any event we have \(\ell\ge1\), for otherwise \(B_0\) would be a nonzero constant and that interval would force its product's initial coefficient \(B_0a_0\) to vanish.

Consequently there is an exact polynomial equality
\[
 B_0(z)P(z)=A(z)+z^{M+t}C(z),\qquad
 \deg A<\ell,\quad \deg C\le R-1-s,
\]
where a zero tail polynomial is permitted. Every coefficient in this equality is bounded by \((t+1)H_t\) in absolute value. Since \(P(1/2)=p/2^{L-1}\), define integers
\[
       U_0=2^{\ell-1}A(1/2),\qquad W_0=2^\ell B_0(1/2)\ne0.
\]
Evaluation now gives the exact integer residual
\[
       V_0=U_0\,2^L-W_0p
                =-2^{\ell+R-t-1} C(1/2).
\]
The bounds from the geometric series yield
\[
 |U_0|\le 2^\ell(t+1)H_t,\quad
 |W_0|\le 2^{\ell+1}(t+1)H_t,\quad
 |V_0|\le 2^{R+\ell-t}(t+1)H_t .
\]
All three are at most \(K_R\). For the first two use \(\ell\le t\); for the third use
\[
 2^R(t+1)H_t=2^{R-t}(t+1)^{(t+3)/2}
                                      \le(R+1)^{(R+3)/2}.
\]
The last inequality follows because \(\frac{u+3}{2}\log(u+1)-u\log 2\) is increasing for real \(u\ge1\). This also justifies the earlier bound \((t+1)H_t\le K_R\).

Change the common sign so \(W_0>0\). Then \(U_0 2^L=W_0p+V_0>0\) by \(p>K_R\), hence \(U_0>0\). Divide \(U_0,W_0,V_0\) by \(\gcd(U_0,W_0)\) to obtain \(U,W>0,V\) with \((U,W)=1\). We have \(V\ne0\), since \(U2^L=Wp\) would imply \(p\mid U\), impossible by \(p>K_R\). Also \((U,V)=(U,Wp)=1\). Put \(a=v_2(W),h=v_2(U)\). Since \(W<p<2^L\), \(a<L\); the equality gives \(v_2(V)=a\) (including when \(a=0\)), because \(p\) is odd and \(v_2(U2^L)>a\). Dividing off this common power of 2 and absorbing \(2^h\) into the exponent gives \(D=U/2^h,\ w=W/2^a,\ r=V/2^a,\ k=L-a+h\). These exactly satisfy (2).

Neither eventual boundedness of a recurrence extension, nor integrality of its future predicted digits, has been assumed.

## 2. Deletion of actual ordinary owners at the enlarged rank cap

Fix \(X<n\le2X,\ p>X,\ p^2\mid 2^n+c\), where \(p\) is ordinary to base two (that is, \(v_p(2^{\operatorname{ord}_p2}-1)=1\)). Let \(R_*(X)\ge1\) be an integer satisfying
\[
                     R_*\le \gamma\frac{\log X}{\log\log X}
                    \qquad (0<\gamma<1/2\text{ fixed}).          \tag{3}
\]
Test the entire rectangle with \(R=R_*\). For large \(X\), \(L>\log_2 X\) implies \(R<L\), \(2^{L-R}>K_R\), and \(p>K_R\), uniformly. Indeed \(\log K_R=(R+3)\log(R+1)/2+\log2\le(\gamma/2+o(1))\log X\), whereas \(L\log2\ge\log X\), \(R=o(\log X)\). The same conditions hold for any smaller tested \(R\), and a dependence on a smaller rectangle persists on a larger one by restricting the same column relation to the smaller number of rows. Thus the screen includes any such smaller recognized ranks.

By (2), any actual owner passing the deficient rank test automatically lies in the prior [actual square-owner clearance from a moving affine menu](shifted-power-affine-dyadic-pade-depth.md#4-actual-square-owner-clearance-from-a-moving-menu), with coefficient bounds \(D_*=R_{\mathrm{res},*}=W=K_R\), all polynomial in \(X\), and all its oddness, sign and coprimality hypotheses verified. That theorem supplies \(O_c((D_*R_{\mathrm{res},*}\log(2W)+W\min(D_*,R_{\mathrm{res},*}))\sqrt{X\log(2D_*R_{\mathrm{res},*})})\) candidate ordinary-owner hits over **all prime heights**. Its treatment of polynomially bounded coefficient menus already handles small prime heights directly and uses the sharp depth inequality for the sufficiently large ones; no assertion that the coefficient height is \(o(\log p)\) at the smallest allowed \(p\) is required here.

We obtain the explicit bound
\[
 \#\{\text{rows with a recognized ordinary owner}\}
     \ll_c \sqrt X\,K_R^2(1+\log K_R)^{3/2}
     = X^{1/2+\gamma+o(1)}.                                   \tag{4}
\]
For the inequality interpretation when \(R\) is below the stated cap, use \(\le X^{1/2+\gamma+o(1)}\). Since \(\gamma<1/2\), the bound is \(o(X/\log X)\), giving both integer density-one and relative prime-row density-one exclusion. It is also negligible against the actual earlier many-anchor void mass \(X(\log X)^{-o(1)}\); hence this entire automatic screen can be added to the earlier actual crt deletions without changing their hypotheses. No distribution assumption about the wild lifts has entered.

A more exact near-critical sufficient cap follows from (4): if
\[
 (R+3)\log(R+1)+\tfrac32\log\big(1+(R+3)\log(R+1)\big)
 \le \tfrac12\log X-(1+\varepsilon)\log\log X
\]
with fixed \(\varepsilon>0\), then the same conclusion holds. In particular it allows \(R\log R\le\frac12\log X-7\log\log X\) for large \(X\). The hypotheses validating (1) hold uniformly for these caps as well. This is genuinely beyond the quadratic propagation cap \(R(R+3)/2\le L\) for primes of polynomial height in \(X\).

When \(R\log(2+R)=o(\log p)\), the construction also directly satisfies the sharper affine depth theorem's short-coefficient hypothesis for any actual \(p^E\mid 2^n+c\), \(E\ge2\). Its exceptional unit pair \(D=|r|=1\) is excluded at large actual support by the rank-two integer-product box (that pair implies \(\operatorname{ord}_p(2)\le 2k=O(\log p)\)). Thus
\[
                         E(\log p)^2\ll_c n R\log(2+R)         \tag{5}
\]
uniformly along those sequences. The low ranks recognized by the previous periodic screen, including its stronger native-owner menu, may be excluded independently and simultaneously with the present ordinary-owner menu. In particular no native count upgraded to (3) is claimed. Arbitrary high-complexity private ordinary and native square owners remain open.


### Exact finite recognition check

A scan of the 38,635 primes \(2^{19}\le p<2^{20}\) used the enlarged cap \(R=6\) (all satisfy the strict height conditions). It found 32 deficient rectangles, of which 22 fail the earlier whole-word screen at its own maximal quadratic-propagation cap \(R=5\). For every recognized word, leading-column detection modulo \(65521\) is exact here because all relevant binary determinant absolute values are below that prime; integer signed minors then give the dependence. Direct integral polynomial multiplication, exact evaluation, rational reduction and odd normalization verified (2) and its coefficient bound in all 32 cases. As predicted by earliest dependence, no denominator polynomial had the forbidden root \(1/2\). Examples outside the previous screen include \(p=524309\), \(2^{19}=p-21\), and \(p=558113\), \(33\cdot2^{19}=31p+1\). No recognized prime in this finite scan was an actual square owner of \(2^n+3\) at \(n\le200\); the finite recognition check is not a proof input or any assertion about larger rows.