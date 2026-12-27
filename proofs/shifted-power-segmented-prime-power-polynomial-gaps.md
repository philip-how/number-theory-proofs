# Segmented genuine prime-power words: polynomial geometric gaps and half-word exceptions

AI-assisted unconditional partial result, 27 December 2026. The word being tested is the actual modulus \(p^E\) at \(p^E\mid2^n+c\), not the prime itself. Distinct blocks may have entirely different rational recurrences. This combines a new integral determinant gap for values of a non-power polynomial with an exact half-word count for the exceptional polynomial-power shapes. Unrestricted singleton owners remain unresolved.

Fix odd \(c\), \(|c|>1\), fixed integers \(d,E\ge2\), and genuine contacts
\[
                   X<n\le2X,\quad p>X,\quad p^E\mid2^n+c.
\]
All estimates are as \(X\to\infty\), with constants allowed to depend on \(c,d,E\). An ordinary prime is non-Wieferich to base 2. Set \(L=\lfloor\log_2(p^E)\rfloor+1,\ k=\lceil L/d\rceil,\ Y=2^k\). Left-pad the binary word of \(p^E\) by at most \(d-1\) zeros, and divide it into \(d\) blocks of \(k\) bits. Write their values \(B_j\), least significant first, \(0\le j<d\).

Each block has an individual cap \(R_j\ge0\), \(R_j(R_j+3)/2\le k\), and its \((k-R_j)\times(R_j+1)\) leading rational Hankel matrix has rank at most \(R_j\). A zero cap means an all-zero block. Put \(S=\sum R_j\), and allow every allocation with \(S\le R_*=R_*(X)\).

## 1. Exact automatic polynomial and global coefficient-pair count

Apply the checked periodic-extension construction of [the segmented prime-word proof](shifted-power-segmented-prime-word-owner-screen.md), §1, to these actual power-word blocks. Its block argument does not require primality of the represented integer. It gives
\[
 U_jY=W_jB_j+V_j,\quad 0\le U_j\le W_j\le3^{t_j},\
 |V_j|\le W_j2^{R_j-t_j},\quad 0\le t_j\le R_j,
\]
with \(U_j/W_j\) the reduced eventually periodic binary extension of order \(t_j\). In the zero-order case use \(U_j=0,W_j=1,V_j=-B_j\), with \(t_j=0\), and the zero cap gives this with \(B_j=0\). Leading padding and \(k-R_{d-1}>d-1\) for large \(k\) give \(U_{d-1}>0\).

Set \(w=\operatorname{lcm}_j W_j\). Exactly,
\[
 wp^E=F(Y),\quad
 F(T)=\sum_{j=0}^{d-1}(w/W_j)(U_jT-V_j)T^j,                 \tag{1}
\]
an integer polynomial of degree \(d\) with positive leading coefficient. Its coefficients have absolute value at most \(2\cdot3^S\) and \(w\le3^S\). Also \(S=O_d(\sqrt k)\), so these heights are \(\exp(O_d(\sqrt k))=Y^{o(1)}\).

We need a count of **pairs \((F,w)\) over all bit lengths**, not merely the earlier per-length count. For a block extension of order \(t\), its rational generating-function denominator \(Q\) is a squarefree cyclotomic product, \(\deg Q\le t\), and the reduced fractional denominator \(W\) divides \(2^tQ(1/2)\). It has \(v_2(W)\le t\). Its eventual period divides \(T_Q=\operatorname{lcm}\{m:\Phi_m\mid Q\}\) (take 1 for no factors), since the recurrence's monic annihilator is \(x^tQ(1/x)\); the zero-factor transient ends after at most \(t\) steps and the remaining roots are simple roots of unity. Equivalently the binary rational's odd denominator divides \(2^{T_Q}-1\).

The prior cyclotomic-set count uses at most \(O(t^{2/3})\) distinct indices, each \(\le2t^2\). Therefore \(\log T_Q=O(t^{2/3}\log(2+t))=o(t)\), as well as at most \(\exp(o(t))\) possible \(Q\)'s. A chosen annihilator and its first \(t\) binary digits determine the extension, giving at most \(2^t\exp(o(t))\) possible extensions. For a fixed list of extensions, restrict \(k\) to one class modulo \(\operatorname{lcm}_j T_{Q_j}\), of which there are only \(\exp(o_d(S))\). Since \(k\ge t_j\), \(U_j2^k\bmod W_j\) is fixed in this class (the \(2\)-part is zero, the odd part is periodic). Thus \(V_j\) lies in a single residue class modulo \(W_j\); its bound above permits at most \(2\cdot2^{R_j-t_j}+1\) possible values. This includes \(t_j=0\).

Multiplying the extension and residual counts, and summing over the polynomially many possible caps and orders for fixed \(d\), gives a single global bank
\[
                     A(R_*)=2^{R_*}\exp(o_d(R_*))             \tag{2}
\]
of possible pairs \((F,w)\), uniformly over all \(k\) (bounded caps use fixed constants). Moreover \(w\) alone has only \(\exp(o_d(R_*))\) possible values by the prior divisor-bank proof: each \(W_j\) divides one of the integers \(2^{t_j}Q_j(1/2)\) of size \(\le3^{R_j}\), with \(\exp(o(R_j))\) possible divisors, and \(w\) is their lcm.

## 2. Genuine factorization at the power prime

The content of \(F\) divides \(w p^E\) and is less than \(p\) for large \(k\), since \(p=Y^{d/E+o(1)}\). Hence the content divides \(w\). Make \(F\) primitive by removing it from \(F\) and \(w\); this does not enlarge (2) or the subexponential multiplier bank (each new multiplier is a divisor of the old one).

Every nonconstant primitive irreducible factor \(G\) of \(F\) has coefficient height \(\exp(O_d(S+1))\): its roots are bounded by \(1+\max|f_i|\), its integer leading coefficient divides that of \(F\), and elementary symmetric functions give the asserted fixed-degree coefficient bound. In particular its value at \(Y\) has magnitude \(Y^{\deg G+o(1)}\gg w\), eventually positive if we choose positive leading coefficient. Every such factor evaluation must be divisible by \(p\), since otherwise it divides \(w\) in absolute value by (1). If two distinct irreducible factors occur, their nonzero resultant is an integer of size \(\exp(O_d(S+1))=Y^{o(1)}<p\) by the fixed-size Sylvester determinant, but is divisible by \(p\) since they share the root \(Y\bmod p\). This is impossible. Consequently
\[
 F=G^a,\qquad a\mid E,\qquad w=w_0^a,\qquad
                       G(Y)=w_0p^e,\quad e=E/a.              \tag{3}
\]
Here \(G\) is primitive irreducible, with positive leading coefficient and nonzero constant coefficient: the sole irreducible polynomial with zero constant is \(T\) up to sign, which cannot contribute the odd prime \(p\). The multiplicity and multiplier identities in (3) follow by taking integer valuations in the positive evaluations and using \(p\nmid w\). A cyclotomic \(G\) is impossible for large supporting \(p\): its fixed degree gives bounded order \(s\) with \(p\mid Y^s-1\), hence \(\operatorname{ord}_p(2)\le sk=O_d(\log p)\), whereas the distinct rationally independent integer powers of 2 and \(-c\) of small logarithmic size give order \(\gg_c(\log p)^2\).

The primitive pair \((F,w)\) determines (3) uniquely. We split \(e\ge2\) and \(e=1\).

## 3. Integral geometric gap for the non-power case \(e\ge2\)

For this case fix \(G,w_0,e\) from a pair. Write \(g=\deg G\ge1\), and restrict \(k\equiv r\pmod e\), \(0\le r<e\). Put \(x=2^{(k-r)/e}\). Then
\[
                         w_0 p^e=G(2^r x^e).                 \tag{4}
\]
Let \(H\ge2\) bound the absolute coefficients of \(G\) and \(w_0\). The positive real \(e\)-th root in (4) admits a polynomial asymptote
\[
                          p=P_0(x)+O_{d,E}(H^{C_{d,E}}/x),    \tag{5}
\]
with \(P_0\) a real polynomial of degree at most \(g\), uniformly for \(x\ge H^{C_{d,E}}\) after enlarging the constant. Indeed factor out the positive leading term \(A2^{rg}x^{eg}/w_0\) and expand the analytic function \((1+\sum_{j=1}^g b_j z^j)^{1/e}\) at \(z=x^{-e}\), whose coefficients satisfy \(|b_j|\ll_{d,E}H\). Truncate after degree \(\lfloor g/e\rfloor\); the leading factor \(x^g\) leaves only integral nonnegative powers of \(x\) in the polynomial part, while the remainder exponent is \(g-e(\lfloor g/e\rfloor+1)\le-1\). For \(|z|\le1/(C H)\), the finite Taylor coefficients and analytic remainder constants are bounded by a fixed power of \(H\) (e.g. on the disk \(|z|\le1/(2C H)\) the branch at 1 stays in an absolute bounded disk and Cauchy's estimate gives these bounds). The leading-root factor is also bounded by a fixed power of \(H\). This proves (5).

Take \(g+2\) distinct powers \(x_i\) satisfying (4) with integer positive \(p_i\). The integer determinant with rows
\[
                          (1,x_i,\dots,x_i^g,p_i)
\]
is divisible by \(x_{\min}^{s_g}\), \(s_g=g(g+1)/2\), since the \(x_i\) are powers of 2. But subtract the linear combination \(P_0\) of the first \(g+1\) columns from the last. The determinant expansion and (5) bound its absolute value by
\[
                 (g+2)!\,O_{d,E}(H^{C_{d,E}})\,
                                     x_{\max}^{s_g}/x_{\min}. \tag{6}
\]
If \(x_{\max}\le x_{\min}^{1+\delta_g}\), with \(\delta_g=1/(2(s_g+1))\), this is strictly less than \(x_{\min}^{s_g}\) when \(\log H=o(\log x_{\min})\). Hence the determinant vanishes. The actual coefficient bound in §§1--2 gives \(\log H=O_{d,E}(\sqrt{k_{\min}})=o(\log x_{\min})\) uniformly as the minimal actual \(k\) in a tested group tends to infinity.

If there are more than \(g+1\) points in such a group, interpolate a rational polynomial \(P\) of degree \(\le g\) through any \(g+1\) of them. All further points lie on \(P\) by the vanishing determinants and the Vandermonde full rank. The polynomial \(w_0P(x)^e-G(2^r x^e)\) is not identically zero: \(G\) is separable and has nonzero roots, so its composition \(G(2^r x^e)\) has only simple roots in \(\mathbb C\), and cannot be an \(e\)-th power up to scalar. It has degree at most \(ge\), so the entire group contains at most \(ge\) points (also covering the case \(\le g+1\)). This is a geometric packing bound on the true exponents \((k-r)/e\).

For actual contacts \(p>X\), \(p^E\le|2^n+c|\) and \(p=Y^{d/E+o(1)}\), so \(\log X\ll_{d,E} k\ll_{d,E} X\). Partition \((k-r)/e\) into geometric blocks with ratio \(1+\delta_g\), starting at a constant multiple of \(\log X\). In every such block at most \(ge\) actual points occur, because the preceding determinant argument applies to their own smallest \(x_i\) and their largest, with the short coefficient bound from the smallest actual \(k_i\). There are \(O_{d,E}(\log X)\) blocks and only \(e\) residues. In addition, the sum of \((\log p)^{-s}\) over represented primes at each pair, for every fixed \(s>0\), is
\[
                         O_{d,E,s}((\log X)^{-s}),             \tag{7}
\]
since \(\log p\asymp_{d,E}k\) and the blocks are multiplicatively spaced with bounded occupation. A single \(k\) determines at most one positive root throughout. This proves the nonlinear counterpart of [the affine prime-power gap](shifted-power-actual-prime-power-word-multiplicative-gaps.md), §1.

## 4. The exact polynomial-power exception \(e=1\)

In (3) this means \(a=E\) and \(d=Eg\), with the actual prime itself given by \(w_0p=G(Y)\), \(G\) primitive irreducible noncyclotomic of degree \(g\), and all coefficient heights \(\exp(O_d(S+1))\). For \(g\ge2\), the [moving polynomial Padé theorem](shifted-power-moving-polynomial-pade-depth.md) applies exactly as in the earlier segmented prime-word proof, since \(p\nmid w_0\) and its leading coefficient, its roots obey the short-height hypothesis and the true contact is \(p^E\mid2^n+c\). It gives \(k\ll_{c,d,E}\sqrt{X(1+S)}\).

For \(g=1\), write \(G(T)=a_1T+a_0\) with \(a_1>0,\ a_0\ne0,\ (a_1,|a_0|)=1\). Since \(p\) is odd and \(k\gg\log|a_0|\), \(v_2(w_0)=v_2(a_0)\); divide this common power of 2 and absorb \(v_2(a_1)\) into the exponent. The resulting \(D2^{k'}=wp+r\) has odd \(D,w,r\), \(D,w>0,\ r\ne0,\ (D,|r|)=1\) and short coefficients \(\exp(O_d(S+1))\), \(k'=k+O_d(S+1)\). The unit pair \(D=|r|=1\) is impossible at large actual support by the order box. The [affine Padé theorem](shifted-power-affine-dyadic-pade-depth.md) now gives the same bound. Hence in either degree
\[
                        L\ll_{c,d,E}\sqrt{X(1+R_*)}.          \tag{8}
\]

A stronger per-length word count comes from the power shape itself, without assuming (3). When \(d=Eg\), the **top \(g\) blocks** of \(p^E\) determine its leading value \(B=\lfloor p^E/Y^{d-g}\rfloor\). The interval
\[
                  B Y^{d-g}\le p^E<(B+1)Y^{d-g}
\]
admits only \(O_{d,E}(1)\) integer roots \(p\) at this bit length: \(p\ge2^{(L-1)/E}\ge2^{-d/E}Y^g\), and the mean-value derivative bound for \(p^E\) gives an interval of bounded root width. The **bottom \(g\) blocks** independently determine the residue \(p^E\bmod Y^g\). Since \(p\) is odd and \(p<Y^g\), at most \(2E\) candidate roots are possible from this residue. Indeed the odd unit group modulo \(2^{gk}\) is \(C_2\times C_{2^{gk-2}}\) for \(gk\ge3\), whose \(E\)-th-power kernel has cardinality \(\le2E\) (small moduli are immediate). These two groups of \(g\) blocks are disjoint because \(E\ge2\). At least one has cap sum \(\le S/2\), so the standard per-length block word count of [the segmented proof](shifted-power-segmented-prime-word-owner-screen.md), §2, bounds the number of possible \(p\)'s by
\[
                           A_{1/2}(R_*)=2^{R_*/2}\exp(o_d(R_*)).           \tag{9}
\]
Summing over the polynomially many cap allocations changes only the subexponential factor. Count all possible words on the cheaper side, not their joint distribution with the other side. The bound holds for any segmented power word with \(E\mid d\); in particular it applies to the exact polynomial-power exception.

## 5. Actual row counts, ordinary and native

For ordinary prime owners the true \(p^E\)-hit period is \(p^{E-1}\operatorname{ord}_p2>X\), so at most one row per actual prime. The non-power branch has at most \(O_{d,E}(A(R_*)\log X)\) candidates by §3 and (2). The exception \(e=1\) has at most \(O_{c,d,E}(A_{1/2}(R_*)\sqrt{X(1+R_*)})\) by (8)--(9). Thus the total ordinary count is
\[
 \ll_{c,d,E} A(R_*)\log X+A_{1/2}(R_*)\sqrt{X(1+R_*)},        \tag{10}
\]
where the second term is omitted if \(E\nmid d\). In particular \(R_*\le\gamma\log X\) for any fixed \(\gamma<1/\log2\) gives \(o(X/\log X)\) without a prime-height cap, doubling the earlier segmented whole-prime logarithmic cap in this different power-word setting. Additionally, if \(E\mid d\) and only polynomial-height roots \(p\le X^B\) for fixed \(B\) are considered, (9) over \(O_{B,E}(\log X)\) lengths alone gives \(o(X/\log X)\) up to \(R_*\le\gamma\log X\) for every fixed \(\gamma<2/\log2\). All block square-root propagation restrictions remain in force, so this latter total cap can exceed the actual individual cap sum at polynomial heights.

For all owners, let \(\alpha\) be any root of the primitive irreducible \(G\) in (3). In the dependent branch (the three numbers \(2,|c|,\alpha\) are multiplicatively dependent), the same algebraic-height count as [the segmented prime-word proof §2](shifted-power-segmented-prime-word-owner-screen.md) applies: a nonzero power of \(\alpha\) is rational supported on \(2c\), conjugate ratios have bounded-degree root-of-unity orders, so \(\alpha^{J_d}\) for fixed \(J_d\) is rational on that support and has logarithmic height \(O_d(1+S)\). There are polynomially many such rationals in \(1+R_*\), hence polynomially many primitive normalized \(G\)'s. The finite choices of \(a\), and the subexponential multiplier bank for \(w\) (also for its root \(w_0\)), give a pair bank
\[
                             B(R_*)=\exp(o_{c,d,E}(R_*)).      \tag{11}
\]
The same bound holds for dependent actual prime candidates at a fixed bit length in the \(e=1\) case.

For an independent \(\alpha\), the true lifted period \(T_p=\operatorname{ord}_{p^E}2\gg_{c,d,E}(\log p)^3/(1+R_*)\). To justify this even in the non-power branch, write \(A\) for the leading coefficient of \(G\), \(\beta=A\alpha\) algebraic integral. The nonzero algebraic integer \(AY-\beta\) has norm \(A^{g-1}G(Y)=A^{g-1}w_0p^e\); thus there is a prime ideal over \(p\) dividing it, and \(p\nmid A w_0\) by short heights. At that ideal \(\alpha\equiv Y\bmod\mathfrak p\); the three independent generators lie in the residue subgroup generated by \(2,-1\), of size at most \(2\operatorname{ord}_p2\). A box of exponents \(\asymp\log p,\log p,\log p/(1+R_*)\) gives distinct algebraic rational products by independence; clearing denominators by powers of \(A\), a nonzero cross-difference has every conjugate of size \(<p^{1/(2d)}\) using the fixed-degree height bound and sufficiently small box constants. Its norm is \(<p\), so it cannot vanish modulo any ideal over \(p\). This argument does not require the ideal to have norm exactly \(p\) or valuation one. It proves the asserted period bound; if the last side is shorter than one, keep exponent zero, which then gives at least the required bound. In the dependent branch the ordinary distinct-product box already gives \(T_p\gg_c(\log p)^2\).

Every contact costs at most \(1+X/T_p\) integer rows. For the non-power branch, sum using (7) over the independent and dependent pair banks, giving
\[
 \ll A(R_*)\log X+
 X\left(\frac{A(R_*)(1+R_*)}{(\log X)^3}+\frac{B(R_*)}{(\log X)^2}\right).
\]
For the power exception sum over the bit lengths (8), with their half count and dependent bank; the bound is
\[
 \ll (A_{1/2}(R_*)+B(R_*))\sqrt{X(1+R_*)}
   +X\left(\frac{A_{1/2}(R_*)(1+R_*)}{(\log X)^2}
                              +\frac{B(R_*)}{\log X}\right).
\]
Both are negligible against \(X(\log X)^{-o(1)}\) for any fixed \(\gamma<3/\log2\) and \(R_*\le\gamma\log\log X\).

For prime rows use Brun--Titchmarsh for the single reduced phase at \(T_p\le X^{1/2}\) (nonreduced phases cannot contain prime \(n>X\)), costing \(O(X\log\log X/(T_p\log X))\). The same weighted sums are then \(o(X/\log X)\). For \(T_p>X^{1/2}\), the non-power candidate count times \(1+\sqrt X\) is negligible. For the exception, sum \(1+O(X/\max\{X^{1/2},L^3/(1+R_*)\})\) in the independent branch, splitting at \(L=((1+R_*) X^{1/2})^{1/3}\); this gives \(O(\sqrt{X(1+R_*)}+(1+R_*)^{1/3}X^{2/3})\) times \(A_{1/2}\). In the dependent branch use \(L^2\) and split at \(X^{1/4}\), giving \(O(\sqrt{X(1+R_*)}+X^{3/4})\) times \(B\). Both are again negligible. This yields the relative-prime-density-one conclusion at the same all-owner cap, improving the prior \(2/\log2\) cap in the distinct segmented power-word setting.

The strict ordinary and all-owner deletion counts are simultaneous with the prior actual CRT void rows of mass \(X(\log X)^{-o(1)}\); no extra hypothesis is needed for these word screens. No assertion that a generic owner satisfies any tested segmented deficiency is made.

### Finite exact consistency check

An independent integer/rational construction tested primes \(127\le p<32768\), modulus \(p^2\), block counts \(d=2,3,4\), using the largest permitted cap in each block and keeping the leading-padding condition. Of 10,304 eligible prime/block-count pairs, 8 had every block deficient (4, 1, 3 by block count). Each was reconstructed by signed binary minors, exact rational recurrent extension and the integral polynomial identity (1); the reduced denominator's odd part divided \(2^T-1\) at its actual period. Five had the exact polynomial-square form after primitive normalization. Examples include \(p=127\) and \(8191\) with \(F(T)=(T-1)^2,w=1\), \(p=257\) with \(F(T)=(T+2)^2,w=4\), \(k=9\), and \(p=2111\) with \(F(T)=(T^2+2T-2)^2,w=4\), \(k=6,d=4\). The top and bottom half-block root restrictions were checked on all seven recognized even-block-count cases, including exact binary lifting of the bottom square-root class (at most four roots). These are checks of the arithmetic word reconstruction and the two kinds of power shapes, not claims of actual shifted-power square ownership or of the asymptotic factorization hypotheses at small primes.