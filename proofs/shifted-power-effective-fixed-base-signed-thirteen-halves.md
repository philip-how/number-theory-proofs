# Effective signed coefficient 13/2 with logarithmic parameter loss for fixed base

*AI-assisted proof note, independently checked.* Depends on the earlier [effective full slope](shifted-power-effective-full-depth-slope-height-loss.md) and [positive full-depth slope](shifted-power-elementary-positive-full-depth-slope-gap.md) carry identities. The new local argument is included below.

For each fixed b≥2 there is an effectively computable C_b such that for arbitrary integers a,s≥1, r≠0, k,m,n,D>0, sign ε=±1, X=b^m, sD=kX+r and D² | b^n+εa>0,
          b^n ≥ X^(13/2)/(2a|r|s)^(C_b).
Equivalently n≥(13/2)m−C_b log_b H, H=2a|r|s.
This is uniform over moving a,s,r at fixed base, not arbitrary varying b. The fixed-base condition matters for finding a base prime whose valuations of X dominate parameter and lattice-denominator costs after maximal-depth normalization; it is not legitimate to ignore small deficient base primes for arbitrary b.

Assume for contradiction b^n < X^(13/2) H^(-K), K sufficiently large depending on fixed b. Since b^n≥1, X>H^(2K/13). Absorb all complete factors b of k into X first, preserving the stronger assumed inequality. Thus b∤k. Write H^O(1) as a power of H with effective exponent (may depend on b but not K); each occurrence may increase the exponent finitely many times. All bounded rational lattices have denominators ≤H^O(1), as in the existing effective full-slope proof. For every chosen finite set of these exponents, K can be enlarged to make H^O(1) negligible against every required fixed positive power of X. 

Let κ=k/r, T=κX, d0=(1+T)^2, Q0=εr²Q/(as²), c=ε b^(n−6m)/a, W=cX. The existing effective 6m bound gives |c|≥H^(-O(1)) and c denominator ≤H^O(1), while assumed upper gives |c|≤X^(1/2)H^(-K). Use effective inverse partition λ=H^(-A), sufficiently small fixed exponent A chosen after the lattice denominator and numerical constants, j maximal with j=1 or k^(j−1)≤λX capped at fixed J>5. The prior effective proof gives all inverse and Padé carry denominators H^O(1), no-zero carries, and admissions with deficits O(log_b H). Its baseline slope e+j+e/j excludes j≥4, including j=4 where the equality 2+4+2/4=13/2 still suffices by the H^(-K) upper. Other finite strict-margin alternatives transfer as before.

## j1 effective Archimedean step and local contradiction

As in pinned j1 proof, k≥X/H^O(1), |B|≤H^O(1)|c|X, α=(B+2κ)/(2X), L=(2α−3B²/4)/X and C=(L+5αB/3)/X bounded lattices. We claim |α|≤H^O(1)|c|. If |α|>H^A'|c| with sufficiently large fixed A', then |κ|≈|α|X and the exact normalized product yields |α|²|B|≤H^O(1)|c|X. Here B is nonzero, |B|≥H^(-O(1)), and |B|X≫1. Therefore |αB|/X≪H^(-A'+O(1)), |B|/X≪H^(-2A'+O(1)), using |c|≥H^(-O(1)), and |α|/X²≪H^O(1)X^(-5/4), by the |c| upper bound. Thus C is smaller than its nonzero lattice spacing (take A' then K large), hence zero. But |L|/|αB|≪H^O(1)/X+|B|/(|α|X) is arbitrarily small, contradiction to L=−5αB/3. This proves the claim, with A' chosen independently of K.

Together |C|≤H^O(1)c², including the harmless |α|/X² term by |c|≥H^(-O(1)). Hence V'=81C−15α² has |V'|≤H^O(1)c²≤X H^(-2K+O(1)) and V'/X in a bounded lattice by the exact prior §4 relation. Therefore V'=0 and A'B=XU' with A'=−4α², U'=81c−48αC in bounded lattices. 

Fix a base prime ℓ such that vℓ(k)<vℓ(b). Since b fixed, vℓ(κ)=O_b(log H) in absolute value (allowing denominator r), and vℓ(X)=m vℓ(b)≫_b K log H. The low carry identities imply B=−2κ plus an error of valuation≥vℓ(X)−O_b(log H); α=(3/2)κ² plus such an error. Thus both valuations are O_b(log H), and so is vℓ(A'B). But vℓ(XU')≥vℓ(X)−O_b(log H), contradiction for K sufficiently large. The relation holds also if U'=0, because A'B≠0.

## j2 effective Archimedean step and local contradiction

By the existing effective maximal diagonal alternative (the second alternative has slope 6.5 with H^O(1) losses and is excluded by the upper), k≥X^(2/3)/H^O(1), and B/κ² ≪H^O(1) |c| X²/k⁴≪H^O(1)X^(-1/6). The partition gives k≤λX. The normalized identities
 d0 B=cX^4+κ²(3+2T), d0 M=cX(1+5T/4)+κ^5/4
and exact prior residual show B comparable in magnitude to |c|X²/κ² and M∼κ³/(4X²); |M/W| tiny because k³/(|c|X³)≤λ³ H^O(1). Choose λ=H^(-A) sufficiently small vs that factor; this condition uses the effective lower |c|≥H^(-O(1)) and fixed r bounds only. Write q=(W−M)/κ, bounded lattice and comparable in size to |c|X/|κ|.

For first residual R=(M0²−64κM)/W, prior §3 identity and the good/bad base-prime accounting yield denominator ≤H^O(1)Δ where Δ=b^max(0,h0), h0=n−6m. Indeed at good base primes d0 unit, the only extra power denominator is b^h0 if positive; bad prime part of X costs H^O(1) as in the effective full-slope proof. Any h0 factor on bad primes costs at most a fixed power of X_bad since h0≤m/2 here. Outside base primes all denominators from W clearing fixed a. Thus Δ≤H^O(1)|c|. Its numerator is ∼−7κ⁴/X², so nonzero and
 |W|≤H^O(1)|c| κ⁴/X²,
which gives k≥X^(3/4)/H^O(1), |B|≤H^O(1)|c|X^(1/2), |q|≤H^O(1)|c|X^(1/4).

Exact elimination equations (6),(7) in prior §3 give V² in X² times bounded lattice for V=108q+3B². Halving prime exponents in the divisibility shows v=V/X belongs to bounded lattice (all rational denominator clearing finite, costs H^O(1)). Its size ≤H^O(1)c². The exact bracket identity
 H_c X=v+72M,  H_c=4Bq+153c−(4/3)vκ
has H_c in bounded lattice. The bound
 |H_c|≤H^O(1)c²/X+H^O(1)λ³ ≤H^(-2K+O(1))+H^(-3A+O(1))
forces zero, choose partition exponent A after denominator and M upper-bound exponents (M=O(H^O(1)k³/X²) independent of A), then K after the finitely many resulting exponents. Hence v=−72M and 4Bq+153c+96κM=0.

The ratio B²/|q| comparable to |c|X³/|κ|³ is arbitrarily large from partition choice. Therefore v=−72M implies (allowing H^O(1) factors) k⁷≍ |c|²X⁵ and |c|≥X^(1/8)/H^O(1). Consequently h0≥m/8−O(log_b H).

For fixed base prime ℓ with vℓ(k)<vℓ(b), vℓ(κ)=O_b(log H), vℓ(X)≫_b K log H, vℓ(c)=h0 vℓ(b)−vℓ(a)≥vℓ(X)/8−O_b(log H). Thus d0 unit. The identities express
 B=3κ²+error, M=κ^5/4+error, q=−κ^4/4+error
with each error valuation ≥vℓ(X)/8−O_b(log H). In exact bracket 4Bq+153c+96κM=0 the left becomes 21κ⁶ plus error of the same valuation bound. Main valuation O_b(log H) is strictly smaller for K sufficiently large. Contradiction.

## j3

Prior [0/1] carry gives one alternative k³≥X²/H^O(1), impossible since k²≤λX, and the other gives N≥kX⁶/H^O(1), so k≤H^O(1)|c|. Also k≥X^(1/3)/H^O(1). The normalized exact M' identity gives
 |4κM'−5c|≤H^O(1)(|c|/(kX)+k⁴/X²)
 ≤ H^O(1)X^(-5/6)+H^(-4K+O(1)).
Therefore exact 4κM'=5c by bounded lattice. Prior §5 then yields M'=5k⁵/[4r⁴(6kX+5r)]; bounded denominator forces 6kX+5r to divide H^O(1) integer times k⁵, gcd with k bounded by |5r|. Thus |6kX+5r|≤H^O(1), impossible for X>H^(2K/13).

## Scope and effectivity

All costs come from finitely many fixed polynomials and fixed-degree rational operations exactly as in existing effective full-slope proof; choose A then K after finite exponents. The new valuation costs depend on fixed b through vℓ(b) and log b/log ℓ only. This establishes an effective additive parameter loss by the verified carry denominator bounds. It does not give a constant uniform for arbitrary unbounded base, for which maximal normalization can select a base prime with too little depth compared to parameter height. It remains a fixed-shape divisor bound.
