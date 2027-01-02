# Optimized arbitrary-power Pell reduction for rational near-square approximants

1 January 2027. AI-assisted partial proof. Companion to shifted-dyadic-near-square-arbitrary-power-normalization.md and checked rational balanced denominator refinement. Optimizing the arbitrary integer reduction exponent improves the rational continued-fraction profile window beyond the balanced condition (E). This is still a structured actual cofactor constraint.

## 1. Exact rational optimized inequality

Retain notation of the rational Pell proof: actual 2^n+c=z² M, z>1, c fixed odd nonzero, e=n mod2, X=2^((n+e)/2), D=2^e M nonsquare, N=−2^e c, X²−Dz²=N and gcd(X,z)=1. For any coprime positive u,v with B=Dv²−u²≠0, b=|B|≤u²/2, u≥2, consider ANY integer k≥1 and define

    Q=∏_{l|b} l^floor(k a_l−(k−1) min(h_l,a_l/2)),
    a_l=v_l(b), h_l=v_l(u).

Then for a fixed effective H>1 depending only on N, every actual solution outside the exact old orbit branches satisfies

    u ≤ H^k [ bQ v X/u^(k+1)
               +(bQ/b^k) v u^(k−1)/X
               +v² Q²/b^k ].                            (1)

Under strict reverse of (1) for any k, the only positive-c solution is the exact actual ratio (u,v)=(X,z), B=−N. Negative c also admits exactly the old even orbit: n even, |c|=s² odd, v|z, w=z/v, X−sgn(B)s=u w, b=2su/w, w|u, gcd(v,w)=1, w² and v² divide the respective opposite half-index limbs. No lower bound w>1 is asserted under the improved criterion.

Proof: set α=X−z√D and λ=u−v√D, β=α λ^−k=x−y√D. Norms are N and −B. At any l|b we have l∤v by coprimality. The numerator of λ^-k is (u+v√D)^k; reducing each θ^J to D^floor(J/2) θ^(J mod2), with θ=√D, gives lower coefficient valuation (k−1) min(h_l,a_l/2), so denominator divides Q exactly as the integer proof. Thus b≤Q≤b^k. The two real embeddings yield |β_0|≤H^k u^k/(X b^k) and |β_1|≤H^k X/u^k. Since θ≍u/v, difference/division by 2θ shows

    |y|≤H^k v [X/u^(k+1)+u^(k−1)/(X b^k)].

The norm identity compares the integer squares

    (vQx)²−(uQy)²=B(Qy)²+v² Q² N/(-B)^k.

If y≠0 and v x≠±u y, the gap ≥u|Qy| divided by |Qy| gives (1). Otherwise β is rational, or proportional to u−vθ or u+vθ. Since their product is −B, α is a rational multiple of λ^m for m∈{k−1,k,k+1}. Conjugating, the identical prior odd/even rational Pell orbit eliminations apply: m=0 impossible; odd m≥3 excluded by trace and 2-adic lowest-term argument, m=1 gives the exact trivial ratio by gcd(X,z)=gcd(u,v)=1; even m≥2 forces negative square shift, m=2 only, giving the two-limb partition stated above. This uses no assumption on sign of x,y.

## 2. Improved uniform residual/denominator corridor

Fix 0<λ_0≤1 and 0≤ν<1/2. Suppose positive c and actual cofactor D≥2^{λ_0 n}, with primitive approximation v≤D^ν, 0<b≤D^ε. For fixed ε>0 assume

    ε < min{ 1/2−ν, λ_0/2,
              λ_0(1−4ν²)/(2−4λ_0 ν) }.                 (2)

Then for all sufficiently large n the only such approximation is (u,v)=(X,z), B=−N. This strictly improves the previous simple balanced rational window in many parameter ranges (the two exact criteria may both be used).

Proof: put x=log_D v∈[0,ν], a=1/2+x, R=log_D X. Then uniformly log_D u=a+o(1) (u²=Dv²−B, ε<1), R≤R_max+o(1), R_max=1/(2λ_0). The exact ratio has z≥3 and X=z√D(1+o(1)), so R≥1/2+o(1), even if v>z; no early numerator condition is necessary in this quadratic proof. Taking Q=b^k in (1), the logarithmic margin is strictly positive for all three terms if

    k ε < 1/2−x,
    (k−2)a+x+ε < R < (k+2)a−x−(k+1)ε.                (3)

Here k fixed/bounded ensures H^k is harmless. For a fixed x, let K=ceil((1/2−x)/ε)−1, positive by ε<1/2−ν. Then kε<1/2−x for every k≤K. Their R-intervals in (3) overlap: upper(k)−lower(k+1)=3a−2x−(k+2)ε=3/2+x−(k+2)ε>0 since (k+2)ε<1/2−x+2(1/2−x)≤3/2−3x. The first lower endpoint is −1/2+ε<0, and upper endpoints increase because a−ε>0. The last upper endpoint is

    (K+1)(a−ε)+1/2
     ≥ (1/2−x)(a−ε)/ε +1/2
     = (1/4−x²)/ε+x.

By (2), 1/4−x²+ε x−ε R_max>0 for all x∈[0,ν], since the left is concave in x and its two endpoint inequalities are exactly ε<λ_0/2 and ε<λ_0(1−4ν²)/(2−4λ_0ν). Hence every R∈[1/2,R_max] lies strictly inside the union of intervals (3). There are only finitely many possible k (≤1/(2ε)); the sets of (x,R) satisfying these strict conditions form an open cover of a compact rectangle, so the largest margin among k has a positive uniform lower bound. The o(1) perturbations for actual rows are harmless. Thus (1) is reversed and §1 gives the trivial exact owner ratio.

In particular if actual log D/(n log2)→λ_1<1/(1+2ν), then log_D z→(1−λ_1)/(2λ_1)>ν, so all approximants in (2) are excluded. As before, for a regular convergent u/v to √D the next partial quotient a_next≥3 D^(1/2−ε) forces b≤D^ε by the standard convergent inequality. This improves the excluded large-quotient corridor before the actual owner ratio in the stated range. No generic existence of such approximants is asserted.

For v=1, log D≈2log u; (2) gives ε<λ_0/2, equivalent residual exponent β<λ_0=2δ, consistent with the integer optimized normalization window. Exact floor conditions (3) can improve it further.

## Scope

Both rational optimized and balanced reductions are direct actual cofactor profile constraints and coexist. The improved inequality retains the trivial actual ratio and both negative inherited orientations; no unrestricted prime-square exclusion or fixed-shift squarefree infinitude follows.
