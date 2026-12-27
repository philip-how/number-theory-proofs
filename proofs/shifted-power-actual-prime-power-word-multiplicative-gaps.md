# Multiplicative gaps for genuine square-modulus binary words, and doubled automatic owner caps

AI-assisted partial result, 27 December 2026. This proof is unconditional and concerns the actual integer **prime-power modulus** at a true contact, rather than the prime itself. The new square/power spacing argument counts a short affine coefficient pair only once per multiplicatively spaced group of bit lengths. It does not assume a distribution for Fermat quotients or solve the unrestricted singleton problem.

Let \(c\) be fixed, odd, \(|c|>1\), and let \(E\ge2\) be a fixed integer. Consider actual contacts
\[
 X<n\le2X,\qquad p>X,\qquad p^E\mid 2^n+c,\qquad 2^n+c\ne0
\]
at odd primes. Logs without a subscript are natural. An ordinary prime has \(v_p(2^{d_p}-1)=1\), where \(d_p=\operatorname{ord}_p(2)\).

## 1. An exact gap lemma for odd integral powers with a moving residual

Fix \(0<\eta<1\). Suppose an actual modulus power has a representation
\[
 D2^k=w p^E+r,\qquad k\ge1,\quad D,w\ge1,\quad
 \max(D,w)\le p,\quad 0<|r|\le p^{E-1-\eta}.                 \tag{1}
\]
Here \(p\) may be any positive odd integer exceeding \(X\); primality is not needed for the gap argument. For each fixed pair \((D,w)\), each congruence class of \(k\bmod E\), and any fixed exponent \(s>0\), the representations with \(k=O(X)\) have
\[
 \#\{\text{representations}\}\ll_{E,\eta}\log X,\qquad
 \sum_{\text{representations}}(\log p)^{-s}
                     \ll_{E,\eta,s}(\log X)^{-s}.             \tag{2}
\]
The implicit constant in \(k=O(X)\) may be fixed in these bounds.

To prove this, take two distinct representations of the same pair and class, with \(k_2=k_1+Eh\), \(h\ge0\) (order by \(k\)). Since
\[
 \frac{D2^{k_i}}{wp_i^E}=1+\frac{r_i}{wp_i^E}
                                  =1+O(X^{-1-\eta}),
\]
one has \(p_2^E/(2^{Eh}p_1^E)\le2\) for large \(X\), uniformly. If \(h=0\) and the representations are distinct, their odd roots differ; if \(h>0\), the odd \(p_2\) cannot equal the even \(2^h p_1\). In either case the nonzero integer \(p_2-2^h p_1\) has absolute value at least 1. The exact difference of powers gives
\[
 w(p_2^E-(2^h p_1)^E)=2^{Eh}r_1-r_2.
\]
Factoring the left side and using positivity of the roots bounds its absolute value below by \(w2^{(E-1)h}p_1^{E-1}\). On the other hand, using the above ratio bound,
\[
 |2^{Eh}r_1-r_2|
 \le 2^{Eh}p_1^{E-1-\eta}
      +2\cdot2^{(E-1-\eta)h}p_1^{E-1-\eta}
 \le 3\cdot2^{Eh}p_1^{E-1-\eta}.
\]
Consequently
\[
                         2^h\ge \frac{w p_1^\eta}{3}.          \tag{3}
\]
This makes \(h=0\) impossible for two distinct representations for large \(X\), so each \(k\) has at most one root. For \(h>0\) it yields \(h\ge(\eta/2)\log_2 p_1\) for large \(X\).

By (1),
\[
 (E-1)\log_2p-1\le k\le(E+1)\log_2p+1.                       \tag{4}
\]
Thus \(k_2\ge(1+\eta/4)k_1\) for large \(X\), since \(E/(E+2)\ge1/2\). The \(k\)'s start at \(\gg_E\log X\) and remain \(O(X)\), so their number is \(O_\eta(\log X)\) and their negative \(s\)-th powers form a geometric sum \(O_{\eta,s}((\log X)^{-s})\). Formula (4) transfers the latter to \(\log p\), proving (2). We retain only a fixed number \(E\) of congruence classes throughout. For actual contacts (1), \(k\le2X+O_c(1)+\log_2 w\) follows from \(p^E\le|2^n+c|\); (4) or \(w\le p\) therefore gives \(k=O_E(X)\).

In particular, if a menu of possible coefficient pairs has cardinality \(A\), its actual contact primes contribute \(O_{E,\eta}(A\log X)\) distinct candidates, and their sum of \((\log p)^{-s}\) is \(O_{E,\eta,s}(A(\log X)^{-s})\). The menu may contain pairs selected adaptively from real digit strings. A count of pairs, not of triples \((D,w,r)\), is enough. The residual can move with \(p\) all the way up to the bound in (1). Ordinary contacts have exact period \(p^{E-1}d_p>X\) by LTE; each ordinary prime contributes at most one actual row. Thus its row count is at most the candidate count.

## 2. A nonperiodic prefix Hankel screen on the actual power \(p^E\)

Write \(N=p^E\), \(L=\lfloor\log_2N\rfloor+1\), and let \(a_0,\dots,a_{L-1}\) be its canonical binary digits in decreasing significance. In particular \(a_0=1\). Choose any prefix length \(H\le L\) and integer \(1\le R<H\), put \(M=H-R\), and use
\[
 {\cal H}_{N,H,R}=(a_{u+v})_{0\le u<M,\ 0\le v\le R},\qquad
 K_R=2(R+1)^{(R+3)/2}.
\]
Suppose \(\operatorname{rank}_{\mathbf Q}{\cal H}_{N,H,R}\le R\), \(2^M>K_R\), and \(p>K_R\). Then there is an exact normalized representation
\[
 D2^k=wN+r,\qquad D,w\ge1\ {\rm odd},\quad r\ne0\ {\rm odd},
 \quad (D,|r|)=1,\quad k\ge1,
 \quad D,w\le K_R,\quad |r|\le 2^{L-H}K_R.                  \tag{5}
\]
This is the prefix extension of [the earlier nonperiodic whole-prime bordered-gap argument](shifted-power-nonperiodic-prime-word-owner-screen.md). For clarity the height and coprimality steps here do not presume the integer \(N\) is prime.

Choose the earliest dependent leading column \(t\le R\). Since \(a_0=1\), \(t\ge1\). The signed binary \(t\times t\) minors of \(t\) independent rows give coefficients \(c_i\) with \(c_t\ne0\) for \(\sum_{i=0}^t c_i a_{j+i}=0\) on \(0\le j<M\). The bordered binary Hadamard bound from the cited proof is
\[
 H_t=(t+1)^{(t+1)/2}/2^t,\qquad |c_i|\le H_t.
\]
Let \(P=\sum_{j=0}^{L-1}a_jz^j\), \(B=\sum_{i=0}^tc_i z^{t-i}\). The coefficients of \(BP\) vanish for indices \(t,\dots,M+t-1\). If \(B(1/2)=0\), divide integrally by \(2z-1\) using Gauss's lemma. The quotient coefficients are still bounded by \(H_t\) by descending coefficient comparison. Writing \(BP=(2z-1)B_1P\), the coefficients of \(B_1P\) double successively over the zero gap; their absolute values are bounded by \((t+1)H_t\le K_R<2^M\), so the coefficient before the gap is zero as well as all those inside it. This yields a shorter nonzero dependence on all the same \(M\) rows, contradicting earliest \(t\). Therefore \(B(1/2)\ne0\).

Write
\[
 BP=A(z)+z^{M+t}C(z),\quad \deg A<t,\quad \deg C\le L-M-1
\]
and evaluate at \(z=1/2\). The integers \(U_0=2^{t-1}A(1/2)\), \(W_0=2^tB(1/2)\ne0\) have
\[
 V_0=U_0 2^L-W_0 N=-2^{L-M-1} C(1/2).
\]
Every product coefficient has absolute value at most \((t+1)H_t\). Hence
\[
 |U_0|,|W_0|\le2^{t+1}(t+1)H_t\le K_R,\quad
 |V_0|\le2^{L-M}(t+1)H_t\le2^{L-H}K_R.
\]
For the last inequality use \(2^R(t+1)H_t=2^{R-t}(t+1)^{(t+3)/2}\le(R+1)^{(R+3)/2}\); the monotonicity check is exactly that of the cited proof. The strict gap condition implies \(2^{L-H}K_R<2^{L-R}\le N\). After choosing the common sign so \(W_0>0\), one has \(U_0>0\) as well. Reducing the common gcd gives \(U,W>0,V\) with \((U,W)=1\) and \(U2^L=WN+V\). Since \(U<p\), the only prime factor of \(N\) cannot divide \(U\); thus \(V\ne0\), \((U,V)=1\). If \(a=v_2(W)\), \(b=v_2(U)\), then \(a<L\), and \(v_2(V)=a\) since \(N\) is odd. Set \(D=U/2^b,\ w=W/2^a,\ r=V/2^a,\ k=L-a+b\). All parts of (5) follow.

Now use the rank cap \(R_*=R_*(X)\ge1\) with
\[
             R_*\le\gamma\frac{\log X}{\log\log X},
                           \qquad 0<\gamma<1.                \tag{6}
\]
The bank of pairs \((D,w)\) in (5), for *any* prefix and \(R\le R_*\) meeting the stated size conditions, has size at most \(K_{R_*}^2\), and \(K_{R_*}\le X^{\gamma/2+o(1)}<p\). For the full word \(H=L\) all the gap, residual and size conditions hold for large \(X\), taking any fixed \(0<\eta<1/2\). For a shorter prefix the same count applies whenever the actual extracted residual satisfies \(|r|\le p^{E-1-\eta}\). A simple a priori sufficient prefix length is
\[
            H\ge\left\lceil(1+\eta)\log_2p+\log_2K_{R_*}+1\right\rceil,
                                                               \tag{7}
\]
which is at most \(L\) for large \(X\) since \(\eta+\gamma/2<1\le E-1\). It automatically verifies \(2^{H-R}>K_R\) and the residual bound by (5), using \(L\le E\log_2p+1\). At \(E=2\) and heights much greater than polynomial in \(X\), (7) uses only a fraction \(1/2+\eta/2+o(1)\) of the squared modulus digits. For \(E>2\) its fraction can be even smaller. A more adaptive test on a shorter prefix may use the exact residual rather than this worst-case height bound; no choice of prefix or dependence is fixed in advance.

By (2) the actual ordinary rows recognized by this screen, at **all prime heights**, number
\[
 \ll_{E,\eta} K_{R_*}^2\log X
                      \le X^{\gamma+o(1)}=o(X/\log X).         \tag{8}
\]
Thus almost every integer row and relatively almost every prime row excludes all these actual ordinary prime-power moduli, including moduli whose roots have high binary complexity. There is no use of Padé, logarithmic forms, or a prime-height hypothesis in (8); the compulsory power shape supplies the gap. A more precise sufficient cap follows from
\[
             (R_*+3)\log(R_*+1)\le\log X-(2+\epsilon)\log\log X
\]
for fixed \(\epsilon>0\). In particular \(R_*\log R_*\le\log X-7\log\log X\) suffices for large \(X\). This nearly doubles the earlier nonperiodic *prime-word* rank cap in its distinct power-word setting.

## 3. Eventually periodic power words: a sharper pair bank and a doubled logarithmic rank cap

Use instead the [prior eventually periodic whole-prime recurrence construction](shifted-power-automatic-prime-word-owner-screen.md) on the digits of \(N=p^E\) itself. Here \(R(R+3)/2\le L\), \(H=L\), and the rectangle is deficient. The cited symmetric-power argument gives an eventually periodic binary extension \(Y=U/W\) in lowest terms from an order \(1\le t\le R\) relation. Its matched prefix has length \(L-R+t\); its reduced denominator divides \(2^t Q(1/2)\), where \(Q\) is a squarefree cyclotomic product with \(\deg Q\le t\). Exactly as in that proof,
\[
 U2^L=WN+V,\quad 1\le U\le W\le3^R,\quad |V|\le3^R.
\]
Under the adaptive quadratic bound, \(3^R\le p^{o(1)}\) uniformly for \(p>X\) as \(X\to\infty\) (fixed \(E\)). Thus \(U<p\), and normalizing exactly as in (5) gives odd \(D,w,r\), \((D,|r|)=1\), \(k\ge1\), all three coefficients \(\le3^R\) in absolute value. Conditions (1) hold, say with \(\eta=1/2\), for large \(X\).

Crucially the pair \((D,w)\) depends only on the extension \(U/W\), not on bit length or unmatched suffixes. The cited paper's cyclotomic-set enumeration gives at most \(\exp(O(R_*^{2/3}\log(2+R_*)))\) allowed squarefree cyclotomic sets of degree at most \(R_*\). A nilpotent zero-factor padding and first \(t\) digits determine the extension, as the recurrence's monic integral annihilator has degree \(t\). Summing over \(1\le t\le R_*\), all possible rational extensions, hence all normalized odd pairs, have number at most
\[
                 A(R_*)=2^{R_*}\exp(o(R_*)).                 \tag{9}
\]
The explicit subexponential error term may be that in the cited paper (absorbing polynomial factors). This counts the pairs over **all lengths at once**. The normalized odd multiplier \(w\) divides one of the integers \(2^tQ(1/2)\) of magnitude \(\le3^{R_*}\); the same divisor bank proof gives only \(\exp(o(R_*))\) possible \(w\)'s.

Take any global cap \(R_*(X)\) and use
\[
 R_L=\min\left\{R_*,\left\lfloor(\sqrt{8L+9}-3)/2\right\rfloor\right\};
\]
a smaller positive tested deficient width is included, by restricting its relation to the fewer rows at width \(R_L\). Combining (2) and (9) proves
\[
          \#\{\text{actual recognized ordinary rows}\}
                          \ll_E A(R_*)\log X.                \tag{10}
\]
In particular for any fixed \(\gamma<1/\log2\), \(R_*\le\gamma\log X\) gives \(o(X/\log X)\). The adaptive propagation bound remains necessary; no \(R^2\le L\) restriction is imposed in the separate nonperiodic theorem (8). Again this doubles the prior \(1/(2\log2)\) logarithmic complexity cap for its corresponding, but different, whole-prime screen.

## 4. All owners, including native primes

There is a stronger weighted consequence of the gap lemma even when the lifted period is not inflated by \(p\). At any true contact, \(T=\operatorname{ord}_{p^E}(2)\gg_c(\log p)^2\): the integer products \(2^u(-c)^v\) with \(0\le u,v\le\delta_c\log p\) are distinct by multiplicative independence, of absolute value \(<p/3\) for a small fixed \(\delta_c>0\), and lie in \(\langle2\bmod p^E\rangle\). Each actual prime has only one phase modulo \(T\), costing at most \(1+X/T\) integer rows. Therefore the menu of \(A\) pairs with (1) contributes at most
\[
             O_{E,\eta,c}\big(A(\log X+X/(\log X)^2)\big).      \tag{11}
\]
For prime exponents, a phase modulo \(T\le X^{1/2}\) containing a prime row \(n>X\) must be reduced. Brun--Titchmarsh and \(\varphi(T)\gg T/\log\log(3T)\) give \(O(X\log\log X/(T\log X))\) prime rows per candidate in this branch. For \(T>X^{1/2}\), the trivial bound \(1+\sqrt X\) suffices. Consequently (11) gives relative-density-one prime-row clearance if \(A=o((\log X)^2/\log\log X)\); the corresponding integer condition is \(A=o((\log X)^2)\). For the nonperiodic prefix screen these follow from \(R_*\log R_*\le(2-\epsilon)\log\log X\) with fixed \(\epsilon>0\).

For the full-word variants we have the additional short residual bound \(|r|\le K\) as well as \(D,w\le K\), with \(K=K_{R_*}\) for §2 or \(K=3^{R_*}\) for §3. In the native-range caps below \(K\) is polylogarithmic in \(X\), though the periodic discussion also allows its adaptive bound. The three positive rational numbers \(2,|c|,D/|r|\) all lie in \(\langle2,-1\bmod p^E\rangle\) as units, by (1) and the actual owner identity. If they are multiplicatively independent, take a box of nonnegative exponent vectors with side lengths \(\asymp_c\log p,\log p,\log p/\log(2K)\), counting the zero exponent as an available point even for the shortest side. With sufficiently small fixed constants their numerator and denominator sizes are \(<p^{1/3}\). The products are distinct as rationals and remain distinct modulo \(p^E\) by the nonzero cross-difference bound. The group has size at most \(2T\), hence
\[
                      T\gg_c\frac{(\log p)^3}{\log(2K)}.
\]
The gap-weighted sum (2) contributes a full \((\log X)^{-3}\), rather than losing a power through a length-by-length sum.

In the dependent branch write \(|c|=c_0^a\), where \(c_0>1\) is not a proper integral power. Since \(D/|r|\) is odd as a rational, taking \(2\)-adic valuations of a multiplicative relation removes the exponent of 2. Taking the remaining prime valuations and using the primitive valuation vector of \(c_0\) yields \(D/|r|=c_0^j\) for an integer \(j\). Since \((D,|r|)=1\), \(D=1\) or \(D=c_0^j\) for \(j\ge1\). Thus the number of possible *pairs* \((D,w)\) of this branch is at most \(B=O_c(K\log(2K))\) in §2; in §3 it is only \(B=\exp(o(R_*))\) by the multiplier bank and \(O_c(1+R_*)\) choices of \(D\). These are pair counts; the residual signs and the choices of \(r\) are already permitted by the gap lemma. If more than one representation is recognized at a prime, one may choose one or simply upper bound by all represented primes, with either branch counted at every pair which qualifies.

Combining all the pair counts gives the integer-row bound
\[
 \ll_{E,\eta,c} A\log X
   +X\left(\frac{A\log(2K)}{(\log X)^3}
                       +\frac B{(\log X)^2}\right).          \tag{12}
\]
For prime rows the analogous bound is
\[
 \ll_{E,\eta,c} A\log X(1+\sqrt X)
  +\frac{X\log\log X}{\log X}
       \left(\frac{A\log(2K)}{(\log X)^3}
                       +\frac B{(\log X)^2}\right).          \tag{13}
\]
Thus the full-word nonperiodic screen, with \(A=K_{R_*}^2\), excludes **all** actual owners on density-one integer rows and relatively density-one prime rows whenever \(R_*\log R_*\le(3-\epsilon)\log\log X\), fixed \(\epsilon>0\) (bounded \(R_*\) included). The dependent term is negligible since \(B\ll K_{R_*}\log(2K_{R_*})=(\log X)^{(3-\epsilon)/2+o(1)}\).

For the periodic screen, \(A=A(R_*)\), \(B=\exp(o(R_*))\), and \(\log(2K)\ll1+R_*\). The all-owner cap is therefore \(R_*\le\gamma\log\log X\) for every fixed \(\gamma<3/\log2\), improving the former whole-prime \(2/\log2\) cap in this power-word setting.

These deletion counts are negligible against the previous actual CRT-void mass \(X(\log X)^{-o(1)}\) of [the many-anchor theorem](finite-interval-ac0-crt-void-transfer.md) at every strict ordinary and all-owner cap just stated. They can be imposed simultaneously on those same actual rows, without altering any earlier hypotheses. The word being tested here belongs to the actual prime-power modulus, not its root or the quotient in \(2^n+c\). Generic high-complexity ordinary and native singleton owners are not excluded.

## Exact finite consistency checks

An exact prefix test scanned the 155,439 primes \(2^{10}\le p<2^{21}\), using \(N=p^2\), \(R=3\) and \(H=\lceil(21/20)\log_2p\rceil\). There were 16 deficient prefix rectangles (modular elimination at 65,521 is exact here by the small binary determinant bound). Integer signed minors, full polynomial multiplication, exact evaluation and odd normalization verified (5) for all 16. Five had the additional exact residual inequality \(|r|^{20}\le p^{19}\); all five fail the entire-word test at the same rank \(R=3\). These are:
\[
\begin{array}{c|r|r|r|r|r|r}
p&L&H&D&w&r&k\\\hline
3547&24&13&3&1&1703&22\\
10837&27&15&7&1&-57&24\\
12953&28&15&5&1&-8049&25\\
146543&35&19&5&1&-14369&32\\
1816187&42&22&3&1&-335641&40
\end{array}
\]
In each case \(D2^k=wp^2+r\) exactly; this illustrates that the shorter prefix screen is not equivalent to whole-word deficiency.

A separate exact integer enumeration took \(E=2,3,4\), positive coprime odd \(D,w\le31\), \(1\le k\le120\), and odd integral roots \(p\ge1000\) with \(0<|r|^{10}\le p^{10(E-1)-1}\). Integer root bracketing and direct substitution found 617 representations (221, 210, 186 by exponent), with no duplicate root at a given \(D,w,k\). All 199 successive within-pair and within-\(k\bmod E\) differences passed the exact difference-of-powers identity and the claimed lower and upper gap bounds; the largest such list contained six elements. These finite checks concern the digit and integral-power spacing lemmas, not a claim that the enumerated roots are all primes or actual owners for the fixed shift. The proof above does not depend on the finite computations.