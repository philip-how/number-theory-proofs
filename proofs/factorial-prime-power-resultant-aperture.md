# A prime-power resultant bound widens the factorial endpoint band

*AI-assisted partial proof, 19 December 2026. The bound is local in the size of the prime. In particular it does not prove that a fixed shifted factorial is squarefree infinitely often.*

Fix a nonzero integer \(c\). Use odd rows for \(c=1\), even rows for \(c=-1\), and either fixed parity otherwise. Set
\[
 F(S)=\frac14 S^2(\log S-\tfrac32),\qquad
 F(G_*(n))=\frac n2(\log n-1)
\]
with the large root for large \(n\). Let \(e=e_X\ge1\) be an integer, fixed for the rows counted up to \(X\), and suppose \(e_X=O(X^\alpha)\) for a fixed \(0\le\alpha<1\). Let \(0<\gamma<1\) be fixed and put
\[
 C_\gamma=\frac{1+\alpha}{60(1-\gamma)},\qquad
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
 A=\frac{(60(1-\gamma)e)^{1/4}}{5^{5/4}},\qquad
 B=\frac{\sqrt2}{3},\qquad
 D_e(\gamma)=\int_0^1\max\{A y^{5/4},B y^{3/2}\}\,dy.
 \tag{3}
\]
For \(K<2D_e(\gamma)\) there are at least
\((\gamma^{3/4}(D_e(\gamma)-K/2)-o(1))X^{3/4}\log X\)
clean rows, with the same prime-power criterion. Thus by choosing a sufficiently small fixed positive \(\gamma\), (3) permits any \(K\) below \(0.3810732507\ldots\) at prime depth and \(0.3994661209\ldots\) at square depth. The previous integer-pair constant was \(4\sqrt2/15=0.3771236166\ldots\). The pure triple or combined bound does not control prime powers beyond the stated band.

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
Combine this with (5) and divide by the endpoint interval length \((1-\gamma)X\). Since \(L_X^4=e_X X\), the averaged contribution of the triple term over that \(t\)-interval is at most \(C_\gamma\,\Delta t\, w_*^4+o(1)\). By finite partitions and continuity, the total normalized incidence bound from (6) is therefore the integral of
\[
                       \frac{4t}{w(t)}+C_\gamma w(t)^4 .
 \tag{7}
\]
All these integral bounds may first be applied on compact \(t\)-ranges bounded away from zero, then extended toward zero in the deficit calculation. No prime distribution in intervals of length \(L_Y\) is used.

## 3. Optimize the profile and subtract the capacity excess

Minimize (7) by \(t=C_\gamma w^5\). The resulting incidence profile \(y\) has inverse \(t=C_\gamma^{-1/4}(y/5)^{5/4}\). Integrate \(1-y\) until \(y=1\); equivalently integrate this inverse from zero to one. The saving is \(D_\gamma\) in units \(H_Y\sqrt Y\log Y\): each top bucket has available marker log mass \((1+o(1))\sqrt Y\log Y\), and every selected charge there costs \((1+o(1))\log Y\).

Wilson's theorem gives \(p\mid c\,s!-(-1)^s\), so each nonzero marker has log capacity at least the sum of its selected distinct prime logs. As in the [Wilson budget](factorial-endpoint-averaged-prime-aperture.md#1-complement-budget), the full capacity across buckets is \(F(S(Y))+O_c(\sqrt Y\log Y)\); this exceeds the row log mass by \((\kappa/2+o(1))H_Y\sqrt Y\log Y\). The Taylor expansion is valid uniformly since \(H_Y=o(\sqrt Y)\). The saved capacity minus this excess is a lower bound on the log mass of clean rows, since each chosen prime is larger than its row. Take an endpoint attaining the average normalized deficit, divide by \(\log Y\), and use \(Y\ge\gamma X\) to obtain (2).

For (3), use the original \(L_Y=Y^{1/4}\) and replace \(C_\gamma\) in (7) by \(1/(60(1-\gamma)e)\). The [integer-pair bound](factorial-integer-occupancy-endpoint-aperture.md#the-integer-inequality) has inverse \(t=B y^{3/2}\). Its mean estimate on the full relative interval uses the same averaged prime count as above, now divided by \(Y^{3/4}\). Use the smaller incidence bound on each \(t\)-interval; for increasing profiles this takes the larger inverse. This gives (3). Its integral can be checked explicitly by splitting at \(y=\min(1,(A/B)^4)\).

For comparison, the lower-bound results on the existence of consecutive product-one intervals in [Distinct prime divisors of polynomially shifted factorials, §5](https://hexagonmath.org/pdf/2612.01395v1) address a different direction. Here the estimate is an upper bound on triples at specified gaps with the full prime-power multiplicity, integrated against the factorial endpoint window.
