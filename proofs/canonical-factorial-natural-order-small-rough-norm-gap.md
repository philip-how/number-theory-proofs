# Global small rough-norm gap in the canonical consecutive-root natural order

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.* For c=±1 the canonical field from the original actual factorial row is E=Q(α), G_n(α)=0 with G_n(T)=∏_{i=1}^n(T+i)+c. Let O=Z[α]. This proves an unconditional arithmetic obstruction for **all elements of the natural order**, not just polynomially structured generators, to representing small rough norms. In particular every actual simple exterior prime owner gives a large-order invertible ideal in Pic(O), the class group of the natural order. This is not a statement about the maximal-order class number or arbitrary singleton exclusion. For c not a unit the unit-reduction argument does not apply.

## Theorem

For every fixed ε∈(0,1/2), sufficiently large n, and integer 1<N with
\[
 \log N\le (1/2-\epsilon)n\log n,\qquad
 \Omega(N)\le(1/2-\epsilon)n,
\]
there is no γ∈O with |N_{E/Q}(γ)|=N. Here Ω counts all prime factors with multiplicity. The second hypothesis is automatic when every prime divisor of N exceeds n, since Ω(N) log(n+1)≤log N. The result is independent of n's parity.

The canonical consecutive-root field theorem already proved irreducibility, n distinct real roots α_i=−i+t_i, and
\[
 \max_i |t_i|\le\delta_n=\exp(-n\log n+O(n)),\quad
 t_i=-c/P_n'(-i)(1+O(\delta_n\log n)),
 \quad P_n(T)=\prod_{i=1}^n(T+i).
\]
The elements u_j=α+j are units of O itself: G_n(−j)=c=±1 gives their inverse as an integral polynomial in α, or use their integral norm ±1 and the adjugate formula in the free rank-n order. Their exact product is −c. We prove the norm gap using their real log lattice, then integer interpolation.

## 1. Unit balance with the exact one-half leading exponent

Write L_ij=log|α_i+j|. Its row sums vanish by ∏u_j=−c, and column sums vanish by norm ±1. For i≠j,
\(L_{ij}=\log|i-j|+O(\delta_n)\). The diagonals are minus the corresponding off-diagonal sums. Let Π be projection perpendicular to the all-ones vector. Then
\[
 L=-n\log n\,\Pi+R,\qquad \|R\|_\infty=O(n)
\]
where the norm is the maximum row sum of absolute entries. Indeed
\(\sum_{j\ne i}\log(n/|j-i|)\le2\sum_{k=1}^{n-1}\log(n/k)=O(n)\)
by elementary Stirling; the diagonal error is the sum of off-diagonal errors. Consequently L has rank n−1, since on the perpendicular subspace the perturbation has smaller norm (and L annihilates all-ones).

For any nonzero γ∈O of absolute norm N, form the vector
\(x_i=\log|\sigma_i(\gamma)|-(\log N)/n\); it has sum 0. Solve Lz=x over R. There are integers m_j and a common real shift λ such that c_j=z_j+λ−m_j lie in [−1/2,1/2] and sum 0. To see this choose centered fractional parts of z_j+λ as λ varies over one period. Their mean has average zero, increases with slope 1 wherever continuous and has only downward jumps; if not already zero it must cross zero continuously from negative to positive at some point on the circle. Endpoint values can be chosen in the closed interval, so zero is attained. Since L annihilates the common shift, replacing γ by \(\gamma\prod_j u_j^{-m_j}\) replaces x by Lc. This is still in O, same absolute norm. With mean(c)=0,
\[
 \|Lc\|_\infty\le (n\log n)/2+O(n),
\]
so we may assume the house of γ satisfies
\[
 H:=\max_i|\sigma_i(\gamma)|
 \le\exp\left(\tfrac12n\log n+O(n)+\tfrac1n\log N\right).         \tag{1}
\]
No assumption that the canonical units generate the full unit group is needed. This is a covering-radius estimate in their explicitly given subgroup.

## 2. Integer evaluations survive unit-factor removal

Write γ=f(α) for the unique f∈Z[T] of degree <n, by the natural-order basis. For j=1,...,n let ℓ_j(T)=P_n(T)/((T+j)P_n'(-j)), the Lagrange polynomials at −1,...,−n. We have exactly
\[
 f(\alpha_i)=\sum_j\ell_j(\alpha_i)f(-j).
\]
For i=j, \(\ell_i(\alpha_i)=\prod_{r\ne i}(1+t_i/(r-i))=1+O(\delta_n\log n)\). For i≠j, \(P_n(\alpha_i)=-c\) and \(|\alpha_i+j|\gg|i-j|\), so \(|\ell_j(\alpha_i)|\ll\delta_n/|i-j|\), using \(\max_j 1/|P_n'(-j)|\ll\delta_n\) (the displayed upper scale δ_n may specifically be chosen as \(2/\min_j |P_n'(-j)|\)). The interpolation matrix thus equals I+B with \(\|B\|_\infty=O(\delta_n\log n)\). By its convergent Neumann inverse,
\[
 \max_j|f(-j)|\le 2H.                                              \tag{2}
\]

Divide f by every factor T+j that it possesses, with full multiplicities, and write remaining nonzero polynomial h∈Z[T]. This corresponds to dividing γ by units, so \(|N(h(\alpha))|=N\). All integers h(-i) are nonzero. Let m≥1 be the number of original nodes where f(-i)≠0; the total factors removed is at least n−m, hence deg h≤m−1. At these m remaining nodes |h(-i)|≤|f(-i)| (all divided integer factors are nonzero integers). At any removed node, interpolate h from the m remaining nodes. If these nodes are arranged in increasing order, the k-th Lagrange denominator is at least (k−1)!(m−k)! in absolute value (distinct integers), each numerator product bounded by n^{m−1}. Summing gives interpolation Lebesgue bound
\[
 \sum_{k=1}^{m}\frac{n^{m-1}}{(k-1)!(m-k)!}
 =\frac{(2n)^{m-1}}{(m-1)!}\le e^{2n}.
\]
This also handles m=1. Therefore the post-removal values are uniformly bounded
\[
 M:=\max_i|h(-i)|\le2He^{2n}.                                      \tag{3}
\]
Importantly removing even many unit factors costs only exp(O(n)), not exp(O(n²)).

## 3. Exact integer norm rounding

Apply the same near-identity interpolation matrix to h, still of degree <n. Its evaluations at actual roots differ from those at the integer nodes by at most \(O(\delta_n\log n)M\) individually. Since h(-i) is a nonzero integer, each relative error is at most this bound. The hypotheses, (1) and (3) show
\[
 \delta_n M=\exp(-\tfrac12n\log n+O(n))
\]
as an upper bound (the extra log N/n in (1) is O(log n)). In particular the total relative error over n factors tends to zero exponentially; the ratios preserve sign and
\[
 \prod_i h(\alpha_i)=\prod_i h(-i)\bigl(1+O(n\delta_n M\log n)\bigr).
\]
The left is an integer of absolute value N, so the right product of integer evaluations has absolute value asymptotic to N and their literal difference has magnitude
\(O(N n\delta_n M\log n)<1\)
for sufficiently large n by \(\log N\le(1/2-\epsilon)n\log n\). Hence **exactly**
\[
 \prod_i h(-i)=N_{E/Q}(h(\alpha)),\qquad \prod_i|h(-i)|=N.            \tag{4}
\]
No approximate prime-factor transfer is used.

## 4. Prime-factor inventory forces contradiction

At least u:=n−Ω(N)≥(1/2+ε)n of the integer evaluations h(-i) equal +1 or −1, since every nonunit absolute value uses at least one prime factor of N in (4). These unit evaluations all have the same sign σ: for any two integer arguments separated by ≥3, an integral polynomial's value difference is divisible by their separation, so opposite signs are impossible. The graph joining two unit indices at distance≥3 is connected when there are ≥6 distinct indices: its endpoints differ by at least 5 and are joined, and every other point is at distance≥3 from at least one endpoint. Thus \(h(T)-\sigma\) is divisible in Z[T] by \(\prod_{i:\,|h(-i)|=1}(T+i)\). Since N>1, there is a nonunit node j, where h(-j)−σ≠0. Hence
\[
 N+1\ge |h(-j)-\sigma|\ge\prod_{i:\,|h(-i)|=1}|i-j|
 \ge \lfloor u/2\rfloor!\,\lceil u/2\rceil!.
\]
The last inequality holds since at most two integer indices occur at each given positive distance from j. The right logarithm is ≥ (1/2+ε)n log n−O(n), whereas the left logarithm ≤(1/2−ε)n log n+O(1). Contradiction, proving the theorem.

## 5. Actual simple exterior prime ideal and class order

Let p>n+1 be any actual prime dividing n!+c with H_n=∑_{k=1}^n 1/k nonzero mod p (the simple canonical branch), of any exact positive depth. Then \(\mathfrak p=(p,\alpha)\) is a maximal ideal of O of norm p, since G_n(0)≡0 modp. Its localization is the unramified degree-one DVR; indeed G_n'(0)=n!H_n is p-unit, so Hensel factorization of O⊗Z_p gives one Z_p component corresponding to this root, relatively prime to all other factors. Thus this prime ideal is invertible in O even if another prime of O over p is nonmaximal as an order localization. One elementary argument is that its localization at \(\mathfrak p\) is generated by p while at every other maximal ideal it is the unit ideal, hence it is locally principal everywhere, hence invertible. Powers satisfy \(|O/\mathfrak p^k|=p^k\) by this same local DVR (or multiplicativity of the norm of invertible ideals).

If \(\mathfrak p^k\) is principal, its generator is in O, since the principal ideal is integral and contains its generator. Its absolute field norm is then p^k by determinant of multiplication on the free rank-n natural order. This is forbidden whenever \(1\le k\le(1/2-\epsilon)n\log n/\log p\), because p>n ensures Ω(p^k)=k≤(1/2−ε)n. In particular the natural-order class order exceeds that cutoff for every actual *simple* owner in the indicated height range. The same argument applies to any invertible integral ideal of rough norm N in the theorem, not only prime powers. This is a genuine class-group restriction derived directly from the original factorial shift. It neither proves a maximal-order class-order bound (the natural order index can be large), nor prevents a large class order, nor excludes arbitrary singleton squares.
