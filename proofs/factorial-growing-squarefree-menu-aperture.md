# Growing squarefree shift menus and factorial endpoint apertures

*AI-assisted proof note. A squarefree shift from the menu can depend on the row and on the counting range. Even that shifted value is only proved clear of prime squares up to the stated cutoff.*

Put \(S_4=\zeta(3)-\zeta(4)\), and let \(G_*(n)\sim2\sqrt n\) be the uncorrected Wilson baseline, defined by
\[
              G_*^2(\log G_*-3/2)=2n(\log n-1).
\]
For each sufficiently large \(X\), take the positive squarefree shifts
\[
           \mathcal C_X=\{3\le c\le B_X:c\ \text{squarefree}\},
               \qquad k=|\mathcal C_X|\sim B_X/\zeta(2).
\]
Fix a tested depth \(e\ge2\).

* If \(B_X=\lfloor X^\beta\rfloor\) for any fixed \(0<\beta<1/2\), put \(T_X=\sqrt{k}\). Every fixed \(\kappa<\frac49(96eS_4/(1-2\beta))^{1/4}\) is allowed below.
* If \(B_X=\lfloor\sqrt X/(\log X)^{5/2}\rfloor\), put \(T_X=\sqrt{k}(\log X/\log\log X)^{1/4}\). Every fixed \(\kappa<\frac49(16eS_4)^{1/4}\) is allowed.

For either choice, there are \(\gg_{\beta,e,\kappa}T_X X^{3/4}\log X\) rows \(n\le X\) where **some actual \(c\in\mathcal C_X\)** has no prime-power divisor \(p^e\mid n!+c\) through
\[
                          p\le n+G_*(n)+\kappa T_X n^{1/4}\log n .
\]
In the second case the number of rows is \(\gg X/(\log\log X)^{1/4}\), and the extra cutoff on indices comparable to \(X\) is of order \(\sqrt X/(\log\log X)^{1/4}\). At square depth all primes at most the cutoff are covered, not just primes above \(n\).

## Uniform setup

Use the [ratio-menu endpoint proof](factorial-ratio-menu-endpoint-windows.md) and the [inverse-fourth span argument](factorial-inverse-fourth-aperture.md). On a failed row choose one prime-power witness for **each** of its \(k\) shifts. All markers are nonzero because \(c\ge3\). At most one selected label occurs at a fixed prime and bucket (the prime is much larger than \(B_X\)), so the selected list for each prime is a list of distinct physical complements. The squarefree condition on the shifts is used only at the end to handle primes \(p\le n\), not in the top-aperture count.

Write \(L_Y=Y^{1/4}\), \(H_Y=L_Y\log Y\), for endpoints \(Y\in[\gamma X,X]\) with fixed \(0<\gamma<1\). Normalize the top bucket coordinate by \(T_XH_Y\) and the incidence density by \(k\sqrt Y\), writing these normalized variables as \(t\) and \(v\). Put the physical span scale at
\[
                         W_Y=wL_Y T_X/k ,
\]
with fixed \(w>0\). In either regime, \(T_XH_Y=o(\sqrt Y)\) and the derivative of the cutoff increment is \((1+o(1))Y^{-1/2}\) uniformly there. Thus the earlier aperture PNT gives averaged available-prime count at most \((t+o(1))T_X L_Y\sqrt Y\), and a fixed triple has exposure at most \(\Delta t+o(1)\) over a \(t\)-interval in measure \(dY/(T_XH_Y\sqrt Y)\). The same estimates hold for the logarithmic endpoint density \(f(Y/X)/X\) used in the inverse-fourth proof, with each fixed \(\gamma\). They depend on the cutoff and endpoint, not on the shift menu. Use bucket blocks of length comparable to \(T_XH_Y/\sqrt{\log X}\), so \(W_Y\) is negligible compared with block length.

The average Wilson bucket capacity is now \(k\sqrt Y\log Y\). In these top buckets the log marker for any \(c\le B_X\) differs from \(\log(s!)\) by \(O(\log X)\). The uniform additive error across the full complement range is \(O(k\sqrt Y\log X)=o(kT_X H_Y\sqrt Y\log Y)\). Expansion of the baseline at the extended cutoff gives capacity excess \((\kappa+o(1))kT_X H_Y\sqrt Y\log Y\), since \(T_XH_Y=o(\sqrt Y)\).

## Uniform gap and resultant counts

Take \(J_X=\lceil4\log X/\log\log X\rceil\). All ratios of two shifts have numerator and denominator at most \(B_X\). For each admissible pair of buckets at a short gap \(h\le J_X\), the clear-denominator transfer marker has log height \(O((h+1)\log X)\). It is nonzero: the magnitude of the transfer product at the smaller complement, of size \(\asymp\sqrt X\), already exceeds \(B_X\) even at gap one. The number of eligible primes for each label pair is therefore \(O(h+1)\). Across a bucket block of length \(D\), short adjacent pairs cost \(O(D k^2 J_X^2)\), which is \(o(kD\sqrt Y)\) in both regimes since \(kJ_X^2=o(\sqrt X)\). For a fixed number of index separations, discarding spans containing such a pair loses a bounded multiple of this quantity. In particular both gaps of every interior split of a retained span exceed \(J_X\).

For larger gaps \(a,b>J_X\), disjoint half-plane bounds for the two consecutive-factor polynomials guarantee a nonzero resultant: on the unfavorable half-plane the product of the consecutive half-integer distances exceeds \(B_X\). The roots are within \(B_X^{1/J_X}=\log^{O(1)}X\) of the corresponding integer centers (with this choice of \(J_X\), at most \((\log X)^{1/8+o(1)}\)). The resulting bound after clearing denominators is
\[
        \log|\operatorname{Res}|
           \le ab\log(a+b+2B_X^{1/J_X}+O(1))
                  +O((a+b)\log X).
\]
At a fixed ratio pair and gaps, evaluation at distinct physical starts charges \(e\) units of resultant valuation per start. There are at most \(k^3\) possible ordered ratio pairs, and we use no reflection saving here. For bounded scaled span support \(a+b=O(W_X)\), the leading log height is at most \((1+o(1))ab\log W_X\). In the two-variable sum the additive log-height term is \(O(W_X^3\log X)\), negligible relative to \(W_X^4\log W_X\): the widths grow by a power of \(X\) in the first regime, and are \(\asymp(\log X)^{3/2}/(\log\log X)^{1/4}\) in the second. These estimates are uniform over the whole menu.

## Rescaled inverse-fourth bound

The perspective/Jensen span lower bound is unchanged in the normalized variables \(v,t\). Indeed \(M D/W_Y\), normalized by \(kD\sqrt Y\), has endpoint mean at most \(t/w+o(1)\), and the losses of \(\ell M\) endpoint spans and of short adjacent gaps are negligible for each fixed \(\ell\). Therefore using the convex truncated inverse-fourth kernel and passing through the same fixed-parameter limits gives lower weighted triple density \(w^4 v^5 S_4/t^4\).

For the arithmetic upper bound, the normalized leading prefactor before the logarithmic kernel envelope is at most
\[
            \frac{w^4}{e}\frac{T_X^4}{k^2}
                           \frac{\log(W_X/w)}{\log X}.
\]
Here \(W_X^4/X=w^4(T_X/k)^4\), the \(k^3\) ratio budget was divided by \(k\) to normalize incidences, and the extra endpoint scale \(T_X\) cancels between the exposure interval and the incidence normalization. The logarithmic endpoint envelope for the kernel is at most \(1/24+o_\gamma(1)\), exactly as in the inverse-fourth proof. In the polynomial regime the prefactor without \(w^4/e\) tends to \((1-2\beta)/4\). In the near-threshold regime \(T_X^4/k^2=\log X/\log\log X\) and \(\log(W_X/w)\sim(3/2)\log\log X\), so it tends to \(3/2\). Equating the lower and upper profiles and integrating the resulting inverse to unit capacity gives the two limiting coefficients in the statement. All truncated parameters can be fixed in advance for a strict smaller \(\kappa\).

Choose an endpoint attaining the normalized saving, subtract the capacity excess, and divide the saved charge by \(k\log Y\), because a failed row used \(k\) witnesses. This gives the stated count. Finally discard \(n\le2B_X\), negligible compared with the row count in both regimes. At every remaining row and for every shift in the menu, a prime \(p\le n\) not dividing \(c\) cannot divide \(n!+c\); a prime dividing \(c\le B_X<n/2\) has valuation exactly one because \(p^2\mid n!\) and \(c\) is squarefree. Thus for \(e=2\) the selected actual shifted value is free of square divisors from all primes through the cutoff.

Neither construction selects a fixed shift for infinitely many rows, and neither excludes square divisors past the stated cutoff.

## The asymptotic number of ratio lists for this menu

For the positive squarefree interval menu above the two aperture constants may each be multiplied by
\[
           P_3^{-1/4},\qquad
           P_3=\prod_{p}\bigl(1-(p+1)^{-3}\bigr)<1.
\]
Indeed an ordered ratio list \((x/y,y/z)\) is determined by its unique primitive positive triple. Dividing out the common gcd preserves squarefreeness. Conversely a primitive squarefree triple with all three entries between \(3\) and \(B_X\) occurs as a label triple. Entries 1 and 2 affect only \(O(B_X^2)\) triples. Möbius inversion over the common gcd counts the primitive triples: for fixed squarefree \(d\), the density among all integers of squarefree \(u\) coprime to \(d\) is \(\zeta(2)^{-1}\prod_{p\mid d}p/(p+1)\). The three counts for \(u\le B_X/d\), after cubing and summing with weight \(\mu(d)\), are dominated by \(B_X^3/d^3\). It follows that the number of ordered ratio lists is \((P_3+o(1))k^3\).

One cannot additionally assume that all of these ratio lists have their reversed list in the same growing menu. In fact the proportion that do is negligible. For a primitive squarefree triple write \(x=a u v,\ y=b u w,\ z=c v w\), with the six displayed factors pairwise coprime; \(u,v,w\) describe primes occurring in exactly two entries. The primitive triple for the reversed ratio list is then \((ab u,ac v,bc w)\). If both primitive triples have entries at most \(B_X\), multiplying their six entries gives \((abcuvw)^3\le B_X^6\). The number of such sextuples is \(O(B_X^2(1+\log B_X)^5)=o(k^3)\), by the elementary divisor-sum bound. Thus the above refinement uses only the sharper number of ratio lists, not a reflection discount for nearly all lists.
