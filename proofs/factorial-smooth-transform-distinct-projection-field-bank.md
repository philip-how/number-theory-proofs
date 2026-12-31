# Distinct actual quadratic projection fields forced by smooth-summand power transforms

10:30 pass. This is an unconditional actual-field bank theorem, not a proof against existence of the original owner. Let c fixed nonzero integer, F=n!/|c|, s=sign(c), and p>n an actual prime square divisor of F+s. Fix \(1<C<9\sqrt{\mathrm e}/4\), and suppose p≤n^C. Let δ>0 and 0<d<p be from the independently audited smooth-summand theorem: A=p²−d² is n^(1−δ)-smooth, and all \(A^m|F\) with full prime support remaining for 1≤m≤M=floor(n^(δ/2)). We may shrink δ to ensure δ<1 and the stipulated valuation margins \(m v_q(A)=o(n^\delta)\). Include m=0. Put
\[
 F_m=(d^2/A)^m F,\quad s_m=(-1)^m s,\quad x=p^2,\quad
 y_m=(F_m+s_m)/p^2.
\]
These are actual positive integers with xy_m=F_m+s_m, x fixed, and each F_m divisible by all primes≤n. Define for each σ=±1
\[
 \lambda_{m,\sigma}=
 \frac{y_m+\sigma x+\sqrt{(y_m+\sigma x)^2-4\sigma s_m}}2 .
\]
For all sufficiently large n, these \(2(M+1)\) real quadratic fields \(\mathbf Q(\lambda_{m,\sigma})\) are **pairwise distinct**. Consequently their compositum has degree at least 2M+3 (indeed degree a power of 2 with at least 2(M+1) distinct quadratic subfields), so their squareclasses have rank at least \(\lceil\log_2(2M+3)\rceil\). This concerns actual projection fields, not merely the cofactor kernels. No upper bound on the compositum or contradiction with a square owner is obtained.

## Uniform log/regulator estimates

The smooth-summand proof guarantees F_m integral, y_m integral. Since |log(d²/A)|≤2log p (d²,A positive ≤p²), we have
\[
 \log F_m=\log F+O(M\log p)=(1+o(1))n\log n
\]
uniformly (M≤n^(δ/2), δ<1). In particular y_m≫p², all traces large positive, and discriminants are nonsquares: L²−4 or L²+4 lies strictly between adjacent squares for large integer L. All λ positive >1, roots of monic integral quadratics of norm ±1, and
\[
 \log\lambda_{m,\sigma}=\log F_m-2\log p+o(1)
                         =\log F-2\log p+m\log(d²/A)+o(1)
\]
uniformly, by y_m huge and λ/L=1+O(L^-2). Moreover
\[
 v_2(F_m)=v_2(F)+m(2v_2(d)-v_2(A))\ge v_2(F)-O(M\log p)\gg n.
\]
No fixed factorial source required for Bugeaud–Laurent bound: the prior unit argument used only v₂(F_m)≫n, \(\log\lambda_{m,\sigma}\ll n\log n\), and norm identity \(N(\lambda_{m,\sigma}-\sigma p²)=-\sigma F_m\). These hold uniformly for every transformed source, including m=0. In the relevant local quadratic completion take v₂≥v₂F_m/2 branch; then v₂(λ²−p⁴)≫n, with λ=ε^k. Bugeaud–Laurent applied to ε and p (multiplicatively independent by norms) exactly as previous proof yields uniformly
\[
 k_{m,\sigma}\ll_C \log p\log n(\log\log n)^2,\qquad
 R_{m,\sigma}=\log\varepsilon_{m,\sigma}\gg_C
 \frac{n}{\log p(\log\log n)^2}.
\]
Thus the regulator is at least \(\gg_C n/(\log n(\log\log n)^2)\) on the polynomial-height range. On the other hand total log spread of the entire bank is at most \(2M\log p+o(1)\), which is o of this common regulator lower bound, uniformly.

## Units genuinely distinct

For fixed m the two traces differ by 2x; their norms are opposite, so units cannot coincide. For m≠r, since \(d²/A\ne1\) (p²=2d² impossible), the positive sequence F_m is strictly monotone. Quantitatively if ratio t=d²/A>1, each adjacent difference F_{j+1}−F_j=F_j(t−1)≥min F_j/p², since |d²−A|≥1. If t<1, analogously F_j−F_{j+1}=F_j(1−t)≥min F_j/p². The same lower bound holds for any different indices by telescoping monotonicity. Therefore
\[
 |y_m-y_r|\ge (\min_jF_j/p²-2)/p²\gg p².
\]
None of their traces y_m±x can coincide across indices. Since equal λ implies identical minimal polynomial (all degree2), no two units coincide. If two belonged to the same real quadratic field, each positive >1 unit would be an integer power of its common full fundamental unit; distinctness forces their logarithms to differ by at least the field's regulator. But their uniform log spread is o of its lower bound, contradiction. Hence all fields distinct as claimed.

The method applies to any bank of smooth-source transforms with common p and trace log spread o(n/[log p(loglog n)^2]), high v₂, and distinct units. Here smooth-summand theorem supplies the bank on every actual owner, including polynomial heights beyond the former n² limit.