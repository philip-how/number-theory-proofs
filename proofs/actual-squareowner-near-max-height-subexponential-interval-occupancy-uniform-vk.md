# Uniform Vinogradov–Korobov squareowner occupancy in every subexponential interval

2 January 2027. This strengthens the classical growing-derivative squareowner occupancy theorem to the cofactor logarithmic range H≫L^(2/3), without an additional log factor. The proof transfers the [uniform Vinogradov bilinear shift-and-Taylor estimate](dyadic-coindex-marker-unified-vk-multiplier-tradeoff.md) to the actual inverse square-root phase, with particularly simple uniform Taylor coefficients. All intervals and all integer square roots are covered. It does not solve the fixed-shift problem.

## Theorem

Let F→infinity, L=log F, and H=H(F) satisfy L^(2/3)=o(H), H=o(L). Put
    S=H³/L²,   D=sqrt(S),   Y=exp(H−D).
In EVERY interval I of length Y contained in [(1−o(1))F,(1+o(1))F], the number of literal integer N having an actual factorization
    N=A x²,    x>1,    1≤A≤exp(H)
is O(exp(H−2D)), hence o(Y), uniformly over the position of I. In particular all near-maximal actual square-root divisors x≥sqrt(N/exp(H)) are absent for relative density one in every such interval, not merely in most intervals. We have S→infinity, D→infinity, D=o(S), S=o(H). By taking D=c0 S for a sufficiently small positive absolute c0 depending only on the fixed cited bilinear bound, the same result holds with this larger deficit (no numerical c0 asserted).

This is a local actual square-depth exclusion with arbitrary composite roots and no rank restriction. It does not control which distinguished integer F+c is clean, nor squareowners of smaller heights.

## 1. Reduction (elementary)

Write F0 for the lower endpoint of I, so log F0=L+o(1). For fixed A≤exp(H), at most one integer x produces N=A x²∈I, since the spacing of consecutive such values near F is ≥A x≫sqrt(F)≫Y. Thus A≤exp(H−2D) contributes O(exp(H−2D)) actual rows directly. The remaining A are covered by full dyadic intervals [T,2T] starting with T=exp(H−2D) and doubling until the upper endpoint exceeds exp(H). Uniformly
    log T=H+O(D+1)=(1+o(1))H,
and the sum of all these T is O(exp(H)), by the geometric series (this avoids any factor H or L).

Define f(a)=sqrt(F0/a). A literal row in I with A in any such dyad necessarily has
    ||f(A)||_{R/Z} ≤ |f(A)−x| ≪ Y/sqrt(F T) ≤ exp(−L/3)
for sufficiently large F. It suffices to count such near-integer phases over each full dyad [T,2T], not just the part within the target cofactor cutoff.

## 2. Uniform named bilinear estimate

Use the same named uniform input as in the prior dyadic marker proof, Terence Tao, *254A, Notes 5: Bounding exponential sums and the zeta function* (7 Feb 2015), Theorem 11, eqs. (9)–(10), https://terrytao.wordpress.com/2015/02/07/254a-notes-5-bounding-exponential-sums-and-the-zeta-function/ . Its primary explicit-constant proof, including uniform classical Vinogradov mean-value estimate, was previously checked. For any fixed 0<c<1, sufficiently large d, integer m≥1, and real coefficients α_1,...,α_d satisfying
    m^(−(2−c)l)≤|α_l|≤m^(−c l)
for at least c d indices 1≤l≤d, it gives
    |m^(−2) sum_(1≤u,v≤m) exp(2πi sum_(l≤d) α_l u^l v^l)| <<_c m^(−c1/d²),
with c1>0 depending only on c, uniform in d,m. This is the particular uniform classical bilinear theorem (not a fixed-derivative-order Vinogradov estimate with unspecified dependence). We reproduce the whole application below.

## 3. Actual inverse square-root phase: uniform Taylor reduction

Take frequency cutoff P=floor(exp(10D)) and any integer frequency 1≤b≤P. Put
    Z=b f(T),   k=ceil(log Z/log T),   d=3k,   m=floor(T^(1/4)).
Here k=(1+o(1))L/(2H) tends to infinity and k=O(L/H), uniformly across all frequencies and dyads, since log b≤10D=o(H). The phase b f(a) is within fixed positive multiplicative factors of Z throughout [T,2T], and Z≤T^k.

As usual average shifts a→a+uv over 1≤u,v≤m on the interior [T,2T−m²−1]. Translation of a full dyadic sum loses only O(m²+1)=O(T^1/2+1) boundary integers uniformly in each shift, so
    sum_(a∈[T,2T]∩Z) exp(2πi b f(a))
      = sum_(a∈[T,2T−m²−1]∩Z) m^(-2) sum_(u,v≤m) exp(2πi b f(a+uv))
           + O(T^1/2+1).
Taylor expansion is especially simple here. Since 0≤uv/a≤T^−1/2,
    b f(a+uv) = b f(a) + sum_(l=1)^d α_l u^l v^l + O(T^-1),
    α_l = b f(a) (−1)^l (1/2)_l/(l! a^l).
Indeed the binomial series coefficients have magnitude (1/2)_l/l!≤1; the omitted tail is bounded by Z·(T^−1/2)^(3k+1)/(1−T^−1/2) << T^(−k/2−1/2) ≤T^-1. Also (1/2)_l/l!=binom(2l,l)/4^l≥1/(2l+1), since the largest of the 2l+1 binomial coefficients is the central one. Thus uniformly for l≤3k,
    log_T|α_l|=log_T Z−l+O((1+l+log(2l))/log T)
               =log_T Z−l+o(1),
as a/T lies in [1,2], and k/log T=O(L/H²)=o(1). No implicit constant depends on growing d.

Because k−1<log_T Z≤k, for every integer l∈[1.5k,1.6k] the logarithmic exponent is between −0.6k−1−o(1) and −0.5k+o(1). With c=.01 and log_T m=1/4+o(1), these coefficients satisfy the bilinear theorem inequalities for sufficiently large k; the number of such indices is at least .09k≥.01d. Applying the theorem to each interior a and using the Taylor remainder and boundary costs gives, for some fixed c2>0,
    |sum_(a∈[T,2T]∩Z) exp(2π i b f(a))|
        << T exp(−c2 log T/k²)+T^1/2+1
        << T exp(−c3 S),
where c3>0 is absolute: log T∼H, k≪L/H, so log T/k²≫H³/L²=S, and S=o(H) absorbs the boundary. This exponential bound is uniform across the frequencies, full dyadic intervals and centers.

## 4. Counting actual rows in short intervals

Erdős–Turán for ||f(A)||≤exp(−L/3), splitting the two wraparound intervals, now gives at most
    O(T exp(−L/3)+T/P+T exp(−c3 S) log P) = O(T exp(−9D))
hits per dyad for sufficiently large F, since D=sqrt(S)→infinity and D=o(S). There is no need for D≫log L; we sum the dyads GEOMETRICALLY. The total upper-cofactor count is O(exp(H−9D)). Adding the trivial lower band gives O(exp(H−2D)), and dividing by Y=exp(H−D) yields density zero.

For the linear-deficit alternative set D=c0 S with fixed c0>0 so small that 30c0<c3. The same derivative estimates hold because S=o(H); log P≈10D, so the ET error remains O(T exp(−9D)) with a fixed margin. This gives the larger D of order H³/L². No effective numerical choice of c0 is asserted.

The known elementary arithmetic of actual native order or class groups is not used. The result treats isolated high-height square divisors in a strong local averaged sense, but selection of one fixed shift throughout the exponential sequence remains unresolved.
