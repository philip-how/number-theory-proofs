# Uniform higher-depth divided-difference occupancy and normalized same-shift extension

2 January 2027. Companion to the elementary squareowner divided-difference theorem. The same elementary method works for arbitrary actual integer power depth m≥2, even growing. It yields uniform per-depth local rarity at H≫log log F, polynomial-cofactor endpoints for each depth, and simultaneous all-depth local rarity at H≫sqrt(log F). The higher-depth Padé occupancy theorem still gives shorter intervals for depths≥3 in some ranges. No fixed-shift singleton exclusion is claimed.

Let F→infinity, L=log F. Write an actual literal row N=A x^m with integer x>1, m≥2 and positive integer cofactor A. Necessarily m≤log(2F)/log2=O(L) for rows near F. For the actual positive-root phase f_m(a)=(F0/a)^(1/m), its kth derivative divided by k! has magnitude
    (F0/a)^(1/m) a^(−k) (1/m)_k/k!,
    1/(m k) ≤ (1/m)_k/k! ≤ 1  (k≥1).
Indeed the rising-product ratio is (1/m) prod_(j=1)^(k−1) (j+1/m)/(j+1), bounded below by (1/m) prod j/(j+1)=1/(m k). Thus its logarithmic coefficient is O(log(m k))=O(log L) uniformly when k=O(L).

If |N−F0|≤Y with N,F0∼F and A≤exp(o(L)), then
    |x−f_m(A)| ≤ |N−F0|/[A min(x,f_m(A))^(m−1)]
               ≤ Y exp(−(1−1/m)L+o(L))
uniformly in m (factor A^(−1/m) can only reduce it). This follows from the power-difference factorization and the fact that min(x,f_m(A))^m=(1+o(1))F/A. For Y=exp(o(L)) the bound is exp(−(1−1/m)L+o(L)).

## 1. Uniform per-depth local count

Assume log L=o(H), H=o(L); put D=(1/3)log(H/log L), Y=exp(H−D). In EVERY interval I of length Y near F, for ANY specified depth m≥2 (allowed to vary with F), the number of actual rows with cofactor A≤exp(H) is O(exp(H−2D)), uniformly in m and interval position.

Proof: exactly as for squareowners, at most one row N per fixed A,m, since consecutive m-th powers near F times A have gap at least F^(1−1/m−o(1))≫Y. Count A≤exp(H−2D) trivially. For upper dyads [T,2T], log T∼H, choose
    k=floor((1/m+1/4)L/log T),   B=floor(L/(16 log L)).
Here k∼L/H up to absolute constant factors, uniformly k=o(L), and B≪T. If k+1 hits occur at integer nodes in a B-block, the order-k divided difference of f_m has magnitude exp(−L/4+o(L)) by the above derivative coefficient estimate and repeated-Rolle mean value identity. The actual integer roots perturb it by at most (k+1)exp(−(1−1/m)L+o(L))≤exp(−L/2+o(L)), so their divided difference is nonzero and as small as exp(−L/4+o(L)). But each summand denominator divides B!, by the elementary distinct left/right distance factorial argument from the companion DD theorem, giving rational lower bound exp(−L/16+o(L)), contradiction. Thus ≤k hits/block, count O(T log L/H) in the dyad. Sum geometrically and add the low cofactor band to obtain the theorem.

For fixed C>1 take H=C log L,Y=L^C. For each fixed m≥2, the limsup fraction of literal rows in EVERY such interval with actual cofactor A≤L^C and depth m is at most
    m/((m−1)C+1).
In particular this is <1. More generally the bound is uniform per specified depth m≥m0 for any fixed m0≥2, with the right side evaluated at m0 as a common upper bound. To prove it, discard A≤exp(H−sqrt(H)), then choose k=floor(α L/log T), B=floor(β L/log L), where
    1/m<α<C/(C−1),   0<β<α−1/m.
The f divided difference is exp((1/m−α)L+o(L)). Actual integer-root errors contribute at most η·2^k/k!, because each ordered node denominator has absolute value at least i!(k−i)!; this is bounded by exp(−(1−1/m+α/C)L+o(L)), smaller than the f-value provided α(1−1/C)<1. Rational denominator B! rules out the nonzero integer-root difference as before. Blocks give k/B=(α/(β C))+o(1). Sum disjoint true dyad lengths with endpoint overhead o(L^C) and let α→C/(C−1) and β→α−1/m from below, obtaining the stated fraction. For uniform m≥m0 choose fixed α,β using m0, since the actual exponent 1/m only decreases and the comparison with perturbation still has uniform slack.

## 2. Simultaneous all-depth local rarity

If sqrt(L)=o(H), H=o(L), define
    Δ=L log L/[H² log(2+L/H)],     D=(1/3) log(1/Δ),     Y=exp(H−D)
for sufficiently large F (then Δ→0). In EVERY interval of length Y near F the number of literal rows having ANY depth m≥2 and cofactor A≤exp(H) is O(exp(H−2D)), hence relative density zero. This includes the square depth and all growing higher depths simultaneously.

Proof: every composite depth reduces to a prime divisor depth, without changing A, by replacing x with an integer power. It therefore suffices to count prime depths e≥2. Let E=2L/H→infinity. Depths e>E have x≤exp((L+O(1))/E)≤exp(H/2+O(1)); for each e,x there is at most one A producing a row in I, because the spacing x^e≥F exp(−H+o(1))≫Y. There are O(L) possible depths, so these large depths contribute O(L exp(H/2+O(1)))=o(exp(H−2D)).

For e≤E the number of prime depths is O(L/[H log(2+L/H)]) by the Chebyshev prime upper bound. The low cofactors A≤exp(H−3 log L) contribute at most O(L exp(H−3 log L))=o(exp(H−2D)), since D=O(log L) with exp(2D)≤O(L) for large F (indeed 1/Δ≤L, up to a bounded factor, under H=o(L)). For the higher cofactors cover by geometric dyads, all with log T∼H. Section 1 block proof with this Y gives O(exp(H) log L/H) hits per depth (the bound only needs Y=exp(o(L))). Multiply by the number of small prime depths, obtaining O(Δ exp(H))=O(exp(H−3D)). This proves the count. To check Δ→0, if H≤L^(3/4) then log(2+L/H)≥(1/4)log L, so Δ≤4L/H²→0. If H>L^(3/4), then Δ≤O(L^(−1/2)log L)→0. Thus D diverges as asserted.

This conclusion is about genuine integer rows with any high-depth near-maximal root; each individual row is counted only as bad if at least one such power divisor exists. It is not a claim about squarefreeness (smaller square roots remain unrestricted).

## 3. Direct fixed-shift normalized multiowner windows, all specified depths

The same elementary block proof gives simultaneous occupancy for an arbitrary actual row set |N−F|=O(F^ρ), at any fixed depth m≥2 and fixed 0≤ρ<1−1/m. Choose fixed 1/m<α<1−ρ, 0<β<α−1/m. In a cofactor dyad H_T=log T with log L=o(H_T), H_T=o(L), choose k=floor(α L/H_T), B=floor(β L/log L). At most k distinct literal rows of that depth can have actual chosen cofactor A in any block of B consecutive A-values in the dyad. Indeed each A has at most one row in the window, because the root-power spacing is ≥F^(1−1/m−o(1))≫F^ρ. The f divided difference is exp((1/m−α)L+o(L)), actual perturbation at most exp(−(1−1/m−ρ)L+o(L)), smaller by α<1−ρ; denominator B! contradicts β<α−1/m. A cofactor range of length W therefore contains O((L/H_T)(1+W log L/L)) actual rows at that depth, and R≫L/H_T rows in a common dyad require cofactor spread ≫R H_T/log L. It is also uniform per specified m≥m0 using ρ<1−1/m0 and α>1/m0.

For same fixed shifted powers, normalize earlier rows to common later F=b^N. Factor b^r=f_r w_r^m with f_r m-free; an actual original b^(N−r)+c=A_r x_r^m gives normalized literal row F+c b^r=(f_r A_r)(w_r x_r)^m. For r log b≤ρ L, the entire fixed-shift collection lies within the stated macroscopic window, and distinct exponents give distinct normalized integers. Thus the block occupancy bounds apply to its actual normalized cofactors, with no requirement that the normalized row differences be smaller than cofactor height. Fixed factorial shifts and general divisibility chains are identical with K_r=N!/(N−r)! or the corresponding leading-value quotient replacing b^r, under log K_r≤ρ L.

This is direct multiowner occupancy over a fixed literal shift and depth in a macroscopic exponent window, not a single-owner rarity claim. It does not force arbitrary owners into a short cofactor range or close Erdős 1102.
