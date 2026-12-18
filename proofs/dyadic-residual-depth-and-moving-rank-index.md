# Actual square witnesses with a dyadic residual component and the moving rank index

*AI-assisted proof note. These estimates concern actual prime divisors and higher valuations. They control specified residual indices or mixed subgroup indices, not the entire tail of square factors.*

## 1. Depth-sensitive bound for one dyadic residual block

Let \(n\ge2\), \(p=1+b2^a\) be an odd prime, \(b\ge2\), and suppose \(b\) has a prime divisor \(r>n/a+1\). Set \(A=\log_2 b\), \(\mathcal L=\log_2(4nb)\). For any integer \(h\ge1\), consider the two inequalities
\[
 a\ge \big\lceil 4h\mathcal L\big\rceil+1,\qquad
 a\ge \sqrt{nA/h}+8\mathcal L.
\]
Then \(p^h\nmid 2^n+1\).

Indeed if it divides, \(p\le2^n+1\), so \(a<n\) since \(b\ge2\). Put \(J=\lceil4h\mathcal L\rceil\). Choose \(q=\lfloor n/a\rfloor\) and \(j=n-qa\); if \(j>a-J\), increase \(q\) by one so that \(-J<j<0\). Thus \(1\le q<r\) and either \(0\le j\le a-J\) or \(-J<j<0\). Define
\[
 S_{q,h}(p)=\sum_{i=0}^{h-1}(-1)^i\binom qi p^i
\]
with the usual zero binomial terms for \(i>q\). The identities \(b^q2^{aq}=(p-1)^q\) and \(2^n\equiv-1\bmod p^h\) give
\[
 \begin{cases}
 b^q+(-1)^q2^j S_{q,h}(p)\equiv0\bmod p^h,&j\ge0,\\
 b^q2^{-j}+(-1)^q S_{q,h}(p)\equiv0\bmod p^h,&j<0.
 \end{cases}
\]
The second size condition gives \(ha-nA/a\ge8h\mathcal L\). In either line the first term has binary log at most \(qA+J\le nA/a+A+J<ha-2\), so its magnitude is \(<p^h/4\). The elementary bound \(|S_{q,h}(p)|\le (2(q+1))^{h-1}p^{h-1}\), together with \(J\ge4h\mathcal L\), bounds the other term by \(p^h/4\): for \(j\ge0\) use \(2^j\le2^{a-J}\), and for \(j<0\) use \(a\ge J+1\). Therefore the appropriate equality holds over \(\mathbb Z\).

If \(q<h\), the binomial sum is the full \((1-p)^q\). After restoring the original identity each of the two equalities would force \(2^n+1=0\). If \(q\ge h\), reduction modulo \(r\) instead leaves the nonzero residue
\[
 S_{q,h}(1)=(-1)^{h-1}\binom{q-1}{h-1}\not\equiv0\bmod r,
\]
since \(1\le h\le q<r\), whereas \(r\mid b^q\). This is again a contradiction. For \(2^n+t\) with fixed nonzero \(t\), replace the \(b^q\) terms by \(tb^q\), and absorb \(\log_2\max(2,|t|)\) in \(\mathcal L\); the argument is unchanged when the quantity is nonzero.

For a Fermat seed color \(s\) and odd prime \(r\), take \(n=2^s r\), with exact primitive order \(2^{s+1}r\). If the residual index is \(C2^a\), then \(b=2^{s+1}rC\). For \(C\le r^K\) and fixed \(s,K,h\) this excludes all such depth-\(h\) witnesses once
\[
 a\ge \sqrt{n\log_2(2^{s+1}rC)/h}+O_{s,K,h}(\log r)
\]
with a sufficiently large explicit additive constant. In particular \(h=2\) has an improvement \(1/\sqrt2\) in the leading constant over the first-power binomial reduction, and does not require a distribution hypothesis. More generally, put \(h=\lfloor nA/(a-8\mathcal L)^2\rfloor+1\). If \(a\) is larger than a sufficiently large absolute multiple of \((nA\mathcal L)^{1/3}+\mathcal L\), then \(a\ge\lceil4h\mathcal L\rceil+1\) and
\[
 v_p(2^n+1)\le\left\lfloor {nA\over(a-8\mathcal L)^2}\right\rfloor
\]
whenever \(b\) has a prime divisor \(>n/a+1\). Thus the growth bound saves \(a/\log r\) compared with the height-only estimate \(v_p\ll n/a\) in fixed colors on that dyadic-residual cone. It also works on a composite rank \(d\) using its largest prime \(r>2^s d/a+1\) if \(b=2^{s+1}dC\). Prior point of comparison: [dyadic sparse exponential divisors](dyadic-sparse-exponential-divisors.md) gives exponent \(1-1/K\) with effective constants for at most \(K\) signed blocks and a moving coefficient height penalty. The point here is the exact leading constant and general depth in the one-block, large-prime coefficient case.

## 2. All-height mixed-order obstruction with moving rank primes

Let \(r_1,\ldots,r_{m-1}\) be distinct odd primes, and let \(p^h\), \(h\ge1\), be coprime to all the bases \(2,r_i\). Write
\[
 D_h=\operatorname{ord}_{p^h}(2),\qquad
 T_h=[\langle 2,r_1,\ldots,r_{m-1}\bmod p^h\rangle:\langle2\bmod p^h\rangle],
 \qquad W=\log2\prod_i\log r_i.
\]
Then
\[
 (h\log p)^m\le
 \frac{2^m m!}{\binom{2m}{m}}\,D_h T_h\,W.
\]
The weighted logarithmic kernel lattice of the bases modulo \(p^h\) has determinant \(D_h T_h W\). In coordinates \(x_i\) the symmetric convex binomial-height body
\[
 \max\left(\sum_i(x_i)_+,\ \sum_i(-x_i)_+\right)\le Y
\]
has volume \(\binom{2m}{m}Y^m/m!\): in an orthant with \(j\) positive coordinates it is a product of simplices of dimensions \(j,m-j\), and summing the orthants gives the Vandermonde binomial count. Any nonzero lattice point inside gives a nonzero integer difference of coprime smooth positive integers, both at most \(e^Y\), divisible by \(p^h\). Thus Minkowski gives the asserted constant by taking \(Y\) down to threshold. This explicitly allows moving bases with their individual weights and works at arbitrary prime sizes. For the prior fixed-base qualitative lattice treatment see [cross-prime square-mass bounds](multiplicative-rank-cross-prime-square-mass.md).

For a primitive prime \(p\) of order \(2^{s+1}r\) at odd prime rank \(r\), already \(h=1,m=2\) forces
\[
 [\langle2,r\rangle:\langle2\rangle]_{\bmod p}
 \ge {3(\log p)^2\over 4\cdot2^{s+1}r\log2\log r}.
\]
Hence above \(\exp((4\cdot 2^{s+1}\log2/3)^{1/2}\sqrt{r\log r})\), the rank prime itself cannot belong to the subgroup generated by 2. Equivalently the residual \(k=(p-1)/(2^{s+1}r)\) cannot belong to that subgroup: \(rk\equiv-2^{-(s+1)}\) with \(-1\) in the subgroup. The inequality works simultaneously for any selection of odd prime constituents of a composite rank. If all selected bases, including 2, preserve their orders through \(p^h\), the full index and order at depth \(h\) equal their tame values (the prime-to-\(p\) torsion reduces bijectively), giving the same bound with \(h\log p\) on the left. With no Wieferich assumption on the other bases, use the first-level escape bound, not the lifted one.

A moving-base version with the verified effective abc radical bound is available for \(h\ge2\): if \(Y=(2^m m! D_h T_h W/\binom{2m}{m})^{1/m}\), the same lattice binomial has logarithmic height at most \(Y+O(1)\), and the radical of its two terms costs only \(\log2+\sum_i\log r_i\). Thus
\[
 (h-1)\log p\ll \frac{Y}{L_3(Y)}+\log2+\sum_i\log r_i
\]
for large \(Y\), plus an absolute constant. Use the checked effective abc height threshold directly at height \(e^Y\) (an admissible parameter at \(Y\) bounds \(\eta H\le\eta Y\) when the actual binomial log-height \(H\) is below \(Y\) but above the threshold; alternatively take an admissible \(\eta\) at the actual \(H\) and note \(H/L_3(H)\) eventually increases). Combined with the exact Minkowski inequality this is useful only when the mixed index at full depth is small. In particular it does not constrain a generic Wieferich witness whose relation to the moving rank bases is unrestricted.


## 3. Effective logarithmic improvement for two moving rank bases

This is the weighted moving-\(r\) specialization of the separately audited fixed-base effective two-vector argument in the earlier congruence-group argument Use \(p^h\) coprime to \(2r\), \(r\) an odd prime, \(D_{\rm tot}=|\langle2,r\bmod p^h\rangle|\ge r\), \(\Pi=D_{\rm tot}\log 2\log r\), \(g=h\log p\). Then effectively
\[
 g\ll \sqrt{\Pi\,\frac{\log_3\Pi}{\log_2\Pi}}
\]
for sufficiently large \(\Pi\), with iterated logs truncated harmlessly for small values. Absolute constants suffice. The inputs are the checked effective Subspace Theorem, Matveev's archimedean bound, and Yu's fixed-place \(2\)-adic bound, not abc.

Suppose \(g\ge C\sqrt{\Pi/L}\), \(L=(\log_2\Pi)/(\log_3\Pi)\), with \(C\) a sufficiently large absolute constant. On the kernel lattice use the symmetric binomial-height norm from Section 2; for positive rational units \(u=2^a r^b\) it equals the logarithmic rational height. Minkowski's second theorem supplies independent \(u,v\equiv1\bmod p^h\) with \(h(u)h(v)\ll\Pi\), \(h(u)\le h(v)\); each nonidentity kernel unit has height at least \(g\), since \(p^h\) divides its nonzero reduced numerator minus denominator. Either \(|\log|u|_2|\gg h(u)\) or \(|\log u|\gg h(u)\), since small \(2\)-adic exponent leaves the \(r\)-part dominant in the real logarithm. Choose that place, invert \(u\) if necessary, and replace \(v\) by \(v u^j\) with integer \(j\) so that its local logarithm is between one and two times the positive local logarithm of \(u\). This preserves independence and the height product bound up to an absolute factor: \(|j|\ll1+h(v)/h(u)\).

Take grid dimensions \(I=\lceil C_0 h(v)/g\rceil\), \(J=\lceil C_0 h(u)/g\rceil\) with large fixed \(C_0\), \(R=(I+1)(J+1)-1\). Coordinates are \(X_{ij}=u^i v^j-1\) excluding \((0,0)\). At each selected place \(\infty,2,r\), choose an anchor \(A\) of smallest local monomial norm and take one form \(X_A\) and all \(X_B-X_A\). Their total unnormalized product log is \(\le Ih(u)+Jh(v)+O(R)\), by the product formula for local monomial norms and the cost of replacing the anchor by \(\max(1,|u^iv^j|_w)\). Outside the selected places all coordinates are integral, and at \(p\) they all have valuation at least \(h\). Thus normalization gains \(\exp(-gR)H(\mathbf X)^{-R}\) and verifies the Subspace inequality with exponent \(R+1/2\), because \(Ih(u)+Jh(v)\ll gR/C_0\) and \(h(\mathbf X)\le Ih(u)+Jh(v)+\log 2\). The coordinate ratio \(X_{20}/X_{10}=u+1\) gives \(h(\mathbf X)\ge g-\log2\). There are at most \(R^2\) available forms of bounded height, the finite place sum is \(\log 2+\log r=O(\log\Pi)\), and \(R\ll\Pi/g^2\le c L\) with small \(c\). Hence the checked effective threshold multiplier satisfies \(\log B_R\le\sqrt{\log\Pi}\); its product with the finite place sum is \(o(g)\). A bounded-height hyperplane then yields a nonzero \(F(u,v)=0\), bidegree \((I,J)\), with rational coefficient logarithmic heights at most \(T=\exp(O(R))\). The constant term costs only \(O(R)\) times the relation height and is included in this bound.

At the chosen place, compare two largest nonzero terms, within a factor \(R+1\) (exactly equal nonarchimedean size when there is more than one largest term). Both local logarithms exceed a fixed multiple of \(g\) and dwarf \(T+\log R\). Consequently the exponent differences have opposite signs and give positive coprime integers \(a\le I,b\le J\) with \(\log|v^b/u^a|_w=O(T+\log R)\). Put \(w_0=v/u^{a/b}\), taking a local algebraic root at 2. The maximal \(u\)-weighted face of \(F(u,w_0u^{a/b})\) is a fixed nonzero polynomial in \(w_0\) for these inputs, degree \(\le J\), and distinct powers of \(u\) have gap at least \(1/b\). Its value is \(O(\exp(-c_1g/b+O(JT)))\) in the local absolute value. Factoring it gives a nonzero root \(\beta\) with \([\mathbb Q(\beta):\mathbb Q]\le J\), \(h(\beta)\ll JT\), and \(|w_0-\beta|_w\le\exp(-c_2 g/(bJ))\). If the face is constant, the tiny value contradicts its nonzero coefficient instead. Root-height estimates apply after clearing coefficient denominators.

Write \(v^b/u^a=2^A r^B=\Theta\). Its archimedean exponent sizes are polynomial in \(\Pi\) by the lattice height product bound, and \(\Theta\ne1\) by independence. At infinity, \(\theta=\beta\overline\beta>0\) has bounded degree \(O(J^2)\) and small height, and \(\Theta^2\theta^{-b}-1\) is exponentially small in \(g/(bJ)\). If nonzero this violates Matveev's positive-real logarithm bound for the at most three bases \(2,r,\theta\), since its negative log would be at most \(\Pi^{o(1)}\), using \(\log r=O(\log\Pi)\), degrees \(O(J^2)\), heights \(\exp(O(R))\), and exponent logs \(O(\log\Pi)\). If zero, \(h(\Theta)\le b h(\theta)/2=\Pi^{o(1)}\), contrary to its kernel height \(\ge g\).

At 2, \(\Theta\) and \(\beta^b\) are so close that they have the same \(2\)-adic valuation \(A=O(bT)\); \(\gamma=2^{-A}\beta^b\) is a \(2\)-adic unit of degree \(\le J\) and height \(O(bJT)\). Hence \(r^B/\gamma-1\) has \(2\)-adic valuation \(\gg g/(bJ)\), unless zero. For the nonzero case use [Yu, Acta Arith. 89 (1999), Theorem 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf), adjoining \(\zeta_3\) at the chosen \(2\)-adic place as required. In field degree \(O(J)\) the local constant for two logarithms is \(\exp(O(J))\) times a polynomial in \(J\), with \(\log \max(3,|B|)=O(\log\Pi)\). It gives valuation at most \(\Pi^{o(1)}\), a contradiction. If zero, \(\Theta=\beta^b\) again contradicts its kernel height. This proves the claimed weighted logarithmic improvement. No application at the moving prime \(r\) is needed.


## 4. Mixed-index Kummer sieve at the polynomial lower edge

Assume the independently checked Dedekind ERH prime-ideal estimate, as in the earlier supported-rank sieve. Let \(r\) be prime in \((X,2X]\), \(R\) an odd squarefree integer with \(R=X^{o(1)}\) and bounded \(R/\varphi(R)\) (allow \(R=1\)), and let \(0<\nu<4/3\) be fixed. For any \(\nu>1\), a fixed plus color \(e\ge3\), and \(T\ge1\), the relative first moment over \(r\) of actual primes
\[
 p\le (Rr)^\nu,\quad \operatorname{ord}_p(2)=2^eRr,\quad
 [\langle2,r\bmod p\rangle:\langle2\bmod p\rangle]\le T
\]
is \(O_\nu(\log(2T)/\log X)+O_\nu(X^{-\eta})\) for some \(\eta>0\), uniformly for sufficiently large \(X\) in this family. Thus if \(T=X^{o(1)}\) the indicated small mixed indices are absent throughout the polynomial cutoff on a relative density-one set of prime parameters. This applies also to actual Wieferich square witnesses in the screen. For any fixed \(0\le b<1\) one may impose the bound simultaneously for every \(e\le(\log X)^b\) when \(\log(2T)=o((\log X)^{1-b})\). The omitted interval between this cutoff and the high end of Sections 2–3 is nonempty.

### Necessity and degree

Write \(L=2^e\), \(p=1+LRkr\), and \(t=[\langle2,r\rangle:\langle2\rangle]\). Then \(t\mid k\) and \(r^t\in\langle2\rangle\). Since \(Rkr\equiv-L^{-1}\bmod p\) and \(L\), \(-1\) belong to \(\langle2\rangle\) at a plus order, \(K^t\in\langle2\rangle\), where \(K\) is the positive odd part of \(Rk\). In particular \(2\) and \(K^t\) are \(k\)-th powers modulo \(p\). Let \(G(K)=\gcd_{\ell\mid K}v_\ell(K)\), with \(G(1)=0\). For \(d\) a squarefree sieve divisor of the prime parameter, consider
\[
 F_{k,t,d}=\mathbb Q(\zeta_{LRkd},\,2^{1/k},\,K^{t/k}).
\]
For \(e\ge3\) the actual factor has even \(k\), because \(p\equiv1\bmod8\) makes 2 square. The exact degree is
\[
 [F_{k,t,d}:\mathbb Q]
 =\frac{k^2}{2Q_{k,t}}\varphi(LRkd),\qquad
 Q_{k,t}=\gcd(k,2tG(K)).
\]
Indeed the Kummer relation kernel consists precisely of pairs \((i,j)\bmod k\) such that \(k\mid2i\) and \(k\mid 2tjG(K)\). If the positive rational radical \(2^{i/k}K^{tj/k}\) lies in the abelian cyclotomic field, its own field is real and Galois over \(\mathbb Q\), so its only possible conjugates among roots of the binomial are the two real signs. Its square is rational. Conversely the required positive square roots are in the cyclotomic field, since the prime factors of \(K\) divide \(Rk\) and \(8\mid L\). This characterizes all relations including the case \(K=1\). Adjoin first \(2^{1/k}\) with the monic minimal polynomial \(X^{k/2}-\sqrt2\), then \(K^{t/k}\) with monic degree \(k/Q_{k,t}\) and constant \(-K^{t/Q_{k,t}}\). The latter constant is integral (its square is an integer) and of magnitude at most \(K\), because \(t\mid k\) gives \(Q_{k,t}\ge t\). Relative polynomial discriminants therefore yield the uniform log root-discriminant bound \(O(\log(2LRkd))\), even if \(t\) grows to the full \(k\).

### Sieve and summation

If \(d\) divides the parameter, the candidate count is a complete split count over \(p\) between \(1+LRkX\) and \(1+2LRkX\). By the uniform Dedekind ERH prime-ideal bound, its main term \(Z_{k,t}g_{Rk}(d)\) has
\[
 Z_{k,t}\ll \frac{R X\,Q_{k,t}}{k\varphi(Rk)\log X},\qquad
 g_{Rk}(d)=\frac{\varphi(LRk)}{\varphi(LRkd)},
\]
with error \(O(\sqrt{LRkX}\log^C(XLRkd))\). The ordinary Selberg weights through \(z=X^\alpha(LRk)^{-3/4}\) give denominator \(\gg\log z\gg_\nu\log X\), and error \(O(z^2\sqrt{LRkX}\log^C X)\). Here choose \(3(\nu-1)/4<\alpha<1/4\), leaving slack for \(R=X^{o(1)}\), and use the same local \(g\) and denominator as the [supported-rank sieve](dyadic-kummer-selberg-primitive-factor-cutoffs.md). The sum of errors over \(k,t\mid k\) and all colors in range is \(O(X^{1/2+2\alpha}\log^{C'}X)\), since \(\sum_{k\le X^{O(1)}}\tau(k)/k\ll\log^2X\) and \(\sum_{e\ge0}2^{-e}<\infty\).

For the main term, discard \(R/\varphi(R)=O(1)\) using \(\varphi(Rk)\ge\varphi(R)\varphi(k)\). When \(K=1\), necessarily \(R=1,k=2^a\); the sum over these \(k\) and all their divisors \(t\) is bounded by \(\sum(a+1)/\varphi(2^a)<\infty\). Otherwise substitute \(k=tm\). Then \(Q_{k,t}=t\gcd(m,2G(K))\le2tG(K)\). Let \(E(u)=\max_\ell v_\ell(u)\), \(E(1)=0\). Since \(R\) is squarefree, \(G(K)\le1+E(t)+E(m)\). Consequently the sum of \(Q_{k,t}/(k\varphi(k))\) is bounded by
\[
 2\sum_{t\le T}\sum_{m\ge1}
 \frac{1+E(t)+E(m)}{\varphi(t)m\varphi(m)}
 \ll \log(2T).
\]
Indeed \(\sum_m (1+E(m))/(m\varphi(m))<\infty\) (use \(E(m)\ll\log(2m)\) and \(\varphi(m)\gg\sqrt m\)). Also \(\sum_{t\le T}1/\varphi(t)\ll\log(2T)\) by the divisor expansion of \(t/\varphi(t)\), and for \(E(t)>1\) union-bound all \(\ell^j\mid t\), \(j\ge2\), using the same bound on their multiples with factor \(1/\varphi(\ell^j)\) and \(\sum_{\ell,j\ge2}1/\varphi(\ell^j)<\infty\). Taking all larger \(k\) in this nonnegative sum is harmless.

For \(e=0,1,2\) one may replace \(t\) by \(2t\) in the radical condition (this also handles \(-1\) not necessarily in an odd-order subgroup), omit the sieve prime 2, and use the degree lower bound \(k^2\varphi(LRkd)/(2\gcd(k,4tG(K)))\). The relation kernel is independent of the odd \(d\): every potentially allowed quadratic radical is supported on 2 and on primes of \(Rk\), so its odd conductor part already divides \(LRk\), and adding an odd \(d\) does not change which \(2\)-part of its conductor is present. Thus the same local degree ratios for odd \(d\) and all preceding bounds apply up to absolute constants. This yields both the fixed-color assertion (indeed every fixed color \(e\ge0\)) and the growing menu after summing \(O((\log X)^b)\) main terms. For \(T=X^\sigma\) a positive lower relative density survives in a fixed color for sufficiently small \(\sigma>0\) depending on \(\nu\) and the bound on \(R/\varphi(R)\).

The key new feature compared with fixed extra bases is \(K\) moving with \(k\) and \(t\) running over a divisor menu up to \(X^{o(1)}\): using \(t\mid k\) in both the discriminant and the exact harmonic sum prevents an extra power loss. No full-depth distribution between this polynomial cutoff and the large-witness upper edges is asserted.

### Explicit leading constant for a growing mixed-index cutoff

At fixed color \(e\ge3\), first take \(R=1\). If the primitive-factor cutoff is \(p\le r^\nu\), \(1<\nu<4/3\), and the mixed index cutoff is \(t\le r^\sigma\), \(0<\sigma<\nu-1\), the relative upper first moment is
\[
 C_*\log\frac{1+\sigma}{1-3\sigma},
 \qquad C_*=\frac73\prod_{\ell\ge3\ {\rm prime}}
 \left(1+\frac{\ell}{(\ell-1)(\ell^2-1)}\right)<3.112.
\]
In particular \(\sigma=0.07\) leaves more than \(5.5\%\) of prime ranks free of actual primitive witnesses in the screened range, for any fixed \(1.07<\nu<4/3\). This is not positive density of squarefree values.

For the exact constant subtract from each splitting count the split field with \(2^{1/(2k)}\) instead of \(2^{1/k}\), keeping \(K^{t/k}\). The order's exact \(2\)-adic part is required, and the degree exactly doubles: the kernel has the same cardinality \(2Q_{k,t}\) with the \(2\)-coordinate ranging modulo \(2k\). Its log root discriminant is still \(O(\log(Lkd))\), using \(X^k-\sqrt2\) in the first extension. Thus the factor 2 in the main term above is removed and the local densities remain identical. At \(k=tm\) the resulting unsmoothed weight is
\[
 \frac{\gcd(m,2G(K))}{m\varphi(tm)C(tm)},\qquad
 C(k)=\prod_{\ell>2,\ \ell\nmid k}(1+1/(\ell(\ell-2))).
\]
For each fixed \(m\) the terms with \(K=1\) or \(G(K)>1\) have bounded aggregate weight over all \(t\): outside the primes dividing \(2m\), the integer \(t\) is squarefull, and its weights \(1/\varphi(t)\) are summable there. For example use \(\varphi(t)\gg_\epsilon t^{1-\epsilon}\) with \(1-\epsilon>1/2\), sum by an Euler product over exponents \(\ge2\) off that fixed support, and include all exponents on the support. Consequently the leading term uses \(\gcd(m,2)\). 

For this fixed \(m\), the uniform harmonic calculation gives
\[
 \sum_{\substack{t\le U\\2\mid tm}}\frac1{\varphi(tm)C(tm)}
 =\frac{\log U}{\varphi(m)}+O_m(1).
\]
At odd \(\ell\nmid m\), the baseline twin factor \(d_\ell=1-1/(\ell-1)^2\) and the local sum \(1+1/(\ell-2)\) multiply after removing the zeta factor \(1-1/\ell\) to 1. At odd \(\ell\mid m\) the twin factor cancels with its support correction, and summing the geometric powers of \(\ell\) in \(t\) gives \(1/\varphi(\ell^{v_\ell(m)})\) after that same removal. At 2, \(m\) odd forces \(v_2(t)\ge1\), of sum 2 before the zeta removal \(1/2\); for \(m\) even the unrestricted sum gives \(1/\varphi(2^{v_2(m)})\) after removal. The shifted Euler product converges absolutely with a log-weighted coefficient sum (all generic first deviations are \(O(\ell^{-2})\)), yielding the \(O_m(1)\) by harmonic convolution. The tails \(m\ge M\) in the full sieve main are \(O(\log(2T)\sum_{m\ge M}(1+E(m))/(m\varphi(m)))\) by the preceding crude proof, hence negligible after \(M\to\infty\).

Take \(3(\nu-1)/4<\alpha<1/4\). For each fixed \(m\), partial summation in \(t\) integrates the weight \(dv/[(1+v)(\alpha-3v/4)]\), up to \(v=\sigma\); here \(v=\log t/\log X\), \(k=tm\), and the cutoff \(k\le(2X)^{\nu-1}/L\) is automatic for the fixed \(m\) after \(X\to\infty\), since \(\sigma<\nu-1\). Then let \(M\to\infty\) and \(\alpha\uparrow1/4\). The Euler sum \(\sum_m\gcd(m,2)/(m\varphi(m))\) is the stated \(C_*\); its 2-factor is \(1+\sum_{j\ge1}2^{2-2j}=7/3\). The product through 31 is less than \(3.06604\), and the logarithm of the remaining product is at most \(\sum_{n\ge36,\,2\mid n}n^{-2}\le36^{-2}+1/72\), proving \(C_*<3.112\). Finally \(1-3.112\log(107/79)>0.055\).

The same exact constant applies for supported \(Rr\) if \(R\) is a bounded-length product of distinct growing odd primes and \(R=X^{o(1)}\) (also allow \(R=1\)). For fixed \(m\), the \(G(K)>1\) exception when \(R\ne1\) requires every \(\ell\mid R\) to divide \(t\) once \(R\)'s primes exceed \(m\); even one such requirement costs a vanishing fraction of the harmonic sum. At each \(\ell\mid R\), eventually coprime to \(m\), the normalized local Euler factor just contributes \(\ell/(\ell-1)\), since \(R/\varphi(Rtm)\) has a geometric local series in \(v_\ell(t)\) and the conductor odd support already contains \(\ell\). After extracting \(R/\varphi(R)=1+o(1)\) the harmonic error is uniform by the same convolution. The log denominators see \(\log R/\log X=o(1)\), and the earlier crude tail is uniform. No extra distribution assertion for full degrees is used.


### Reciprocal summability and an actual-integer exponent transfer

Let \(0\le\alpha,b,\gamma<1\) with \(\alpha+b+\gamma<1\), and \(1<\nu<4/3\). Consider odd ranks \(d=Rr\) with prime \(r\), \(1\le R\le\exp((\log r)^\gamma)\), and some actual prime \(p\le d^\nu\) with
\[
 \operatorname{ord}_p(2)=2^e d,\quad 0\le e\le(\log r)^b,\quad
 [\langle2,r\bmod p\rangle:\langle2\bmod p\rangle]\le \exp((\log r)^\alpha).
\]
The reciprocals of these ranks are summable. In this statement \(R\) need not be squarefree. In Section 4 replace \(G(K)\le1+E(t)+E(m)\) by \(G(K)\le E(R)+E(t)+E(m)\), and retain the explicit \(R/\varphi(R)\) in the upper main. The dyadic prime-\(r\) box \((X,2X]\) then contributes
\[
 \ll (\log X)^{\alpha+b-2}
 \sum_{R\le \exp((\log(2X))^\gamma)}\frac{1+E(R)}{\varphi(R)}
 + O(X^{-\eta'})
 \ll (\log X)^{\alpha+b+\gamma-2}+O(X^{-\eta'}).
\]
Here the final sum uses the elementary harmonic bound on \(1/\varphi(R)\) and square-prime-power multiples as above. The error summed over the \(X^{o(1)}\) multipliers stays power-saving. The relative degree calculation is unchanged for repeated prime factors of \(R\), since only the quadratic conductors' prime support and the standard local \(\varphi\)-ratio matter. At colors \(e=0,1,2\), if the second radical is \(K^{2t/k}\), its minimal degree over the first radical field is \(k/q\) for some \(q\) divisible by \(t\) (the relation with exponent \(k/t\) is rational); its integral constant has magnitude \(K^{2t/q}\le K^2\), making the uniform log root-discriminant bound valid even when some quadratic roots were absent from the smaller conductor.

For any one fixed color \(e=s+1\) with squarefree Fermat seed \(F_s\), avoid divisibility of the odd exponent parameter \(u\) by all such \(d>1\), and also by the usual ordinary-square moduli \(p d_p>1\). Both lists have summable reciprocals. Their complements have positive joint density among odd \(u\): decreasing valuation-cylinder events obey Harris's inequality, giving at least the positive product of the finite exclusion probabilities, and the reciprocal tail bounds the upper density of all missed cylinders. Hence a positive natural density of actual \(2^{2^s u}+1\) rows are free of ordinary squares and all squared primitive factors in this structured polynomial mixed-index window. The result does not clear large mixed indices or the intermediate-to-large prime-size region in a fixed rank.
The ordinary family is actually reciprocal-summable **across every dyadic color simultaneously**, by the explicit [ordinary avoidance note](fermat-simultaneous-ordinary-square-avoidance.md), so one can make the previous positive-density transfer simultaneous: no ordinary squares in either sign at any color, and no primitive squared witnesses in all tested growing colors of the mixed-index window. A possibly nonsquarefree fixed Fermat seed is untouched by the primitive window, so no total squarefreeness follows.


### Every growing color, with a fixed mixed-index menu

Let \(R=1\), fix an integer \(T\ge1\), and take \(\theta\in(0,1/3)\). Across **every** dyadic color \(e\ge0\) together, the upper relative first moment of primes \(p\le r^{1+\theta}\) with \(\operatorname{ord}_p(2)=2^e r\) and \(t\le T\) is at most
\[
 \frac{B(T)}{\log2}\log\frac{1+\theta}{1-3\theta},\qquad
 B(T)=\sum_{\substack{k\ge1\\2\mid k}}\sum_{\substack{t\mid k\\t\le T}}
       \frac{\gcd(k,\,2tG(K))}{k\varphi(k)C(k)},
 \quad K=\text{odd part of }k .
\]
For \(e\ge3\) use again the exact double-degree subtraction from the preceding fixed-color section, now with radius \(X^\alpha(Lk)^{-3/4}\). For each fixed \((k,t)\) the allowed \(Lk\le (2X)^\theta\) yields a Riemann sum of step \((\log2)/\log X\) against \(dv/[(1+v)(\alpha-3v/4)]\). The summable weight defining \(B(T)\) justifies dominated summation and then \(\alpha\uparrow1/4\). Colors \(0,1,2\) contribute \(o(1)\) by the coarse fixed-color bound. The same upper constant applies for supported \(Rr\) with \(R\) a bounded-length product of growing distinct odd primes: for fixed \(k\), \(G(\operatorname{odd}(Rk))=1\) once some new prime of \(R\) is outside \(k\), so its limiting degree weight is no larger, and the previous uniform tail bound applies.

When \(T=1\) this screens precisely the witnesses for which the moving prime rank \(r\) itself lies in the subgroup generated by 2. Summing the \(2\)-part of \(k\) in that case gives
\[
 B(1)=2+\sum_{\substack{K>1\\K\text{ odd}}}
  \frac{(2-\frac23\,2^{-v_2(G(K))})\gcd(K,G(K))}
       {K\varphi(K)C(K)}<2.401.
\]
The 2 is the pure dyadic \(k\)-branch. To verify the upper bound, use the baseline \(4/3\) at all odd \(K>1\). Its sum is at most \(\frac43(\frac{15}{16}\frac{95}{96}-C_{\rm tw})\), because the unrestricted odd Euler series is \(\prod_{\ell\ge3}(1-1/[(\ell-1)^2(\ell+1)])\), and \(K=1\) contributes \(C_{\rm tw}\). The finite twin product through 31 and tail bound \(36^{-2}+1/72\) give \(C_{\rm tw}>0.65465\). At \(G(K)=2\) the extra coefficient is \(1/3\), so its total is at most \(\frac13\sum_{u\ge3,\ u\ \mathrm{odd}}u^{-7/2}\), writing \(K=u^2\) and using \(\varphi(u)\ge\sqrt u\) for odd \(u\). At \(G(K)\ge3\), sum \(K=u^j\) over \(j\ge3\) with extra coefficient at most \(2j\). Since \(\sum_{j\ge3}2j\,u^{1-2j}\le8u^{-5}\), the added weight is at most \(8\sum_{u\ge3,\ u\ \mathrm{odd}}u^{-11/2}\). Each odd tail \(\sum u^{-s}\) is at most \(3^{-s}+3^{1-s}/[2(s-1)]\). Together these give \(B(1)<2.401\). For \(\theta=0.06\), the upper first moment is less than \(2.401\log(53/41)/\log2<0.89\). Thus more than 11% of the prime ranks are free of all such actual first-power witnesses through \(r^{1.06}\) in every color simultaneously. The result is specifically about the moving-base mixed support, not absence of all witnesses or a squarefree value theorem.

### Two-sided actual witness confinement in the mixed-index branch

Combining the two independent estimates gives, for example, a positive lower relative density (over \(5.5\%\)) of prime ranks \(r\) in each fixed squarefree seed color \(e=s+1\ge3\) such that every actual square witness with tame mixed index \(t\le r^{0.07}\), if present, satisfies
\[
 r^{4/3-\epsilon}<p
 \le \exp\!\left(O_e\!\left(r^{0.535}
          \sqrt{\log r\,\log_3 r/\log_2 r}\right)\right)
\]
for any fixed \(0<\epsilon<4/3-1.07\). The lower bound is the explicit supported Kummer sieve; the upper bound uses the *first-power* moving-lattice estimate, so does not assume that \(p\) is Wieferich to the moving base \(r\), or that the order of \(r\) fails to lift. Ordinary squares are absent on sufficiently large prime ranks in the squarefree seed, so any remaining owner is a true base-2 Wieferich prime. This only confines the \(t\)-small branch. The bounds say nothing about W owners with larger mixed index.
