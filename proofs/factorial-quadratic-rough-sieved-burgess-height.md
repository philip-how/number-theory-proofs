# Rough-sieved classical Burgess refinement for quadratic moving factorial equations

31 December 2026. Companion to the [reciprocal-bad-prime quadratic theorem](factorial-quadratic-cofactor-moving-exclusion-burgess.md) and the [odd rough-sieved Hecke cutoff](factorial-odd-power-rough-sieved-hecke-cutoff.md). The same elementary level-controlled rough sieve raises the allowed height of V to a small fixed fraction of n log n while retaining the sharper classical rational Burgess exponent.

Fix \(0<A<4\sqrt e\). There exists \(\delta_A>0\) such that, for all sufficiently large n,
\[
 Z²=U n!+V,\quad U\ge1,\quad V\ne0,\quad U,Z,V\in\mathbf Z,\qquad
 \log|V|\le\delta_A n\log n,\qquad
 Q=|\operatorname{disc}\mathbf Q(\sqrt D)|\le n^A
\]
for signed squarefree D given by \(V=Dw²\) (set Q=1 for D=1) implies D=1. Thus V is a positive square whenever \(\log|V|=o(n\log n)\) with the stated conductor bound. U is arbitrary.

**Proof.** Suppose D≠1, χ primitive nontrivial quadratic character modulo Q. For odd q≤n not in bad set \(v_q(n!)\le v_q(V)\), complete valuation removal as in previous quadratic theorem gives χ(q)=1. The exact budget \(\sum_{\rm bad}\log q/q\le2\log|V|/n\le2\delta_A\log n\) still holds. Now set base F=Q (field degree d=1) in Sections 1–2 of the preceding rough-sieved odd-power note, with \(\Phi=\chi\) whose values are 1,−1,0, so need a proportion above 1/2 rather than 1/\ell. Take fixed \(\max(1,A/4)<t<\sqrt e\), H=n^t. Choose small \(\eta_0\in(0,t-1)\), small τ, k0 large, and Y=n^{\varepsilon_s}, D_s=n^\eta exactly by the block Bonferroni construction there. Choose \(\eta<\eta_0/2\) so small that \(\eta<t-A/4\), and later take an integer r large enough that
\[
 \eta+\frac{A(r+1)}{4r}<t.
\]
All ideal-counting steps specialize verbatim to ordinary integers: base count \(M+O(1)\), rough count \(gM(1+O(\tau))+O((1+\log\log n)D_s)\); g is rational prime Mertens product \(\asymp1/\log Y\). The elementary moderate/tail prime union bound discards at most \(gH(\log t+O(\eta_0+\tau)+o_n(1))\) rough integers with some prime factor >n, with \(\log t<1/2\). Every surviving bad prime exceeds Y, so their reciprocal sum is \(\le 2\delta_A/\varepsilon_s\); rough multiples have the same count bound and total error \(O(nD_s(1+\log\log n))=o(gH)\) since \(\eta<t-1\). Prime 2 is already deleted by roughness. Taking δ small enough after Y's fixed exponent choice leaves more than 1/2+fixed positive margin of rough integers with χ=1. Thus the sum of χ over rough integers ≤H is ≫gH. The same smooth cutoff \(W_0\) and upper/lower weight gap estimate imply
\[
 \Re\sum_{m\ge1}\chi(m)\Lambda^+(m) W_0(m/H)\gg gH.
\]
Here \(\Lambda^+(m)=\sum_{b|m}\lambda_b^+\), with |λ_b^+|≤1 and b≤D_s.

Expand the sum over b, writing m=bk. For each b the inner weighted sum is bounded by classical Burgess via partial summation:
\[
 \left|\sum_k\chi(k) W_0(k/(H/b))\right|\ll (H/b)^{1-1/r}Q^{(r+1)/(4r^2)+\epsilon}.
\]
For fundamental discriminant with factor 8, split into residue classes mod8 and reduce each to a translated interval with odd squarefree conductor via inversion of 8 (and bounded conductors handled by periodicity); arbitrary fixed r applies. Prefix sums over lengths beyond a period reduce to their remainder, so this bound also holds when H/b>Q. Total is
\[
 \ll H^{1-1/r}Q^{(r+1)/(4r^2)+\epsilon}\sum_{b\le D_s}b^{-1+1/r}
 \ll H^{1-1/r}n^{A(r+1)/(4r^2)+A\epsilon}D_s^{1/r}
 =O(H n^{-\rho})=o(gH)
\]
for some \(\rho>0\), by displayed choice of r,η and small fixed ε. Contradiction, proving theorem.

For actual square-owner cofactor \(J=aY²+bY+d_0\), \(a\ge1\), use \(V=4ac+(b²-4ad_0)p²\) from completing square. All prior quadratic consequences survive at this larger V height: in particular V<0 is impossible under the small signed-core conductor bound; if \(\Delta=b²-4ad_0=s²>0\) and \(4a|c|<2sp-1\), V lies between adjacent squares and is impossible. No restriction on arbitrary total U beyond positivity; actual coefficient log heights o(n log n) suffice for V's height, not for its residual class. No arbitrary singleton statement.

All combinatorial and count estimates are elementary specializations of the preceding rough-sieved proof; no Hecke L-function subconvex theorem needed in this quadratic variant.
