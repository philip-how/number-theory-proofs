# Exact anchor logarithm Hankel Smith spectrum and weighted source capacity

31 December 2026. A finite linear-algebra corollary of [All-order logarithmic differences](native-anchor-all-order-mixed-difference-period-cover.md) and [its supported-layer extension](anchor-all-order-mixed-difference-supported-layer-extension.md). This gives an exact local p-adic invariant spectrum and a precision-dependent source burden. It holds for arbitrary actual shifted dyadic families using true supported layer periods (or for hypothetical all-good shifts using native primes). It is not a singleton exclusion.

Fix the arbitrary-depth anchor setup of the supported-layer theorem: p|A, I=v_p(A)≥1, L chosen to freeze anchor valuations, V=v_p(2^L−1)>I, h=V−I, R(t) positive and coprime to A, f(t)=log_p(R(t)^{p−1}). Fix t_0≥0 and a positive integer step H. Write C_0=C G^{t_0}/R(t_0), x_0=log_p(1−1/C_0), y=H log_p G, and T=y/x_0, so u=v_p(T)=h+v_p(H)≥1.

The all-order proof gives the strengthened leading-term identity, for every n≥2,
\[
 \Delta_H^n f(t_0)=-(p-1)(n-1)!T^n U_n,\qquad U_n\in1+p\mathbb Z_p.
\tag{1}
\]
Indeed the singular logarithm leading term is exactly the displayed term before multiplication by U_n; all subsequent terms and the analytic-unit logarithm have strictly higher valuation, also at arbitrary anchor depth I. Formula (1) holds for n=1 as well: the direct ratio identity gives Δ_H f(t_0)≡(p−1)C_0(G^H−1) mod p^{u+1}; x_0≡−1/C_0 mod p^{I+1} and y≡G^H−1 mod p^{V+v_p(H)+1}, so the same leading residue is −(p−1)T.

## 1. Exact Smith valuations of the difference Hankel matrix

For every d≥1 define the actual d×d p-adic matrix
\[
 M_d=(\Delta_H^{i+j+1} f(t_0))_{0\le i,j<d}.
\]
All its entries consult only the actual block t_0+Hj, 0≤j≤2d−1. Set a_i=i!T^{i+1}, b_j=j!T^j. By (1),
\[
 M_d=-(p-1)\operatorname{diag}(a_i)\,Q\,\operatorname{diag}(b_j),
 \qquad Q_{ij}=\binom{i+j}{i}U_{i+j+1}.
\tag{2}
\]
The normalized matrix Q is integral over Z_p, and its reduction mod p is the binomial matrix (binom(i+j,i)). Vandermonde gives
\[
 \binom{i+j}{i}=\sum_{k=0}^{\min(i,j)}\binom{i}{k}\binom{j}{k}.
\]
Thus this binomial matrix is the product of the lower triangular Pascal matrix and its transpose, with diagonal ones. Every leading principal minor of Q is consequently a p-adic unit, regardless of d and p.

Gaussian elimination over Z_p gives Q=LDU with L unit lower triangular, U unit upper triangular, and D diagonal of units. The valuations of a_i and b_i are nondecreasing. Hence diag(a)Ldiag(a)^{-1} and diag(b)^{-1}Udiag(b) are integral triangular matrices with unit diagonal: each off-diagonal ratio of factors is integral in its triangular direction. They are invertible over Z_p. Equation (2) is therefore equivalent over Z_p to the diagonal matrix with entries −(p−1)a_i b_i D_{ii}. Their valuations are nondecreasing, so these are the Smith invariant valuations, exactly
\[
 \boxed{\displaystyle
 \sigma_j=(2j+1)u+2v_p(j!),\qquad j=0,\ldots,d-1.}
\tag{3}
\]
In particular all determinants are nonzero, of valuation d²u+2Σ_{j=0}^{d−1}v_p(j!). No small-dimension restriction such as d<p is necessary, owing to the factorial normalization in (2).

## 2. Genuine supported-source capacity inequality

In the actual block of length 2d, write the exact prime-power-layer factorization of f as in the supported-layer extension. For each occurring layer (q,b), its compressed period in the step index j is s=e_{q,b}/gcd(e_{q,b},H), and it has a single genuine phase modulo s. Its coefficient is z_q=log_p(q^{p−1}); under a constant-depth native-prime premise one can instead group the depths of q to the coefficient b_q z_q. Group identical step-period/step-phase labels by summing their coefficients in Z_p; discard zero-sum labels. Denote a surviving label's coefficient by w and its single-phase indicator by I(j). A label s=1 is constant.

Applying the finite differences entry by entry gives
\[
 M_d=\sum_{\text{genuine occurring labels}}w\,M_d(I),
 \quad M_d(I)_{ij}=\Delta^{i+j+1} I(0).
\tag{4}
\]
The rank of M_d(I) over Q_p is at most min(d,s−1). For example extend scalars to a field containing all sth roots of unity and write the full periodic indicator as a finite linear combination of ζ^j for ζ^s=1. Its first difference removes the ζ=1 component; repeated difference values are weighted powers of ζ−1, so the Hankel matrix is a sum of at most s−1 rank-one matrices. In characteristic zero the roots are distinct, including when p|s. Matrix rank is unchanged by extension of scalars. The entries of M_d(I) are actual integers.

At any fixed precision K≥1, reduce (4) modulo p^K. The image of the sum is contained in the sum of the additive image subgroups of the summands. For any integral matrix of characteristic-zero rank r, multiplication by a scalar w of valuation t≥0 gives an image modulo p^K of cardinality at most p^{r(K−t)_+}, by its Smith form over Z_p. The size of a sum of finitely many finite subgroups is at most the product of their sizes. On the other hand (3) gives the image of M_d exactly cardinality p^{Σ_j(K−σ_j)_+}. Combining yields the explicit nonnegative burden
\[
 \boxed{\displaystyle
 \sum_{\text{genuine labels }(s,w)}
 \min(d,s-1)\,(K-v_p(w))_+
 \ \ge\ \sum_{j=0}^{d-1}
 \big(K-(2j+1)(h+v_p(H))-2v_p(j!)\big)_+.}
\tag{5}
\]
Here zero coefficients contribute zero, and (x)_+=max(x,0). Inactive labels at precision K drop automatically. One may alternatively count every actual layer separately with its coefficient, obtaining a valid possibly weaker inequality. Identity (5) compares finite actual source spectra, not infinite formal phase banks.

This is an exact precision-sensitive rank capacity, distinct from the logarithmic entropy count or the multi-axis period-cover exclusion. Large-step singleton layers can carry full matrix rank, so the inequality is not an upper bound on arbitrary square owners or a resolution of the fixed-shift squarefree-infinitude problem.