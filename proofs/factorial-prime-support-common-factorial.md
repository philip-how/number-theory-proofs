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

The second-order estimate can also be proved without a prime-distribution theorem. At \(t\ge N\), all the gaps under comparison have lengths \(\gg N/\log N\). If two disjoint products were equal, the binary valuation argument above would force their lengths to differ by \(O(\log N)\). Put \(h=\min(h_i,h_j)\) and let the ordered starts be \(a<b\). By disjointness, \(b-a\ge h\). The logarithm of the ratio of the two equal-length \(h\)-prefix products is at least \(h(b-a)/(2N)\ge h^2/(2N)\), by the derivative of the logarithm on the interval. This exceeds any fixed multiple of \((\log N)^2\) for large \(N\), whereas the extra \(O(\log N)\) factors contribute only \(O((\log N)^2)\). Equality is impossible. Thus the multiplicity bound in the preceding proof drops to 1 throughout the upper range \(t\ge N\). With its optimized cutoff \(H\asymp\sqrt{Nt/x}\), or \(H=N\) if this exceeds \(N\), the discarded and boundary errors summed over \(N\le t\le L_1\) are \(O(N/x)\). The earlier \(O(\log N)\) multiplicity bound and cutoff give the same total error below \(N\). This restores the full upper endpoint \(L_1\) with the needed error.

Let \(\beta_0=r|\mathcal C|/(2-\log3)\). Suppose, for a fixed \(D<2\), that the actual support eventually satisfies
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

Indeed apply partial summation with the indicated smooth envelope. The derivative correction, the lower belt, and the \(O(1)\) terms in the main numerator cost \(O(N/x)\). Put \(x=\log N\), \(\ell=\log x\), \(u_0=x/3+\ell\), \(u_1=x+\ell+O(1)\); the fixed changes in endpoints or in \(x\) again cost \(O(N/x)\). The main integral and the first-order envelope correction are
\[
 \int_{u_0}^{u_1}\frac{x+\ell-u}{u^2}\,du
       =2-\log3-\frac{4\ell}{x}+O(1/x),
 \qquad
 \int_{u_0}^{u_1}\frac{(x+\ell-u)\log u}{u^3}\,du
       =(2+o(1))\ell/x.
\]
For the second use \(\int_{1/3}^1(1-v)v^{-3}\,dv=2\). Taking the positive part in the integrands only changes the error near the top. Since \(\beta_0(2-\log3)/r=|\mathcal C|\), subtracting the bad-pair bound gives the stated refinement.

## Quantitative weighted criterion at a critical, possibly irregular support

The first-order weighted threshold can be made additive-error sensitive. This gives a subsequence criterion even when there is no eventual pointwise envelope on the number of actual supported primes. It retains the earlier leading constant \(2-\log3\); it does not replace the smooth-envelope second-order result in the preceding section.

Fix \(r\ge2\) and a finite set \(C\) of distinct nonzero signed \(r\)-free integer shifts. Let \(\mathcal B\) be the union of their actual prime supports at depth \(r\) as before, omitting finitely many initial rows. Put, for \(X\) large,
\[
 S_1(X)=\sum_{\substack{p\in\mathcal B\\p\le X}}\frac{\log\log p}{\log p},
 \qquad
 S_2(X)=\sum_{\substack{p\in\mathcal B\\p\le X}}\frac{\log\log\log p}{\log p},
\]
where small primes with nonpositive iterated logarithms are omitted (changing only a fixed constant).

If every \(c\in C\) eventually has no \(r\)-free values \(n!+c\), then **unconditionally** for every fixed \(\epsilon>0\),
\[
       (2-\log3)S_1(X)+(\log3+\epsilon)S_2(X)
       \ \ge\ r|C|\log_3 X-O_{C,r,\epsilon}(1).                     \tag{4}
\]
Here \(\log_3\) is the third iterated natural logarithm. This is a necessary condition on the **actual** support, not an estimate proving that it fails.

A notable consequence of (4) is: if \(S_2(X)\) has a finite limit, and along a subsequence tending to infinity
\[
 \frac{r|C|}{2-\log3}\log_3 X-S_1(X)\ \longrightarrow\ +\infty ,
\]
then at least one fixed member of \(C\) has infinitely many \(r\)-free shifted factorials. The deficit may be much smaller than \(\log_3 X\); the former liminf criterion could not detect such an unbounded but relatively vanishing deficit. Even without summability of \(S_2\), (4) gives the corresponding test for a diverging deficit after subtracting \((\log3+\epsilon)S_2\) in the unnormalized inequality. This is particularly an irregular-support and subsequence refinement, not a stronger assertion under the earlier regular pointwise envelopes.

### A quantitative per-prime capacity estimate

Take a large owner prime \(p\), write \(t=\log p,\ L=\log t,\ \lambda=\log L\), and denote its total hit weight by
\[
 W_p=\sum_{(n,c):\,p^r\mid n!+c}\frac1{n\log n}.
\]
For sufficiently late rows each hit has \(n<p\) because the \(r\)-free shifts have bounded prime factors; and each such row has at most one shift for a large prime \(p\). We prove, **without abc**,
\[
             rt W_p\le (2-\log3)L+(\log3)\lambda+O_{C,r}(1).          \tag{5}
\]
Split the physical hit rows at \(N_0=t L\) and \(N_1=t^3\). All asymptotics below are uniform in the prime.

**Low belt.** The size of the first possible shifted factorial hit gives \(n\gg t/L\) when \(n\le N_0\). For consecutive hits in this belt at \(n,n+h\), with possibly different shifts \(c,d\), put \(P_h=\prod_{i=1}^h(n+i)\). Because \(p^r\mid cP_h-d\), a nonzero integer for late rows, their gap satisfies \(h\gg t/L\). Instead of counting their weights directly from this spacing alone, we use an additional consequence of the common-factorial comparison: equal gap products cannot occur in this belt.

Indeed, in any dyadic block \([N,2N)\) with first relevant scale \(N\gg t/L\) and \(N\ll tL\), the lengths of any two equal gap products must differ by \(O(\log N)\), since \(v_2(P_h)=h+O(\log N)\) by the digit-sum formula. Let \(h\) be their smaller length and \(a<b\) their starting points. They are disjoint chronological gaps, so \(b-a\ge h\). The logarithmic ratio of the two products of the first \(h\) factors is at least \(h(b-a)/(2N)\gg t/L^3\), by the derivative lower bound for \(\log x\) on the block. The extra \(O(\log N)=O(L)\) factors contribute at most \(O(L^2)\) to the log ratio. Since \(t/L^3\gg L^2\), equality is impossible. This holds uniformly throughout the low belt, and remains true if a block is truncated at \(N_0\).

Group the consecutive hits' gaps by their ordered shift type \((c,d)\). Within a group the gap products are congruent to \(d/c\bmod p^r\); they are distinct by the preceding argument. Put \(x=\log(2N)\) and \(\ell=\log((rt-O_C(1))/x)-1=L-\lambda+O(1)\). Retain only gaps of length at most \(H\), deleting at most \(N/H\) others. Sort the retained products of one group by their lengths \(h_i\). For consecutive sorted entries their nonzero difference is divisible by \(p^r h_{i-1}!\), the divisors being coprime, so
\[
 rt\le x h_i-\log(h_{i-1}!)+O(1)
       \le x h_i-\ell h_{i-1}+O(1).
\]
Summing within all groups costs at most \(O_C(xH)\) in boundary terms, and the total retained length is at most \(N\). The resulting count in the dyad is
\[
 O_C\left(1+\frac{N(x-\ell)_+}{t}+\frac{N}{H}+\frac{xH}{t}\right)
 = O_C\left(1+N\lambda/t+\sqrt{N L/t}\right),
\]
where \(H\asymp\sqrt{Nt/x}\). Dividing by \(N\log N\asymp NL\) and summing over the dyads from a sufficiently small constant times \(t/L\) up to \(tL\) gives \(W_{\rm low}=O_{C,r}(1/t)\): the first and square-root terms sum geometrically to \(O(1/t)\) each, and the middle term costs \(O(\lambda^2/(tL))=o(1/t)\) over \(O(\lambda)\) dyads. This elementary improvement is the point that avoids needing effective abc for the secondary coefficient.

**High belt.** Above \(t^3\), the elementary occupation bound \(O_C(Y^{2/3})\) on each dyadic row block \([Y,2Y)\) (also if cut off at \(p\)) from the earlier sections yields \(W_{\rm high}=O(1/(t L))\), by summation.

**Main belt.** Use intervals \([N,(1+\delta)N)\), starting at \(N_0\), with \(\delta=L^{-1}\), truncating the last interval at \(N_1\). Write \(x=\log((1+\delta)N)\), \(y=\log N\). The consecutive hit gaps in a block have total length at most \(\delta N\), and each \(h\ge(rt-O_C(1))/x\). Group the gaps by ordered shift type \((c,d)\). Within a group every gap product is congruent to the same \(d/c\bmod p^r\).

A fixed product has multiplicity at most \(K_0=O_C(\log N)\) among the gaps: \(v_2(P_i)=h_i+s_2(a_i)-s_2(a_i+h_i)=h_i+O(\log N)\) allows \(O(\log N)\) possible lengths for an equal product; at fixed length the product strictly increases with its start. Retain only gaps of length at most \(H\), deleting at most \(\delta N/H\) others. Sort the remaining lengths. For \(i>K_0\), compare \(P_i\) with a distinct product \(P_j\) among the preceding \(K_0\). The difference is nonzero, divisible by \(p^r\) and by the smaller \(h_j!\), which is coprime to \(p\). Put
\[
 \ell=\log((rt-O_C(1))/x)-1=L-\log x+O_{C,r}(1).
\]
With Stirling's lower bound the comparison gives
\[
 rt\le x h_i-\log(h_j!)+O(1)
      \le x h_i-\ell h_{i-K_0}+O(1).
\]
Summing within all groups, the boundary term from the first and last \(K_0\) lengths is \(O_C(xK_0 H)\). Adding the deleted gaps and the initial hit yields
\[
 \#\text{hits in block}\ \le\
 \frac{\delta N(x-\ell)}{rt-O_C(1)}
   +O_C\!\left(K_0+\frac{\delta N}{H}
                     +\frac{xK_0H}{t}\right).
\]
The main coefficient is positive throughout this belt. Choose \(H\asymp\sqrt{\delta Nt/(xK_0)}\), where \(K_0\) can be taken comparable to \(L\) on the whole belt; this cutoff tends to infinity uniformly. On dividing by \(N\log N\) and summing over the ratio blocks, the total error is
\[
 O\!\left(\frac1{\delta N_0}+
             \frac1{\sqrt{\delta N_0t}}\right)=O(1/t),
\]
since \(x,K_0,y\asymp L\) and \(\delta N_0=t\). The same bound overestimates any final partial block.

The weighted main factor for a block is
\[
       \frac{\delta}{rt}\left(1-\frac{L}{y}+\frac{\log y}{y}
                                              +O(1/y)\right).
\]
The step in \(y\) is \(\log(1+\delta)\); replacing \(\delta/\log(1+\delta)\) by one and replacing the sum by its integral costs \(O(\delta L)/t=O(1/t)\), as the smooth main integrand has derivative \(O(1/L)\). The final partial interval costs \(O(\delta/t)\) even if overestimated by a full one. Hence
\[
 \begin{aligned}
 rt W_{\rm main}
 &\le \int_{L+\lambda}^{3L}\left(1-\frac{L}{y}
                      +\frac{\log y}{y}+O(1/y)\right)\,dy+O(1)\\
 &= (2-\log3)L+(\log3)\lambda+O(1).
 \end{aligned}
\]
In the second line the shift of the lower endpoint costs \(O(\lambda^2/L)=o(1)\), because the first two terms cancel at \(y=L\); the logarithmic term gives \((\log3)\log L+O(1)\). Combining the three belts proves (5).

### From capacity to the irregular-support tests

Let \(T=\log X\) and take rows \(n\le T/(2\log T)\) for large \(T\). Every prime witness at these rows is at most \(X\), simply by the size of \(n!+c\). If all shifts eventually fail, their bad-row weights from this range total \(|C|\log\log T+O(1)=|C|\log_3 X+O(1)\). Each such pair is counted in the weight of at least one supported prime. Summing (5), the additive \(O(1)\) per-prime numerator can be absorbed by \(\epsilon\lambda\) for all sufficiently large primes, leaving only a constant from finitely many small primes. This proves (4). More generally, the same argument lower bounds the weight of good pairs in this range by \(|C|\log_3 X-[(2-\log3)S_1(X)+(\log3+\epsilon)S_2(X)]/r-O_\epsilon(1)\).

There is also an exact-coefficient version of the criterion. Put \(S_0(X)=\sum_{p\in\mathcal B,\ p\le X}1/\log p\), again ignoring finitely many small primes. Summation of (5) yields the unconditional necessary inequality
\[
 (2-\log3)S_1(X)+(\log3)S_2(X)+O_{C,r}(S_0(X))
                  \ge r|C|\log_3 X-O(1).
\]
If \(S_0\) is bounded, which is weaker than boundedness of \(S_2\), a diverging deficit in \((2-\log3)S_1+(\log3)S_2\) below \(r|C|\log_3 X\) along a subsequence suffices for infinitely many good values in a single fixed shift of the finite menu.

For illustration, the eventual support envelope \(K(t)=\#\{p\in\mathcal B:\log p\le t\}\ll t/(\log t)^2\) implies \(S_2\) is bounded by partial summation, since \(\log\log t/[t(\log t)^2]\) is integrable at infinity. Stronger regular envelopes were already examined above. The new criterion only needs bounded \(S_2\) (or controlled \(S_2\) compared with the deficit), and a diverging deficit along some subsequence, even with highly irregular \(K(t)\).
