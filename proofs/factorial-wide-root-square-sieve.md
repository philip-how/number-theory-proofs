# Near-quadratic density-one windows for factorial prime-power divisors

Fix m≥3, a,b positive coprime integers and c≠0 fixed. For every ε>0, there are O_{m,a,b,c,ε}(X^(1−ε/2) (log X)^3) rows n∈[X,2X] admitting an actual p^(m−1)|n!+c with |p−(a n!/b)^(1/m)|≤n^(2−ε) (take 0<ε<2; smaller widths follow). More sharply, the band of width n²/(log n)^(6+η) for every η>0 is empty of such witnesses on natural-density-one rows. In particular m=3 bounds isolated actual p² contacts. The composite-modulus argument below improves the logarithmic width further. This requires neither checked abc nor checked ERH, handles all fixed rational cube scales and shifts, is not pointwise, and does not control arbitrary prime heights.

Normalize as in the companion note: Q=(n!+c)/p^(m−1)∈Z, B=aQ−bp, x=bp, C0=a b^(m−1)c; then P_B(x)=x^m+B x^(m−1)−C0=a b^(m−1)n!, and |B|≪1+width. On a dyad write |B|≤Y, with Y comparable to the width.

For each prime ℓ≤X unramified for the *fixed constants* (exclude ℓ|C0(m−1)), the polynomial must have a root u mod ℓ. The root cannot be zero; therefore B is in the image of f(u)=C0/u^(m−1)−u on F_ℓ*. The image has size at most (1−1/m)ℓ+O_m(√ℓ), uniformly in ℓ. Indeed put v=w u for an ordered collision f(u)=f(v), u≠v. Then w≠0,1, and
 u^m=−C0(1+w+...+w^(m−2))/w^(m−1).
The numerator geometric sum has simple zeros over the algebraic closure distinct from 0,1 once ℓ∤(m−1), so the rational expression is not a dth power for any d>1. Write d=gcd(m,ℓ−1). Multiplicative-character orthogonality and the standard Weil bound for a non-power bounded-degree rational function give ℓ/d+O_m(√ℓ) admissible w (for d=1 this is immediate; omit finitely many poles/zeros). Each gives exactly d possible u, so the count of ordered off-diagonal collisions is ℓ+O_m(√ℓ). If a value has fibre size j≤m, then j(j−1)≤m(j−1), and summing gives the claimed missing fraction. In the cubic case an alternative elementary reduction to one quadratic Weil bound uses t=uv and u+v=−t²/C0, so the distinct pairs correspond to nonzero square discriminants t⁴/C0²−4t.

Apply the ordinary additive large sieve to the set S of all integers |B|≤Y obeying these image restrictions at primes ℓ≤Q0=min(X,√Y). For sufficiently large ℓ, the fraction omitted is bounded below in terms of m. If A_ℓ(a)=Σ_(B∈S)e(aB/ℓ), Parseval plus Cauchy–Schwarz over occupied residues gives Σ_(a=1)^(ℓ−1)|A_ℓ(a)|²≫_m |S|². The reduced fractions a/ℓ for primes ℓ≤Q0 are separated by ≥Q0^(−2). Hence π(Q0)|S|²≪_m(Y+Q0²)|S|, and |S|≪√Y log(2Y) when √Y≤X. This counts all candidate coefficients, even if each chooses its own root at each prime.

Uniformly for |B|≤X^O(1), each B accounts for O_m((log X)^2) distinct rows in a dyad. This is the root-label argument from [fixed polynomial-factorial count](../source/factorial-polylog-bound.tex) with uniformity checked as follows. For separable P_B, its monic roots in Qbar_ℓ are integral. Subtract C_ℓ=O_m(v_ℓ(Disc P_B)) from v_ℓ(N!) in a short interval [N,N+H]. The total weighted loss Σ C_ℓ logℓ is O_m(log|Disc P_B|)=O(log X), since the discriminant is polynomial in B; the largest root distance bound follows from all discriminant summands being nonnegative. Assign each integer x to a nearest root label; equal labels give p-adic agreement at the subtracted depth. In the averaged pair comparison the baseline is (log N!−O(log X))/m, and retaining a largest class at the fixed prime 2 gains ≫N, while losing at most a factor m in row count. Distinct x's have log difference ≤log((N+H)!)/m+O(log X) by their near-root heights. For H≤c_m N/log N this gain forces only O(log N) rows, hence O(log² X) over a dyad. Repeated P_B occurs only for finitely many fixed B (there may be two in even degree), with at least two distinct roots; the cited fixed-polynomial proof applies unchanged.

Combine the bounds to get O(√Y log³ X) rows. This is O(X^(1−ε/2)log³X) at polynomial width, and O(X/(log X)^(η/2)) at the stated wider logarithmic width. Summing dyadic errors yields natural density one. This sieve looks only at a necessary first-digit condition on the *new quotient coefficient B* created by the actual high-power divisibility, not at reuse of a prime between two factorial rows. It therefore genuinely bounds all singleton witnesses in the displayed moving bands.



## Uniform root-label count in detail

For a separable member \(P_B\) of the family and a prime \(\ell\), normalize the valuation on a splitting field by \(v_\ell(\ell)=1\). Since the roots are integral, an integer \(x\) assigned to a closest root \(\alpha\) has all other root valuations bounded by the corresponding \(v_\ell(\alpha-\beta)\), by the ultrametric inequality and maximality. Thus the assigned depth is at least
\[
 v_\ell(P_B(x))-v_\ell(\operatorname{Disc}P_B).
\]
The total weighted depth lost after summing over primes is \(O(\log X)\) uniformly for polynomially bounded \(B\). Work in an interval \([N,N+H]\) in the given dyad and put \(w_\ell=(v_\ell(N!)-v_\ell(\operatorname{Disc}P_B))_+\log\ell\), \(W=\sum w_\ell\). Equal labels for a pair of rows contribute at least \(w_\ell\) to the logarithm of their integer difference. Keep a largest class at 2, retaining at least a \(1/m\) fraction of the rows. If \(J\) rows remain, Cauchy–Schwarz on the sizes of the other label classes gives
\[
 \sum_{i<j}\log|x_i-x_j|
 \ge \tfrac12(W/m)J^2-\tfrac12WJ+\tfrac12(1-1/m)w_2 J^2.
\]
The \(x_i\) are distinct since \(P_B(x_i)=ab^{m-1}n_i!\), and the window bounds give \(\log|x_i-x_j|\le\log((N+H)!)/m+O(1)\). Here \(w_2\asymp N\), \(W=\log N!+O(\log X)\). With \(H\) a sufficiently small fixed multiple of \(N/\log N\), the term from the retained class exceeds the growth of the factorial across the window. Comparing the two inequalities yields \(J=O(\log X)\). Summing \(O(\log X)\) windows gives the stated uniform \(O(\log^2X)\) count.

## Composite-modulus improvement

Put \(\gamma=1/(m-1)\). In fact the number of candidate coefficients is
\[
  |S|\ll \sqrt Y(\log(2Y))^{1-\gamma},\qquad
  \sqrt Y\le X,
\]
so the full row bound is \(O(\sqrt Y(\log X)^{3-\gamma})\) for widths polynomial in \(X\). Consequently for every \(\eta>0\) the width \(n^2/(\log n)^{6-2\gamma+\eta}\) is admissible on a natural-density-one set. In the cubic case the denominator is \((\log n)^{5+\eta}\).

To see this without an asymptotic mean-value theorem for multiplicative functions, let \(\omega_\ell\) be the omitted fraction of residues. The collision estimate above gives \(\omega_\ell/(1-\omega_\ell)\ge\gamma-O_m(\ell^{-1/2})\), unless the allowed set is empty, in which case there is nothing to prove. Choose weights \(w_\ell=\gamma+O_m(\ell^{-1/2})\), \(0<w_\ell\le\omega_\ell/(1-\omega_\ell)\), and omit finitely many small primes. Use a mean-zero function \(g_\ell\) on residues modulo \(\ell\), equal to \(w_\ell\) on allowed residues and to \(-w_\ell(1-\omega_\ell)/\omega_\ell\) on omitted residues. Its normalized squared norm is at most \(w_\ell\). For squarefree \(q\) made of these primes set \(g_q=\prod_{\ell\mid q}g_\ell\) and \(w_q=\prod_{\ell\mid q}w_\ell\). The Fourier expansion modulo \(q\) has only primitive frequencies and squared coefficient sum at most \(w_q\), by CRT. Also \(g_q(B)=w_q\) on \(S\). With \(G=\sum_{q\le Q}w_q\), Cauchy–Schwarz and the additive large sieve over all those reduced fractions give
\[
 G^2|S|^2 \le G\,(O(Y+Q^2))|S|,
\]
including the constant term \(q=1\).

For the lower bound on \(G\), restrict to \(q=\ell r\) with \(r\le Q^{1/4}\) supported on primes up to \(Q^{1/100}\) and \(Q/(2r)\le\ell\le Q/r\). This representation is unique. PNT and \(w_\ell\gg_m1\) there give \(G\gg (Q/\log Q)\sum_r w_r/r\). Before truncating \(r\), the latter sum is the product of \(1+w_\ell/\ell\) over primes up to \(Q^{1/100}\), of order \((\log Q)^\gamma\) by Mertens. In this weighted product measure the mean \(\log r\) is
\[
 \sum_{\ell\le Q^{1/100}}\frac{w_\ell\log\ell}{\ell+w_\ell}
 =(\gamma/100+o(1))\log Q .
\]
Markov therefore retains a fixed fraction of the product at \(r\le Q^{1/4}\). Thus \(G\gg Q(\log Q)^{\gamma-1}\), and \(Q=\sqrt Y\) proves the coefficient bound.

These are wider windows about specified rational scales. They do not cover arbitrary prime heights and do not resolve the fixed-shift squarefree-infinitude problem.
