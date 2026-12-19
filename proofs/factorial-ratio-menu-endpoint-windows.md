# Distinct ratio patterns in simultaneous shifted-factorial windows

*AI-assisted partial proof, 19 December 2026. These are joint local exclusions for fixed shifts, not simultaneous squarefreeness of the complete values.*

Fix \(k\) distinct nonzero integer shifts in a set \(\mathcal C\) and let \(1\le m\le k\). Call a row clean if at least \(k-m+1\) shifts in \(\mathcal C\) have no tested prime-power divisor in the stated band. At a row that is not clean, choose one witness for each of any \(m\) failed shifts. All parities of rows are counted. Define
\[
 R=\{(x/y,y/z):x,y,z\in\mathcal C\},\qquad
 R_{\rm eff}=|R|-\frac18\sum_{\epsilon,\eta\in\{1,-1\}}
                 |\{(u,v)\in R:(\eta v,\epsilon u)\in R\}|.
 \tag{1}
\]
For example, \(R_{\rm eff}=2\) for \(\mathcal C=\{c,-c\}\); it is \(7/8\) for a singleton. Distinct ratios count rather than ordered triples of shift labels.

Use the Wilson baseline \(G_{k,m}\) defined by
\[
                  2kF(G_{k,m}(n))=mn(\log n-1),\qquad
                  F(S)=\tfrac14 S^2(\log S-\tfrac32).
 \tag{2}
\]
If a zero marker occurs, use the adjusted version below. Let \(e=e_X\ge1\) be the tested depth, with \(e_X=O(X^\alpha)\), \(0\le\alpha<1\); for \(\log e_X=o(\log X)\) one may take \(\alpha=0\). Fix \(0<\gamma<1\) and put
\[
 B_\gamma=\frac{(4/5)^4(1-\gamma^{5/4})^4}{(1-\gamma)^5},
 \qquad
 C_{\rm menu}=\frac{(1+\alpha)(1-\varepsilon_0) B_\gamma R_{\rm eff}}
                         {480}\sqrt{k/m},
\]
where \(\varepsilon_0=120(15776/61509375)=0.03077774\ldots\) is the [fourth-contact saving](factorial-fourth-contact-defect-aperture.md). Put
\[
 D_{\rm menu}=
     \frac{8\sqrt{m/k}}{9\,5^{5/4}\,C_{\rm menu}^{1/4}}(km)^{9/8}.
\]
For every \(0\le\kappa<D_{\rm menu}/\sqrt{km}\), let the tested band be
\[
            n<p\le n+G_{k,m}(n)+\kappa(e_X n)^{1/4}\log n
\]
and test \(p^{e_X}\mid n!+c\) separately for \(c\in\mathcal C\). Then at least
\[
 \left(\frac{\gamma^{3/4}}m
       (D_{\rm menu}-\kappa\sqrt{km})-o(1)\right)
                                   e_X^{1/4}X^{3/4}\log X
 \tag{3}
\]
rows \(n\le X\) are clean.

For \(e=2,\ \mathcal C=\{c,-c\}\) with \(|c|\ge2,\ m=2\), the baseline (2) is \(G_*\) itself. Taking a sufficiently small fixed \(\gamma>0\), **at least one of the two signs** is clean in the band with ordinary increment \(K n^{1/4}\log n\) for every \(K<1.66738\). This does not say that the same sign is clean on all the resulting rows, nor that either sign is free of square divisors beyond the band. For \(m=1\) in the same example the baseline is narrower and *both* signs are clean up to any \(K<0.70105\) added to that baseline.

## 1. Count distinct ratio patterns and reflect compatible patterns

At a prime \(p\) write \(s=p-1-n\). For three complements \(s,s+a,s+a+b\), the associated rows are in reverse order. If their shift labels are \(x,y,z\), the two physical factorial-transfer congruences have target ratios \(x/y,y/z\), respectively. Evaluating the complementary product polynomials at \(s-p\) multiplies their targets by \(\epsilon=(-1)^a,\eta=(-1)^b\), respectively. After clearing the fixed denominators, both polynomials vanish modulo \(p^{e_X}\). Different shift-label triples with the same ratio pair cannot produce different physical contacts for one \((p,s,a,b)\): the three row values modulo \(p\) fix the three shifts uniquely once \(p\) exceeds the fixed shift differences.

For each ratio pair the resultant argument of the [full-parity proof](factorial-full-parity-resultant-aperture.md) works at the same leading height. Both lengths may be assumed greater than a fixed constant depending on \(\mathcal C\): outward root radii then fall below \(1/4\) for all the finitely many ratio targets, giving a nonzero resultant. For each bounded gap there are \(O_{\mathcal C}(1)\) sharing primes per pair of buckets, by the two-bucket transfer marker, so consecutive triples with smaller gaps contribute only \(O_{\mathcal C}(B)\) in a block of length \(B\). Discard those consecutives at negligible cost and use the arithmetic budget only for triples with both gaps above the threshold. In the fourth-contact proof the source core can likewise be truncated there, and its image gaps \((a,b+c)\) are at least as large as the two retained core gaps. Thus no estimate is needed for nonconsecutive triples with a small gap. The corresponding scaled truncation tends to zero and does not affect any leading integral.

Reflection sends the ratio pair \((u,v)\) for gap parities \((\epsilon,\eta)\) to \((\eta v,\epsilon u)\) for the reversed gaps, since reversing a product also introduces its length sign. When that pair belongs to \(R\), the root packets are disjoint (one near zero, one near \(p\)), so together they consume just one resultant valuation budget, as before. Reflection on the four parity classes and gap orientations is an involution. Thus a compatible ratio pattern pays half instead of full in the total symmetric budget. Averaging the four equally dense parity classes gives exactly (1). This factor holds for every symmetric integrable gap weight used in the three earlier arguments, by the same finite lattice Riemann sums.

As another example, for \(k\) positive shifts in a geometric progression the ratio count is \(|R|=3k(k-1)+1\). Indeed the two ratio exponents \(u,v\) have \(|u|,|v|,|u+v|\le k-1\), and each such pair occurs. Reversal is possible for even-even gaps, while odd-gap reflections leave the positive ratio set. This gives \(R_{\rm eff}=(7/8)(3k(k-1)+1)\), better than a factor of order \(k^3\).

## 2. Rescale the full-parity proof

The normal Wilson bucket capacity is \(\sqrt{km}\) in the units \(\sqrt Y\log Y\) because \(G_{k,m}(Y)\sim2\sqrt{m/k}\sqrt Y\). The mean prime aperture and its endpoint exposure have the reciprocal factor \(\sqrt{k/m}\) since \(G_{k,m}'(Y)\sim\sqrt{m/k}\,Y^{-1/2}\). There is at most one incidence of a fixed prime at any bucket, even across different labels: two shifts at the same prime and physical row would agree modulo that prime. Thus the sliding boxes, their fourth-contact defect, and the optimized endpoint exposure all apply to the pooled labels, changing only the arithmetic ratio count (1) and the aperture/exposure factor. In the normalized effective width \(w\), the pure triple upper profile is
\[
                    2t\sqrt{k/m}/w+C_{\rm menu}w^4 .
\]
Minimizing and integrating its inverse to capacity \(\sqrt{km}\) gives \(D_{\rm menu}\), exactly as in the [full-parity](factorial-full-parity-resultant-aperture.md) and [optimal averaging](factorial-logarithmic-resultant-averaging.md) proofs. The total Wilson capacity excess coefficient is \(\kappa\sqrt{km}\). Save the difference at one endpoint, then divide by \(m\log Y\) because each bad row has \(m\) selected witnesses and their individual charges cost at least \(\log n\). This proves (3).

If a zero Wilson marker occurs for a shift, count its possible selected charge separately. In the defining budget (2), subtract the upper-smoothed total of all possible zero-bucket charges in the finite menu, formed as in the [full-parity zero-marker proof](factorial-full-parity-resultant-aperture.md#3-correction-for-vanishing-markers). This avoids assuming that those possible owners are rare. Its derivative before inversion is \(O_{\mathcal C}(1)\) almost everywhere and changes none of the top-bucket estimates. For \(|c|\ge2\) the two-sign example has no zero buckets and needs no correction.
