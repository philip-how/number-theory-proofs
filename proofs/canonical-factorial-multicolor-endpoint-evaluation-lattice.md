# Uniform endpoint evaluation lemma and multicross-row α−a primary ideal relation lattice

31 Dec 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim. Same canonical factorial field \(G_n=P_n+c\), \(P_n=\prod_{j=1}^n(T+j)\), c=±1, root α, E=Q(α) of degree n and natural order O=Z[α]. This strengthens the normalized positive relation and signed spread cutoffs to 1/4, and works on a growing menu of different factorial rows represented in the SAME field. No cofactor profile, prime-height cap, or simple-root assumption. Not a maximal-order or generic squarefree theorem.

## 1. Uniform endpoint evaluation lemma at quarter-norm scale

For each fixed \(\tau\in(0,1/4)\), sufficiently large n, consider any nonzero \(\gamma\in O\) with absolute norm N>n and
\[
 \log N\le(\tau+o(1))n^2\log n
\]
(the o(1) may be any prescribed uniform envelope). There is an integral polynomial g, \(\gamma/g(\alpha)\) a product of canonical units, such that for **all integer x with |x|≤2n**, if g(x)≠0 then
\[
 \log |g(x)|<\frac{\log N}{\tau n}.                                 \tag{1}
\]
Only evaluation bounds are asserted at this larger scale; no final norm product rounding or house bound is required. We prove uniformity by contradiction/subsequence, not assuming any particular growth regime for N.

Suppose infinitely many counterexamples. Pass to a subsequence where \(\log N/(n^2\log n)\to\sigma\in[0,\tau]\). If σ=0, use the prior uniform C=o(n) normal form: equivalent g of degree d=o(n), \(d=O(\log N/(n\log n))\), all node evaluations nonzero and relative product Q'≈N, and \(\log(|a_j|n^j)\le\log N/(n-d)+O(d)+o(1)\) for each nonzero coefficient. At |x|≤2n the sum of terms costs at most (d+1)2^d, log O(d); for d=0 use exact norm. Thus log|g(x)|≤(1+o(1))logN/n for every nonzero evaluation uniformly, proving (1).

If σ>0, choose fixed θ with \(\sigma<\theta<1/4\) so close to σ that \(2\theta+2\sigma<\sigma/\tau\) (possible since τ<1/4). Initial unit balance/removal as previously proved yields h∈Z[T], deg h<n, all h(-i) nonzero, same unit orbit, house/evaluation bound exp((.5+σ+o(1))nlogn). This exponent <1 ensures the usual near-identity interpolation relative comparison, so \(Q=\prod_i |h(-i)|=(1+o(1))N\). Use cutoff \(T_0=n^{2\theta n}\); at least \((1-\sigma/(2\theta)-o(1))n\ge(1/2-o(1))n\) nodes are bounded by T_0. By the integer Newton divided-difference argument (coefficients bounded by \(T_0 2^k/k!\), vanish for \(k\ge(2\theta+\eta)n\) with sufficiently small fixed η), there is an integral polynomial B matching all bounded nodes. Its evaluations on all integers |x|≤2n are bounded by \(T_0e^{O(n)}=\exp((2\theta+o(1))n\log n)\), by the same universal Lagrange Lebesgue bound: interpolate from enough bounded nodes to determine B, denominators≥(j−1)!(m−j)!, numerator distances ≤3n, so the sum ≤(6n)^{m-1}/(m-1)!≤e^{6n}. This reasoning includes deg B=0.

Let S be the mismatching nodes j where h(-j)≠B(-j). They lie outside the bounded set. A mismatch difference is divisible by the product of distances to all bounded nodes and thus ≥exp((.5-o(1))nlogn) in absolute value. Since B(-j)≤exp((2θ+o(1))nlogn) with 2θ<.5, each mismatch contributes log|h(-j)|≥(.5-o(1))nlogn. From logQ budget, s=|S|≤(2σ+o(1))n.

Let W(T)=∏_{j∈S}(T+j). If S empty then h=B and the bound below is immediate. Otherwise \(h-B=A P_n/W\) exactly, with A∈Z[T] degree<s by monic division. At a mismatch node -j, evaluate this identity:
\[
 |A(-j)|=\frac{|h(-j)-B(-j)|}{\prod_{i\notin S}|i-j|}
 \le \exp((-.5+3\sigma+o(1))n\log n).
\]
Indeed numerator ≤exp((.5+σ+o(1))nlogn) (the B bound is smaller), denominator ≥floor((n−s)/2)!ceil((n−s)/2)!=exp((1−2σ−o(1))nlogn) as a lower bound. Interpolate A from its s mismatch nodes, where A is nonzero (if the upper exponent is negative, this simply forces S empty). At |x|≤2n, the absolute interpolation norm costs only e^{6n} as above. Hence the same exponent upper bound holds for every such x, including zero evaluations.

Now \(g(T)=W(T)B(T)-cA(T)\) is integral and \(g(\alpha)=W(\alpha)h(\alpha)\) (since \(P_n(\alpha)=-c\)), a valid same-unit-orbit representative because every α+j unit. At |x|≤2n, \(|W(x)|\le(3n)^s\), so
\[
 |g(x)|\le \exp((2\theta+2\sigma+o(1))n\log n)
        +\exp((-.5+3\sigma+o(1))n\log n).
\]
The first exponent dominates; by choice of θ it is strictly below \((\sigma/\tau+o(1))n\log n=\log N/(\tau n)\). This proves (1) uniformly on the subsequence and contradicts counterexamples. Crucially we did **not** need the house of g after multiplying W, or relative norm rounding of g, thereby reaching τ<1/4 rather than the previous 1/6. All evaluation bounds use only integral interpolation and the norm comparison of the initial h.

An immediate capacity formulation: if such a principal generator must have \(B\mid g(a)\) for an integer |a|≤2n and a positive integer B with \(\log B\ge \log N/(\tau n)\), then g(a)=0. If \(\log N=o(n^2\log n)\), the uniform C=o(n) proof instead reaches any fixed τ<1, with coefficient bound (1+o)logN/n.

## 2. Actual primary ideals for many factorial row colors

Let \(\mathcal A\subseteq\{0,1,\ldots,n-1\}\) be ANY set of colors (possibly growing with n). For a∈A define
\[
 F_a=\frac{(n+a)!}{a!}+c=G_n(a)>1,\qquad \gamma_a=\alpha-a.
\]
Then its absolute field norm is F_a. Every prime divisor p of F_a exceeds n: the product P_n(a) of n consecutive integers is divisible by every prime≤n, while c=±1. Moreover \(F_a\le(2n)^n+1\), uniformly in a. For each actual p|F_a of depth \(h_{a,p}=v_p(F_a)\), define
\[
 I_{a,p}=(\alpha-a,p^{h_{a,p}})O.
\]
Exactly as in α-primary theorem, Hensel separation at the root a modp yields invertible local principal component \((\alpha-a)R_{a,p}\) on that component, unit on all others; its quotient is \(\mathbf Z_p/(p^{h_{a,p}})\). Thus it is an invertible ideal of norm \(p^{h_{a,p}}\), and
\[
 \prod_{p\mid F_a} I_{a,p}=(\alpha-a)O.
\]
This holds for any root multiplicity. The local components of DIFFERENT colors are disjoint even if the same p divides multiple F_a: indeed |a−b|<n<p, so the roots are distinct modp and Hensel separates their primary factors.

This represents actual factorial values of **different physical rows** in the same number field. The color a corresponds to \((n+a)!+c a!=a!F_a\). For every actual exterior owner p>n its depth in that shifted row equals \(h_{a,p}\) (p∤a!). In particular a=0 and a=1 give exactly the two consecutive values \(n!+c\) and \((n+1)!+c\) of the SAME fixed shift, regardless of parity of n or singular status. No owner height restriction.

## 3. Aggregate positive relation theorem

Fix τ∈(0,1/4). For each color a choose nonnegative integers k_{a,p} for all its actual prime factors. Define \(K_a=\max_{p\mid F_a} k_{a,p}\) (zero if no active exponent) and assume \(\sum_{a\in\mathcal A} K_a\le\tau n\). Then the ideal \(J=\prod_{a,p}I_{a,p}^{k_{a,p}}\) is principal **if and only if each color's exponent vector is constant across all its actual factors**, i.e. \(k_{a,p}=m_a\) for each p|F_a with an integer m_a≥0. The constants for distinct colors are independent.

Proof: assume nonunit principal J, absolute norm \(N=\prod_{a,p} p^{h_{a,p}k_{a,p}}>n\). We have
\[
 \log N\le\sum_a K_a\log F_a\le(\tau+o(1))n^2\log n.
\]
For each active color a let \(B_a=\prod_{p:k_{a,p}>0}p^{h_{a,p}}\). The local generator belongs to (\alpha-a)R_{a,p} at every active factor, so \(B_a\mid g(a)\) for every representing integral polynomial of a generator. Also \(\log N=\sum_a\sum_p k_{a,p}h_{a,p}\log p\le\sum_a K_a\log B_a\). Consequently at least one active color has \(\log B_a\ge\log N/(\sum_a K_a)\ge\log N/(\tau n)\). Apply the uniform evaluation lemma to choose a same-unit-orbit g with (1). This forces g(a)=0, whence γ_a divides g(α) in O, and \(J\subseteq\gamma_a O\). By disjoint supports this requires each prime factor of F_a active with k_{a,p}≥1; no other color can supply a missing primary component. Divide J by \(\gamma_a O\) to subtract one from every exponent of that color, leaving integral principal product with smaller aggregate cap. Iterate; the lemma is uniform for every nonunit residual and forces each color exhausted in complete layers. Converse from exact color principal products.

If the total norm is subfactorial on the n²logn scale, the alternative capacity bound (via uniform C=o(n)) gives the stronger classification even when \(\sum_a K_a\le(1-\epsilon)n\), fixed ε>0. All residuals retain that norm bound and aggregate cap.

## 4. Full short signed lattice and product class boxes

For a signed vector v_{a,p} of exponents suppose the corresponding invertible fractional ideal is principal. Let \(s_a=\max_{p\mid F_a}v_{a,p}-\min_{p\mid F_a}v_{a,p}\), the spread in color a. If \(\sum_a s_a\le\tau n\), τ<1/4, independently subtract each color's minimum via its exact principal relation, making a nonnegative vector with per-color minimum zero and K_a=s_a. Section 3 then forces it identically zero, so the original vector is constant on each color. Conversely all such constant vectors give principal ideals. Thus the complete relation lattice under aggregate linear spread is exactly the direct sum of the known color principal vectors.

Fix one anchor prime in each color and set its box coordinate zero. For each color choose integer width L_a≥0 with \(\sum_a2L_a\le\tau n\); all other coordinates range 0..L_a. Difference of two box points has per-color spread ≤2L_a, so their principal difference would be constant on each color and anchors force zero. This injects a full product box into Pic(O) of size
\[
 \prod_{a\in\mathcal A}(L_a+1)^{r_a-1},\qquad r_a=\#\{p:p\mid F_a\}.
\]
For linearly many colors, say \(|\mathcal A|\le\tau n/2\), one may take binary widths L_a=1 simultaneously. This is an actual class inventory consequence bridging many true shifted factorial rows, including consecutive fixed-shift rows, without a prime-height assumption.

A useful nonuniform capacity version: normalize any signed relation by subtracting each color minimum. If the normalized vector is nonzero, every active color omits at least one of its actual prime factors. No same-unit-orbit generator can vanish at any active color a, as otherwise it would force complete support. Then, with N and B_a defined above, the evaluation lemma proves that for every fixed τ<1/4,
\[
  \log N>\tau n\max_a\log B_a
\]
for sufficiently large n (otherwise logN automatically ≤(τ+o(1))n²logn by \(B_a\mid F_a\), contradicting (1)). In the subfactorial total norm regime this improves to \(\log N\ge(1-o(1))n\max_a\log B_a\). Thus the necessary relation condition involves weighted support mass even when one color has nonuniform large exponents, not just an aggregate maximum cap.

## 5. Consequences for previous all-support, depth, and reflection boxes

Section 3 with just color a=0 strengthens the exact α-primary normalized signed spread cutoff from 1/6 to 1/4, and the full class box radius from 1/12 to 1/8. For simple actual primes P_i and exponents k_i bounded by τ n h_i, the earlier depth-truncation congruence gives capacity B=∏p_i^min(k_i,h_i), logB≥logN/(τn), and logN≤(τ+o)n²logn, so the same evaluation lemma at a=0 improves that depth-weighted signed strip and class box to 1/4 and 1/8 respectively. Individual simple owner class order >τ n h_i at any height with another prime factor, in particular >n/2−εn at exact square depth two. The subfactorial coefficient argument still gives the stronger (1−ε)n h_i bound there.

The reflection two-color theorem is likewise covered by this endpoint lemma for color integers 0 and −n−1 (|a|≤2n), on its stated disjoint-support regime. The same capacity proof applies since both endpoint norms are F and sum of per-color maxima≤τn. Thus per-color simultaneous cap can be τn/2=(1/8−ε)n, and separate color signed box radius (1/16−ε)n. The previous shared h=1 exceptional argument can use this larger lemma with its same support condition. More generally the multicross-row proof works for any admissible set of distinct integers |a|≤2n at which \(|G_n(a)|>1\), whose actual primary components are pairwise disjoint modulo every common prime; then \(\log|G_n(a)|\le n\log n+O(n)\) uniformly, and the same endpoint bounds apply. This includes both positive and reflected menus whenever their exceptional p=|a-b| overlaps are absent. No claims about arbitrary overlaps beyond the separately proved shared ordinary reflection theorem.

These are exact global relation restrictions; even the enlarged class inventories can exist. No fixed-shift squarefree-infinitude conclusion, maximal-order transfer, or generic singleton square-owner exclusion.
