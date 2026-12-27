# An exact 9/2 spectral filter for depth-sensitive native ideal-class obstructions

*AI-assisted partial proof, 27 December 2026. This is a quantitative refinement of the [actual native Galois-orbit class-relation theorem](fermat-native-class-orbit-relations.md). It uses a finite, exact rational interval certificate, not a sampled maximum or a numerical asymptotic. It does not exclude unrestricted isolated prime-square owners.*

## 1. An integral cyclotomic filter

For the following fixed positive integer weights, with unlisted weights zero,

| j | w_j | j | w_j |
|---:|---:|---:|---:|
| 2 | 208 | 11 | 24 |
| 3 | 147 | 13 | 15 |
| 4 | 66 | 16 | 5 |
| 5 | 85 | 17 | 5 |
| 6 | 8 | 18 | 3 |
| 7 | 52 | 19 | 3 |
| 8 | 13 | 20 | 1 |
| 9 | 14 | | |
| 10 | 1 | | |

we have the exact inequality, on the entire complex unit circle,

    |2z-1|^2000 ∏_j |Φ_j(z)|^(2w_j) ≤ (9/2)^1000.        (1)

Here Φ_j is the ordinary monic cyclotomic polynomial. The associated [standalone integer checker](../checks/cyclotomic-filter-exact-check.py) proves (1) by 4,000 closed rational intervals and verifies the polynomial identities it uses. It needs only Python's standard library. The numerical search used to select the weights is immaterial to the validity of the certificate.

To explain the certificate, put x=(z+z^(-1))/2∈[-1,1]. Then |2z-1|²=5-4x and |Φ_2(z)|²=2+2x. For j≥3 in the table, let d_j=φ(j)/2 and P_j(x)=z^(-d_j)Φ_j(z), a real integral polynomial in x. Since Φ_j is reciprocal of even degree, this is a polynomial identity: pair opposite Laurent coefficients and use z^k+z^(-k)=2T_k(x), where T_k is the Chebyshev polynomial. In particular |Φ_j(z)|²=P_j(x)². Explicit coefficient arrays are in the checker.

For each closed interval [l/D,(l+1)/D], D=2000 and -D≤l<D, compute an integer upper bound v_j for D^(d_j)|P_j(x)| by rational interval Horner evaluation. Start with the exact leading coefficient and denominator 1. At each Horner step, multiply the prior lower and upper numerators by the two endpoints' numerators in all four ways, take the minimum and maximum, multiply the denominator by D, and add the next coefficient times that denominator to both bounds. Induction proves containment, including any sign change or root inside the interval. The final upper bound on the absolute value is the larger absolute endpoint. Thus the left of (1) is at most

    N(l)/D^E,
    N(l)=(5D-4l)^1000 (2D+2(l+1))^w_2 ∏_{j≥3} v_j^(2w_j),
    E=1000+w_2+Σ_{j≥3}2 d_j w_j=3062.

All 4,000 comparisons 2^1000 N(l)≤9^1000 D^E hold by exact integer arithmetic. The checker also reconstructs Φ_j by monic division of z^j-1 by the Φ_d for proper divisors d of j, and checks the polynomial identity

    2^d_j z^d_j P_j((z+z^(-1))/2)=2^d_j Φ_j(z)

coefficient by coefficient using the binomial theorem. Hence the arrays are independently tied to the intended cyclotomic polynomials. There is no unverified critical-point approximation.

For k≥1 define the integer polynomial

    H_k(X)=∏_j Φ_j(X)^ceil(w_j k/1000).

Write c_j for the sum of absolute values of the coefficients of Φ_j, and B=∏_j c_j, over the 16 listed indices. Then |Φ_j(z)|≤c_j for |z|=1. Taking the k/1000 power of (1) and bounding each additional fractional exponent from rounding by its c_j bound gives

    max_|z|=1 |(2z-1)^k H_k(z)|² ≤ B² (9/2)^k.             (2)

At a zero of one of the factors, the desired inequality holds directly; all weights are positive, so this causes no division by zero.

## 2. Application to actual native class relations

Use the notation of the [class-relation theorem](fermat-native-class-orbit-relations.md): C is the dyadic conductor, n=r an odd prime, p_i of exact order Cn for 2, h_i their true native depths, e_{i,σ} a principal fractional ideal relation over the genuine Galois orbits, δ_{i,σ}=e_{i,σ}-e_{i,barσ}, M_i=max_σ δ_{i,σ}, Θ=∏p_i^M_i, k_σ=max_i ceil(max(δ_{i,σ},0)/h_i), K=Σk_σ>0, and S the number of positive k_σ. Assume Cn>20. This guarantees that at every primitive Fourier component above an actual p_i, the eigenvalues X_σ=U^{-j}T^t have exact order Cn, not any j in the filter table. Since p_i>Cn>20, each Φ_j(X_σ) is a unit at such a component modulo p_i. This follows from the separability of X^j-1 in characteristic p_i and its factorization into the usual cyclotomic polynomials.

In the unfiltered proof, R=(T-1)∏(2X_σ-1)^k_σ c is divisible by Θ, and W is obtained by removing one factor at an attaining orientation; W is nonzero at every coefficient and R_j=2U^{-j*}W_{j+t*}-W_j. Multiply both vectors by ∏_{k_σ>0} H_{k_σ}(X_σ). These commute with the original operators, preserve Θ-divisibility, and do not annihilate the surviving primitive Fourier component of W modulo its owning prime power. Thus the recurrence and all nonvanishing conclusions persist.

The coefficient-space Fourier operators are unitary diagonal at each complex embedding. By (2) and |T-1|≤2, the filtered R has total mean-square energy strictly less than

    4 B^(2S) (9/2)^K Θ².

Every nonzero R_j contributes at least Θ², because R_j/Θ is a nonzero algebraic integer. For W, let

    D_filter=∏_{σ:k_σ>0} ∏_j c_j^ceil(w_j k_σ/1000).

The per-embedding centered coefficient norm is at most Θ by exact Parseval, so each filtered W_j has all conjugates bounded by 2·3^(K−1) D_filter Θ. A cyclic run of zero R_j of length s=ceil(log_2(2·3^(K−1)D_filter Θ))+1 forces contraction of the nonzero W by 2^s in every embedding, contradicting its integral norm. The class-relation bound therefore sharpens to

    n < 4 B^(2S) (9/2)^K [ceil(log_2(2·3^(K−1)D_filter Θ))+1].        (3)

All factors in B are fixed, and log D_filter=O(K+S), with an absolute constant determined only by the table.

For a single actual owner p^m principal, S=1, K=ceil(m/h), and Θ=p^m. In particular for any fixed D_0 and 0≤ε<1, when p≤n^D_0 and h≤n^ε the class order m satisfies

    m/h ≥ ((1−ε) log n−O_D_0,ε(log log n))/log(9/2).

The derivation splits into m/h≥log n (already sufficient) and m/h<log n, where the bracket in (3) is O(n^ε(log n)^2). This improves the symbolic filter's fixed-support asymptotic constant. The large fixed B^(2S) is harmless when S is fixed but can be worse than the unfiltered bound when S grows; the two bounds should be used together. This gives no contradiction if the class order is allowed to grow, and no assertion about the distribution of actual owners or fixed-shift squarefree infinitude.

The same spectral certificate also applies to the primitive-spectrum formulation with an arbitrary odd n (and a projector killing imprimitive modes): replace the T−1 norm bound by that of the given projector polynomial and leave (1)–(2) unchanged. No root in the filter is a primitive Cn root when Cn>20.

## Verification

The integer checker validates all 16 cyclotomic identities (including Φ_2), all 4,000 rational closed intervals, and the denominator exponent 3062. An independent read and exact rerun reproduced the checks with zero failures.
