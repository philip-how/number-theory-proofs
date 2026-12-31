# Fixed polynomial anchor covers with arbitrary two-sided moment amplification

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.*

An explicit fixed-polynomial extension of [the signed uncovered source mass theorem](anchor-mixed-cover-signed-uncovered-source-mass.md). The prior cross-row cofactor logarithm note already remarked that higher moment cancellation can improve the two-sided gap at exponential coefficient cost; here the actual anchor layer cover, first surviving moments, and local divisibility are made precise. This is a weighted mass bound, not a greater unweighted source count or a squarefree-infinitude theorem.

Use the actual odd signed dyadic anchor setup G=2^L, R(t)=(2^{r+Lt}+c)/A, u=c/2^r, with all anchor depths frozen as in the companion. Take a fixed nonzero integer polynomial P(X)=Σ_{j=0}^D e_j X^j with P(1)=P'(1)=0. Define the positive rational product U(t)=∏_{j=0}^D R(t+j)^{e_j}=N/D_1 in lowest terms. The integer coefficients can have any signs; the letter D_1 distinguishes its denominator from the polynomial degree.

Let j_+ be the first positive integer ν with P(G^ν)≠0, and j_- the first positive integer ν with P(G^{-ν})≠0. They are finite because the evaluation points are distinct and P is nonzero.

The real log expansion used in the mass theorem, with the affine term annihilated by P(1)=P'(1)=0, gives
\[
 \log U(t)=\sum_{\nu\ge1}\frac{(-1)^{\nu-1}u^\nu G^{-\nu t}}{\nu}P(G^{-\nu})
 \sim \frac{(-1)^{j_--1}u^{j_-}P(G^{-j_-})}{j_-}G^{-j_-t}.
\tag{1}
\]
The first nonzero term dominates because |P(G^{-ν})|≤Σ|e_j| for all ν≥1, and P is fixed as t grows. In particular U(t)≠1 for all sufficiently large t, and |N−D_1|≤O_P(G^{-j_-t}) min(N,D_1), allowing constants to depend on the fixed anchor and c also.

At the base prime 2, write R(t)=(c/A)(1+(2^r/c)G^t); the constant cancels by P(1)=0. For r+Lt≥2 the corresponding principal 2-adic log series is
\[
 \log_2^{\rm pad} U(t)=
 \sum_{\nu\ge1}\frac{(-1)^{\nu-1}(2^r/c)^\nu G^{\nu t}}{\nu}P(G^\nu).
\]
The first nonzero term ν=j_+ has valuation
\[
 B_2(t)=j_+(r+Lt)-v_2(j_+)+v_2(P(G^{j_+})).
\tag{2}
\]
All ν>j_+ terms have valuation at least ν(r+Lt)−v_2(ν), since P(G^ν) is an integer. Uniformly over these ν, the difference from (2) tends to positive infinity as t grows with fixed P: for example v_2(ν)≤ν, and (ν−j_+)(r+Lt)−ν≥r+Lt−1−j_+. This also justifies convergence of the valuation comparison. The first nonzero term therefore dominates, so v_2(U−1)=B_2(t) exactly for sufficiently large t. Here U is in 1+4 Z_2 and the logarithm preserves its valuation.

It follows using the nonzero integer N−D_1 that
\[
 \boxed{\min(\log N,\log D_1)\ge(j_++j_-)t\log G-O_P(1).}
\tag{3}
\]
This generalizes the ordinary mixed-difference coefficient two from its single first real and 2-adic moments.

## Actual period covers with prescribed extra moment roots

For positive cover increments H_1,…,H_{d_0}, d_0≥2, and fixed r_+,r_-≥0, choose the explicit integer polynomial
\[
 P(X)=\prod_{i=1}^{d_0}(X^{H_i}-1)
 \prod_{\nu=1}^{r_+}(X-G^\nu)
 \prod_{\nu=1}^{r_-}(G^\nu X-1).
\tag{4}
\]
Then j_+=r_++1 and j_-=r_-+1, exactly. The first product ensures both roots at 1 and that any actual layer indicator of period e dividing one H_i is annihilated by P(E). Consequently the reduced N,D_1 in (3) consist entirely of signed net contributions of actually occurring uncovered layers, with exponent of q given by Σ_{j} e_j v_q(R(t+j)). This is the same finite factorization argument as in the mixed-cover theorem and uses no idealized bank.

One can retain extra odd-anchor divisibility alongside (3). Fix an odd anchor prime p|A and put V_p=v_p(G−1), I_p=v_p(A), h_p=V_p−I_p≥1. Let m=r_++r_- and d=d_0+m. The factors added after the cover product, as operators on the parameter index, are p-adic units times Δ_1+λ, for constants λ of valuation at least V_p: use E−G^ν=Δ_1+(1−G^ν) and G^νE−1=G^ν(Δ_1+1−G^{-ν}). The exact all-order mixed-difference theorem therefore gives
\[
 v_p(P(E)f_p(t))\ge
 d h_p+\sum_i v_p(H_i)+
 \min_{0\le j\le m}\{v_p((d_0+j-1)!)+(m-j)I_p\},
\tag{5}
\]
because in each expanded term j additional first differences are applied and m−j constants contribute at least V_p each. This is a lower bound only; no noncancellation among these odd-anchor terms is claimed. Since U is a principal p unit and P(E)f_p=log_p(U^{p-1}), (5) also bounds v_p(N−D_1) below. Its right side may be summed over all chosen anchor primes, weighted by log p, in addition to the exact 2-adic valuation and the arch bound giving (3).

Thus fixed polynomial cover (4) forces both signed **net weighted** uncovered layer masses at least
\[
 (r_++r_-+2)t\log G+\sum_{p\mid A}\bigl(\text{right side of (5)}\bigr)\log p-O_P(1).
\tag{6}
\]
There is a necessary coefficient caveat. For an integer polynomial with roots G^1,…,G^{r_+}, remove any factor X^v; the resulting nonzero constant term must be divisible by G^{r_+(r_++1)/2}, because the product of the monic integral linear factors divides the polynomial in Z[X]. Similarly roots G^{-1},…,G^{-r_-} force its leading coefficient divisible by G^{r_-(r_-+1)/2}, by Gauss's lemma for the primitive factors G^ν X−1. Thus the signed coefficient magnitudes necessarily grow fast with the moment orders. Estimate (6) is genuinely a weighted signed mass amplification, not an improvement of unweighted bank capacity by an arbitrary constant. No unrestricted square-owner or all-good contradiction follows.