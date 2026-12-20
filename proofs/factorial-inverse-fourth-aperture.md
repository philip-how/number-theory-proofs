# Inverse-fourth-power smoothing for factorial prime-power apertures

*AI-assisted proof note. The method widens a local band excluded to prime powers. It does not prove that a fixed shifted factorial is squarefree infinitely often.*

Fix a finite set \(\mathcal C\) of \(k\) distinct nonzero integer shifts, an integer \(1\le m\le k\), and a fixed depth \(e\ge1\). Call a row clean if at least \(k-m+1\) shifts have no prime \(p\) in the tested band for which \(p^e\mid n!+c\). Use the [ratio-menu conventions and Wilson baseline](factorial-ratio-menu-endpoint-windows.md): put \(F(S)=\tfrac14S^2(\log S-\tfrac32)\), and let \(G_{k,m}(n)\) be the large root of \(2kF(G_{k,m}(n))=mn(\log n-1)\). If there are zero Wilson markers, subtract the earlier upper-smoothed total zero-bucket budget on the right, and use that corrected baseline instead. Write
\[
 \mathcal R=\{(x/y,y/z):x,y,z\in\mathcal C\},\qquad
 R_{\rm eff}=|\mathcal R|-\frac18\sum_{\epsilon,\eta=\pm1}
       |\{(u,v)\in\mathcal R:(\eta v,\epsilon u)\in\mathcal R\}|.
\]
Set \(S_4=\sum_{\ell\ge2}(\ell-1)/\ell^4=\zeta(3)-\zeta(4)\).

For every fixed \(0\le K<K_*\), where
\[
                 K_*=\frac49\,m^{5/4}
                      \left(\frac{96e S_4}{R_{\rm eff}}\right)^{1/4},
 \tag{1}
\]
there are \(\gg_{\mathcal C,m,e,K} X^{3/4}\log X\) clean rows \(n\le X\) for the band
\[
                 n<p\le n+G_{k,m}(n)+K n^{1/4}\log n.
\]
For fixed \(c\) with \(|c|\ge2\) and square depth, \(k=m=1\) gives \(R_{\rm eff}=7/8\) and \(K_*=1.006224410\ldots\) for that single constant shift. For \(\mathcal C=\{c,-c\}\), \(|c|\ge2\), \(m=2\), \(e=2\), it gives \(R_{\rm eff}=2\) and \(K_*=1.946376524\ldots\) for clearance of **at least one** sign. These are above the corresponding uncorrected Wilson baselines, not clearances of every possible prime. Smaller \(m\) imposes a more simultaneous requirement with its narrower baseline as stated.

## The weighted arithmetic supply

Select one witness for each of \(m\) failed shifts on each nonclean row. We use the complement buckets, moving prime aperture, and arithmetic from the [full-parity](factorial-full-parity-resultant-aperture.md) and [ratio-menu](factorial-ratio-menu-endpoint-windows.md) proofs. For precision, write \(q=\sqrt{k/m}\), \(L_Y=Y^{1/4}\), and \(H_Y=L_Y\log Y\), on endpoints \(Y\in[\gamma X,X]\), with fixed \(\gamma>0\). The normalized bucket coordinate is \(t=(\lfloor G(Y)-1\rfloor-s)/H_Y\), where \(s=p-1-n\) and \(G\) is the full cutoff increment. Bucket blocks have length \(B_Y\asymp H_Y/\sqrt{\log X}\). The mean number \(M\) of available primes at right edge \(t\), in units \(L_Y\sqrt Y\), is at most \(qt+o(1)\). Exactly the same bound holds with endpoint density \(f(Y/X)/X\) for any fixed continuous normalized \(f\), by the weighted prime-aperture proof. Across a \(\Delta t\) piece each physical triple can be exposed for at most \((q+o(1))\Delta t\) in measure \(dY/(H_Y\sqrt Y)\).

Use \(W_Y=wL_Y\) with fixed \(w>0\), and give a triple of bucket gaps \(a,b\) the weight \(g((a+b)/W_Y)\) for a nonnegative bounded compactly supported continuous \(g\). The arithmetic bound is for **all** triples, without imposing consecutiveness, as long as both gaps exceed a fixed constant depending on the menu. To see the constants, the common roots modulo \(p^e\) in the two transfer polynomials charge their nonzero resultant \(e\) units of valuation per distinct start. Its log height is \((1/4+o(1))ab\log X+O_{\mathcal C}(a+b)\) in this scale. Reflect compatible ordered ratios and parities as in the ratio-menu proof; their sectors are disjoint in the physical and reflected residue ranges, giving the factor \(R_{\rm eff}\). The resulting normalized mean upper bound for the weighted triples per unit of \(t\) is
\[
       \frac{R_{\rm eff} q}{4e}\,w^4\mathcal J_g(f)+o(1),\qquad
 \mathcal J_g(f)=\frac16\int_0^\infty r^3
         \sup_{\gamma^{1/4}\le z\le1} f(z^4)g(r/z)\,dr .
 \tag{2}
\]
This is the [logarithmic endpoint exposure calculation](factorial-logarithmic-resultant-averaging.md) with its triangular weight replaced by \(g\). The factor \(1/6\) comes from integrating \(u(r-u)\) over \(0<u<r\); the supremum is over the width scale \(z=Y^{1/4}/X^{1/4}\). The leading-height and exposure bounds apply to any bounded span support, while the shape is symmetric under reflecting the two gaps.

For \(\varepsilon>0,\ U>0\), use the convex decreasing continuous kernel
\[
             g_{\varepsilon,U}(r)
             =\max\{0,(r+\varepsilon)^{-4}-(U+\varepsilon)^{-4}\}.
\]
With \(f(x)=1/(x\log(1/\gamma))\) let \(z_0=\gamma^{1/4}\). As \(r^4g(r)\le1\), the supremum of \(z^{-4}g(r/z)\) is at most \(r^{-4}\); for \(r<z_0\) use instead \(z_0^{-4}\|g\|_\infty\), and for \(r>U\) it is zero. Consequently, for each fixed kernel,
\[
             \mathcal J_g(f)\le \frac1{24}
                           +O_{\varepsilon,U}(1/\log(1/\gamma)).
 \tag{3}
\]
The arithmetic bound is thus an inverse-fourth-power bound on shape cost, rather than a bound for a single triangular box shape.

## A lower bound from all index spans

For a fixed prime within a bucket block, write its incidence positions in increasing order. An endpoint pair \(\ell\) positions apart in this list has exactly \(\ell-1\) interior choices for the middle of a triple, all with the same physical span. This counts each indexed triple in exactly one separation class \(\ell\). Sum over primes in the block. If \(I\) is the total incidence count, the number of such endpoint pairs is at least \(I-\ell M\), and the sum of their physical spans is at most \(\ell M B_Y\): within one prime's list each elementary adjacent gap is counted at most \(\ell\) times.

Take only fixed \(2\le\ell\le J\) for now. If necessary for (2), discard endpoint spans containing any adjacent list gap below the menu's constant gap threshold. There are only \(O_{\mathcal C}(B_Y)\) short adjacent pairs in the block: for each bucket pair at bounded gap, a sharing prime divides a nonzero transfer-marker integer of log size \(O_{\mathcal C}(\log X)\), and all such primes are \(\asymp X\). Each short pair invalidates at most \(\ell\) spans of separation \(\ell\). Thus the lower count remains \(I-\ell M-O_{\mathcal C,J}(B_Y)\) and the upper span sum is unchanged. Every retained middle choice is admitted to (2).

Apply Jensen's inequality to the retained spans divided by \(W_Y\), with the same averaging over endpoints and blocks and the same \(H_Y\sqrt Y\) normalization as in (2). In a fixed interval \([t,t+\Delta]\) let \(y\) be the mean normalized incidence density per unit \(t\). The mean pair count per unit \(t\) is \(y+o(1)\) for each fixed \(\ell\): the subtracted \(O(B_Y)\) is negligible, and the averaged ratio \(M/(B_Y\sqrt Y)\) tends to zero. The normalized mean span sum per unit \(t\) is at most \(\ell q(t+\Delta)/w+o(1)\), by the available-prime bound. Since \(g\) is decreasing and the perspective \(N g(A/N)\) is convex and increasing in \(N\), the mean weighted triple count per unit \(t\) is at least
\[
                 y\sum_{\ell=2}^J(\ell-1)
                       g\!\left(\frac{\ell q(t+\Delta)}{w y}\right)-o(1).
 \tag{4}
\]
This is also obtained directly by applying weighted Jensen to all retained spans. Terms with negligible \(y\) need not be estimated.

For any fixed compact \(t\)-range away from zero and \(y\) bounded away from zero and above by the bucket capacity, the arguments of \(g\) in (4) lie in a compact interval of positive numbers. Use a sufficiently small fixed \(\varepsilon\) and large fixed \(U\) so that \(g\) there is as close as desired to \(r^{-4}\), then choose a sufficiently small fixed \(\gamma\) in (3) and let \(X\) tend to infinity. Use a finite \(t\)-partition and refine it afterwards. Since \(J\) is arbitrary, the resulting upper incidence profile satisfies, to arbitrary fixed slack away from \(t=0\),
\[
        w^4\,\frac{y^5}{q^4t^4}\,S_4
                  \ \le\ \frac{R_{\rm eff}q}{96e}\,w^4 .
 \tag{5}
\]
In particular the width \(w\) cancels. All parameters can be fixed at finite stages for any strict inequality in (1); the small omitted interval near zero has arbitrarily small total effect because the buckets have bounded capacity.

## Integrate the saving

Equation (5) gives the inverse profile
\[
                t(y)=q^{-5/4}
                      \left(\frac{96e S_4}{R_{\rm eff}}\right)^{1/4}y^{5/4}.
\]
The complement capacity is \(y_0=\sqrt{km}\). Integrate the deficit by integrating this inverse from 0 to \(y_0\), then subtract the capacity excess \(K\sqrt{km}\) in the same units. The surplus is positive exactly when
\[
    K <\frac{1}{\sqrt{km}}\int_0^{\sqrt{km}}t(y)\,dy
       =\frac49\left(\frac{96eS_4}{R_{\rm eff}}\right)^{1/4}m^{5/4}.
\]
The remaining Wilson-budget conversion is unchanged: choose an endpoint \(Y\in[\gamma X,X]\) with the saved charge and divide by \(m\log Y\) (each failed row uses \(m\) witnesses). This gives the asserted order \(X^{3/4}\log X\). Zero buckets are far from the exposed top aperture, so their upper-smoothed budget is handled exactly by the corrected baseline.

Unlike the integer-box and fourth-contact arguments, this proof gets its lower triple count from the total spans of all fixed index separations, and spends the arithmetic budget using a different kernel and logarithmic endpoint envelope.

## Growing depths and the spacing crossover

There is a version with a common tested depth \(e_X\ge1\) depending on the counting endpoint \(X\). Assume \(e_X=O(X^\alpha)\) for fixed \(0\le\alpha<1\), put \(L_Y=(e_XY)^{1/4}\), and test \(p^{e_X}\) on every row counted through \(X\). In units of the extra \((e_Xn)^{1/4}\log n\) above the same baseline (with zero buckets corrected at the tested depth), the permitted coefficient becomes
\[
       \kappa_*=\frac49\,m^{5/4}
                  \left(\frac{96 S_4}{(1+\alpha)R_{\rm eff}}\right)^{1/4}.
 \tag{6}
\]
The number of clean rows for any strict smaller coefficient is now \(\gg e_X^{1/4}X^{3/4}\log X\). For \(\log e_X=o(\log X)\) use \(\alpha=0\) in this formula.

Indeed the maximal resultant log height in the aperture now has \((1+\alpha)/4\) in place of \(1/4\). Dividing by \(e_X\) to charge each physical start is offset by the factor \(e_X\) in \(L_Y^4\). Hence (2) uses coefficient \((1+\alpha) R_{\rm eff}q/4\) in place of \(R_{\rm eff}q/(4e)\). The span argument is unchanged and \(L_Y\log Y=o(\sqrt Y)\), which suffices for the same exposure and budget conversion. The resulting inverse-profile coefficient is \(Aq^{-5/4}\), with \(A=(96S_4/((1+\alpha)R_{\rm eff}))^{1/4}\).

For example, suppose \(d_X=e_X/(e_XX)^{1/4}\to d\) with \(0<d<\infty\), so \(\alpha=1/3\) can be used. Consecutive incidences of the same prime have gap at least \(e_X\) in the full-parity bucket coordinate: at a smaller gap \(h\), the cleared transfer marker is a nonzero integer with absolute value \(O_{\mathcal C}(p^h)<p^{e_X}\), impossible. Thus in a \(B_Y\)-block the occupancy per prime is at most \(1+B_Y/e_X\); since \(L_Y\le L_X\), the normalized mean density also satisfies \(y\le qt/d+o(1)\). One may therefore replace (6) by the stronger sufficient coefficient
\[
 \frac{1}{y_0}\int_0^{y_0}
       \max\!\left\{Aq^{-5/4}y^{5/4},\,\frac{d}{q}y\right\}\,dy,
          \qquad y_0=\sqrt{km},\quad q=\sqrt{k/m}.
\]
This combines the two inverse-profile bounds in the same mean endpoint argument. It uses the upper-end width for the spacing term and does not claim that the resulting transition constant is optimal.

## An angular correction makes the radial bound strictly stronger

In all the displayed inverse-profile constants one may replace \(S_4\) by \(S_4+3/10000\). At square depth the uncorrected-baseline examples therefore allow \(K<1.00685\) for one fixed \(|c|\ge2\) and \(K<1.94759\) for at least one sign in the opposite-shift menu. This correction shows that the radial Jensen bound cannot saturate the symmetric arithmetic cap: near equality would concentrate too much weight in near-balanced consecutive triples.

Fix a positive \(t\)-slice and a positive limiting density \(y\), and scale each elementary gap in units of \(W_Y\) by dividing by \(\mu=qt/(wy)\) (using the upper endpoint of the slice before refining). In the weighted empirical distributions of consecutive gap tuples, the mean of every coordinate is at most \(1+o(1)\), by the same span and available-prime calculation. Removing the finitely many boundary starts per prime, and any forbidden bounded gaps as above, does not change normalized tuple distributions for every fixed length. Markov tightness and a diagonal subsequence give limit distributions with mean coordinate at most 1 and consistent laws for each translated finite subtuple. All cap comparisons may first be made for bounded continuous kernels, then for the inverse fourth power by truncation and monotone convergence. In particular, zero spans have zero measure in any law with finite inverse fourth moment.

Fix the depth for notation and set \(\mathcal B=R_{\rm eff}q^5t^4/(16e y^5)\). In the variable-depth units replace \(R_{\rm eff}/e\) by \((1+\alpha)R_{\rm eff}\). Let \(U_\ell\) denote a normalized span of \(\ell\) consecutive gaps. The radial test gives
\[
       \sum_{\ell\ge2}(\ell-1)\mathbb E U_\ell^{-4}
               \le \mathcal B/6 .
\]
For the angular version, multiply the radial test by any continuous symmetric \(0\le h(u)\le1\), where \(u=a/(a+b)\). The logarithmic exposure envelope factors into the radial bound and \(\int u(1-u)h(u)\,du\). In particular the normalized consecutive-triple expectation \(\mathbb E[U_2^{-4}h(u)]\) is bounded by \(\mathcal B\int u(1-u)h(u)\,du\). One can first use a continuous radial cutoff vanishing at zero to extend the product shape through the origin and then let the cutoff shrink.

Put \(E=\mathcal B/6-S_4\), and \(\Delta_\ell=\mathbb E U_\ell^{-4}-\ell^{-4}\). All \(\Delta_\ell\ge0\) and \(\Delta_2+2\Delta_3\le E\). For the tangent defect \(D(r)=r^{-4}+4r-5\), one has \(\mathbb E D(U_\ell/\ell)\le\ell^4\Delta_\ell\). Consider four consecutive normalized gaps \(A,B,C,D'\), and write \(U_0=A+B,\ U_1=B+C,\ U_2=C+D',\ V_0=A+B+C,\ V_1=B+C+D'\). Set
\[
 E_{\rm loc}=\frac1{48}\sum_{i=0}^2 D(U_i/2)+
                  \frac1{81}\sum_{i=0}^1 D(V_i/3).
\]
Its expectation is at most \(\Delta_2+2\Delta_3\le E\).

Let \(P=B+C\), \(Q=B-C=(U_0-U_2)-(V_0-V_1)\), and choose \(h\) equal to 1 at relative imbalance \(|Q|/P\le 6/25\), continuous, and zero at imbalance at least \(241/1000\). Pointwise,
\[
                    P^{-4}h(B/P)+61E_{\rm loc}\ge 61/1000.
 \tag{7}
\]
For \(E_{\rm loc}\ge1/1000\) this is immediate. Otherwise all five span ratios are in \([0.9,1.1]\), since \(D(1.1)>81/1000\) and \(D(0.9)>D(1.1)\). On that interval \(D(r)\ge(83/10)(r-1)^2\): integrate the decreasing second derivative \(20r^{-6}\) to see that the smallest quadratic ratio is achieved at \(r=1.1\), and check that rational value. In particular Cauchy's inequality on the four span deviations other than \(U_1\) gives
\[
 E_{\rm loc}\ge a(P-2)^2+\frac{83}{10\cdot1842}Q^2,\qquad a=\frac{83}{10\cdot192}.
\]
Here \(1842=2\cdot192+2\cdot729\) is the sum of the four reciprocal quadratic weights before the common \(83/10\) factor. If \(|Q|\ge(6/25)P\), the right side is at least \(4ab/(a+b)>1/1000\), where \(b=(83/(10\cdot1842))(6/25)^2\), a contradiction. Hence \(h=1\). The convex tangent \(P^{-4}\ge1/16-(P-2)/8\) and the \(a(P-2)^2\) term give the lower bound \(1/16-(1/64)/(4\cdot61a)>61/1000\), proving (7).

The angular integral is at most \(J_0=(241/1000)/4-(241/1000)^3/12\). Averaging (7) and applying the angular cap yields \(61/1000\le\mathcal B J_0+61E\), so
\[
 E\ge \frac{61/1000-6S_4J_0}{61+6J_0}
   > \frac{61/1000-(18/25)J_0}{61+6J_0}
   > 3/10000 .
\]
Here \(S_4<3/25\) follows from the first 100 terms plus the integral bound for the remaining cube tail; the final numerical inequalities are rational. As with the radial profile, taking sufficiently large fixed span truncations, fixed kernel cutoffs and endpoint parameters justifies any strict cutoff below the displayed improved coefficient.

## An uncorrected window for the single shift \(+1\) or \(-1\)

For \(n!+1\) restrict to odd \(n\); for \(n!-1\) restrict to even \(n\). These choices avoid the zero Wilson marker. With the uncorrected \(G_*(n)\) and square depth, each of these two single-shift tests therefore has \(\gg_K X^{3/4}\log X\) clean rows of its indicated parity for every
\[
             K<\frac89\left(3[S_4+3/10000]\right)^{1/4}
                  =0.6885786643\ldots .
\]
In \(K n^{1/4}\log n\) units at general fixed depth \(e\), replace \(3\) by \(3e/2\).

Indeed the [step-two endpoint setup](factorial-prime-power-resultant-aperture.md) uses bucket gaps \(a,b\) corresponding to physical gaps \(2a,2b\). The height factor becomes \(1\) instead of \(1/4\), reflection halves every ordered gap budget because both physical gaps are even, and endpoint exposure doubles. Thus the symmetric arithmetic coefficient is now \(\mathcal J_g/e\), giving the radial cap \(w^4/(24e)\). The available-prime bound is \(2t\) and the normalized bucket capacity is 1. The same span or angular argument gives inverse
\[
                 t(y)=\left(\tfrac32 e[S_4+3/10000]\right)^{1/4}y^{5/4}.
\]
Its integral up to 1 is \(4/9\) times the coefficient. The Wilson capacity excess for the physical increment \(K n^{1/4}\log n\) is \(K/2\), since only one parity of complement buckets is used. Comparing it with the saved integral gives the stated bound. This is an uncorrected-band conclusion for each single unit shift, not the two-sign union conclusion of (1).


## Central splits at several separations sharpen the angular correction

In the preceding bounds one may replace \(S_4+3/10000\) by \(S_4+46/100000\). Thus at square depth the uncorrected-baseline ranges include every \(K<1.00718\) for a single fixed \(|c|\ge2\), \(K<1.94824\) for clearance of at least one of \(c,-c\) with \(|c|\ge2\), and \(K<0.68880\) in either of the parity-restricted single-unit-shift windows. These are local bands, not complete squarefreeness.

Work in the same limit gap laws, with the same \(E,\Delta_j,D\) and angular cap. Set \(\delta=239/1000\), and choose the symmetric continuous test \(h\) equal to one for relative imbalance at most \(\delta\), and zero for imbalance at least \(479/2000\). For the consecutive triple use the five span ratios
\[
 (x,y,z,s,t)=(U_0/2,U_1/2,U_2/2,V_0/3,V_1/3)
\]
in the notation of (7). Put \(P=2y\), \(Q=2x-2z-3s+3t\), and let \(W_1=\sum_i w_iD(r_i)\) on those five ratios with \(w=(3/128,1/64,3/128,1/81,1/81)\). Then \(\mathbb E W_1\le \Delta_2+2\Delta_3\), since the three two-span weights sum to \(1/16\). We claim
\[
 P^{-4} h(B/P)+49 W_1 > \frac{60553}{10^6}.
 \tag{8}
\]
Inside the flat part of \(h\), keep only the central span term. The lower bound is the minimum over \(y>0\) of \((1/16+49/64)y^{-4}+(4\cdot49/64)y-5\cdot49/64\); it is \((245/64)[(53/49)^{1/5}-1]\). Outside this part, reverse the gaps if necessary to take \(Q\ge\delta P\). Thus \(b\cdot r\ge0\) for \(b=(2,-2\delta,-2,-3,3)\). For \(l=51/10000\), minimizing each term \(w_i D(r_i)-l b_i r_i\) over positive \(r_i\) gives
\[
 49 W_1\ \ge\ 245\sum_i w_i\{(1-l b_i/(4w_i))^{4/5}-1\}.
\]
All bases are positive. This bound uses only a necessary constraint on the five ratios, so no independence between them is required.

Next, for each \(k=2,\ldots,6\), keep the middle choice that splits a \(2k\)-gap span into the two consecutive \(k\)-gap spans \(A_k,B_k\). Put \(a_k=(k-1)/k^4\), \(W_k=\tfrac12 a_k[D(A_k/k)+D(B_k/k)]\), and let \(\lambda_2=\lambda_3=1/2\), \(\lambda_k=99/2\) otherwise. The expectation of \(W_k\) is at most \((k-1)\Delta_k\). Write \(P_k=A_k+B_k\) and \(R=(1+\delta)/(1-\delta)=1239/761\). Inside the flat part of \(h\), Jensen's inequality and one-variable minimization give
\[
 P_k^{-4}h(A_k/P_k)+\lambda_k W_k
 \ \ge\ 5\lambda_k a_k
 \left[\left(1+\frac{(2k)^{-4}}{\lambda_k a_k}\right)^{1/5}-1\right].
\]
Outside the flat part use \(h\ge0\). After reversal the constraint is \(A_k/k\ge R B_k/k\). The strictly convex objective \(D(A_k/k)+D(B_k/k)\) has its unconstrained minimum at \((1,1)\), and its constrained minimum is on the ratio boundary (its sublevel sets are compact in the positive quadrant). Minimizing there yields the lower bound
\[
 5\lambda_k a_k
 \left[\left(\frac{R^{-4}+1}{2}\left(\frac{R+1}{2}\right)^4\right)^{1/5}-1\right].
\]
Both bounds exceed \(10^{-6}\) times, respectively for \(k=2,\ldots,6\), the integers \(3724,753,244,99,48\).

For a rational certificate of all these constants, compare fifth powers of positive quantities. For the consecutive outside bound use the respective lower bounds
\[
   10^{-8}(91196913,\ 103108398,\ 108613191,\ 124099668,\ 74330555)
\]
for \((1-l b_i/(4w_i))^{4/5}\): each fifth power is less than the fourth power of the corresponding rational base. Substituting these rational lower bounds gives more than \(60553/10^6\). For all the single fifth roots in the inside and \(k\ge2\) outside cases, compare the root's base with the fifth power of one plus the target divided by its prefactor. This verifies the constants without numerical integration.

The selected triples lie at distinct endpoint separations \(2,4,\ldots,12\), and each selected triple is already among the triples charged by the old angular cap. The gap laws and exposure normalization are shared; a fixed boundary trim has vanishing relative size. The combined expected energy charge is at most \((99/2)E\), since the first term uses \(49(\Delta_2+2\Delta_3)\), the next two add \(\tfrac12(\Delta_2+2\Delta_3)\), and all other terms use distinct radial deficits with multiplier \(99/2\). With \(J=(479/2000)/4-(479/2000)^3/12\), averaging the six bounds gives
\[
  \frac{65421}{10^6}\le 6(S_4+E)J+(99/2)E.
\]
Using \(S_4<3/25\) yields \(E>46/100000\) by rational arithmetic. Substitution into the earlier inverse profiles gives the claimed bands. The same substitution works for growing depths wherever the original exposure limits applied.
