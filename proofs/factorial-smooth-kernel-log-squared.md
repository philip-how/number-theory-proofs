# A log-squared cutoff for smooth factorial parity kernels

[The existing near-root proof](factorial-squares-polylogarithmic-count.md) already proves fixed polynomial cutoffs and, without a restriction on the largest kernel prime, the scale exp(b(log N)^2/loglog N) for every b<2 on density-one rows (and more quantitative variants). No novelty claim for the simple classical/Heath–Brown large sieve route to fixed polynomial bounds. The new result below removes the loglog loss in a structured class: moderately smooth actual kernels. No priority claim.

For every η>0 and fixed b,d>0 with 2b log 2+2d<η, among N≤n≤2N, at most O_η(N^η) rows of either fixed sign have positive squarefree parity kernel
D=sf(n!±1)≤exp(b(log N)^2),  P⁺(D)≤exp(d (log N)^2/loglog N).
This includes all N^A-smooth D for every fixed A, ultimately with the same constants. In particular, the exponent b may approach 1/(2 log 2) in a density-one conclusion for polynomially smooth kernels. Equivalently, these exceptional rows are the only rows that can have an actual square divisor leaving a cofactor ≤exp(b(log N)^2) whose parity kernel is this smooth. This is not a global tail exclusion without the smoothness restriction, nor a singleton proof at moderate heights.

## Actual normalization and class reduction

For n≥4 write n!+σ=D y², σ=±1, and S=σD. Since n!+σ is coprime to all primes ≤n, D has no such prime divisors. Reduction modulo small odd primes gives (S/ℓ)=1 for each ℓ≤N; mod 8 gives S≡1 mod8 (y odd). Thus S is an odd fundamental discriminant (allow S=1) with χ_S identically 1 on every N-smooth positive integer. This comes from actual shifted-factorial integer values; no random phase assumption. For each allowed S the split-prime sign-vector/Gram argument in the linked near-root proof bounds the actual rows per dyad by O((log N)^2) uniformly when log D=O((log N)^2)=o(N). In this fixed sign case D is determined by S and normalized labels n!/σ never coincide for distinct n. Prime 2 splits, sign-vector weights are unchanged; all height costs O(log D) remain o(N). For S=1 use the public rational case, which independently bounds this class by O((log N)^2), no Brocard classification needed.

## Growing-depth smooth-conductor correlation lemma

Set L=log N. Let M=floor exp(B L²/log L), with small positive fixed B, take b≤B/100, and d≤.004B. Every candidate |S|≤Q=exp(b L²), with prime factors in (N,M^.005] for large N. For two different classes S,T, their product χ_Sχ_T is a real primitive quadratic character on the symmetric difference of their prime supports, times principal unit indicators for shared prime factors. It is nonprincipal: different signed odd fundamental discriminants cannot have the same positive absolute conductor (only one sign is 1 mod 4). The full lcm R≤Q² is squarefree and all its primes lie in (N,M^.005]. We prove
|∑_{1≤m≤M} χ_S(m)χ_T(m)| ≤ M exp(−L^{1.6+o(1)})
uniformly (any fixed exponent strictly below 2−.5 log 2 works).

Write q_* for the primitive conductor. If q_*<M^.03, expand the indicators for imprimitive primes by inclusion-exclusion. Each progression parameter modulus d is coprime to q_*, so its pure primitive sum has magnitude O(q_*) by periodicity (the interval consists of full zero-mean periods plus a remainder). The 2^{ω(R)} terms cost exp(O(L))=M^{o(1)}, giving a power saving. Otherwise greedily choose a factor q_f|q_* with M^.03≤q_f≤M^.035 by accumulating prime factors up to the lower threshold; the size of one extra prime is ≤M^.005. Partition the remaining primitive prime factors into pairwise coprime factors q_i (i=1,…,r), of size at most M^.405, by closing each group upon passing M^.4 except the last. Because log q_*≤2bL², r≤(2b/(.4B))log L+O(1)≤.5 log L.

For each i apply the elementary differencing inequality with step q_i and H=floor M^.1. For an interval-supported f bounded by one, its summed shifts f(m+hq_i) (1≤h≤H) have joint support length ≤M+Hq_i≤2M, so expanding Cauchy gives
(|∑f|/M)^2≤C[H^−1 + H^−1∑_{0<|h|<H} |∑f(m+hq_i)overline{f(m)}|/M]
with absolute C; absorb factors of 2 by taking normalized averages on a symmetric interval of differences. Iteration and Jensen therefore yield
(|original sum|/M)^{2^r} ≤ C_1^{2^r}(H^−1 + E_h |final correlation|/M)
with absolute C_1. One can prove this directly using (z+w)^t≤2^{t−1}(z^t+w^t) at every squaring; all appearances of H^−1 may be bounded by H^−1 after powering. All support intersections remain intervals of length ≤M.

At step i remaining primitive factors supported on q_i collapse exactly to principal unit conditions because the shifts differ by a multiple of q_i. Subsequent steps merely duplicate such conditions on shifted arguments. The resulting primitive quadratic character modulo q_f is applied to the product of up to 2^r linear factors m+s_v, with s_v subset sums of the h_iq_i (sign orientation unimportant because the character is quadratic). All remaining primes ℓ|R/q_f carry indicators forbidding at most 2^r residue classes for m modulo ℓ. Keep these factors exactly; dropping them at a cost O(1/N) would fail after repeated roots. Expand per prime as 1−∑_{a in forbidden classes}1_{m≡a mod ℓ}, then combine by CRT. Total expansion terms ≤(1+2^r)^{ω(R)}=exp(O(L log L))=M^{o(1)}, and the sum of inverse moduli d over these terms is at most ∏_{ℓ|R/q_f}(1+2^r/ℓ)=1+o(1), since ℓ>N and ω(R)=O(L).

For each congruence m≡a mod d in the expansion, d is coprime to q_f. The sum of the primitive quadratic character of the shifted product on the progression is bounded by its complete correlation magnitude times M/(d q_f), plus O(q_f), by splitting into complete periods and one or two partial periods. The complete correlation factors over ℓ|q_f. If all 2^r shifts are distinct modulo ℓ, the polynomial is squarefree, so the classical Weil bound contributes at most 2^r√ℓ; otherwise use at most ℓ. Thus the complete correlation is bounded by (2^r)^{ω(q_f)}q_f^{1/2} W(h), where W(h)=∏_{ℓ bad}√ℓ. For each ℓ, a collision of two distinct subset labels is a nontrivial affine linear congruence in the differences h_i because one coefficient is ±q_i, a unit modulo ℓ. On full residue boxes modulo q_f, CRT and union bound give
E W ≤ ∏_{ℓ|q_f}(1+O(4^r/√ℓ))=1+o(1).
The actual uniform difference box of sidelength ≍H has residue measure bounded above by (1+O(q_f/H))^r=1+o(1) times Haar, since H≫q_f. Hence the same bound up to 1+o(1) holds there, even though a zero difference is omitted. Summing expansion contributions and averaging gives
E_h |final correlation|/M ≪ M^{o(1)} q_f^{−1/2}+M^{o(1)} q_f/M ≪ M^−.01
for large N. This proves the correlation bound after taking the 2^r root: log M/2^r ≥ L^{2−.5 log 2+o(1)}, which dominates L^1.6 asymptotically. The case r=0 can use the same zero-step formula directly. This is the q-analogue of elementary repeated van der Corput; the only character-sum input is standard Weil for a nonsquare product of distinct linear terms at a prime.

## Packing and finish

If T is the count of candidate classes (including principal), then summing squares of the class-character sum over [1,M], restricting to the N-smooth subcollection where every actual character is +1, gives
Ψ(M,N)T²≤MT+M exp(−L^{1.6+o(1)})T².
[Hildebrand's uniform smooth-number theorem](https://doi.org/10.1016/0022-314X(86)90013-2) and the Dickman asymptotic −logρ(u)~u log u apply with u=log M/L∼B L/log L and yield log(M/Ψ(M,N))=(B+o(1))L. To check range, log N=L is much larger than any fixed power of loglog M=O(log L). Therefore the off-diagonal term absorbs into half the left side and gives T≤2M/Ψ(M,N)=N^{B+o(1)}. Choose B<η/2 and invoke the per-class O(log²N) Gram count. Both signs simply add their exceptional sets; the proof even counts both simultaneously. Note why this route cannot cover an arbitrary D: large primitive prime factors above M^.005 cannot be bundled into the differencing factors of size below M; in particular one or two very large prime conductors retain the original obstacle.

## Constants upgrade

The safe values above can be improved to any b,d>0 with 2b log 2+2d<η. Choose B strictly between these quantities and η, and d0=d/B. Smoothness gives primes ≤M^{d0+o(1)}. Choose e>0 tiny, h>e+d0, and θ such that 2b log 2/B<θ<1−h−d0; strict feasibility follows from the displayed assumption. For primitive q_*<M^e use the same periodic argument. Otherwise greedily form final q_f∈[M^e,M^{e+d0+o(1)}] and bulk factors by closing at M^θ, of size ≤M^{θ+d0+o(1)}. Take H=M^h. Then H≫q_f and Hq_i=o(M); every completion/averaging bound remains a fixed power saving before the 2^r root (q_f≥M^e and q_f≤M^{h−c} with h<1). Also r≤(2b/(Bθ)+o(1))log L, so log M/2^r=L^{2−(2b log2)/(Bθ)+o(1)}≫L^{1+κ} for a fixed κ>0. This beats the exact same Dickman loss exp((B+o(1))L). In particular for kernels with polynomially bounded largest prime factor, density-one rows have no D≤exp(b(log N)^2) for any fixed b<1/(2log2), taking d small and η<1.


## Fixed and moving shifts

The same fixed-shift conclusion holds for every nonzero integer shift \(c\), not just \(\pm1\). Write \(c=\sigma d_0v^2\) with \(d_0>0\) squarefree. On large rows the valuation of \(n!+c\) at every fixed prime of \(c\) is the valuation of \(c\), so \(d_0\mid D\), \((d_0,D/d_0)=1\), and \(v\mid y\). The normalized equation is \(n!/|c|+\sigma=(D/d_0)(y/v)^2\). The signed class \(S=\sigma D/d_0\) has the same roughness and small-prime character conditions as above; the fixed factor \(d_0\) is harmless in the per-class Gram calculation.

More generally let \(L=\log N\), and count triples with \(N\le n\le2N\),
\[
 0<|A|\le \exp(aL^2),\qquad
 D\le \exp(bL^2),\quad D\ \text{squarefree},\qquad
 n!+A=Dy^2.
\]
Here \(a,b\ge0\) are fixed. Impose smoothness only on the **signed squarefree class** \(S=\operatorname{sf}(AD)\): every prime divisor of \(|S|\) is at most \(\exp(dL^2/\log L)\). Then their number is \(O_{a,b,d,\eta}(N^\eta)\) whenever \(2(a+b)\log 2+2d<\eta\).

Indeed for \(p\le Z=N/(C\log N)\) with fixed \(C>2a+10\), \(v_p(n!)>v_p(A)\), with margin at least three at 2. For \(p>\sqrt N\) use \(v_p(A)\le 2a\log N\) and the first factorial term \(\lfloor n/p\rfloor\); for smaller \(p\) that term already dominates \(O((\log N)^2)\). Stripping the matching local valuation in the equation shows that \(S\) is prime to \(p\), a unit square modulo every odd \(p\le Z\), and \(1\bmod8\). Thus the same packing proof applies with roughness and smooth-test parameter \(Z\) instead of \(N\), and with upper bound \(\exp((a+b)L^2)\) for the signed class. Since \(\log Z=L-O(\log L)\), all log exponents and the Dickman cost are unchanged.

The per-class bound is again the [normalized-label Gram argument](factorial-squares-polylogarithmic-count.md), applied to fixed \(S\) and \(D A=S m^2\). All shift, cofactor, and auxiliary numerator height costs are \(O_{a,b}(L^2)=o(N)\) in the short windows, so the same argument bounds the number of distinct normalized labels \(n!/A\) by \(O((\log N)^2)\) per class. The split \(2\)-adic coordinate is unchanged. If two labels with distinct exponents have equal \(n!/A\), their index gap is \(O_a(L)\) by comparing \(|A|\le\exp(aL^2)\) with the factorial ratio \(\ge N^{|n-n'|}\); at each index the ratio fixes \(A\) and the squarefree cofactor is then unique. Restoring those repetitions costs at most another logarithmic factor, absorbed by choosing the packing parameter \(B\) strictly below \(\eta\).


## Sharper trade-offs between the cutoff and smoothness

In the count above one can replace \(2b\log 2+2d<\eta\) by the stronger condition
\[
 2b\log 2+d<\eta.
\]
Another sufficient condition, useful for some \(b,d\), is that an integer \(j\ge1\) satisfy
\[
 \max\bigl(jd,\;2b\log 2\,(j+1)/j\bigr)<\eta.
\]
For moving shifts both improvements hold with \(b\) replaced by \(a+b\) in the conditions. For example for \(\eta=1\) and \(d=0.4\), \(j=2\) allows \(b\) to approach \(1/(3\log 2)\), compared with \(0.1/\log 2\) under the first version. These improvements still require smoothness of the signed squarefree class.

Here is why the differencing cost need not reserve a full largest-prime exponent for the shift average. Fix \(B<\eta\) with strict margin in the chosen sufficient condition, and let \(d_0=d/B\). In either case \(d_0<1\). Take small fixed \(e>0\), then choose a small fixed \(h>2e\), with \(H=\lfloor M^h\rfloor\). If \(q_*<M^e\), use the periodic bound as before. When there is a primitive prime divisor \(\ell\ge M^e\), choose **that single prime** for \(q_f\). A collision of a given pair of shifts at \(q_f\) forces one coordinate of \(h_1,\ldots,h_r\) into one residue modulo \(q_f\), after conditioning on all the other coordinates. The probability is \(O(1/q_f+1/H)\), regardless of the relative sizes of \(q_f\) and \(H\). If \(K=2^r\), the averaged complete sum divided by \(q_f\) is therefore
\[
 O\left(\frac K{\sqrt{q_f}}+K^2(1/q_f+1/H)\right).
\]
In the other case all primitive primes are \(<M^e\); accumulate them up to \(M^e\) to make \(q_f\) between \(M^e\) and \(M^{2e}\). Then \(H\gg q_f\) and the earlier CRT average applies. In both cases there is a fixed power saving as long as \(r=O(\log L)\); the shared-prime expansion still costs \(M^{o(1)}\), and the incomplete-period error is \(M^{o(1)}q_f/M\), also a power saving since \(q_f\le M^{\max(d_0,2e)+o(1)}\).

For the additive sufficient condition choose a bulk-closing threshold \(M^\theta\) with \(2b\log2/B<\theta<1-h-d_0\); the original grouping and \(r\)-count now apply. For the second condition, put the remaining primes in descending order of \(\log \ell/\log M\), using successive bins of capacity \(\gamma<1-h\) in this log scale. Pick \(h,\gamma\) with margins so \(d_0<\gamma/j\) and \(2b\log2/B<\gamma j/(j+1)\); possible by assumption. Close a bin when the next item of size \(s\) would overflow it. A closed bin of load \(u\) containing \(k\) items has \(u+s>\gamma\), \(u\ge k s\), and \(k\ge j\) (each item, including the next, is smaller than \(\gamma/j\)). Hence \(u>\gamma k/(k+1)\ge \gamma j/(j+1)\). Apart from the final bin this gives \(r\le(2b/(B\gamma j/(j+1))+o(1))\log L\), and \(Hq_i=o(M)\) for every bin. In both regimes the \(2^r\)-th root still leaves exponent strictly larger than \(L^{1+\kappa}\) for some \(\kappa>0\), which dominates the Dickman packing cost. No other change is needed.
