# All fixed-order Gowers norms and local polynomial-phase correlations of actual primitive cofactors

Research note, 2026-12-23. AI-assisted proof, internally cross-checked; not externally refereed. Assumptions and primary exponential-sum inputs as in the [companion digit-normality note](dyadic-actual-cofactor-digit-normality.md).

Fix d=2^s, B>1, H≥1, η∈(0,1), k≥1. Let n=dr for odd prime r; D=p^h be an actual divisor of 2^n+1, with ord_p(2)=2n, p≤r^B and 1≤h≤H. On G=Z/(2n), write c(j)=f(2^j/D), f(x)=1 on the first half of the fractional unit interval and −1 on its second half. Then there exists c_*>0 depending only on the fixed parameters such that
\[
\|c\|_{U^k(G)}\ll r^{-c_*}.
\]
Furthermore for every real polynomial P of degree strictly below k, with arbitrary coefficients even depending on the actual owner and row, and every contiguous interval J of t≥r^η integer indices,
\[
\left|t^{-1}\sum_{j\in J}c(j)e^{2\pi i P(j)}\right|\ll r^{-c_*}.
\]
The same conclusion holds for a word of the actual padded or unpadded cofactor (2^n+1)/D, in any admissible window. It also holds with f representing the centered indicator of any fixed b-bit binary word (and any fixed finite collection of such bounded centered step functions at the different cube vertices), if desired; proof simply replaces each leading-bit sign by a bounded step function of mean zero. The constant may depend on those functions.

## Exceptional lag lemma
Let v=2^k and let H_i be sets of distinct residues modulo 2n, equipped with probability distributions each assigning at most 1/L to any individual element, independently for i=1,...,k. The map z_i=2^{h_i} mod p is injective on each set because ord_p(2)=2n, so each induced distribution on F_p has maximum atom ≤1/L. Let M<p and consider all nonzero integer frequency vectors (a_ω)_{ω∈{0,1}^k} with |a_ω|≤M. Their phase numerator for the cube shifts is
\[
A_{\mathbf a}(\mathbf h)=\sum_\omega a_\omega \prod_{i:\omega_i=1}z_i\pmod p.
\]
It is a nonzero multiaffine polynomial over F_p, since the monomials are distinct and all coefficients have magnitude less than p. The chance it vanishes is ≤k/L. To prove this weighted Schwarz–Zippel form, induct on k: for any variable appearing in the polynomial, the coefficient of that variable is a nonzero multiaffine polynomial in the remaining variables, with probability of vanishing at most (k−1)/L by induction; conditional on nonvanishing, at most one value of that variable is a root, costing ≤1/L. If the polynomial is a nonzero constant there are no roots. Consequently the chance there exists a nonzero small Fourier vector with A=0 is at most
\[
 k(2M+1)^v/L. \tag{1}
\]

## Cube-equidistribution
For every lag tuple outside this exceptional set, consider the v-dimensional points
\[
X_j=\big(\{2^{j+\omega\cdot \mathbf h}/D\}\big)_\omega.
\]
For a small nonzero Fourier vector, the phase has numerator A mod D, a unit because it is nonzero mod p. As before, Bourgain–Chang 2004, Theorem 2.5, gives a normalized exponential sum O(r^{-δ}) over any contiguous J with t≥r^η. This is uniform in the vector, lag tuple, J and D, since D≤r^{BH}, ord_p(2)=2n>r and t≥r^η. The Erdős–Turán–Koksma inequality gives normalized discrepancy O_v(M^{-1}+r^{-δ}(1+log M)^v). The function ∏_ω f(X_{j,ω}) is a linear combination of 2^v indicator boxes with coefficients of absolute value one; its uniform torus integral vanishes (each f has mean zero). Thus for good tuples its normalized average over J is
\[
O_k(M^{-1}+r^{-\delta}(1+\log M)^v).
\]
For bad tuples trivially its magnitude ≤1. Averaging against the independent lag distributions therefore yields
\[
\left|\mathbb E_{\mathbf h}\mathbb E_{j\in J}\prod_{\omega} c(j+\omega\cdot\mathbf h)\right|
 \ll_k M^{-1}+r^{-\delta}(1+\log M)^v+k(2M+1)^v/L. \tag{2}
\]
The same proof with bounded mean-zero step functions uses their finite axis boxes and zero torus integral. In particular, if L≥const·r^{η/2}, choose M=floor(r^σ) with σ<min(1/2,η/(4v)), giving O(r^{-γ}) for some γ>0. This conclusion is also true if each lag distribution is uniform on all residues mod 2n (take L=2n); setting J={0,...,2n−1} yields the standard Gowers U^k power, since c is real and all conjugations irrelevant. The Gowers norm is the nonnegative 2^k-th root of this quantity, proving the first assertion.

## Local polynomial phases
Here is the finite-interval differencing argument, including the boundary errors. Let J have length t≥r^η and let H₀=floor(r^{η/2}), so H₀/t≪r^{-η/2}. For any bounded function F:Z→C with |F|≤1 and shifts a,b uniform independently in {1,...,H₀}, one has
\[
|\mathbb E_{j\in J}F(j)|^2\le
  \mathbb E_{a,b}\mathbb E_{j\in J}(\Delta_{a-b}F)(j)+O(H₀/t),
\]
where \((\Delta_uF)(j)=F(j+u)\overline{F(j)}\); interpret the right-hand average by its real part, as the imaginary part cancels after error terms. Indeed averaging F(j+a) instead of F(j) changes the mean by O(H₀/t) by comparing the two shifted intervals; Cauchy–Schwarz in j then yields the a,b average of F(j+a)\overline{F(j+b)}; changing j to j+b again costs O(H₀/t).

Iterating by Cauchy–Schwarz in previously introduced lag variables yields, with absolute constants depending on k,
\[
|\mathbb E_{j\in J}F(j)|^{2^k}
\ll_k H₀/t+
 \left|\mathbb E_{a_i,b_i\in[H₀]}
     \mathbb E_{j\in J}(\Delta_{a_1-b_1}\cdots\Delta_{a_k-b_k}F)(j)\right|. \tag{3}
\]
For detail, at each stage if the right-hand average is A_m, its square modulus is at most the expectation over the existing shifts of the squared modulus of the inner mean by Cauchy–Schwarz. Apply the one-step bound to its bounded function of j; this produces Re A_{m+1}+O(H₀/t)≤|A_{m+1}|+O(H₀/t). Squaring accumulated errors preserves O_k(H₀/t) since all averages have absolute value ≤1. This proves (3) by induction, without assuming periodicity of F.

Use F(j)=c(j)e^{2π i P(j)} with degree P<k; the k-fold phase difference is identically zero. The remaining product is the cube product in (2) since c real. Each lag a_i−b_i has maximum atom 1/H₀; its support is fewer than 2H₀ distinct classes mod 2n for sufficiently large r. They are independent across i, so (2) applies with L=H₀. Both terms on the right of (3) are O(r^{-γ'}) for fixed γ'>0. Taking the 2^k-th root proves the local polynomial-phase estimate. The cofactor differs from the first n reciprocal bits only at the last bit, hence normalized weighted average changes by at most 2/t, absorbed.

For example, actual cofactor digits cannot correlate substantially with any linear chirp, quadratic chirp or any fixed-degree polynomial-phase trend on a macroscopic or polynomial-length local window, uniformly over polynomial-height primitive prime-square owners. This is a genuine actual-owner complexity condition, but it does not exclude arbitrary owners having these necessary pseudorandom digits; no fixed-shift squarefreeness conclusion follows.
