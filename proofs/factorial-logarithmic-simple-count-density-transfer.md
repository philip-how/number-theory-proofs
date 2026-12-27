# Quantitative logarithmic simple-factor-count transfer via harmonic denominator bins

*AI-assisted proof note, 27 December 2026.* Actual fixed unit factorial shifts, no lower floor on valuation-one prime sizes, no ABC. Gives density-one transfer among a broad explicit input profile; it does not show squarefree outputs.

Fix s=±1. For odd n>=3 put S_n=n!+s, H=H_n-w_s (w_s=0 plus/1 minus), R_n=product_{p^e||S_n,e>=2}p^e (full repeated-prime-power part), t_n=#distinct valuation-one primes. Let alpha,epsilon be fixed with 1/2<alpha<1 and 0<epsilon<1-alpha, and M=X^alpha. Consider actual odd inputs X<=n<=2X satisfying

    log R_n <= C M  (fixed C),       t_n <= (1-alpha-epsilon) log_3 X.

Then all but O_{alpha,epsilon,C}(X^(2-2alpha) log X) of these inputs admit an actual valuation-one prime q of S_n, q>exp(M), whose signed endpoint or reflected companion is exact-once. In particular the exceptional count is o(X). The transferred prime is exponentially large on the input scale and is asymptotically equal to the output index q-1/q-2 or q-1-n.

This covers genuine singleton depth-two owners with p_n<=exp(CM/2), including all polynomial-size owners. For polynomial repeated parts one may take alpha=1/2+epsilon_0/2, epsilon=epsilon_0/2, giving t_n<=(1/2-epsilon_0)log_3 X and exceptional count O(X^(1-epsilon_0)log X) for fixed 0<epsilon_0<1/2. Compared with prior per-input transfer at O(loglog n) simple primes, this density result admits O(log n) simple primes.

## 1. Suffix with squared-residual margin

Write q_1<...<q_t for simple factors of this input, and C_rep=product_{p^e||S,e>=2}p^max(e-v_p(H),0), so C_rep<=R. There exists j with

    log q_j > 2(log C_rep + sum_{i<j}log q_i) + M.       (1)

Indeed if no such j, partial sums of log q_i satisfy the recurrence A_j<=3A_(j-1)+2log C_rep+M, A_0=0, giving

    log(S/R)=A_t <= (3^t−1)(log C_rep+M/2)
             = O_C(X^(1-epsilon)),

contradicting log(S/R)~n log n by Stirling and log R=O(X^alpha)=o(X log X). In particular t>=1. Choose any violating suffix G={q_j,...,q_t}. All its q exceed exp(M).

If at least one q∈G has a companion which is not square, ordinary reflection or endpoint gives the desired exact-one output. Otherwise they are all double-square. The [exact denominator compression identity](factorial-reflected-double-square-harmonic-gap.md#exact-harmonic-denominator-compression-strengthened-27-dec-2026) gives B_n=n!H/S_n−sum_{q∈G}1/q of exact denominator C_n<=C_rep prod_{i<j}q_i, and

    H−B_n=sum_{q∈G}1/q + sH/S_n,
    |H−B_n|<=E_n=(t+|H|)/q_j
                 << log X * exp(-M) * C_n^(-2).         (2)

The last bound follows from (1), H=O(log X), t=O(log X), and denominator bound. This is independent of how the suffix was chosen.

## 2. Nonzero harmonic gap bounds the denominator range

As every prime factor of C_n is >n, C_n is odd. H has negative 2-adic valuation (subtracting integer w_s does not remove the unique largest power-of-two reciprocal denominator), so H−B_n is nonzero. Write L_n=lcm(1,...,n). The nonzero difference denominator divides L_n C_n, whence 1/(L_n C_n)<=E_n. Combining (2),

    C_n << L_n log X exp(-M),    log C_n=O(X),

because log L_n=O(n). Thus every input whose chosen suffix is all-double-square has an effective denominator C_n whose log is in [0,C_1 X], for an absolute constant C_1.

## 3. Binning and spacing of the exceptional rows

Partition [0,C_1X] into intervals width M/4. There are O(X/M+1) bins; place each all-double-square input in the bin containing log C_n. If two distinct odd inputs n<m are in the same bin, then C_n/C_m and C_m/C_n are at most exp(M/4), and from (2)

    lcm(C_n,C_m)(E_n+E_m)
      <= C_n C_m(E_n+E_m)
      << log X * exp(-3M/4).

For any two odd inputs the true harmonic-tail denominator D_{n,m}=den(H_m−H_n) has negative 2-adic valuation of the tail itself (i.e. D_{n,m} is even), while difference of approximants has odd denominator. Consequently

    1 <= D_{n,m} lcm(C_n,C_m)(E_n+E_m).

If m−n<=J=floor(M/(4 log(2X))), then D_{n,m} divides the product of integers n+1,...,m, so D<=exp(M/4), giving 1<<log X exp(-M/2)=o(1), impossible. Each bin hence has at most O(X/J+1) rows. Summing over bins gives O((X/M+1)(X log X/M+1))=O(X² log X/M²), the asserted O(X^(2-2alpha)log X)=o(X).

This proof does NOT condition the output factorization, nor require every simple prime at an input to be large. It selects a high suffix separately at each actual row. Exact denominator range and binning permit a much smaller margin than the earlier single-row exp(n) harmonic denominator bound.

## 4. Quantitative distinct outputs

If eta X (eta>0 fixed) odd inputs in arbitrarily large dyads meet the profile, then (eta-o(1))X inputs deliver actual exact-once companion primes q>exp(M). Distinct output contacts (m,q) from reflected companions have unique inputs. For a fixed endpoint m, q is determined; successive inputs n<n' both ordinary at q imply q divides prod_{j=n+1}^{n'}j−1, so q<(2X)^(n'−n) and gaps exceed M/log(2X). Thus each fixed endpoint contact can arise from at most O(X log X/M+1) inputs, giving >>eta M/log X distinct actual exact-once output contacts overall. A fixed reflected output m corresponds to primes in the length-X interval [m+X+1,m+2X+1], hence O(X/log X) by Brun–Titchmarsh, so the number of distinct output rows is >>eta log X; if each output has at most K simple factors, improve to >>eta M/(K log X) rows. Every transferred q/output→1 uniformly.

No conclusion about generic unrestricted singleton owners follows unless the stated input repeated-mass and simple-count profile actually holds on many rows. Squarefree infinitude remains open.
