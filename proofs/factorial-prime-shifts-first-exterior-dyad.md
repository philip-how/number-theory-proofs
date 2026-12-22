# Planting a first exterior prime-square dyad at a moving prime factorial shift

This result is about **varying prime shifts** and actual factorials. It does not construct an all-good shift or settle any fixed-shift infinitude. In fact a prime shift `c` always has an internal square at row `n=c`, since `c!+c=c((c-1)!+1)` and Wilson applies. Here *exterior* means the squared prime does not divide the shift.

**Theorem.** Fix an integer `m≥1`, a real `ρ>0` with `(m+2)ρ<2/9`, and let
```
P=X^ρ,       Γ=mρ.
```
Fix `1<β<2−4Γ` and take any `N=N(X)≥m` with `N!≤X^β`. Prescribe any distinct rows `n_1,…,n_m∈[1,N]`. For all sufficiently large X there are
```
≫_(m,ρ,β) X^(1−Γ)/(log X)^(m+2)
```
distinct primes `c∈(X,2X]` for which:

1. No prime `p≤P` satisfies `p²|n!+c` at **any** positive row.
2. There are m distinct exterior primes `p_i∈(P,2P]` with `v_(p_i)(n_i!+c)=2`. No `p_i` is a square at another row through N.
3. Every `n!+c` through N outside the designated rows is squarefree.

In particular the least exterior prime-square owner belongs to the prescribed dyad `(P,2P]`, and the least bad row is exactly `min n_i`. Other square owners at a designated row are not excluded.

**Longer-prefix variant.** The same conclusion holds for every fixed `1<β<(1/5−2/90935)^(-1)` if `Γ` is also sufficiently small depending on β. This reaches a prefix of length `(β+o(1))log X/log log X` by taking the largest allowable N. It uses the referenced squarefree short-interval estimate, in addition to the inputs of the elementary-tail version.

## 1. Admissible planted tuples

Take ordered, pairwise distinct primes `p_i∈(P,2P]`, with p_i labeled by n_i. Exclude at coordinate i any prime whose square divides a difference `n_i!−n!` for some different `n≤N`. The differences are nonzero. Their product in absolute value has log size `O_β(N log X)`; each excluded prime contributes at least `2ρ log X`, so there are `O_(β,ρ)(N)` exclusions at coordinate i. They are negligible against `P/log P` by the prime number theorem, since `N=O_β(log X/log log X)`. The number of admissible tuples is therefore `≍_(m,ρ,β)(P/log P)^m`.

Write `B=product_i p_i`. For all large X, each p_i>N, so the Chinese remainder class
```
c ≡ −n_i! mod p_i²       for 1≤i≤m
```
is one reduced class modulo B². It forces the planted squares. Any number of tuples with the same product B is at most m!, and every allowable B is between `X^Γ` and `2^m X^Γ`.

## 2. Lower sieve on the prime shift and small exterior owners

For each prime p≤P let `u_p` be the number of distinct classes `−n!pmod{p²}`, `1≤n<p`. They are reduced and `u_p≤p−1`. For a prime shift c>X these are exactly the potentially bad classes at p: if n≥p then p divides n! but not c. Thus
```
g(p)=u_p/φ(p²)≤1/p.
```
Set `u(d)=product_(p|d) u_p` for squarefree d supported on p≤P. The forbidden-event intersection with the planted class consists of u(d) reduced classes modulo `(Bd)²`, by CRT; in particular `u(d)≤d`.

Use von Mangoldt weights on `X<c≤2X`. For each tuple the sieve main parameter is `X/φ(B²)` and the multiplicative local density is `g(d)=u(d)/φ(d²)`. Let `D=X^η`, choosing a fixed `2ρ<η<2/9−Γ`. Thus `s=log D/log P>2`. The dimension-one product condition holds uniformly from `g(p)≤1/p` and Mertens. By the [lower linear sieve, Theorem 2](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/), its positive lower function at this s gives total surviving weight for the tuple at least a fixed positive multiple of
```
(X/φ(B²)) product_(p≤P)(1−g(p)) ≫ X/(B² log P)
```
minus the sum of absolute progression errors on levels d≤D. The sieve may use p<z with z just above P; s is unchanged up to o(1). The set of excluded classes is defined on units, which is sufficient when the weights are subsequently restricted to primes.

For precise aggregate errors, put `q=Bd` and
```
E_q = max_{(a,q)=1} | ψ(2X;q²,a)−ψ(X;q²,a)−X/φ(q²) |.
```
For a given q its supported decomposition is unique: B is the product of the prime factors of q greater than P, while d contains precisely the prime factors at most P. At most m! labeled tuples have the same B. As `u(d)≤d=q/B≤q/X^Γ`, the sum of absolute progression errors over all tuples and d is at most
```
m! X^(−Γ) sum_{q≤2^m X^(Γ+η)} q E_q.
```
The endpoint applications at X and 2X of [Baier–Zhao, Acta Arith. 125 (2006), Theorem 4](https://www.impan.pl/shop/en/publication/transaction/download/product/82297) bound this by `O_A(X^(1−Γ)/(log X)^A)` for every fixed A, because `Γ+η<2/9`. Summing the main parameters over the admissible tuples therefore leaves total weight
```
≫ X/(P^m (log X)^(m+1)).
```

For any fixed integer c∈(X,2X], the number of tuples that can plant squares at c is bounded in terms of m,ρ,β alone: at each i, the product of the distinct choices of `p_i²` divides `n_i!+c≤3X^β`, while every p_i>P. Thus the O(√X) proper prime powers c contribute at most `O_(m,ρ,β)(√X log X)` total weight, negligible. Dividing the remaining weighted count by `log(2X)` gives
```
≫ X/(P^m (log X)^(m+2))
```
prime-shift/tuple pairs.

## 3. Exact depth and the elementary large-square tail

The depth at a planted p_i exceeds two only when its class lifts to the single stronger congruence modulo `B²p_i`. For each tuple and i the count of **integers** c in that progression is `O(X/P^(2m+1)+1)`. Using at most `O(P^m)` tuples gives total error `O(X/P^(m+1)+P^m)`, negligible compared with the prime-pair lower bound since ρ>0 and `2Γ<1).

For a nondesignated row n≤N, any extra square owner p>P outside B gives a joint CRT condition modulo `B²p²`, hence at most `X/(B²p²)+1` integers c per tuple and p. Planted primes do not hit the row by their admissibility. Summing over p>P up to `sqrt(n!+2X)=O(X^(β/2))`, using even the integer sum `sum_{k>P}1/k²=O(1/P)`, gives an error over all N rows of
```
O(N [ X/P^(m+1) + P^m X^(β/2) ]).
```
This is negligible with the strict margin `2Γ+β/2<1`. Divide the final pair count by the previously bounded tuple multiplicity per c, proving the theorem.

## 4. The longer-prefix variant

Fix a β in the stated larger range and a `θ_0∈(1/5−2/90935,1/5−1/90935]` with `β θ_0<1`. Choose `Γ` small as specified below. Set `Z=X^(1/4)`. In the CRT bound in §3 first restrict to `P<p≤Z`, giving only `O(N[X/P^(m+1)+P^m Z])` errors, negligible when `2Γ+1/4<1`. The remaining clean rows are now free of every square through Z (also at planted primes by admissibility).

Here is an elementary uniform power-saving count for clearing squares through Z in any interval of length X whose integer elements `M` are positive and bounded by `3X^β`. Put `D_0=X^(3/8)` and
```
u(M)=product_{p≤Z, p²|M} p.
```
When `u(M)≤D_0`, the truncated divisor sum `sum_{d≤D_0, d|u(M)} μ(d)` is the exact clearance indicator. If `u(M)>D_0`, greedy multiplication supplies a divisor d in `(D_0,D_0 Z]` with `d²|M`. The count of such exceptional M is at most
```
sum_{D_0<d≤D_0 Z}(X/d²+1)=O(X^(5/8)).
```
Each exceptional term has error bounded by `1+τ(M)≪_ε X^ε` for every fixed ε>0, by the ordinary divisor bound and fixed β. Summing the truncated divisor sum by counting progressions gives `X product_(p≤Z)(1−1/p²)+O(X/D_0+D_0)`. The product differs from `6/π²` by `O(1/Z)). The number passing all squares through Z is consequently `6X/π²+O(X^(3/4))`.

For a nondesignated row the relevant interval is the translate `(X+n!,2X+n!]`, at height between X and `3X^β`. By [Pandey's Theorem 1.1](https://arxiv.org/html/2608.06682v1), an interval at height u of length `u^θ_0` has squarefree count `(6/π²)u^θ_0+O(u^(θ_0−σ))`, with σ>0 depending on θ_0. Tile the translated interval by complete such successive blocks, rounding endpoints with an O(1) loss per complete block, and a terminal piece of length `O(X^(β θ_0))`. Since all complete blocks have length ≫`X^θ_0` and start ≥X, this gives the total squarefree count `6X/π²+O_β(X^(1−τ))` for some fixed τ>0, uniformly in n. Subtracting from the small-square clearance count proves that only `O_β(X^(1−min(τ,1/4)))` integer shifts on that row pass through Z but have a further square. This bounds losses in shift/tuple pairs too, up to the fixed tuple multiplicity. After summing N rows the loss is negligible if `Γ<min(τ,1/4)`. Exact planted depths are handled unchanged.
