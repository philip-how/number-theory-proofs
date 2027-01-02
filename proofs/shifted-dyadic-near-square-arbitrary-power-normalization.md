# Optimized arbitrary-power normalization: larger actual dyadic near-square windows

1 Jan 2027. AI-assisted partial proof. This is a further quantitative improvement of the independently checked balanced Pell denominator note shifted-dyadic-near-square-balanced-denominator-sharpening.md and the published near-square proof. Instead of choosing the unique half-open logarithmic normalization, use any power of the small real factor u−√D and retain both signs of the reduced coefficient. Exact norm-gap estimates permit a larger residual exponent β<2δ (rather than the balanced 2δ/(1+δ)), and often still larger integer-step windows. This remains an actual entire-cofactor profile restriction, not a generic square-owner proof.

## 1. Exact inequality for any normalization integer

Use the dyadic norm notation from the earlier proof: X=2^((n+e)/2), e=n mod2, u=2^e t, B=2^e d, b=|B|≤u²/2 and positive D=u²+B, N=−2^e c, fixed odd c≠0, actual X²−D z²=N with z>1. Assume B≠0, u≥2, D nonsquare (its square case bounds X by |N| independently). The same proof works after arbitrary dyadic scaling, using actual N as the fixed parameter when choosing constants.

For ANY integer k≥1 define

    Q=∏_{l|b} l^floor(k a_l−(k−1) min(h_l,a_l/2)),
    a_l=v_l(b), h_l=v_l(u).

Then

    b≤Q≤ b^k / gcd(b,u²)^((k−1)/2).

There is an effective constant H>1 depending only on the fixed N such that every solution not in the old exact orbit branches must satisfy

    u ≤ H^k [ b Q X/u^(k+1)
              +(b Q/b^k) u^(k−1)/X
              +Q²/b^k ].                                (1)

In particular if (1) is strictly reversed for any k≥1, positive c has no such actual z>1, and negative c retains only the already-known inherited half-index exception (n even, |c|=s² odd square, z² divides 2^(n/2)−sgn(B)s). There is no new possible orbit from the absence of a prescribed half-open normalization.

For generic b one may replace Q by b^k to get simpler sufficient inequalities. This method complements the previous exact balanced criterion (use either); it does not assert that one uniformly dominates the other at every integer parameter.

## 2. Proof

Work in Q(√D), θ=√D>0. Let α=X−zθ (the SMALL real conjugate) and λ=u−θ (small signed real factor), so Norm α=N, Norm λ=−B. Put β=α λ^−k=x−yθ, rational coefficients. The identity λ^-1=−(u+θ)/B gives denominator b^k. For the sharper Q, the numerator of λ^-k is (u+θ)^k. At prime l|b write h'=min(h_l,a_l/2). Since v_l(D)≥2h', a term with θ exponent J reduces to u^(k−J) D^floor(J/2) θ^(J mod2). Its rational coefficient has valuation at least h'[k−(J mod2)]≥(k−1)h'. Thus the denominator exponent is at most the floor in Q. Multiplication by the integral α preserves it. This proves the denominator bound and ensures Qx,Qy integers.

The exact relations |α_0|=|N|/(X+zθ)≤|N|/X, |λ_0|=b/(u+θ)≥b/(C u), |α_1|=X+zθ≤C_N X and |λ_1|=u+θ≥c u (subscripts denote the two real embeddings) give

    |β_0|≤|N| C^k u^k/(X b^k),
    |β_1|≤C_N c^(-k) X/u^k.

Since θ≍u, taking the difference of the two embeddings and dividing by 2θ gives

    |y| ≤ H_0^k [ X/u^(k+1)+u^(k−1)/(X b^k) ]

for effective fixed H_0; this estimate works with either sign of x,y and either sign of B,N.

Now Norm β=N/(-B)^k, hence

    (Qx)²−(uQy)² = B (Qy)² + Q² N/(-B)^k.

If y=0 then β rational. If Y=Qy≠0 and x≠±u y, the left is a nonzero difference of integer squares of absolute at least u|Y| (since u|Y|≥1). Divide by |Y| and use |Y|≥1:

    u ≤ b |Y| + |N| Q²/(b^k |Y|)
      ≤ H_0^k bQ [X/u^(k+1)+u^(k−1)/(X b^k)]
        +|N| Q²/b^k.

Increase H to absorb |N|, proving (1).

Otherwise β is rational, a rational multiple of λ, or a rational multiple of u+θ. Since λ(u+θ)=−B, the original α is a nonzero rational multiple of λ^m where m∈{k−1,k,k+1} and m≥0. Its conjugate α_+=X+zθ is therefore s (u+θ)^m for positive rational s. The norm condition N=s²(-B)^m shows exactly:

* m=0 impossible z>0.
* m odd, write m=2a+1 and s_0=√(|N|/b)>0. Then α_+=s_0 (u+θ) E^a with E=(u+θ)²/b, and B opposite sign to N. This is precisely the odd orbit of published §§3–4,7, and the independently reviewed balanced Pell note §3. Its explicit rational-root/2-adic trace computation excludes every a≥1 for dyadic shifts; for a=0 comparison X=s_0u, z=s_0 forces z=1 because z odd and X a power of 2.
* m even, m=2a≥2 and N=s_0² positive square, α_+=s_0 E^a. This is the same even orbit of published §7. It forces c negative, n even, −c=s_0² odd square and a=1 by the Chebyshev parity and rational-root/lowest-term valuation argument; then X−sgn(B)s_0=u z and exact inherited limb z²|(X−sgn(B)s_0). With arbitrary dyadic scaling retain the identical §9 scaling argument, giving s_0 replaced by 2^(j/2)√|c| but original half-index limb unchanged.

These orbit eliminations depend only on the exact rational power, not on the preceding normalization. Hence (1) is a genuine optimized exclusion.

## 3. Improved power residual windows

Fix 0<δ≤1/2, suppose t≥2^(δ n), 0<|d|≤t^β with β≥0 fixed, minimal parity scaling. Then log u≥δ n log2, log b/log u≤β+o(1), and ρ:=log X/log u≤ρ_max+o(1) with ρ_max=1/(2δ). For actual z>1 and large n we also have X>u by D≥u²/2, z≥3, so ρ>1. Consider the generic Q=b^k. In (1), dividing logarithms of the three terms by log u gives upper exponents respectively

    (k+1)β + ρ − (k+1) +o(1),
    β + k − 1 − ρ +o(1),
    kβ +o(1),

uniform for bounded k. Thus for a particular k≥1 with strict fixed margins, exclusion holds whenever

    kβ<1,    k+β−2 < ρ < k+2−(k+1)β.                   (3)

These k-dependent intervals overlap. Indeed for any fixed 0≤β<1 and integer K≥1 with Kβ<1, each k=1,…,K satisfies kβ<1. The left endpoint for k=1 is β−1≤0. The right endpoints increase with k because 1−β>0. The upper endpoint of k exceeds the lower endpoint for k+1 precisely when (k+2)β<3, which holds for k≤K−1 since kβ<1 and β<1. Hence the union covers [1, K+2−(K+1)β) (open endpoints with strict margins). If

    Kβ<1,    ρ_max<K+2−(K+1)β,                          (4)

a finite set of intervals covers the compact range [1,ρ_max] with positive margin; for all large n choose k among 1,…,K giving (3). Therefore each term in (1) is o(u), with the fixed H^k harmless, contradiction except the old orbit.

In particular every fixed β<2δ satisfies (4). For β=0 choose K large. For β>0 choose K=ceil(1/β)−1, positive since β<2δ≤1. Then Kβ<1, K≥1/β−1, and

    K+2−(K+1)β ≥ 1/β > ρ_max.

This proves the uniform window |d|≤t^β for ANY β<2δ, improving the balanced criterion β<2δ/(1+δ) and the original δ/2. The integer (4) sometimes gives an even larger window: e.g. δ=1/5, ρ_max=5/2, K=2 gives all β<1/2; δ=3/10, ρ_max=5/3, K=1 gives β<2/3. All parameters have strict fixed margins, both signs of d allowed, and no assumption on factorization of z or d. The d=0 case is again a fixed difference of squares.

The exact (1) with gcd-sensitive Q may be better still, especially when b shares large prime powers with u. The separately reviewed balanced criterion remains strongest in some structured all-height cases (b|2u), so neither is discarded.

## Scope

Actual cofactor near-square approximation is now excluded in a much larger positive-power window, but generic residuals of order t are not covered at a substantial range of owner heights. Negative sign alone retains the inherited-half-index branch. Nothing here proves absence of arbitrary isolated squares or fixed-shift squarefree infinitude.
