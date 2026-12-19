# A prime-power resultant bound widens the factorial endpoint band

*AI-assisted partial proof, 19 December 2026. The bound is local in the size of the prime. In particular it does not prove that a fixed shifted factorial is squarefree infinitely often.*

- A [logarithmic endpoint average](factorial-logarithmic-resultant-averaging.md) improves the leading cutoff constants in this note by using the endpoint exposure more efficiently.

Fix a nonzero integer \(c\). Use odd rows for \(c=1\), even rows for \(c=-1\), and either fixed parity otherwise. Set
\[
 F(S)=\frac14 S^2(\log S-\tfrac32),\qquad
 F(G_*(n))=\frac n2(\log n-1)
\]
with the large root for large \(n\). Let \(e=e_X\ge1\) be an integer, fixed for the rows counted up to \(X\), and suppose \(e_X=O(X^\alpha)\) for a fixed \(0\le\alpha<1\). Let \(0<\gamma<1\) be fixed and put
\[
 C_\gamma=\frac{1+\alpha}{120(1-\gamma)},\qquad
 t_1=\frac{C_\gamma^{-1/4}}{5^{5/4}},\qquad
 D_\gamma=\frac49 t_1 .
\]
For every fixed \(0\le\kappa<2D_\gamma\), the number of chosen-parity rows \(n\le X\) having no prime \(p\) with
\[
 n<p\le n+G_*(n)+\kappa(e_X n)^{1/4}\log n,\qquad
 p^{e_X}\mid n!+c
 \tag{1}
\]
is at least
\[
 \bigl(\gamma^{3/4}(D_\gamma-\kappa/2)-o(1)\bigr)e_X^{1/4}X^{3/4}\log X.
 \tag{2}
\]
One can use any fixed \(\alpha>0\) for subpolynomial \(e_X\), with the limiting constant as \(\alpha\downarrow0\); the same result with \(\alpha=0\) also holds directly if \(\log e_X=o(\log X)\). The growing-depth gain over both the fixed-depth scale and the direct \(e_X\log n\) spacing scale is strongest when \(1\ll e_X\ll X^{1/3}\). At \(e_X\asymp X^{1/4}\), the extra cutoff has scale \(X^{5/16}\log X\), rather than \(X^{1/4}\log X\).

**Sharper constants for ordinary primes and squares.** At fixed \(e\), in the original units \(G_*(n)+K n^{1/4}\log n\), combine this argument with the integer-pair box bound. Define
\[
 A=\frac{(120(1-\gamma)e)^{1/4}}{5^{5/4}},\qquad
 B=\frac{\sqrt2}{3},\qquad
 D_e(\gamma)=\int_0^1\max\{A y^{5/4},B y^{3/2}\}\,dy.
 \tag{3}
\]
For \(K<2D_e(\gamma)\) there are at least
\((\gamma^{3/4}(D_e(\gamma)-K/2)-o(1))X^{3/4}\log X\)
clean rows, with the same prime-power criterion. Thus by choosing a sufficiently small fixed positive \(\gamma\), (3) permits any \(K\) below \(0.3994661209\ldots\) at prime depth and \(0.4679374268\ldots\) at square depth. The previous integer-pair constant was \(4\sqrt2/15=0.3771236166\ldots\). The pure triple or combined bound does not control prime powers beyond the stated band.

## 1. Each distinct common root costs the full power depth

For a witness \(p\) let \(s=p-1-n\). At three same-parity complements \(s,s+2a,s+2a+2b\), where \(p\) is a witness at depth \(e\) and \(p\nmid c\), the two actual ratios of factorials are products congruent to one modulo \(p^e\). In complement coordinates they are consecutive products of \(p-(s+i)\). The lengths \(2a,2b\) are both even, so
\[
 P_a(s-p)\equiv Q_{a,b}(s-p)\equiv0\pmod{p^e},\qquad
 P_a(Z)=\prod_{i=1}^{2a}(Z+i)-1,\quad
 Q_{a,b}(Z)=\prod_{i=2a+1}^{2a+2b}(Z+i)-1 .
\]
Their resultant \(R_{a,b}\) is nonzero and \(|R_{a,b}|\le(2a+2b+2)^{4ab}\); see the elementary root-location and height proof in the [triple-contact note](factorial-triple-resultant-endpoint-aperture.md#1-triple-contacts-have-a-uniform-arithmetic-budget).

For a fixed \(p\), suppose \(k\) different starts \(s_i\) have the above property and are distinct modulo \(p\). The \(k\) evaluation functionals at \(s_i-p\) on the target of the Sylvester linear map have rank \(k\) modulo \(p\), by the Vandermonde determinant on polynomials of degree below \(k\). Here the rank test is legitimate: the distinct residues are common roots of reductions of monic polynomials, so \(k\le\min(2a,2b)\). Extend these \(k\) rows to a square basis of functionals with determinant a \(p\)-unit. After multiplying the Sylvester matrix by this basis matrix, its first \(k\) rows are divisible by \(p^e\). In particular
\[
                         v_p(R_{a,b})\ge ek .
 \tag{4}
\]
Using the physical factorial ratios, rather than merely the Wilson markers modulo \(p\), is essential to (4).

In the endpoint application \(p\asymp_\gamma X\), \(0\le s=O(\sqrt X)<p\), and \(a,b=O((e_X X)^{1/4})\). Thus for every fixed gap pair \(a,b\), over the entire endpoint averaging interval there are at most
\[
                    (1+\alpha+o(1))\frac{ab}{e_X}
 \tag{5}
\]
different pairs \((p,s)\), uniformly in the gap sizes. Indeed sum (4) with weights \(\log p\) and use \(4\log(2a+2b+2)\le (1+\alpha+o(1))\log X\). The same proof gives \(1+o(1)\) whenever \(\log e_X=o(\log X)\).

Reflection gives a further factor of two when summing over gap pairs with symmetric weights. The affine map \(Z\mapsto-Z-(2a+2b+1)\) interchanges the two polynomials with those for the reversed gaps \((b,a)\) in reverse order, preserving the absolute resultant. For each \(p\), a qualifying root from the reversed pair reflects to a root of the original pair modulo \(p^e\) whose residue lies near \(p\), whereas the original qualifying roots have residues near zero. The starts in each class are distinct, and the two classes are disjoint because all the complements and gap sizes are \(O(\sqrt X)\). Applying (4) to both classes together bounds the **sum** of the two counts by the right side of (5), with the same statement when \(a=b\) (two disjoint classes in one polynomial pair). Hence any symmetric weighted gap sum may use half the bound in (5).

## 2. Count consecutive triples with their full box weight

For endpoint \(Y\in[\gamma X,X]\), write
\(L_Y=(e_X Y)^{1/4}\), \(H_Y=L_Y\log Y\), and use \(G(n)=G_*(n)+\kappa H_n\). Let \(S(Y)\) be the largest integer of the chosen parity at most \(G(Y)-1\), and index same-parity complement buckets by \(j=(S(Y)-s)/2\). Choose one witness to (1) per failed row. Within a block of \(B_Y\sim H_Y/\sqrt{\log X}\) buckets ending at normalized index \(t=J/H_Y\), let \(I\) be their incidence count, and let \(M\) count available primes through bucket \(J\). For a fixed positive parameter \(w\) use \(W=\lfloor w L_Y\rfloor\). Write \(z\) for each prime's number of incidences in a sliding \(W\)-box, including zero padding outside the block. The exact identities and bound
\[
 \sum z=WI,\qquad
 \sum (z-2)_+=\sum_{\rm triples}(W-a-b)_+,\qquad
 I\le \frac{2M(B_Y+W-1)}{W}+\sum_{\rm triples}(1-(a+b)/W)_+
 \tag{6}
\]
follow because a box with \(z\) points has \((z-2)_+\) consecutive triples. Each consecutive triple of the full ordered point list in that block appears in exactly \((W-a-b)_+\) boxes. In (6) the pairs of gaps \(a,b\) can be read in increasing complement order, with no change to the weight.

As in the [averaged aperture argument](factorial-endpoint-averaged-prime-aperture.md#2-prime-aperture-and-overlap), the length of the prime aperture through \(J\) is \((2t+o(1))L_Y\sqrt Y\log Y\). Its right endpoint \(Y+S(Y)+1\) increases at least at speed one. Here \(H_Y=o(\sqrt Y)\) since \(\alpha<1\), and all \(p\) in an aperture lie at \(Y+o(X)\) uniformly. Consequently, integrating \(M/(L_Y\sqrt Y)\) over endpoints counts each fixed prime with at most \((2t+o(1))\log p\) in the unnormalized integral; the prime number theorem gives
\[
                \mathbb E\left[\frac{M}{L_Y\sqrt Y}\right]\le 2t+o(1)
\]
on the full relative interval. Use this for blocks of normalized mesh \(1/\sqrt{\log X}\), discarding partial boundary blocks when necessary. The mean contribution of the first term in (6) to \(I/(H_Y\sqrt Y)\), summed over blocks in a fixed \(t\)-interval, is bounded by the integral of \(4t/w\).

For each fixed \(s\) the smooth normalized bucket coordinate \((G(Y)-1-s)/(2H_Y)\) has derivative \((1+o(1))/(2H_Y\sqrt Y)\) when it lies in a fixed bounded range; the actual coordinate differs by \(O(1/H_Y)\). This follows from \(G'(Y)\sim Y^{-1/2}\) and \(H_Y'/H_Y=O(1/Y)\). Thus for a \(t\)-interval of length \(\Delta t\), a fixed possible triple contributes endpoint integral at most \(2\Delta t+o(1)\) in the measure \(dY/(H_Y\sqrt Y)\), before applying its box weight. Over a fixed interval take the maximum \(w_*\) of the box parameter, so that \(W\le W_*:=w_* L_X\). Its weight is bounded by \((1-(a+b)/W_*)_+\). The weighted triangular gap sum satisfies
\[
 \sum_{a,b\ge1} ab(1-(a+b)/W_*)_+
      =(1+o(1))\frac{W_*^4}{120}.
\]
Indeed the normalized limit integral is
\(\int_{u,v>0,u+v<1}uv(1-u-v)\,du\,dv=1/120\).
Combine this with the reflected version of (5) and divide by the endpoint interval length \((1-\gamma)X\). Since \(L_X^4=e_X X\), the averaged contribution of the triple term over that \(t\)-interval is at most \(C_\gamma\,\Delta t\, w_*^4+o(1)\). By finite partitions and continuity, the total normalized incidence bound from (6) is therefore the integral of
\[
                       \frac{4t}{w(t)}+C_\gamma w(t)^4 .
 \tag{7}
\]
All these integral bounds may first be applied on compact \(t\)-ranges bounded away from zero, then extended toward zero in the deficit calculation. No prime distribution in intervals of length \(L_Y\) is used.

## 3. Optimize the profile and subtract the capacity excess

Minimize (7) by \(t=C_\gamma w^5\). The resulting incidence profile \(y\) has inverse \(t=C_\gamma^{-1/4}(y/5)^{5/4}\). Integrate \(1-y\) until \(y=1\); equivalently integrate this inverse from zero to one. The saving is \(D_\gamma\) in units \(H_Y\sqrt Y\log Y\): each top bucket has available marker log mass \((1+o(1))\sqrt Y\log Y\), and every selected charge there costs \((1+o(1))\log Y\).

Wilson's theorem gives \(p\mid c\,s!-(-1)^s\), so each nonzero marker has log capacity at least the sum of its selected distinct prime logs. As in the [Wilson budget](factorial-endpoint-averaged-prime-aperture.md#1-complement-budget), the full capacity across buckets is \(F(S(Y))+O_c(\sqrt Y\log Y)\); this exceeds the row log mass by \((\kappa/2+o(1))H_Y\sqrt Y\log Y\). The Taylor expansion is valid uniformly since \(H_Y=o(\sqrt Y)\). The saved capacity minus this excess is a lower bound on the log mass of clean rows, since each chosen prime is larger than its row. Take an endpoint attaining the average normalized deficit, divide by \(\log Y\), and use \(Y\ge\gamma X\) to obtain (2).

For (3), use the original \(L_Y=Y^{1/4}\) and replace \(C_\gamma\) in (7) by \(1/(120(1-\gamma)e)\). The [integer-pair bound](factorial-integer-occupancy-endpoint-aperture.md#the-integer-inequality) has inverse \(t=B y^{3/2}\). Its mean estimate on the full relative interval uses the same averaged prime count as above, now divided by \(Y^{3/4}\). Use the smaller incidence bound on each \(t\)-interval; for increasing profiles this takes the larger inverse. This gives (3). Its integral can be checked explicitly by splitting at \(y=\min(1,(A/B)^4)\).

For comparison, the lower-bound results on the existence of consecutive product-one intervals in [Distinct prime divisors of polynomially shifted factorials, §5](https://hexagonmath.org/pdf/2612.01395v1) address a different direction. Here the estimate is an upper bound on triples at specified gaps with the full prime-power multiplicity, integrated against the factorial endpoint window.

## 4. A refined band across the spacing crossover

Suppose \(e_X\le 2^{4/3}D^{4/3}X^{1/3}\) for a fixed \(D>0\); equivalently \(d_X=e_X/(2L_X)\le D\) with \(L_X=(e_X X)^{1/4}\). For fixed \(\gamma\), put \(\lambda=\gamma^{-1/4}\), \(K_0=4/3\), and choose any \(0<\beta\le1\) satisfying
\[
 \frac{K_0\lambda}{2(1-\gamma)}
 \left(\frac{D^2}{6}+\frac D{12}+\frac1{120}\right)\beta^2
 \le\frac3{64}.
 \tag{8}
\]
For each fixed \(0\le\kappa<\beta/10\) one can use the cutoff
\[
       G_*(n)+\left(\frac{e_X}{4}+
                          \kappa(e_X n)^{1/4}\right)\log n
 \tag{9}
\]
above \(n\), with at least
\((\gamma^{3/4}(\beta/20-\kappa/2)-o(1))e_X^{1/4}X^{3/4}\log X\)
clean rows. The first term in (9) after \(G_*\) is precisely the direct spacing threshold in the original, unnormalized units; the second is a strict gain over it at the crossover \(e_X\asymp X^{1/3}\).

Here use \(d_Y=e_X/(2L_Y)\) and a block parameter \(0<y\le1\). Define \(r=\beta\sqrt y\), \(t_Y(y)=d_Y y/2+\beta y^{3/2}/8\), and \(W=\lfloor(2d_Y+r)L_Y\rfloor\). The aperture and endpoint estimates continue to hold for this smooth \(Y\)-dependent parametrization. More explicitly, a block takes normalized bucket indices between \(t_Y(y_i)\) and \(t_Y(y_{i+1})\), with mesh \(y_{i+1}-y_i\sim1/\sqrt{\log X}\). The prime count through its end is bounded in weighted endpoint mean by \(2t_Y(y_{i+1})+o(1)\) in units \(L_Y\sqrt Y\): on the \(o(X)\)-wide possible endpoint range for one prime, \(t_Y(y_{i+1})\), the block weight, and their scales can be evaluated at that prime, with a uniform error on compact \(y\)-intervals. Then use the prime number theorem by partial summation against the resulting smooth weights. For a fixed triple start, writing its normalized bucket coordinate as \(t_Y(y)\) gives
\[
 \frac{dY}{H_Y\sqrt Y}=(2+o(1))t'_Y(y)\,dy.
\]
Indeed the partial derivative of \(t_Y(y)\) in \(Y\) is \(O(1/Y)\), negligible against the derivative \((1+o(1))/(2H_Y\sqrt Y)\) of the normalized bucket coordinate.

By (6) the prime-count contribution per \(dy\) has mean at most that of \(4t_Y t'_Y/(2d_Y+r)\). Relative to the desired \(y t'_Y\), its slack is exactly
\[
 t'_Y\frac{r y}{2(2d_Y+r)}\ \ge\ \frac{3 r y}{32}.
 \tag{10}
\]
The gap between any two consecutive incidences of one prime is greater than \(e_X/2=d_X L_X\), by the actual factorial transfer (a product of \(2a\) factors below \(p\) cannot be \(1\bmod p^{e_X}\) when \(2a\le e_X\)). On a narrow \(y\)-interval the largest available box has width at most \((2d_X+r_*)L_X\) with \(r_*\) the interval maximum. The relevant weighted gap integral in (6), now with hard minimum gap \(d_X\), is
\[
 \begin{split}
 J_{d_X}(2d_X+r_*)&=
 \int_{\substack{u,v>d_X\\u+v<2d_X+r_*}}
 uv\left(1-\frac{u+v}{2d_X+r_*}\right)\,du\,dv\\
 &=\frac{d_X^2 r_*^3/6+d_X r_*^4/12+r_*^5/120}{2d_X+r_*}.
 \end{split}
\]
By reflected (5) and the normalized exposure bound, the averaged triple cost per \(dy\), after refining intervals, is at most \(K_0(\sup_Y t'_Y)J_{d_X}(2d_X+r)/(1-\gamma)\). Since \(d_Y\le\lambda d_X\), \(\sup_Y t'_Y/(2d_X+r)\le\lambda/2\). Inequality (8) consequently bounds this cost by \(3 r y/64\), less than (10). This proves that integrated incidences are at most the mean of the target \(y t'_Y\,dy\). First work on a compact interval away from zero; discarding the lower end loses \(o(1)\) as it tends to zero, uniformly for bounded \(d_Y\). Integrating the deficit gives the mean of \(d_Y/4+\beta/20\). The capacity excess for (9) in the same units is \(d_Y/4+\kappa/2+o(1)\), uniformly. Subtract it before choosing the endpoint. This cancellation is important: the term \(e_X/4\) in (9) is not a consequence of applying a weaker bound at a smaller counting endpoint.

## 5. A finite menu of shifts

Fix \(k\) distinct nonzero shifts \(c_1,\dots,c_k\). Set \(m=1\) to count rows clean for **all** shifts, or \(m=k\) to count rows clean for **at least one** shift. Define \(G_{k,m}\) as the large root of
\[
 k F(G_{k,m}(n))=\frac{mn}{2}(\log n-1).
\]
Use a common parity on which no Wilson marker vanishes, or else the [corrected baseline](factorial-endpoint-averaged-prime-aperture.md#including-a-parity-with-a-zero-wilson-marker) \(G_{k,m,\Theta}\) from the averaged aperture proof, at the tested depth \(e_X\). With the cutoff \(n+G_{k,m}(n)+\kappa(e_X n)^{1/4}\log n\) (or the corrected baseline), the resulting count up to \(X\) is at least
\[
 \left(
 \gamma^{3/4}\left(D_\gamma\frac{m^{3/4}}{k^{1/4}}
                     -\frac{\kappa}{2}\sqrt{\frac{k}{m}}\right)-o(1)
 \right)e_X^{1/4}X^{3/4}\log X
 \tag{11}
\]
when its coefficient is positive. For a general finite menu take the constants \(D_\gamma,D_e(\gamma)\) from the theorem with \(120\) replaced by \(60\) in their definitions. If the menu is invariant under \(c\mapsto A_0/c\) for some fixed nonzero rational \(A_0\), the constants with \(120\) apply as stated. This includes any two-element menu by taking \(A_0=c_1c_2\). At fixed depth, using the cutoff increment \(K n^{1/4}\log n\), use the corresponding \(D_e(\gamma)\) in (11) and omit \(e_X^{1/4}\). These are local results and do not give full simultaneous squarefreeness.

Choose one failed-shift witness per bad row for \(m=1\), or one per shift on every bad row for \(m=k\). A prime cannot be charged to two labels at the same bucket since the row is then the same and the prime is larger than all fixed shift differences. At three successive complements the two product-one equations become product-equals-ratio equations. Clearing the fixed denominators gives integer polynomials whose leading coefficients are units at every prime in the relevant apertures. The Vandermonde proof of (4) applies unchanged. The proof that the resultant is nonzero applies as soon as both gaps exceed a fixed threshold: at outward distance \(1/4\) the consecutive product eventually exceeds the largest absolute shift ratio. Their resultant height has the same leading logarithmic bound, as roots stay within a fixed distance of their integer centers and clearing the denominators adds \(O_k(a+b)\) to the log bound. The \(O_k(1)\) small gap values can be discarded from the triple calculation: for each such gap the two-marker product-ratio integer is nonzero when \(s\) grows, bounds the number of pair incidences by \(O_k(1)\) per bucket, and each such consecutive pair is in at most two consecutive triples. This gives \(O_k(B_Y)\) discarded triples per block, negligible in units \(B_Y\sqrt Y\).

The bucket capacity is now \(\sqrt{km}\) in units \(\sqrt Y\log Y\). The derivative of the new baseline is \((1+o(1))\sqrt{m/k}/\sqrt Y\), so both the mean aperture count and normalized exposure multiply by \(\sqrt{k/m}\). Summing over the \(k^3\) ordered lists of three shifts, (7) becomes
\[
 \frac{4\sqrt{k/m}\,t}{w}+C_\gamma k^3\sqrt{k/m}\,w^4 .
\]
At target \(y=\sqrt{km}\,z\) the optimized inverse is \(t=(m^{5/4}/k^{3/4})t_1 z^{5/4}\). Here use the unreflected \(C_\gamma\) for a general menu. For an inversion-invariant menu, reflection reverses the gaps and replaces the three labels by \((A_0/c_2,A_0/c_1,A_0/c_0)\); this preserves the two product ratios in reverse order, so the disjoint reflected root count again gives the factor two. The integer-pair inverse at fixed depth has the same factor \(m^{5/4}/k^{3/4}\), using the overlap cap \((k^2+o(1))v\) at separation \(v\). Integrating up to bucket capacity scales the deficit by \(m^{7/4}/k^{1/4}\). The capacity excess coefficient is \(\kappa\sqrt{km}/2\) in the same units. Divide by \(m\) because each failed row needs \(m\) selected charges, and choose an endpoint as before to get (11). The corrected baseline, when needed, separates the finitely many zero marker *buckets* rather than dropping their possible witnesses; its smoothed correction dominates the actual charge there and has derivative \(O_k(1)\) before inversion, as in the earlier proof. It does not change any top-complement estimate.
