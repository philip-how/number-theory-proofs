# Factorial near-smooth high squareowner bounds by elementary determinant and short-block logarithms

AI-assisted partial theorem, 1 January 2027. This extends the [elementary determinant method for shifted powers](shifted-power-square-owner-elementary-determinant-height-gap.md) to actual factorial square factors. It also eliminates the Legendre profile approximation: all primes dividing a factorial are included, but their entire valuation grid is controlled by one nearby lower factorial. No ABC, ERH, or Subspace Theorem. Only non-elementary input is classical rational Matveev Cor. 2.3 (2000), p.1219, equation (2.6), whose exp(O(number of logarithms)) dimension constant was independently checked from the primary source.

## Theorems

Fix nonzero integer c, γ,δ≥0, and for integer n∈(R,2R] consider true prime p with p²|n!+c, p−1=tV where U=rad(V)≤R^γ, log t≤R^δ (δ=0 permits any fixed polynomial t≤R^β; γ=0 permits any fixed finite bound on U).

(a) Fix k≥0 with ω(U)≤k, 0<ρ<1/2 and 2ρ+δ<1, and impose log p≥R^(1−ρ). The number of distinct n is at most
   R^(γ+ρ(k+5)+max(1/2,ρ+δ)+o(1)).
This is density zero when that exponent is strictly less than 1.

(b) With NO cardinality bound on ω(U), fix K_0≥0 and impose log p≥R/(log R)^K_0 (constant multiples of this threshold allowed). Then
   # n ≤ R^(γ(K_0+1)+max(1/2,δ)+o(1))
provided δ<1, in particular density zero when exponent <1. At K_0=0 this permits log p≥F R for any fixed F>0, not only sufficiently large F. For fixed finite support γ=0, all fixed logarithmic exponents K_0 are permitted. The o(1) is uniform over all actual p,t,V,n in their stated ranges.

(c) Both assertions also hold for Y=p−a instead of p−1, where a≠0 ranges over prescribed menu of R^(α+o(1)) choices, with individual log|a|≤R^κ_a and fixed κ_a<1−ρ in (a), or κ_a<1 in (b). Add α to the exceptional exponent. This includes p+1 and any fixed nonzero neighbor offset.

These are actual high prime-square owner profile exclusions, not all-height or arbitrary coindex exclusion.

## 1. Dyadic slices and primitive integral vectors

Write A=n!, x=log A≍RlogR, Y=p−1, y=logY. The true square divisor gives p²≤A+|c|, so y≤x/2+o(1). Split y into O(logR) dyadic slices [L,2L]. In each slice take J=max(4,ceil(K RlogR/L)) with absolute K large, hence Jy≥4x and Jy=O(x). D=2J+1 and J=O(R^ρ logR) in (a), O(log^(K_0+1)R) in (b). Set S={infinity}∪{q prime≤2R}∪{q|U}; all prime factors of A are in S, and p is not among them (p huge). The finite forms will be the same for all these many places; no count depends directly on |S|.

Use integer primitive coordinates
    z_0j=((-Y)^j−1)/p (1≤j≤J),
    z_1j=(-A(-Y)^j−c)/p (0≤j≤J).
They are integral by p|A+c, z_01=−1, so finite sup norms are 1. The logarithmic projective height H=x+Jy−logp+O_c(1)≈x uniformly in each slice, i.e. c1 RlogR≤H≤c2 RlogR with fixed constants. At infinity use coordinate forms, at finite q∈S use unimodular forms
    z_0J; z_0j−z_0J (1≤j<J);
    z_1j−z_1J (0≤j<J); z_1J−c z_0J.
Recover all coordinates from these, so determinant ±1. Their values are integral at q. The respective finite lower valuation exponents are 0, j v_q(V), v_q(A)+j v_q(V), and J v_q(V), since p is a q-unit, and the cross form is −(A+c)(−Y)^J/p. Retaining only V instead of all Y loses precisely at most log t in the Y mass.

The archimedean unnormalized product is ≤2^D A^(J+1) Y^(J(J+1))/p^D; the finite product is ≤A^(−J)V^(−J²). Thus total unnormalized log product upper bound is
    x+Jy−D logp+J² logt+O_c(D)
      ≤ x−(J+1)y+o(x).
Here J² logt=o(x) in (a) by 2ρ+δ<1, and in (b) by δ<1. Since Jy≥4x and H=x+Jy−y+O(1), the unnormalized bound is ≤−H/4 for all large R; indeed x−(J+1)y+H/4 ≤(5/4)x−(3J/4+5/4)y≤−(7/4)x. Therefore the normalized upper exponent array has sum ≤−D−1/4. All individual upper exponents can be chosen nonpositive.

## 2. Short log-height bands, coarse factorial grid, support-only Y grid

Partition H∈[c1 RlogR,c2 RlogR] into O(D) multiplicative bands with H_hi/H_lo≤1+ε/(C D), fixed small ε>0 and large C. Also partition n∈(R,2R] into O(J) coarse intervals of length ≤ε R/(CJ) (round to integers), choosing n0=floor lower endpoint. This length tends to infinity in all our J ranges; at interval endpoints always choose n0≤n and n0≥R−1. At every q≤2R use finite X lower normalized valuation
    u_q^- = v_q(n0!) log q/H_hi .
It is ≤v_q(n!)log q/H. At other q use 0 (all factorial factors ≤2R). The TOTAL omitted log valuation ratio is exactly
    x/H−log(n0!)/H_hi
    ≤ (x−log(n0!))/H + x(1/H−1/H_hi)
    ≤ O(ε/(C J))+O(ε/(C D)).
Indeed log ratio of factorials ≤(n−n0)log(2R) and H≫RlogR. Multiplying by J for the one-row difference array gives O(ε/C). This single lower factorial controls every finite X valuation; there is no separate parameter per factorial prime and no need to estimate their number.

Let k_U=ω(U), v=y/H. Since u=x/H satisfies u+(J−1)v=1+O_c(1/H) and w=logp/H=v+O(1/H), and 0≤v≤4/J, grid only v using mesh τ=ε/[C(k_U+1)J²], rounding to adjacent v_lo,v_hi. Use u_hi=1−(J−1)v_lo+τ and w_lo=max(0,v_lo−τ) in arch upper exponents min(0,i u_hi+j v_hi−w_lo−1+τ). These dominate original arch exponents for large R since τ≫1/H (k_U=O(logR), J² logR=o(RlogR) in (a) or polylog in (b)). The total arch loss is O(J²τ)=O(ε/C). At q|U round v_q(V)logq/H down with the same mesh; at other q retain 0. The sum of unrounded V parameters is ≤v≤4/J, so nonnegative integer grid indices have sum O((k_U+1)J/ε). Stars and bars gives (C'J)^{k_U} possibilities for k_U≥1, and 1 for k_U=0. Total finite Y exponent increase O(k_U J²τ)=O(ε/C). There are O((k_U+1)J) arch v-grid values.

Choose ε and C such that total increase from the finite X, arch and support grids is at most 1/8. The resulting normalized exponent array d_{iv} consists of fixed nonpositive reals (arch capped at zero and finite entries ≤0), sum ≤−D−1/8, and bounds all vectors in that fixed grid, n-coarse interval, and H-band. Relax entries to sum exactly −D−1/8 if desired (not necessary). In particular this works for zero form evaluations as well.

## 3. Elementary determinant produces one rational proper subspace

Suppose D independent candidate integer vectors from one grid, n-coarse interval and band. Their determinant Δ is a nonzero integer. At every selected place apply its fixed linear form system to the columns; determinant ±1 preserves |Δ|_v. At infinity, each product term in the expansion is ≤exp(Σ_l H_l+H_min Σ_i d_{i,∞}); there are D! terms. At any finite selected q, ultrametric inequality bounds determinant by exp(H_min Σ_i d_{iq}), because finite sup norms are 1. Thus
    ∏_{v∈S}|Δ|_v ≤ D! exp(D H_max−(D+1/8)H_min) <1
for the sufficiently short H-band ratio above (choose C,ε so D(H_max/H_min−1)≤1/16). Here log D!=O(J logJ)=o(RlogR) and H_min≫RlogR. But product over S of a nonzero integer determinant is ≥1 by the rational product formula, since omitted prime valuations ≤1. Contradiction.

Consequently all candidate vectors in this fixed grid/band/coarse interval span one proper rational subspace. Counting O(J) H-bands, O(J) coarse n-intervals, O((k_U+1)J) arch v patterns and (C'J)^{k_U} support grids gives at most
    O((k_U+1) J³)(C'J)^{k_U}
proper rational subspaces per U and y-slice. This makes no assertion of a finite number of subspaces for unbounded heights. Every such subspace yields one nonzero rational polynomial relation P(Y)A+Q(Y)=0 with deg P,Q≤J by clearing p from any nonzero linear equation; distinct nonconstant monomials insure nonzero pair. No coefficient-height estimate required.

## 4. Root-band and short factorial block count per relation

Put κ=1/2; partition n into blocks of length at most ceil(R^κ). Since κ<1−ρ in (a) (as ρ<1/2), and κ<1 in (b), each fixed p can hit at most one n per block: two contacts imply intervening factorial product >1 congruent 1 modulo p, but its log ≤R^κ log(2R)=o(log p). Thus any fixed Y=p−1 contributes O(R^(1−κ)) n in total, with only one if a noncommon-root polynomial relation uniquely specifies A=n!.

For any fixed U, k_U=O(logR/loglogR) by U≥(k_U+1)!; sum of max(1,log ℓ) over its primes ≤C logR. Matveev Cor.2.3 (D_field=1, nonzero linear log form, heights≥max(h,|log|,.16), constant ≤2^(6l+20), factor log(eB)) applies to the prime logarithms and ONE combined rational logarithm. Specifically the stable ratio form is
    Λ=log((n1!/n2!)(t2/t1)^d)−d Σ_(ℓ|U)(a_(1ℓ)−a_(2ℓ))log ℓ .
The combined rational argument has height O(R^κ logR + J(R^δ+logR)), because factorial ratio height ≤R^κ log(2R). This is a sum, not the product of two separate rational height factors. Prime height product and dimension constant are R^o(1) by AM-GM and k_U bound. Integer coefficients O(JRlogR), whose log O(logR). Put ρ_*=ρ in (a) and ρ_*=0 in (b); J≤R^(ρ_*+o(1)). The negative logarithmic lower-bound scale is therefore R^(max(κ,ρ_*+δ)+o(1)). For Y-only comparisons the rational argument t1/t2 has smaller height. Single logs elementary; zero logs omitted. Choose W=R^(max(κ,ρ_*+δ)+o(1)) larger by an unbounded factor than these scales (e.g. multiply this leading power of R by exp(K' logR logloglogR/loglogR) with K' large). This uniformity does not assume independent prime logarithms.

If P or Q identically zero, or both evaluations zero, at most O(J) fixed Y, contributing O(J R^(1−κ)) indices. Otherwise P(Y)Q(Y) nonzero. Mark for every nonzero complex root α of either polynomial the band |logY−log|α||≤W. At most one distinct solution Y lies in its tiny relative root-neighborhood |Y−α|≤Y exp(−W), by the triangle inequality and the nonzero Matveev gap for log(Y1/Y2); removing these O(J) values costs at most O(J R^(1−κ)) n (in fact O(J) away from common roots). Within a band, remaining Y1,Y2 ratio ≤exp(2W), every root distance ratio and reciprocal ≤1+exp(3W), hence log-ratio of |Q/P| evaluations O(JW). Since |Q/P|=n! and factorial log differences ≥|n1−n2|logR, there are O(JW+1) n per band, O(J²W) in all.

In each of at most 2J+1 stable regions outside these bands, root factors are dominated by Y or fixed root modulus, so
    n!=C_0 Y^d(1+O(J exp(−W)))
for fixed C_0>0, |d|≤J. Comparing two n in the SAME short block forces nonzero logarithmic form log(n1!/n2!)−d log(Y1/Y2) impossibly small, hence exact equality. Thus n!/Y^d=n0!/Y0^d constant in that block/region. For d=0 only one n. For d>0 reduce exact n!Y0^d=n0!Y^d modulo actual p=1+Y to obtain p|Δ=cY0^d+(-1)^d n0!. If Δ≠0, its logarithmic size is O_c(x+Jy)=O(RlogR) by the slice, so at most O(RlogR/L)=O(J) distinct such primes, each at most one n per block. If Δ=0 then n!=|c|Y^d and sign(c)=(-1)^(d+1); LTE gives v_p(n!+c)=1 since p=Y+1, p∤cd and d≤J≪p, contradictory to actual square ownership. For d<0, h=−d, reduction gives p|Δ=n0!Y0^h+c(-1)^h nonzero, with same bound. Therefore all stable block/region counts total O(J² R^(1−κ)). Together each relation yields
    O(J²)(R^(max(κ,ρ_*+δ)+o(1))+R^(1−κ)) = J² R^(max(1/2,ρ_*+δ)+o(1)).

Multiplying by grid count gives (k_U+1) J^5(C'J)^{k_U} R^(max(1/2,ρ_*+δ)+o(1)) per U/slice. For fixed k in (a), J≤R^(ρ+o(1)), sum over U≤R^γ and log-many slices, proving (a). For arbitrary support in (b), J≤C log^(K_0+1)R, all poly(J,k_U) factors R^o(1), and Rankin
    Σ_{squarefree U≤R^γ}(C'J)^ω(U) ≤R^(γσ) Π_ℓ(1+C'J/ℓ^σ),
    σ=K_0+1+1/sqrt(loglogR).
The log product ≤O((C'J)^(1/σ)/(σ−1)+log(2+C'J))=o(logR), by splitting the sum over all integers at (C'J)^(1/σ) and bounding the tail by the convergent integral. Thus support sum R^(γ(K_0+1)+o(1)), proving (b), including K_0=0 and any fixed positive height constant.

## 5. Neighbor offsets

For Y=p−a, a fixed nonzero integer in the prescribed menu, use the alternate vector and local forms from the offset extension of the linked shifted-power theorem. For clarity C_j=(-a)^j, z0j=(Y^j−C_j)/p, z1j=(A Y^j+c C_j)/p, z01=1. At q∤a use reference z0J, differences z0j−(C_j/C_J)z0J, z1j−(C_j/C_J)z1J, cross z1J+c z0J. Coefficients q-units where needed, determinant ±1, same valuations by cancellation. At q|a, Y is q-unit, use coordinate z0j, reference z10, differences z1j−C_j z10=X z0j with X=A. This is unimodular and gives precisely J entries with X lower valuation, no Y entries, as required. All selected prime forms remain integral.

The offset bounds ensure |a|≪p, y−logp=o(1), and J log|a|=o(RlogR); arch and product margins remain unchanged. The determinant requires no coefficient-height bound. At fixed a, stable d>0 reduction uses Δ=cY0^d+(-a)^d n0!; d<0 uses Δ=n0!Y0^h+c(-a)^h. Their logarithmic sizes O(RlogR+J log|a|)=O(RlogR), and the latter nonzero for large R (n0! huge). In zero positive-d resonance K=n0!/Y0^d=−c/(-a)^d, so n!+c=K(Y^d−(-a)^d) has exact p-valuation 1 by linear Taylor expansion at Y=−a, because p∤a c d. All counts hold uniformly per a, and multiplying by menu cardinality proves (c).

No generic factorial squareowner rarity is claimed: high height and small-radical predecessor/neighbor structure are substantive hypotheses, even though the height threshold now reaches well below fixed linear exponential scale.
