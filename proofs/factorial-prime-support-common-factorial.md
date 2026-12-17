# A sharper prime-support threshold for repeated factors of shifted factorials

*AI-assisted proof note, December 2026.* This sharpens the earlier [prime-support transfer](factorial-square-prime-support-transfer.md). The support bound used as the hypothesis is not established here.

Let r≥2, C a finite menu of distinct nonzero r-free integer shifts, and K(t) count the union of actual prime owners p with log p≤t, starting sufficiently late. As in the earlier note, put β=limsup K(t)(log t)^2/t. Then bad pairs (n,c), N≤n<2N, obey
\[
\#\{(n,c):n!+c\text{ not }r\text{-free}\}\le [\,\beta(2-\log 3)/r+o(1)\,]N.
\]
The former coefficient was 2β/r. For a single squarefree c, r=2, this raises the support threshold from 1 to 2/(2−log 3)≈2.21880. This is an unconditional implication from an unproved support hypothesis. It does not establish such a small support for the actual sequences and does not exclude unrestricted isolated square divisors.

## New occupation inequality

All late owners p exceed their hit rows, and for any fixed (n,p) there is only one menu shift (p^r cannot divide a fixed nonzero shift difference). Sort hits for fixed p, write P_i for the product over each consecutive gap (a_i,b_i] and h_i=b_i−a_i, and let the two relevant shifts be c_i,d_i. Then p^r divides c_iP_i−d_i. If t=log p and x=log(2N), this individual nonzero marker gives h_i≥(rt−O_C(1))/x. The elementary small-gap polynomial argument from the earlier note gives \(O_C(N^{2/3})\) hits per \(p\) in any block \([N,2N)\): at most \(h\) starts per lag \(h\) and ordered shift type modulo \(p\), and at most \(N/H\) gaps exceeding \(H\); take \(H=\lfloor N^{1/3}\rfloor\).

For two distinct disjoint gap intervals, transfer cross multiplication gives
\[
 p^r\mid d_jc_iP_i-d_ic_jP_j.
\]
Both products are divisible by min(h_i,h_j)!, so the same divisibility holds after dividing by that factorial, as p>N≥min(h_i,h_j). If either gap contains a prime q>N it is nonzero: q occurs in exactly one of the two disjoint blocks within (N,2N], since 2q>2N, and does not divide fixed shift coefficients. Consequently
\[
 rt\le \max(h_i,h_j)x-\log(\min(h_i,h_j)!)+O_C(1).
\tag{1}
\]
This is the novel step: comparing *two* transfer markers cancels a whole short factorial without needing equal lengths.

For t≥N^(1/3), every gap has h≫N^(1/3)/log N. Take H0=⌊N^(1/4)⌋. By the unconditional theorem that almost all intervals [z,z+z^θ] contain the expected number of primes for θ>1/6, the number of integer starts in [N,2N] with no prime in (z,z+H0] is o(N). For a concrete reference see Glyn Harman, “Primes in short intervals”, Math. Proc. Cambridge Philos. Soc., https://www.cambridge.org/core/services/aop-cambridge-core/content/view/C885221127FEABB68D7C7469B94E3E57 , which explicitly records the Huxley consequence. To handle the fixed H0, choose any 1/6<θ<1/4, whose variable lengths z^θ are eventually smaller than H0. In a prime-free gap of length h at least h−H0≥h/2 integer starts are bad. These sets are disjoint across one prime’s gaps, so their total lengths are o(N), uniformly in p; their number is o(N)x/t.

Let U=√x, and discard also gaps with h>N/U, at most U. Sort the remaining lengths h_1≤...≤h_m, all prime-bearing. By Stirling and h≥(rt−O(1))/x, one has log(h!)≥hℓ(t) with ℓ(t)=min{x,log t−log x−O_C,r(1)}≥0. Sum (1) over successive sorted lengths. The right side is
\[
 x\sum_{i=2}^m h_i-\ell\sum_{i=1}^{m-1}h_i
 =(x-\ell)\sum_{i=1}^m h_i+\ell h_m-xh_1
 \le N(x-\ell)+xN/U .
\]
Thus uniformly for N^(1/3)≤t≤O(Nx),
\[
 M_p(N)\le O_C(1+U)+\frac N{rt-O_C(1)}
 \left[(x-\log t+\log x+O_{C,r}(1))_+ + O(x/U)+o(x)\right].
\tag{2}
\]
All little-oh terms can be chosen depending on N (not p), because the exceptional prime-start set is common. The cutoff on h_m is why the summed boundary error is o(Nx), and the number of discarded large gaps sums harmlessly over sparse support. The same proof in [N,(1+δ)N] for fixed δ>0 replaces the main N on (x−ℓ) by δN and retains o_δ(Nx) error. The underlying theorem is applied within a dyadic interval and works on this subinterval.

## Support integral

Take L0=N^(1/3)x and L1= r^-1 log((2N)!+max |c|), so log L0∼x/3 and log L1∼x. Below L0 use O(N^(2/3)) occupation, costing O(N/x) from the envelope for K. The O(1+√x) terms above L0 sum O(N/√x), and the o(x) terms cost o(N) because sum_{L0<t≤L1} 1/t = O(1/x). For the main part of (2), partial summation against K(t) ≤ (β+ε)t/(log t)^2, with positive decreasing kernel [(x−log t+log x+O(1))_+]/t, yields after division by N/r
\[
\le(\beta+\varepsilon)\left[ O(1/x)+\int_{L_0}^{L_1}\frac{(x-\log t+\log x+O(1))_+}{t(\log t)^2}\,dt\right].
\]
One way to check the comparison is differentiate the smooth envelope: ∫g dK≤g(L1)E(L1)+∫ E(−g′)=g(L0)E(L0)+∫g E′, and E′=(log t)^−2(1−2/log t). With u=(log t)/x the integral tends to ∫_{1/3}^1 (1−u)u^−2 du=2−log 3. This proves the coefficient and, summing geometric blocks, the initial interval bound. The support assumption is not proved. No abc is used.

## Weighted liminf, same factor

For each fixed p let t=log p and sum 1/(n log n) over its actual rth-power hits. First possible n is ≫t/log t. In blocks [N,(1+δ)N] below N=t^3, (2) applies (t≥N^(1/3)); use main length δN and first weight ≤1/(N log N). Summing O(1+√log N) terms geometrically from N≫t/log t gives O(√log t/t), uniform o(log t/t). Uniform little-oh terms in the bracket give o_δ(log t/t) over O_δ(log t) blocks. Past t^3 the old O(N^(2/3)) occupation costs O(1/(t log t)). Put v=(log N)/log t in the main belt; the multiplicative step has dv=log(1+δ)/log t, and the weighted main contribution is (δ/(rt))∑(1−1/v)_+. Hence
\[
\limsup_{p\to\infty}\frac{t}{\log t}\sum_{\text{hits }(n,c)}\frac1{n\log n}
 \le \frac{\delta}{r\log(1+\delta)}\int_1^3(1-1/v)\,dv.
\]
Let δ→0. Per-prime capacity is [(2−log 3)/r+o(1)] (log log p)/log p, replacing the previous 2/r. If every shift in C eventually fails, count rows up to a small constant multiple of (log X)/(log log X), so every possible owner is ≤X. Their bad weight is (|C|+o(1))log log log X. Therefore the liminf of the owner weight sum through X divided by log log log X is at least r|C|/(2−log3), replacing earlier r|C|/2. To absorb individual prime o(1) errors, fix ε and drop primes below its fixed threshold; their finitely many hits cost a fixed amount.

## One fixed polynomial shift

The same estimates apply to the **high** witnesses \(p>n\) for a single fixed nonzero polynomial \(F\in\mathbb Z[X]\), without any claim about small-prime squarefreeness. A transfer marker is \(F(a_i)P_i-F(b_i)\). For sufficiently large starts such a marker is nonzero: for large gaps this follows by polynomial growth of \(F\) versus the product, and each of the remaining bounded lags gives a nonzero polynomial because its two degrees differ. The low-gap polynomial count has degree \(h+\deg F\), leaving the same \(O_F(N^{2/3})\) occupation bound.

Cross multiplication gives \(F(b_j)F(a_i)P_i-F(b_i)F(a_j)P_j\), costing \(O_F(\log N)\) in (1), which is negligible when \(t\ge N^{1/3}\). Retain gaps containing more than a sufficiently large fixed number of primes \(q>N\); then one of them does not divide any of the four coefficient values, since the total coefficient logarithm is \(O_F(\log N)\). The almost-all short-interval prime count gives the required stronger retention with the same \(o(N)\) length loss. All conclusions therefore apply to the support of high witnesses for \(n!+F(n)\). For a menu of polynomials one cannot automatically combine this argument across different polynomials: an exact bounded-lag factorial transfer may be an identity.


## An elementary proof of both first-order thresholds

The almost-all short-prime input can be removed for the main coefficient and weighted liminf. Group the gaps for a prime by their ordered shift pair. Within a group the products \(P_i,P_j\) have the same prescribed residue modulo \(p^r\), so their difference is divisible by \(p^r\). It is nonzero whenever the two products differ, and division by \(\min(h_i,h_j)!\) gives (1).

The multiplicity of a fixed product within the dyadic block is \(O(\log N)\). Indeed \(v_2(P_i)=h_i+O(\log N)\) by the binary digit-sum form of Legendre's formula; a given product therefore has only \(O(\log N)\) possible lengths. At fixed length the product strictly increases with its left endpoint. Let \(K_0=O(\log N)\) be an integer bounding the product multiplicity. In each ordered shift group sort the retained lengths \(h_i\le H\). For \(i>K_0\), some one of the preceding \(K_0\) products is different from \(P_i\); comparing to it in (1) gives a deduction of at least \(\ell(t)h_{i-K_0}\) from \(x h_i\). Sum within each group and then over the fixed number of groups. The total retained length is at most the original block length, and the boundary loss is now \(O(xK_0H)\). No gaps need be removed for being prime-free. Taking \(H\asymp\sqrt{Nt/(xK_0)}\), the combined discarded and boundary errors in the resulting occupancy count are
\[
 O_C(K_0+\sqrt{NxK_0/t}),
\]
with main term \(N(x-\ell(t))/(rt-O_C(1))\) as before.

For the density proof apply this only for \(L_0\le t\le N\). Summing the errors against the support envelope costs \(O(N/x)\), by partial summation of \(t^{-1/2}\) and \(K_0\asymp x\). Above \(N\), the original spacing bound \(O(1+Nx/t)\) summed to \(O(Nx)\) costs \(O(N\log x/x)=o(N)\). The main integral now stops at \(\log t=\log N\), which has the same limiting endpoint \(1\). For the weighted prime capacity, use the original spacing between the first possible row \(\gg t/\log t\) and \(N=t\) in fixed-ratio blocks, at cost \(O(\log\log t/t)\). In the belt \(t\le N\le t^3\) use the elementary comparison with main length \(\delta N\) for the fixed-ratio blocks. The new errors after weighting sum to \(O_\delta(1/t)\): per block they are \(O(1/N+1/\sqrt{Nt})\). Above \(t^3\) use the same small-gap polynomial bound as before. This proves both first-order results without the short-prime theorem.

For a single fixed polynomial \(F\), a corresponding elementary comparison also works. The normalized ratio \(F(a) \prod_{j=1}^h(a+j)/F(a+h)\) is strictly increasing in \(a\) for large \(N\le a<a+h\le2N\) and fixed \(h\): the product contributes at least \(h/(2N)\) to its logarithmic derivative, while the difference of the two \(F'/F\) terms is \(O_F(h/N^2)\). Its 2-adic valuation is \(h+O_F(\log N)\), since each polynomial value has logarithmic height \(O_F(\log N)\). Equal ratios have multiplicity \(O_F(\log N)\) as above, and cross multiplication followed by division by the shorter factorial gives the same main estimate. This applies to high witnesses only.

## At the critical support coefficient

For the following second-order refinement we do use the quantitative almost-all short-prime estimate. Let \(\beta_0=r|\mathcal C|/(2-\log3)\). Suppose, for a fixed \(D<2\), that the actual support eventually satisfies
\[
 K(t)\le\beta_0\,\frac{t}{(\log t)^2}
             \left(1+D\frac{\log\log t}{\log t}\right).
\]
Then in every sufficiently large block the number of good pairs is at least
\[
 \left(\frac{\beta_0}{r}(4-2D)+o(1)\right)
 N\frac{\log\log N}{\log N}.
\]
As before the actual support envelope is not proved.

Use the prime-bearing comparison with the cutoff \(H\asymp\sqrt{Nt/x}\), taking \(H\le N\), in place of \(N/\sqrt x\). Its boundary and discarded-count costs are \(O(1+\sqrt{Nx/t})\) per prime and \(O(N/x)\) after summation all the way to \(L_1\). The short-prime estimate with exceptional set \(O_A(N/(\log N)^A)\) makes the prime-free-gap cost \(O_A(N/(\log N)^A)\) after summing the reciprocal \(t\) bound. The lower belt and smooth-envelope derivative errors are \(O(N/x)\). Put \(x=\log N\), \(\ell=\log x\), \(u_0=x/3+\ell\), \(u_1=x+\ell+O(1)\); changing the harmless fixed constants in \(x\) or in these endpoints costs \(O(N/x)\). The two main integrals are then
\[
 \int_{u_0}^{u_1}\frac{x+\ell-u}{u^2}\,du
       =2-\log3-\frac{4\ell}{x}+O(1/x),
 \qquad
 \int_{u_0}^{u_1}\frac{(x+\ell-u)\log u}{u^3}\,du
       =(2+o(1))\ell/x.
\]
The second evaluates its leading coefficient through \(\int_{1/3}^1(1-v)v^{-3}\,dv=2\). Taking the positive part in the first only changes its error. Since \(\beta_0(2-\log3)/r=|\mathcal C|\), subtracting the bad-pair bound gives the assertion.

For clarity, the quantitative input used here follows from the standard Huxley–Ingham density estimate and the Vinogradov–Korobov zero-free region, with ample room at length \(N^{1/4}\). Let \(H=\lfloor N^{1/4}\rfloor\) and apply the truncated explicit formula at height \(T=N^{3/4}(\log N)^B\), taking \(B\) large, to real endpoints in the middle half of their integer intervals. Its error is \(O_A(H(\log N)^{-A})\). Cauchy and Fubini bound the integrated squared zero contribution to the prime interval by \(H^2\) times the integral of \(|\sum_{|\gamma|\le T}x^{\beta-1+i\gamma}|^2\) over \([N,3N]\). The latter is at most a constant times \(N(\log T)^2\sum_\rho N^{2(\beta-1)}\): each cross kernel decays as \(1/(1+|\gamma-\gamma'|)\), and each unit ordinate interval has \(O(\log T)\) zeros. The density exponent \(12/5\) gives a strict power margin \(2-(3/4)(12/5)>0\); partial summation and the zero-free region make the residual sum smaller than every fixed negative power of \(\log N\). A prime-free integer interval then costs a constant times \(H^2\) throughout its middle half, since the number and weight of higher prime powers there are negligible. This proves the needed exceptional-set rate. See [Huxley's density estimate](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0015/PPN356556735_0015.pdf#page=173) and [Harman's short-interval formulation](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/C885221127FEABB68D7C7469B94E3E57/S0305004196001193a.pdf/primes_in_short_intervals.pdf).
