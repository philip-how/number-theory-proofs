# Joint distinct large prime matching for several bounded rational factorial shifts

AI-assisted proof note, 22 December 2026. We modify the phase argument of Convariance, [*Distinct prime divisors of polynomially shifted factorials*](https://hexagonmath.org/pdf/2612.01395v1), §§2–4. For the fixed-shift problem this gives distinct ordinary prime witnesses on moving multiplicative rays, not exterior lifts at a single fixed shift.

## Statement

Fix s≥1 and sequences f_{n,j} (1≤j≤s), each taking values in a fixed finite subset of Q\{0}, with |f_{n,1}|,…,|f_{n,s}| pairwise distinct at each n (no restriction on how the types depend on n). Let a be a fixed common denominator and M_{n,j}=a(n!+f_{n,j})>1 for all sufficiently large n. For each N, one can assign distinct primes p>N dividing M_{n,j} to all but o(N) of the sN labels (n,j), n≤N. The Hall deficiency bound is uniform: one such matching retains all but o(N) labels even on restriction to any subsequently chosen subset.

In particular for fixed squarefree a≥2, put f_{h,1}=−a and f_{h,2}=(-1)^h/a. This gives distinct primes jointly for h!−a and a h!+(-1)^h (the common denominator factor a is irrelevant for p>N). Hence at least (2−o(1))log X/loglog X distinct primes p≤X yield shifts c=ap with an internal bad row near p or near 2p. The two disjoint prime lists both have (1−o(1)) times this scale, and the endpoint offset is o(p) after deleting o(N) labels with p≤N B(N), any B(N)→∞ and B(N)=o(log N). Any finitely many distinct integer multipliers a≥2 can be incorporated jointly with their two families, since their magnitudes a and 1/a are all distinct.

## A simultaneous phase for s Taylor orders

Fix K≥1 for bounded relation exponents and 0<ε<1/10. Choose odd primes q_1<...<q_s, all q_i>K+3, separated by q_{i+1}>4q_i/ε, and with H_0=ceil(3q_s/ε)<q_1². This is possible by taking q_{i+1}≤8q_i/ε via Bertrand and then choosing q_1 large enough. We require the phase inequality only for 1≤k≤2q_i/ε and k≠q_i when targeting q_i.

Put b_i=iε/(4s) and choose δ>0 with δ log(2H_0)≤ε/(40s). Prescribe on primes ℓ≤H_0 the additive phase θ_ℓ=−δ log ℓ, plus b_i if ℓ=q_i. Extend additively to θ(k). If k≤2q_i/ε, it contains no larger boosted prime q_j (j>i), and contains at most one boosted prime factor counted with multiplicities since k<H_0<q_1². Thus:
* If k=q_i t with t≥2, θ(q_i)−θ(k)=δ log t>0.
* Otherwise any boost in k is smaller than b_i by at least ε/(4s), so θ(q_i)−θ(k)≥ε/(4s)−δ log(2H_0)>0.
All these finitely many differences are less than ε/2. Unique factorization makes the logs of the primes rationally independent. The continuous flow τ↦(τ log ℓ mod 1) is dense on the torus (integrate each nontrivial torus character over 0≤τ≤T). Approximate the θ_ℓ phases closely enough to obtain a single τ>0 and λ>0 such that 2λ < {τ log(q_i/k)} < ε/2 in every required case.

For n∈[εN,N] use φ(n)={τ log(n/N)+β}. An averaging choice of β lets us discard at most εN indices with φ(n)>1−ε. Let w=N/sqrt(log N). Choose a fixed fine grid G={jN/J:0≤j≤J} and remove indices within w of its points. The final set U loses at most 2εN+O(Jw)=2εN+o(N) indices.

For any nonempty index support T⊆U choose m maximizing φ(m). For each i, fixed c_i>0 sufficiently small ensures that |kn−q_i m|≤c_iN implies k≤2q_i/ε and |τ log(kn/(q_i m))|≤λ. For k≠q_i in this range,
 φ(n)≡φ(m)+{τ log(q_i/k)}+τ log(kn/(q_i m)) mod 1.
The increment is in (λ,ε), without wraparound, contradicting maximality. Thus the only active order near q_i m is q_i. Choose J in the preceding paragraph so large that q_iN/J+q_iw<c_iN for every i, for all large N. If (a_0,b_0) is the grid cell containing m, then for every i the interval [q_i a_0−q_iw,q_i b_0+q_iw] has only active order q_i, and no active level within q_iw of either endpoint q_i a_0,q_i b_0, by the grid deletions. The same cell serves every i.

## Bounded relations and the valuation matching

Suppose ∏_{n∈U,j≤s}(1+f_{n,j}/n!)^{e_{n,j}}=1 with integer |e_{n,j}|≤N^K, not all zero. Take logs and Taylor-expand. Let active n if its exponent vector is nonzero, and define C_{n,k}=∑_j e_{n,j}f_{n,j}^k. At a real cutoff u=q_i a_0 or q_i b_0, truncate at levels kn≤u. Every denominator divides a fixed constant times floor(u)!: indeed (n!)^k divides (kn)!, k≤O_{ε,q_s}(1) for retained terms, and all rational coefficient denominators divide a fixed power of a. The truncated sum is therefore zero or of magnitude at least exp(−u log N−O(N)). There are no levels in the surrounding gap q_iw. As n≥εN, the tail is at most exp(−(u+q_iw)(log N−O(1))+O_K(log N)), smaller than this rational lower bound. Thus both partial sums vanish. Subtracting isolates
 ∑_{n∈(a_0,b_0)∩U} C_{n,q_i}/(n!)^{q_i}=0
for each i. Each nonzero C_{n,q_i} has magnitude at least a^(−q_i), and all are O(N^K); since successive (n!)^(−q_i) have ratio O(N^(−q_i)), the first nonzero term would dominate. Hence every C_{n,q_i} in this cell vanishes.

For a given n, the s×s matrix (f_{n,j}^{q_i}) is nonsingular, because all q_i are odd, so signs factor by columns, and the remaining generalized Vandermonde on distinct positive |f_{n,j}| is nonsingular. One proof uses Descartes' rule: a nonzero linear combination with s monomials t^{q_i} has at most s−1 positive roots, so the rows cannot be dependent. Therefore every exponent at n=m is zero, contradicting m being active. This proves bounded-height injectivity.

For any subset S of labels and B=floor(N^K), distinct products with exponents in {0,…,B} restricted to retained labels number (B+1)^{|S_U|}. The coordinates at p≤N admit exp(O(N)) possibilities because s,K are fixed and each coordinate is O(N^{K+2}log N). For d distinct primes >N occurring in S, the numerator valuation coordinates are nonnegative (denominators a n! have no such prime), and have total O(N^{K+2}); if d≤sN their logarithmic number is at most (K+1)d log N+O(N) by stars and bars and d log(N/d)=O_s(N) from above. Thus
 K |S_U| log N ≤ (K+1)d log N+O(N).
If d>sN there is no deficiency. Uniformly in S, the Hall deficiency is bounded by 2sεN+sN/(K+1)+o_{s,ε,K}(N); first let N→∞, then ε→0 and K→∞. Hall's theorem with that many universal dummy targets gives the stated near-complete matching.


## Opposite signs and polynomial numerators

The hypothesis “distinct absolute magnitudes” can be replaced by “pairwise distinct rational values,” allowing opposite pairs. In addition, for fixed nonzero rational polynomials \(f_j\) of degrees \(d_j\), the near-complete joint matching holds for \(n!+f_j(n)\), after clearing fixed denominators, provided the normalized rational functions
\[
g_j(r)=\frac{f_j(r+d_j)}{(r+1)\cdots(r+d_j)}
\]
are pairwise distinct as rational functions; opposite functions are allowed. This normalization describes the actual ratios at reindexed row \(r=n-d_j\), namely \(1+g_j(r)/r!\). The polynomials and all parameters below are fixed as \(N\) grows.

### Separating the two factorial scales

Write \(L(t)=\log\Gamma(t+1)\). For integers \(m\) between \(\epsilon N\) and \(N+O(1)\), define \(\Phi(m)\) by \(L(\Phi(m))=2L(m)\), using the increasing branch. Stirling's estimates give, uniformly on that range,
\[
\Phi(m)=2m+O_\epsilon(N/\log N),\qquad
2-\Phi'(m)=\frac{2\log 2}{\log N}+O_\epsilon((\log N)^{-2}).
\]
For example, \(L(2m)-2L(m)=2m\log2+O(\log m)\) yields the first bound by the mean value theorem, and \(\Phi'=2L'(m)/L'(\Phi)\) gives the second. If \(|L(n)-2L(m)|\le\gamma\log N\) for some relevant integer \(n\), then \(\operatorname{dist}(\Phi(m),\mathbb Z)\le2\gamma\) for all sufficiently large \(N\). The increasing function \(2m-\Phi(m)\) ranges over \(O_\epsilon(N/\log N)\) unit intervals and has derivative \(\asymp 1/\log N\). Within each unit interval, the inverse image of points within \(2\gamma\) of an integer contains \(O_\epsilon(\gamma\log N+1)\) integers \(m\). Deleting all these \(m\)'s costs \(O_\epsilon(\gamma N+N/\log N)\). The retained true factorial heights \(L(n)\) and squared factorial heights \(2L(m)\) are now pairwise separated by \(\gamma\log N\) across the two scales, and by \(\log(\epsilon N)\) or more within each scale.

### Turning opposite signs into different scales

At each underlying row \(r\), group the shifts by their absolute numerators \(a>0\), using zero exponent for an absent sign. If \(e_+\), \(e_-\) are the two exponents and \(x=a/r!\), use the exact identity
\[
2e_+\log(1+x)+2e_-\log(1-x)
=(e_+-e_-)\log\frac{1+x}{1-x}+(e_++e_-)\log(1-x^2).
\]
The first logarithm has only odd Taylor orders with base \(a/r!\) and effective label \(r\). The second has all Taylor orders with base \(a^2/(r!)^2\) and effective label \(2r\). One underlying row can therefore contribute two groups whose levels have different scales, even when both signs occur.

Use the simultaneous phase construction above on effective labels in \([\epsilon N,2N]\), with each target \(q_i\) odd. Discard an underlying row if either of its two effective labels is deleted by the phase or grid. The cost is still \(O(\epsilon N)+o(N)\) (endpoints changed by fixed amounts in the polynomial case are immaterial). Both groups satisfy the same magnitude estimates in effective label. At level \(k r\) or \(k(2r)\), the Taylor term denominator divides a fixed constant times that level's factorial in the bounded-rational case. In the polynomial case refer back to the original factorial \((r+d_j)!\): the denominator divides a fixed constant times \((kr+kd_j)!\) or \((2kr+2kd_j)!\). The Taylor orders are bounded at the cuts, so this changes their common denominator by moving the factorial index only \(O(1)\). Its logarithm changes by \(O(\log N)\), negligible compared with the denominator gap. Exact truncation therefore isolates all the selected odd orders in the same cell of effective labels.

Among active groups in the cell select the group of least logarithmic denominator height, using \(L(r)\) in the first family and \(2L(r)\) in the second. At each selected order \(q_i\) the magnitude factor for that group is its base denominator to the power \(-q_i\), and the coefficient is a signed sum of \(a^{q_i}\) or \(a^{2q_i}\) for the first or second family respectively. The coefficients at that group are not all negligible: a generalized Vandermonde on the distinct positive magnitudes is nonsingular. For bounded rational numerators the nonzero moments have a fixed positive lower bound for fixed orders. For fixed normalized rational functions in the polynomial case, distinct magnitudes on large rows lie in a fixed compact subinterval of \((0,\infty)\) and are separated by \(\gg N^{-C_0}\) for some fixed \(C_0\). The generalized Vandermonde determinant is the ordinary Vandermonde times a Schur polynomial with nonnegative coefficients. It is therefore \(\gg_{\mathbf q}N^{-C}\) for some \(C\) independent of the selected exponents; the same holds if the positive nodes are squared. The inverse entries are \(O_{\mathbf q}(N^C)\), so a nonzero integral exponent vector has at least one moment of size \(\gg_{\mathbf q}N^{-C}\).

At the corresponding \(q_i\), every later active group has a base smaller by a factor of at least \(N^\gamma\), and its coefficient is \(O_{\mathbf q}(N^K)\). Choosing the minimum \(q_i\) greater than \((K+C+3)/\gamma\), the sum of all later terms is smaller than the leading nonzero term. This contradicts the exact vanishing of that isolated order. Bounded-height injectivity follows with the added loss \(O_\epsilon(\gamma N)\) of rows. The same valuation-vector and Hall estimates apply; choose \(\gamma\to0\) after \(\epsilon\) is fixed, and let \(K\to\infty\). This proves the stated extensions.

In particular \(n!+1\) and \(n!-1\) admit jointly distinct prime representatives \(p>N\) for all but \(o(N)\) of their \(2N\) labels. Combined with the [internal ray tests](factorial-internal-square-obstructions-fixed-multiplier-rays.md), this gives at least \((3/2-o(1))\log X/\log\log X\) distinct primes \(p\le X\) with at least three bad rows for the prime shift \(c=p\): use both \(h!-1\) and \(h!+1\) on even \(h\), and the \(h!-1\) label on odd \(h\), discarding \(p\le 2H+2\) with \(H=\lfloor\log X/\log\log X\rfloor\). The odd labels alone give at least \((1/2-o(1))\) of that scale with four bad rows. This concerns internal squares at a moving prime shift and cannot exclude or produce an unpaired exterior witness at a fixed shift.


## Several fixed powers of factorials

For fixed positive integers \(d\) and positive rational constants \(a\), the same proof matches distinct primes above \(N\) jointly for any finite set of labels \((n,d,a)\) from \((n!)^d-a\), leaving only \(o(N)\) labels unmatched. To see the new separation step, for different degrees \(d,e\) define \(\Phi(m)\) by \(eL(\Phi(m))=dL(m)\). Then, uniformly for \(\epsilon N\le m\le N\),
\[
\Phi'(m)=\frac d e-\frac{(d/e)\log(d/e)}{\log N}
            +O_\epsilon((\log N)^{-2}).
\]
This follows from the mean value theorem and Stirling, first obtaining \(\Phi(m)=(d/e)m+O_\epsilon(N/\log N)\). On each residue class of \(m\bmod e\), \((d/e)m\) has fixed fractional part. The inverse-window argument above applied to \((d/e)m-\Phi(m)\), whose derivative has fixed sign and magnitude \(\asymp_{d,e}1/\log N\), deletes \(O_{\epsilon,d,e}(\gamma N+N/\log N)\) rows for which the two heights can differ by at most \(\gamma\log N\). Do this for the finitely many distinct scales. Use effective label \(dn\) in the common phase and exact truncation, now with \(((n!)^d)^k\mid(dkn)!\), and the original magnitude \(dL(n)\) to order terms within the isolated cell. At a single scale and row, the generalized Vandermonde on the constants \(a\) is unchanged. Hall's logarithmic bound also stays the same since every log numerator is \(O(N\log N)\) with fixed \(d\).

A formulation allowing positive and negative binomials uses a finite incidence matrix. For each negative family \((d,a,-)\), take the corresponding basis vector \(E_{d,a}\); for each positive family \((d,a,+)\), take \(E_{2d,a^2}-E_{d,a}\). Retain as basis labels all pairs occurring in these vectors. The normalization by \((n!)^d\) and the identity
\[
\left(1+\frac{a}{(n!)^d}\right)
\left(1-\frac{a}{(n!)^d}\right)
=1-\frac{a^2}{(n!)^{2d}}
\]
show that a relation among the chosen signed families induces a relation in this negative basis. If the incidence columns are linearly independent over \(\mathbb Q\), a nonzero bounded relation remains nonzero, with exponent height changed by only a fixed factor. The same injectivity and matching proof then applies to the signed families. Without independence the theorem applies to any independent subcollection; it does not assert an upper bound on possible matchings. These are ordinary divisors of factorial-power translates.
