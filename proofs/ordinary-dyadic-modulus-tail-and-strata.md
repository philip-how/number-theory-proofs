# Truncation and almost-prime strata in the ordinary dyadic square sieve

*December 2026. AI-assisted proof note; no priority claim.*

For an odd base-2 non-Wieferich prime \(p\), write its order as \(C_p d_p\), where \(C_p\) is a power of two and \(d_p\) is odd. The [simultaneous ordinary-square sieve](fermat-simultaneous-ordinary-square-avoidance.md) uses the odd modulus \(b_p=pd_p\): an odd part passes every ordinary-square test for \(2^{2^s m}\pm1\) if and only if no \(b_p\) divides it. Here “ordinary” explicitly excludes Wieferich primes. The results below refine this sieve but do not settle squarefree infinitude.

Set \(\delta=1-(1+\log\log 2)/\log 2=0.08607\ldots\). For every fixed \(0<\kappa<\delta/3\),
\[
 \sum_{b_p>Y}\frac1{b_p}\ll_\kappa
 \frac{Y^{-1/3}}{(\log Y)^{1+\kappa}}. \tag{1}
\]
For each fixed integer \(r\ge2\), the number of moduli \(b_p\le X\) with \(\Omega(b_p)=r\) satisfies
\[
 \#\{b_p\le X:\Omega(b_p)=r\}
 \ll_r \frac{X^{2/3}(\log\log X)^{r-2}}{(\log X)^2}. \tag{2}
\]
In addition, one can identify the leading coefficient separately at **every** fixed level of the least obstruction size among almost-prime odd parts.

## 1. A tail bound by the modulus, not just by the prime

All estimates in this section also bound the sum including Wieferich primes if \(b_p=pd_p\) is used purely as a formal weight. Fix a power \(C\) of two. In a dyadic prime interval \(P<p\le2P\) with \(P\ge C^2\), split at \(d=\sqrt P/C\). For each exact \(d\), the product of possible primes divides \(2^{Cd}-1\), so there are \(O(Cd/\log P)\) of them. The small \(d\)'s have total reciprocal weight \(O(P^{-1/2}/\log P)\). For the large \(d\)'s use [Brun–Titchmarsh](https://doi.org/10.1112/S0025579300004708) in the progression \(1\bmod C\), or the ordinary prime-counting bound for \(C=1\). This gives \(O(P/(C\log P))\) primes and the same weight bound.

If \(pd>Y\), the weight is also bounded by \(O(P/(CY\log P))\), using only the progression count and \(1/(pd)<1/Y\). Such intervals have \(P>\sqrt Y/2\) because \(d<p\). The two bounds cross at \(P=(CY)^{2/3}\), so summing the smaller bound over the dyadic intervals gives
\[
 \sum_{\substack{C_p=C,\ p>C^2\\b_p>Y}}\frac1{b_p}
 \ll \frac{(CY)^{-1/3}}{\log Y}. \tag{3}
\]
For \(p\le C^2\), the count of integers \(1\bmod C\) gives \(O(C/Y)\) using the cutoff, and summing \(1/p\) in the progression gives \(O((1+\log C)/C)\) without the cutoff. Split at \(C=\sqrt Y\) to see that the combined weight of all these small-\(p\) ranges is \(O((\log Y)/\sqrt Y)\).

To sharpen (3) after summing over \(C\), write \(L=\log Y\) and choose \(2\kappa<\eta<\delta-\kappa\). By (3), all \(C>L^{3\kappa}\) cost \(O(Y^{-1/3}L^{-1-\kappa})\). For smaller \(C\), prime intervals below \(Y^{2/3}L^{-\kappa}\) cost the same, by summing \(P/(CY\log P)\). Intervals above \(Y^{2/3}L^\eta\) cost \(O(Y^{-1/3}L^{-1-\eta/2}\log L)\) by the bound \(P^{-1/2}/\log P\).

In the remaining intervals \(P\), discard orders \(t=Cd\) less than \(\sqrt P/L^{2\kappa}\) or greater than \(\sqrt P L^{2\kappa}\) by the product and progression estimates respectively: for each \(C,P\) their weight is \(O(P^{-1/2}L^{-2\kappa}/\log P)\). Summing over the \(O(\log L)\) values of \(C\) and geometrically over \(P\) costs \(O(Y^{-1/3}L^{-1-3\kappa/2}\log L)\).

For the middle orders, \(p-1\) has a divisor \(\min(t,(p-1)/t)\) between a constant times \(\sqrt P/L^{2\kappa}\) and \(\sqrt{2P}\). Cover this range by \(O(\log L)\) intervals of the form \((y,2y]\), with \(y\le\sqrt{2P}\). [Ford's shifted-prime divisor estimate, Theorem 6 and Corollary 2](https://annals.math.princeton.edu/wp-content/uploads/annals-v168-n2-p01.pdf), gives \(O(P/(\log P)^{1+\delta})\) primes per interval; here \(\log y\asymp\log P\), and the additional negative power of \(\log\log P\) in Ford's bound is not needed. Count these primes only once across the levels \(C\). With weight at most \(1/Y\) each, their total over the middle prime ranges is \(O(Y^{-1/3}L^{-1+\eta-\delta}\log L)\). All terms satisfy (1).

Consequently any fixed Boolean pattern of ordinary square tests in \(2^{n+j}\pm1\), with finitely many fixed shifts \(j\), has an effective natural density. For \(b_p\le Y\), the exponent-period for either sign divides \(C_p b_p\); since \(b_p\) is odd and \(C_p\le p-1\le b_p\), this divides \(\operatorname{lcm}(1,\ldots,\lfloor Y\rfloor)\). Each larger \(b_p\) can change the pattern only at an exponent divisible by \(b_p\), so the count of all changes is bounded by \(O(X)\) times (1), with the same estimate for the limiting density error. Choose \(Y=c\log X\) for a sufficiently small absolute \(c>0\), so the period contributes \(O(X^{1/2})\) to the count. The normalized density error is
\[
 O_\kappa\!\left((\log X)^{-1/3}
                     (\log\log X)^{-1-\kappa}\right).
\]
Restriction to a fixed arithmetic progression affects only the constant. Summing discarded reciprocal weights also replaces the \(O(X^{7/8}\log X)\) truncation error at \(b_p>\sqrt X\) in the previous almost-prime proof by \(O_\kappa(X^{5/6}/(\log X)^{1+\kappa})\).

## 2. Counting moduli themselves at fixed \(\Omega\)

The modulus determines its prime \(p\), since every prime dividing \(d_p<p\) is smaller than \(p\). For \(C_p>(\log X)^3\) split the moduli into dyadic intervals \(Y<b_p\le 2Y\). Those with \(b_p\le X^{1/2}\) contribute at most \(X^{1/2}\) directly. For larger \(Y\), apply (3) at each such \(C\), and the sum \(O((\log Y)/\sqrt Y)\) for \(p\le C^2\). Multiplying by \(2Y\) and summing geometrically gives \(O(X^{2/3}/(\log X)^2)\). This bound does not need a restriction on \(\Omega\).

Now fix \(C\le(\log X)^3\), write \(V=(X/C^2)^{1/3}\), and count \(d\) with \(\Omega(d)=r-1\). For \(d\le V\) every possible prime \(p\equiv1\bmod Cd\) divides \(2^{Cd}-1\), giving \(O(Cd/\log(Cd))\) choices per \(d\). The contribution from \(d\le X^{1/10}\) is \(O(C X^{1/5})\) by summing this bound crudely. Beyond \(X^{1/10}\), [Landau's fixed-order almost-prime estimate](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/912EC9C6F7F0978E0E40B93FB418934E/S0013091500021349a.pdf/div-class-title-a-simple-proof-of-a-theorem-of-landau-div.pdf) gives
\[
 O_r\!\left(\frac{C V^2(\log\log X)^{r-2}}{(\log X)^2}\right).
\]
For \(V<d\le X^{5/12}\), Brun–Titchmarsh at \(p\le X/d\) gives \(O(X/(\varphi(Cd)d\log X))\). The factor \(Cd/\varphi(Cd)\) is bounded in terms of \(r\): \(C\) has only the prime 2 and \(d\) has \(r-1\) prime factors counted with multiplicity. Partial summation of Landau's bound gives \(\sum_{d>V,\ \Omega(d)=r-1}d^{-2}\ll_r(\log\log V)^{r-2}/(V\log V)\). Thus this range costs \(O_r(X(\log\log X)^{r-2}/(CV(\log X)^2))\). For \(d>X^{5/12}\), even the progression count \(X/(Cd^2)\) summed over all integers \(d\) gives \(O(X^{7/12}/C)\). The two main bounds have the common factor \(X^{2/3}C^{-1/3}\), summable over powers of two. This proves (2).

## 3. Resolving the obstruction strata

Let \(\mathcal M\) be the divisibility-minimal basis of \(\{b_p\}\), obtained by discarding every modulus divisible by a smaller one. For fixed \(k\) and \(1\le r<k\), count odd \(m\le X\) with \(\Omega(m)=k\) for which the least \(\Omega(b)\) of any dividing sieve modulus is \(r\). The count is
\[
 \left(\sum_{\substack{b\in\mathcal M\\\Omega(b)=r}}\frac1b+o(1)\right)
 \frac{X(\log\log X)^{k-r-1}}{(k-r-1)!\log X}. \tag{4}
\]
In particular the leading constant after removing the prime-modulus failures comes from the eligible semiprime moduli. It is positive for both signs jointly: \(127\cdot7=889\) is one minimal modulus of size \(\Omega=2\), because \(\operatorname{ord}_{127}(2)=7\), \(127\) divides \(2^7-1\) exactly once, and neither 127 nor 7 gives a prime modulus (7 has order 3). If \(k=r\ge2\) the stratum is exactly the count of basis moduli of that size and satisfies (2).

For the proof of (4), a fixed \(b\in\mathcal M\) with \(\Omega(b)=r\) has the indicated leading term with factor \(1/b\) by Landau, writing \(m=b u\). Requiring \(u\) odd preserves the leading term because the even part uses up one factor of two; for \(\Omega(u)=1\) it only removes the prime 2. The overlap for any two different fixed moduli of size \(r\) has an lcm of size at least \(r+1\) in \(\Omega\), hence lower order. Deleting overlaps with **all** lower-size moduli also costs a lower-order term for each fixed \(b\). Indeed their lcms \(h=[b,c]\) all have \(\Omega(h)\ge r+1\) by minimality, and they have summable reciprocal weights and a power-decaying reciprocal tail: \(c\le h\le bc\) lets one apply (1) to \(c>Y/b\).

To check the uniform bounds used here, for \(h\le\sqrt X\) and \(\Omega(h)=q<k\), the count of its multiples of size \(\Omega=k\) is at most
\[
 O_k\!\left(\frac{X(\log\log X)^{k-q-1}}{h\log X}\right)
\]
by Landau's bound for the quotient. Moduli with \(q=k\) below \(\sqrt X\) contribute at most \(\sqrt X\) rows in total, since the quotient must be 1. Above \(\sqrt X\), the upper bound of \(X/h\) multiples and (1) or its just-noted lcm version are power savings. These bounds handle \(k=r+1\) as well, including its lcm cases with no prime factors left in the quotient. Apply them first to a finite prefix of size-\(r\) basis moduli and delete all lower-size overlaps; then bound the omitted size-\(r\) multiples by their reciprocal tail times the displayed leading scale, and let the prefix tend to the full basis. This proves (4).
