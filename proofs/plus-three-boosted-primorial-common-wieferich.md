# A forward common-Wieferich sieve on boosted primorial strides (GRH)

*AI-assisted proof note. This excludes actual square divisors of the fixed shift \(2^n+3\) in specified classes and through a finite range. It is not a squarefree-infinitude result.*

Let
\[
 B=(\log X)^a,\quad
 M_B=\prod_{\ell\le B,\ \ell\ {\rm prime}}\ell^{\lfloor2\log B/\log\ell\rfloor},
 \quad n=M_B u,\quad 1\le u\le X ,
\]
where \(0<a<1\). On primes \(p\nmid6\) with \(-3\in\langle2\bmod p\rangle\) denote
\[
 d=\operatorname{ord}_p 2,\quad e=\operatorname{ord}_p(-3),\quad
 k=(p-1)/d,\quad j=(p-1)/e,\quad g=d/e=j/k,\quad
 h=\prod_{\ell\le B}\ell^{v_\ell(g)} .
\]
Fix \(0<\alpha<1/4\), assume Dedekind GRH, and take \(Y=o(X\log X\log B)\) on a polynomial scale in \(X\). We consider common-Wieferich squares (both base-2 and base-3 Fermat quotients vanish) with \(p\le Y\) and \(kh\le p^\alpha\). One may choose any of the following three restrictions on \(h\):
\[
\begin{array}{c|c}
\text{restriction}&\text{upper constant }C\\ \hline
h=1 & 7e^{-\gamma}/32<0.123\\
v_\ell(h)\ne1 \text{ for every odd }\ell
   &e^{-\gamma}\zeta(2)<0.924\\
v_\ell(h)\ne1 \text{ for every }\ell
   &(17/24)e^{-\gamma}\zeta(2)<0.655 .
\end{array}
\]
Here \(\gamma\) is Euler’s constant. The upper limiting fraction of rows hit by even one common-Wieferich square in the selected class is at most \(C/a\). If \(a>C\), a positive lower proportion of rows clear this entire class **and all ordinary squares** through \(Y\), by intersecting with the [ordinary-square theorem on the same progression](plus-three-primorial-polynomial-density-one.md). The range is in the parameter \(u\); for \(u\asymp X\) the actual exponent is \(M_Bu\).

## 1. From actual hits to reduced periods

At a common-Wieferich prime, both bases lift to the unique representatives of their tame orders in the prime-to-\(p\) subgroup modulo \(p^2\). Consequently the tame phase \(r_p\bmod d\) for \(-3\) is also the square-hit phase. It satisfies \(\gcd(d,r_p)=g\). On \(M_B u\) compatibility is exactly \(\gcd(d,M_B)\mid g\); if compatible the reduced period is
\[
 R=d/\gcd(d,M_B),\qquad
 \frac1R\le\frac{kh}{p-1}.
\]
All primes \(p\le B\) are absent: their tame order divides \(p-1\mid M_B\), and \(2^{M_Bu}+3\equiv4\bmod p\) for odd \(p\ne3\); the two exceptional bases 2 and 3 never give squares. Each compatible prime contributes at most \(X/R+1\) actual hits. In what follows we bound the sums over all compatible **tame** primes, thereby majorizing the common-Wieferich ones.

## 2. Uniform sieve and finite-index reduction

Start with \(j\le p^\alpha\). Exact indices \((k,j)\) force splitting in
\[
 F_{k,j}=\mathbb Q(\zeta_j,2^{1/k},(-3)^{1/j}),
 \qquad [F_{k,j}:\mathbb Q]\ge kj\varphi(j)/4 .
\]
We use the [degree and root discriminant estimates](plus-three-mixed-index-period-summability.md). At every \(\ell\le B\) with \(\ell\nmid6j\), compatibility forces \(p\not\equiv1\bmod\ell\). Sieving these forbidden classes in the split primes gives the dimension-one factor
\[
 O\left(\frac{j/\varphi(j)}{\log z}\right),\qquad
 z=\min(B,P^\eta),\qquad p\asymp P,
\]
where \(\eta>0\) is sufficiently small in terms of \(\alpha\). Indeed the auxiliary cyclotomic fields are disjoint by ramification, so the forbidden local proportion is \(1/(\ell-1)\). Upper Selberg weights through \(D=P^\beta\) cost at most \(P^{1/2+2\beta}(\log P)^{O(1)}\) per \((k,j)\) in the split-prime count, including the GRH errors. One can take \(\eta\) a small fixed multiple of \(\beta\). After multiplying by at most \(j/(p-1)\) and summing over \(k\mid j\ll P^\alpha\), the errors are \(O(P^{2\alpha-1/2+2\beta}(\log P)^{O(1)})\), a power saving.

For the main terms the coefficient of \(1/(\log P\log z)\) for each pair \(k,g\) is
\[
 \ll \frac{h}{\varphi(kg)^2}.
\]
This has a summable majorant independent of \(B\) on all three indicated families. Use \(\varphi(kg)\ge\varphi(k)\varphi(g)\). For an odd prime exponent \(r=1\) of \(g\), if it is allowed then \(\ell>B\), so the local numerator is 1 and the weight is at most \(1/(\ell-1)^2\). For \(r\ge2\), use at most \(\ell^r/\varphi(\ell^r)^2\); their sum is \(O(\ell^{-2})\). Powers at 2 have a finite sum even with no restriction. Thus truncating \(k,g\) at a large fixed bound loses an arbitrarily small main coefficient. The ranges \(B<p\le B^L\) for any fixed \(L\) contribute \(O_L(1/\log B)+o(1)\) to the weighted sum, since there \(\log z\gg_L\log P\) and \(p>B\).

For each fixed pair \(k,g\) in the remaining range, and all sufficiently large \(B\), the screen power at \(\ell\mid 6kg\) exceeds \(v_\ell(g)\). A compatible prime then has \(v_\ell(p-1)=v_\ell(j)\) at every screen prime. In particular \(e\) is \(B\)-rough, \(\gcd(d,M_B)=g\), and the exact weight is \(j/(p-1)\). Prescribe the exact local conditions at primes dividing \(6kg\) by a fixed cyclotomic–Kummer Chebotarev set. For the other \(\ell\le B\) sieve out \(p\equiv1\bmod\ell\). For each fixed pair the fundamental lemma makes the upper sieve product as accurate multiplicatively as desired when \(P\ge B^L\) and \(L\) is chosen sufficiently large. This follows with level \(P^\beta\); multiplying the fixed Frobenius set by identity in the auxiliary cyclotomic field has bounded class count, and even an error \(O_{k,g}(\sqrt P\,t(\log P)^{O(1)})\) for auxiliary squarefree modulus \(t\) is harmless for small \(\beta\). Partial summation permits the weight \(j/(p-1)\) while preserving the leading constants. Summing the fixed-pair masses is bounded by the full weighted local product below: for large \(B\) the fixed indices are supported on screen primes; relaxing the conditions outside the screen only enlarges the count.

## 3. Exact local coefficients for the boosted terminal condition

We use the radical group and its quadratic correction as in [Moree–Stevenhagen, *Computing higher rank primitive root densities*](https://arxiv.org/abs/1203.4313). For these bases the coordinates may be taken as the cyclotomic unit \(w\) and the radical exponents \(x,y\) of the positive generators 2 and 3. The exponent for \(-3\) is \(z=y+(w-1)/2\). The two quadratic constraints are
\[
 (-1)^x=\chi_8(w),\qquad (-1)^z=(w/3):
\]
they express the cyclotomic actions on \(\sqrt2\) and \(\sqrt{-3}\). Apart from them the local coordinates are independent Haar coordinates. For an odd prime \(\ell\), write \(t=v_\ell(w-1)\), \(m=v_\ell(k)\), \(r=v_\ell(g)\). In the terminal condition \(t=m+r\), the order of \(-3\) is \(\ell\)-free, and the weight contributed by \(j\) is \(\ell^t\).

At \(\ell\ge5\), \(t=0\) has mass \((\ell-2)/(\ell-1)\); exact \(t\ge1\) has mass \(\ell^{-t}\). With \(r=0\), both radical coordinates must vanish modulo \(\ell^t\), so the weighted coefficient is
\[
 C_{\ell,0}=\frac{\ell-2}{\ell-1}+\sum_{t\ge1}\ell^{-2t}
           =1-\frac{\ell}{\ell^2-1}.
\]
For \(r\ge1\), the valuation of the first radical coordinate is exactly \(m<t\), the second vanishes mod \(\ell^t\), and the weighted mass for a fixed \(m\) is \((1-1/\ell)\ell^{-2m-r}\). Summing \(m\ge0\) gives \(C_{\ell,r}=\ell^{1-r}/(\ell+1)\). These coefficients sum to 1; if \(r=1\) is forbidden the factor is \(\ell/(\ell+1)\).

At 2, condition on the parity of \(x\) from \(\chi_8\) and initially let the second coordinate be uniform. The terminal condition forces \(z\) even, so the entanglement with 3 selects \(w\equiv1\bmod3\) and doubles that restricted 3-adic mass. Before this correction the total weighted 2-adic mass is 1: at fixed \(t\), requiring \(z\equiv0\bmod2^t\) cancels the terminal weight \(2^t\). The \(r=0\) mass is \(1/4\) from \(w\equiv7\bmod8\) at \(t=1\), plus \(\sum_{t\ge3}2^{1-2t}=1/24\); \(t=2\) cannot have \(r=0\) because \(x\) is odd there. The \(r=1\) mass likewise is \(1/4\) from \(w\equiv3\bmod8\) at \(t=1\), plus \(1/24\) from \(t\ge3\) with \(v_2(x)=t-1\). Hence the factors for \(r=0\), all \(r\), or \(r\ne1\) are respectively \(7/24,\ 1,\ 17/24\). At 3 restrict to \(t\ge1\) and double the mass as just described: the \(r=0\) factor becomes \(2/(3^2-1)=1/4\), and the \(r=1\) mass is \(2/(3+1)=1/2\), so the \(r\ne1\) factor is \(1/2\).

For \(h=1\), the combined factor at 2 and 3 is \(7/96\) and the rest of the product is at most \(\prod_{5\le\ell\le B}(1-1/\ell)\) over primes. For odd-powerful \(h\), the combined factor is \(1/2\) and the rest is \(\prod_{5\le\ell\le B}\ell/(\ell+1)\) over primes. Mertens’ theorem, removing the factors at 2 and 3, gives the respective constants \(7e^{-\gamma}/32\) and \(e^{-\gamma}\zeta(2)\) after multiplication by \(\log B\). The full-powerful condition adds \(17/24\). With §2 this proves an upper bound \((C+o(1))\log\log Y/\log B\) for the sum of \(1/R\) with \(j\le p^\alpha\).

## 4. Removing the upper bound on \(j\)

For the remaining primes with \(j>p^\alpha\), use [Kurlberg–Pomerance, Theorem 6](https://math.dartmouth.edu/~carlp/arnoldfinal.pdf#page=6) for the fixed base \(-3\): on \(p\asymp P\) the large-\(j\) set has cardinality \(O(P\log\log P/(\log P)^2)\). Here \(p>B\). If \(b=kh\asymp T\), then \(b\mid j\) and \(p\) splits in \(F_{k,b}\) with \(h\mid b\), as in §2. The eligible \(h\)'s up to \(T\) number \(O(\sqrt T)\) and have summable reciprocals, since an odd powerful integer is a square times a cube of a squarefree integer, and powers of 2 can be summed geometrically. This holds uniformly in the cutoff \(B\) and in all three classes. The total split count for the pairs \(kh\asymp T\), weighted by \(O(T/P)\), is
\[
 \ll \frac{(\log\log(3T))^{O(1)}}{\sqrt T\log P}
       +P^{-1/2}T^2(\log P)^{O(1)} .
\]
Indeed \(\sum_{kh\asymp T}h/(kh)^2\ll T^{-1/2}\), and the number of pairs is \(O(T)\). The cardinality estimate of Kurlberg–Pomerance instead gives \(O(T\log\log P/(\log P)^2)\) for the weighted sum in the same block. Taking the smaller bound, and summing dyadic \(T\le O(P^\alpha)\), gives \(O((\log P)^{-4/3}(\log\log P)^{O(1)})+O(P^{2\alpha-1/2}(\log P)^{O(1)})\) per \(P\)-block: split the sum at \(T=(\log P)^{2/3}\), with the smaller-\(T\) blocks using Kurlberg–Pomerance. Both terms sum to \(o(1)\) over \(p>B\) as \(B\to\infty\). This deals with the full allowed \(kh\) range without an upper bound on \(j\).

For \(j\le p^\alpha\), the same dyadic main coefficient and the weighted error show that the number of compatible primes through \(Y\) is \(O(Y/(\log Y\log B))+o(X)\); each weighted term is at least \(1/p\). For \(j>p^\alpha\), the Kurlberg–Pomerance cardinality is already \(o(X)\) in the asserted range. Thus the endpoint errors \(+1\) in §1 cost \(o(X)\). Finally \(\log\log Y/\log B\to1/a\), giving the claimed fraction, with the ordinary-square intersection from the linked theorem.

The restriction on \(h\) is material. At an odd screen prime outside the exceptional local factors, allowing all exponents of \(g\) makes the weighted coefficients sum to 1, canceling the roughness gain. Nor does the theorem control primes beyond \(Y\).
