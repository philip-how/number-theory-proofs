# Uniform growing canonical norm normal form and signed relation-free actual ideal boxes

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.*

Extension of the [fixed-C global norm normal form](canonical-factorial-natural-order-small-rough-norm-gap.md). Same actual factorial canonical field E=Q(α), G_n(T)=P_n(T)+c, P_n=∏_{i=1}^n(T+i), c=±1, natural order O=Z[α]. n large, degree n, real roots exponentially close to −1,...,−n and u_i=α+i units as before. This upgrades actual class-order restrictions to all subfactorial log heights and provides relation-free signed boxes; it is not generic squarefree closure or a maximal-order class estimate.

## 1. Uniform norm reduction

Let γ∈O nonzero, N=|N_E/Q(γ)|. Suppose C=C(n)≥1, C=o(n), log N≤C n log n. Then γ is equivalent modulo the canonical units to g(α), g∈Z[T], with all g(-i) nonzero, and
\[
 d=\deg g=o(n),\qquad 
 Q'=\prod_i|g(-i)|=(1+o(1))N,\qquad
 d\le(1+o(1))\frac{\log N+o(1)}{n\log n}
\]
where the degree inequality is interpreted as trivial for d=0. In addition for d>0, with an absolute constant,
\[
 \log |g(0)|\le \frac{\log N+o(1)}{n-d}+O(d)
 \quad\text{if }g(0)\ne0.
\]
The same estimate holds for \(\log(|[T^j]g|n^j)\) for nonzero coefficients, with O(d). For d=0 it holds directly with log|g|=logN/n. Errors are uniform under C=o(n) (i.e. for any such prescribed upper envelope).

Proof extends the preceding fixed-C normal form exactly. The mean-zero unit balance house bound is exp(.5n log n+O(n)+logN/n)=exp((.5+o(1))n log n). Remove integer-node factors by the same Lagrange norm ≤e^(2n), preserving unit orbit, so first polynomial h has all node values nonzero, max |h(-i)|≤exp((.5+o(1))n log n). Near-identity interpolation difference δ_n log n times that bound is exponentially small, δ_n=exp(−n log n+O(n)), yielding Q=∏|h(-i)|=(1+o(1))N.

Use cutoff T=n^(2C+2). At least n/2 bounded node values |h(-i)|≤T, since logQ≤C n log n+o(1) and each outside value consumes >logT in the positive logarithmic sum. Let K=ceil(sqrt((C+1)n))=o(n). Integer Newton divided differences of h at any distinct integer nodes (proved in fixed-C note) are bounded at order k by T 2^k/k! on bounded nodes. For k≥K, this is <1 for sufficiently large n: K log K/((C+1)log n)≥(.5+o(1))sqrt(n/(C+1))→∞. Thus all bounded nodes lie on B∈Z[T] of degree <K, as in the fixed-C interpolation proof. Its values on all integer nodes ≤T e^(2n), hence exp(o(n log n)), by the universal Lagrange norm (2n)^d/d!≤e^(2n).

At a mismatch j where h(-j)≠B(-j), their difference is divisible by the product of distances to all ≥n/2 bounded nodes, of magnitude ≥floor(u/2)!ceil(u/2)!=exp(.5 n log n−O(n)) as a lower bound. The B value is negligible, so each mismatch consumes at least (.5−o(1))n log n in log Q. Therefore |S|≤(2+o(1))C= o(n). Write W=∏_{j∈S}(T+j) and h−B=A P_n/W exactly (or W=1,A=0 if no mismatch). deg A<|S|. The polynomial g0=W B−cA represents W(α)h(α) in the same unit orbit, degree ≤K+|S|=o(n). Its house is at most the h(α) house times (2n)^|S|, still exp((.5+o(1))n log n). Remove any remaining integer-node factors using the same interpolation bound, then near-identity interpolation proves \(\prod|g(-i)|=(1+o(1))N\).

As before omit a nearest integer node to the real part of each root, leaving m≥n−d=n−o(n) nodes. Root distance product ≥m!/2^m per root, and remaining factors at omitted nodes are nonzero integers, hence at least one in magnitude. Thus logQ'≥d(m log m−O(m)) gives the degree estimate. For stronger coefficients apply the uniform geometric mean lower bound κ·max(n,|β|) for each root on remaining nodes with absolute κ>0, giving Q'≥(|a_d| κ^d∏max(n,|β|))^m. Via elementary symmetric functions, |a_j| n^j≤binom(d,j)|a_d|∏max(n,|β|). Taking logs gives the coefficient bound log(|a_j|n^j)≤logQ'/(n−d)+O(d).

## 2. Optimized linear-size range for signed boxes

For any fixed σ∈(0,1/4), suppose \(\log N\le\sigma n^2\log n\). We need only existence of a same-unit-orbit representative of degree <n−1 (no final house comparison). Initial unit balance and integer-root removal gives house exp((.5+σ+o(1))n log n), so first norm comparison is still valid since σ<.5. Use cutoff T=n^(2σ n), logQ≤σ n²logn+o(1); at least \((1/2-o(1))n\) node values are bounded. With K=ceil((2σ+η)n) for a small fixed η>0, T2^k/k!<1 at k≥K by Stirling, so the integer B matching bounded nodes has degree <K. Choose η so \(4σ+\eta<1\). Its values at all nodes ≤T e^(2n)=exp((2σ+o(1))n log n). A mismatch difference is divisible by the product of distances to all ≥(.5−o)n bounded nodes, of lower magnitude exp((.5−o(1))n log n), which dominates the B bound since 2σ<.5. Thus |S|≤(2σ+o(1))n from logQ budget. The exact reduction g0=W B−cA as in §1 has degree ≤(4σ+η+o(1))n<n−1 and is in the same canonical unit orbit. No need to compare its final norm product; this is already a valid low-degree representative. Alternatively the rough bound |S|≤(.5+o)n from counting outside values suffices for degree ≤(2σ+.5+η+o(1))n<n−1.

## 3. Actual simple owner class order at subfactorial log heights

For any actual exterior p>n+1, p|n!+c, with H_n nonzero modp, the ideal \(\mathfrak p=(p,\alpha)\subset O\) is invertible of norm p by the simple Hensel root; its local algebra at p is the factor Zp of O⊗Zp=Zp×A, and other factor has rank n−1. If \(\mathfrak p^k\) is principal, generator lies in O, norm p^k. Along any sequence with \(\log p=o(n\log n)\), for k≤(1−ε)n and fixed ε>0 put C=max(1,k logp/(n logn))=o(n). Uniform theorem gives reduced g of degree d=o(n) and p|g(0). If g(0) nonzero, its log satisfies
\[
 \log|g(0)|\le k\log p/(n-d)+O(d)
               \le (1-\epsilon+o(1))\log p.
\]
Indeed the degree estimate gives \(d=O(k\log p/(n\log n))=O(\log p/\log n)=o(\log p)\); d=0 covered directly. Contradiction p|g(0). Thus g(0)=0, and \(\alpha\mid g(\alpha)\) in O. Since g(α)O=\mathfrak p^k, taking indices of the inclusion \(\mathfrak p^k\subseteq\alpha O\) forces \(|n!+c|\mid p^k\). Hence the order exceeds (1−ε)n for every fixed ε and every such actual simple p if n!+c has another prime factor. For any actual bounded depth (e.g. square depth exactly two), this cofactor condition is automatic in the subfactorial log-height regime: p^e=exp(o(n log n))≪n!+c. More generally LTE excludes pure powers for logp=o(n), as in the fixed-C note. No assertion for arbitrary pure powers at other heights.

## 4. Mixed signed class relations and class-group boxes

Let p_1,...,p_r be distinct actual simple exterior primes for the same n, with ideals P_i=(p_i,α). Suppose a nonzero vector e∈Z^r gives a principal fractional ideal \(I=\prod P_i^{e_i}\). If any e_j<0, define M=∏_{e_i<0}p_i^{|e_i|}. Then J=M I is integral: locally at p_i with negative exponent, in the splitting \(O\otimes\mathbf Z_{p_i}=\mathbf Z_{p_i}\times A_i\) where A_i=Zp[T]/F_i with G_n=(T−α_{p_i})F_i and F_i(0) unit modp_i, P_i corresponds to \(p_i\mathbf Z_{p_i}\times A_i\). Rational multiplication by p_i^{|e_i|} cancels its inverse on the first factor and gives p_i^{|e_i|}A_i on second. At every other prime the integrality is immediate. J is principal if I is, and its norm is
\[
 N_J=\prod_{e_i>0}p_i^{e_i}
       \prod_{e_i<0}p_i^{(n-1)|e_i|}.
\]
This follows by determinants (rational M contributes M^n) or local module lengths. If \(\log N_J=o(n^2\log n)\), §1 gives a unit-equivalent principal generator g(α) of degree o(n). In fact §2 works for \(\log N_J\le\sigma n^2\log n\) for any fixed σ<1/4, giving degree <n−1.

At a negative exponent index j, the localized ideal J is \(\mathbf Z_{p_j}\times p_j^{|e_j|} A_j\); any generator is a p-unit in first factor and belongs to pA_j in second. Reduction of the algebra mod p_j is \(\mathbf F_{p_j}[T]/(G_n\bmod p_j)=\mathbf F_{p_j}\times\mathbf F_{p_j}[T]/(G_n(T)/T\bmod p_j)\), since the root zero is simple. Consequently g(0)≠0 modp_j, and g(T) modp_j must be divisible by \(G_n(T)/T\bmod p_j\), monic of degree n−1. Impossible for deg g<n−1. This argument uses no cofactor assumptions and holds for any signed relation satisfying the norm budget above, even relations with all signs negative.

Now suppose all p_i≤n^A for a fixed A≥1. For every fixed ε∈(0,1/2), no nonzero signed vector of ℓ1-weight \(\sum_i|e_i|\le (1/2-\epsilon)n/A\) can be principal. If both signs occur, invert the relation if necessary so the negative logarithmic weight W_- is at most half total W=∑|e_i| logp_i≤(1/2−ε)n logn. Then the cleared ideal has \(\log N_J=W+(n-2)W_-\le nW/2\le(1/4-\epsilon/2)n^2\log n\), which falls under §2. If all exponents have the same sign, invert if needed to make them nonnegative. The norm then has logN≤(1/2−ε)nlogn, under the exact small norm theorem; any principal generator is an integer times canonical units. Hence its ideal is rational bO. But at any p_i with e_i>0 it has local ideal \(p_i^{e_i}\mathbf Z_{p_i}\times A_i\), impossible for a nonunit rational b times O since A_i has positive rank. So no all-positive relation either.

In particular for every fixed δ∈(0,1/4), any two nonnegative exponent vectors with total weight each ≤(1/4−δ)n/A represent distinct classes in Pic(O): their difference has signed weight ≤(1/2−2δ)n/A. Thus for r distinct simple actual polynomial-height owners the full simplex of nonnegative exponents of total ≤floor((1/4−δ)n/A) injects into the ideal class group, with \(\binom{r+\lfloor(1/4-\delta)n/A\rfloor}{r}\) distinct classes; any corresponding rectangular box with sum of side upper bounds ≤that cutoff also injects. This is a genuine multiple-owner global class restriction, not a claim the resulting class groups are impossible. All exact depth restrictions enter only through actual primality/owner and simple root condition.
