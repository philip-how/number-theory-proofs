# Fourth-digit determinant gain on the main asymmetric strip

*AI-assisted proof note. This is an unconditional refinement of the base-2 non-Wieferich density, not a squarefreeness result for any fixed shift.*

The lower relative natural density of primes \(p\) with \(2^{p-1}\not\equiv1\pmod{p^2}\) exceeds \(0.3355136\). On top of the [third-digit bound](non-wieferich-density-general-third-digit.md), we save another \(n^2/768+o(n^2)\) in the determinant height.

## Local form and kernels

Use notation and the normalization of the third-digit note: the matrix at \(p\) is the symmetric \(p^2L\), multiplied in row and column \(k\) of the \(x\)-block by \(1+kp/(2x)\). Work in the strip \(7/12<u=p/n<2/3\). Put \(q=(p-1)/2\), \(E=\{y\le q:y\text{ even}\}\), \(O=\{x\le q:x\text{ odd}\}\), \(S=E\cap(p/3,p/2)\). Small primes and \(O(1)\) boundary centers may be omitted; at bounded digit depth, removal changes the relevant valuations by only \(O(1)\). When omitting even centers, impose their additional Cauchy vanishing conditions below, so that the formulas using the full \(E\) still apply.

Every odd profile has branches \((-1,0,1)\), leading values \(U=(-1,0,-1)\), \(V=(-5,0,-5)\), and first kernel \(w=(1,5,1)\), with charge \(A=7,B=-2\). At even centers, the only singular profile is the complete \((-1,0,1)\) below \(p/3\), with \(U=(1/2,0,1/2)\), \(V=(7/4,0,7/4)\) and kernel \((1,7/2,1)\); its first divided cross charge with \(w\) is \(-18\). Call \(y\) terminal when its branch set is \((-2,-1,0)\) and \(y>p/3\), equivalently \(y/p>\max(7/(8u)-1,2-1/u,1/3)\) up to endpoints. The terminal \(U,V\) and inverse vector \(t=(-3/2,-5/2,1/2)\) are given in the third-digit note.

For completeness, the other even nonsingular profiles, listed by \((K,U,V)\), are
\[
\begin{array}{c|c|c|r}
K&U&V&(B1-AU)^TD^{-1}(B1-AU)\\
-2,-1,0,1&(-14/15,1/2,0,1/2)&(-1106/225,7/4,0,7/4)&7849584/101761\\
-2,-1,0,1&(-1/3,2,-3,-1/4)&(-41/9,4,-9,19/16)&33674808/840793\\
-1,0,1&(2,-3,-1/4)&(4,-9,19/16)&9457/169\\
-1,0&(2,-3)&(4,-9)&708/11\\
-1,0&(1/2,0)&(7/4,0)&-72 .
\end{array}
\]
These follow by the same pole rule and the definition \(D_{kl}\); the first and last rows are below \(p/3\). Their corrections do not cancel the third raw Gram coefficient (0 below \(p/3\), 49 above). The complete even blocks have zero own second digit on the kernel by reflection. The second form is thus purely cross-parity, with Cauchy cross matrix \(-18/(x^2-y^2)\) from the odd bank to complete even kernels. It has full row rank, since the numbers of odd centers and even centers differ by \(O(1)\), and the complete even centers are strictly fewer in the interior. The second kernel is odd and satisfies \(H(y^2)=0\) at complete even centers, where
\[
 H(Y)=\sum_{x\in O}\frac{v_x}{x^2-Y}.
\]
The third form on this kernel is the Gram form of the remaining nonterminal even nodes, with nonzero coefficients, by the third-digit formula. Joint Cauchy full row rank implies that the third kernel consists exactly of the odd bank with \(H(y^2)=0\) for every nonterminal \(y\in E\). These equations can be lifted exactly in \(\mathbb Z_p\) by a unit Cauchy minor. Use such a lift and omit a pole when defining \(H_y=\sum_{x\ne y}v_x/(x^2-y^2)\), \(H'_y=\sum_{x\ne y}v_x/(x^2-y^2)^2\). Let \(T_y=H_y^2+4y^2H_yH'_y\), \(D_0=\sum_{x\in O}v_x^2/x^4\), and \(H_0=H(0)\). At a nonterminal even center \(T_y=0\).

## The odd-lattice shifted sums through one extra digit

For \(d=2,3\), write \(h=p/d\), and let \(t\) range over even integers strictly between 0 and \(h\). Put \(f_x(t)=1/(t+x)+1/(t-x)\) and \(g_x(t)=1/(t+x)^2-1/(t-x)^2\). Shifting the two sums by \(\pm x\), for positive odd \(x<p/2\), gives an upper endpoint contribution exactly \(F_{x,j}(1/d)\): write \(p=dQ+\varepsilon\) with \(Q\) even and \(j=Q+\varepsilon i\) for the shifted odd integer. At the lower endpoint the \(j=1\) correction, subtracted from the shifted sum, is \(\sum_{j\text{ odd},0<j<x}(1/(j-h)+1/(j+h))+1/(x-h)\). Its difference between \(h=p/2,p/3\) is \(p/(6x^2)\) modulo \(p^2\). For order two the lower correction is \(\sum_{0<j<x,\,j\text{ odd}}[(j-h)^{-2}+(j+h)^{-2}]+(x-h)^{-2}\), whose difference is \(p/(3x^3)\). The unshifted interior term is constant in \(x\) in the first identity and zero in the second. Therefore \(J_1(x)\), up to an \(x\)-independent constant modulo \(p^2\), is
\[
 \sum_{t\in S} f_x(t)
 -\frac p2\sum_{t\in E} f'_x(t)
 +\frac p3\sum_{t\in E\setminus S} f'_x(t)
 +\frac p{6x^2}.
\]
The order-two calculation gives the negative formal derivative in \(x\) of this nonconstant expression, since \(g_x=-\partial_x f_x\). All denominators are units; the obstruction \(t=x\) is excluded by parity. Taking divided differences in \(x^2\), including the derivative diagonal, gives the odd principal form on \(v\):
\[
 v^T L_{O,O}v\equiv
 \sum_{y\in S}2yH_y^2
 -p\left(\sum_{y\in E}T_y+\frac{H_0^2}{6}\right)\pmod {p^2}.
 \tag{1}
\]
The extra \(+(2p/3)\sum_{E\setminus S}T_y\) is zero by the Cauchy vanishing conditions. The formula follows, for example, by differentiating the rank-one Gram term \(2tH(t^2)^2\) with respect to \(t\); the \(p/(6x^2)\) divided difference contributes \(-pH_0^2/6\).

## Fourth form after eliminating the first pivots

The following reductions are over \(\mathbb Z_p\) with fourth coefficients taken in \(\mathbb F_p\). Let \(S_o(x)=J_1(x)\bmod p\) at odd centers, and \(S_e(y)\) the finite part of \(J_1(y)\) (omit its pole) at even terminal centers. Write \(C=-2q_p(2)\). The finite parts of the odd triplet are \(S_o(x)+(C,0,C)\), and those of the even terminal triplet are \(S_e(y)+(0,-C,0)\).

Here is a verification of the finite constants. With \(\xi=1/2,1/3\), let \(T_\xi\) be the alternating sum \(\sum_{k=0}^{p-1}(-1)^k/(k+\xi)\), with the pole omitted. Pairing terms gives \(F_{p+1,1}^{\rm reg}(\xi)-F_{1,1}(\xi)=T_\xi\), \(F_{p,1}^{\rm reg}(\xi)=-T_\xi\), and \(F_{2p,1}^{\rm reg}(\xi)=0\) modulo \(p\). For the first identity reflect the second half of the absolute-value sum by \(j\mapsto p-1-j\) before subtracting \(F_{1,1}\); for the second reflect positives \(j\mapsto p-j\) in the \(j+\xi\) terms and use \(T_{-\xi}=T_\xi-2/\xi\); for the third each signed half runs over a full residue system. The two-step differences continue these regular parts, since reducing the arguments mod \(p\) carries omitted poles to omitted poles. Reflection gives \(T_{1/2}=0\). If \(h\) is the residue of \(-1/3\), shifting and reflecting the wrap gives \(T_{1/3}=(-1)^h(-2q_p(2)-2\sum_{1\le j\le h}(-1)^j/j)=2q_p(2)\), using Bachmann's Lemma 1(ii) harmonic identity as evaluated in its proof (the sum over \(p/3<j<p/2\) with sign \((-1)^j\) is \(q_p(2)\)). This proves both constants.

Use the first complement at an odd block with the middle coordinate omitted. The first pivot inverse applied to the divided cross of \(v\) is the vector \(Y\) with
\[
 Y_y=2yH_y(-1,0,1)+Cv_y(1,0,1)\quad(y\in O),\qquad
 Y_y=2yH_y t\quad(y\text{ terminal}),
\]
and zero elsewhere. Indeed the exterior covector is \((B1-AU)/(x^2-y^2)\); at an odd block \(D^{-1}(5,-2,5)=(-1,0,1)\) on the chosen complement. Its own divided cross with \(v_y w\) is \(Cv_y\) times the first form applied to \((1,0,1)\). Denote by \(B_0+p B_1\) the first pivot including its next digit, and by \(p C_1+p^2 C_2\) the raw cross. These digits may be evaluated by expansions with exact rational leading coefficients (no reduction-and-carry convention). The fourth compressions are the raw fourth, the cross term \(-2v^TC_2Y\), the pivot term \(Y^TB_1Y\), and the one-digit lift of the raw third Gram after the exact terminal cancellation \(Y^TB_0Y=98\sum_{\rm terminal}yH_y^2\).

For clarity, the terms in this calculation follow below. On a same-center pair the normalized denominator contributes
\[
 (2x)^{-1}\bigl(1+kl p^2/(4x^2)-(k+l)klp^3/(8x^3)\bigr)\pmod {p^4};
\]
the diagonal is the same expression with \(l=k\). Against the identical even \(w\) at different odd centers the quadratic denominator coefficients of \(k^2,l^2\) are equal; their products with \(U_k-U_l\) cancel. For the reflected expansions, extend \(J_3\) evenly on the odd lattice: the two-step difference is \(f''/2\) in the notation of the third-digit note. Taylor expansion of the exact differences then gives \(U_k=u_k+pJ_1-kp^2J_2+k^2p^3J_3\) and \(V_k=v_k+s_kp^2J_2-2s_kkp^3J_3\) modulo \(p^4\), each up to constants in \(x\) that are even in \(k\) by reflection of the initialization across \(x=0\). The admissible steps on the odd lattice have unit denominators, including the step from \(-1\) to \(1\). The profile constants cancel on the even vector and the new \(J_3\) terms vanish by reflection. Thus the raw compressed matrix is \(49 p^2L_{O,O}\) with extra fourth diagonal \(-5/(4x^4)\), from the displayed cubic denominator term and \(V=( -5,0,-5)\). Formula (1) therefore contributes
\[
 -49\sum_{y\in E}T_y-\frac{49}{6}H_0^2-\frac54 D_0
 \tag{2}
\]
after exact terminal Gram cancellation.

Here are the cross and pivot calculations, which also track the finite \(C\)-terms. Write \(G_y=\sum_{x\ne y}v_x S_o(x)/(x^2-y^2)\). For a distinct source odd center \(x\) and target \(y\), with \(D=x^2-y^2\) and complement vector \(z\) at \(y\), the divided second cross coefficient is
\[
 \frac{7(\sum z)S_o(x)+2C\sum z-7\sum z_j F_j}{D}
 +\bigl(B\sum jz_j-7\sum jz_jU_j\bigr)
       \left(\frac1{2yD}+\frac{2y}{D^2}\right),
 \tag{3}
\]
where \(F_j\) are the finite parts just computed. Inserting \(z=Y_y\) gives:
- For terminal \(y\), the cross with its factor \(-2\) is
  \(98yH_y(G_y-S_e(y)H_y)+98CyH_y^2+78T_y\).
- For odd \(y\), the distinct-center cross is
  \(-28 C v_y(G_y-S_o(y)H_y)+20C^2v_yH_y-20 T_y\).
  The own even part contributes \(14Cv_y^2J_2(y)/y\). In the own odd part the \(klp^2\) denominator term contributes \(-5v_yH_y/y^2\): the contraction of \(D\) with \(\operatorname{diag}(k)w=(-1,0,1)\) and \(\operatorname{diag}(k)(-1,0,1)=(1,0,1)\) is 10. Any remaining own odd term is a constant times \(v_yH_y\) from the odd part in the second profile digit and sums to zero. In fact the nonconstant Taylor terms \(-kJ_2(y)\) in \(U\) and \(s_kJ_2(y)\) in \(V\) are reflection-even after forming the local matrix, hence pair to zero with the odd vector.
- The pivot \(B_1\) contributes \(76C\sum_{\rm term} yH_y^2\) across terminal and odd centers, from the exterior charge pairing \( (-2)\cdot(-7/2)-2\cdot(-6)=19\) (the odd even-vector charges are \((\sum e,\sum eU)=(2,-2)\)). Terminal self-terms contribute \(-20C\sum_{\rm term} yH_y^2\), by \(t^TD_1t=-10C\), \(D_1\) the off-diagonal finite-part differences divided by \(k-l\), zero diagonal. Odd self-terms vanish since the odd and even complement vectors have zero middle coordinate, where their only finite difference occurs. Distinct centers of the same type have identical charge ratios and pair to zero. All \(v_yH_y\) terms with constant coefficient sum to zero by antisymmetry.

For use in summing these formulas the mod-\(p\) odd formula is \(S_o(x)=K-\sum_{t\in S}2t/(x^2-t^2)\). At terminal even \(y\), its regular value \(R_y=K-\sum_{t\in S,t\ne y}2t/(y^2-t^2)\) satisfies \(R_y-S_e(y)=-C-1/(2y)\). Indeed the shifted even harmonic sum, with just \(1/(t-y)\) omitted at \(t=y\), retains \(1/(2y)\) there; the constant relative to the odd sum is \(2(\sum_{j\in S}1/j-\sum_{p/3<j<p/2,\ j\text{ odd}}1/j)=-C\). Consequently
\[
 G_y-S_e(y)H_y=\sum_{t\in S,t\ne y}\frac{2tH_t}{y^2-t^2}-2yH'_y-(C+1/(2y))H_y.
\]
The double sum over terminal centers cancels by antisymmetry, since earlier \(H_t=0\). The terminal cross reduces to \(29\sum_{\rm term}T_y\). On the odd centers, \(G_y-S_o(y)H_y=\sum_{t\in S}2t(H_t-v_y/(y^2-t^2))/(y^2-t^2)\). Its self correction cancels the displayed \(J_2\)-term, by (1) at degree zero on the diagonal. The remaining \(C\)-term is \(-56C\sum_{\rm term}tH_t^2\), canceling the two pivot terms. The additional own-odd cross is \(-5\sum_O v_yH_y/y^2=-(5/2)(H_0^2-D_0)\), by pairing \(x,y\).

Corrections from eliminating the second pivots vanish at this digit: the second form is purely cross-parity with a square nonsingular cross block on a complement, and the third pairing of our vector with every odd bank vector is zero by the Cauchy conditions and the odd-bank Gram formula. The inverse therefore pairs its third covector to zero. Eliminating the third pivots only affects the fifth and later digits on the third kernel. Thus (2) and the two cross expressions give the fourth form on the third kernel:
\[
 -20\sum_{y\in E\cup O}T_y+\frac54D_0-\left(\frac{49}{6}+\frac52\right)H_0^2 .
 \tag{4}
\]

## Residue sum and integration

The derivative of \(F(y)=yH(y^2)^2\) is \(T_y\) off its poles. At a positive odd pole \(x\), the finite part of \(F'\) differs from \(T_x\) by
\[
 \frac{v_x^2}{16x^4}-
 v_x\!\left(2H'_x+2x^2H''_x-H_x/(4x^2)\right).
\]
Here \(H''_x=2\sum_{z\ne x}v_z/(z^2-x^2)^3\). This follows by separating the singular self term \(v_x^2[(y-x)^{-2}-(y+x)^{-2}]/(4x)\) and the mixed term \(-v_x[(y-x)^{-1}+(y+x)^{-1}]H_{\ne x}(y^2)\). Summing the displayed correction over odd centers gives \(H_0^2/8-D_0/16\) by pairing \(x,z\); the terms with reciprocal squared and cubed differences cancel in pairs. As \(F'\) has no polynomial part, its total regularized sum over \(\mathbb F_p\) is zero: each polar term sums to zero separately off its own pole. Evenness pairs \(y\) with \(-y\), and the value at zero is \(H_0^2\). It follows that \(\sum_{E\cup O}T_y=-5H_0^2/8+D_0/16\). The fourth form (4) is therefore precisely \((11/6)H_0^2\), of rank at most one.

The number of new null directions, divided by \(n\), is at least
\[
 u/4-\tfrac12\max(7/8-u,2u-1)+O(1/n).
\]
It is piecewise linear, peaks at \(1/32\) when \(u=5/8\), and vanishes at \(7/12,2/3\). Its integral is \(1/768\). Adding this to the height saving from the third-digit note and using its unchanged seven-scale extraction gives
\[
 \frac{11364774058204219536474950915987821}{33902150444264510100000000000000000}
 +\frac1{768}\frac{10991740069}{49207500000}
 =\frac{34123903827043014783447234466713463}{101706451332793530300000000000000000}
 >0.3355136.
\]
An independently implemented exact-modular calculation also checked the fourth form on 270 vectors across 18 primes; the calculation is a check, not part of the proof. Only the indicated low-prime strip is used for the fourth digit. The argument neither gives prescribed-rank bounds on Wieferich primes nor settles either family in Erdős #1102.
