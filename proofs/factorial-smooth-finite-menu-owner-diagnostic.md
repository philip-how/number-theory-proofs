# Finite-menu exterior square-owner compatibility with near-factorial profiles

AI-assisted proof note, 30 December 2026. These constructions concern genuine integer square divisors of **perturbed** factorials n!u, not the actual n!. They show limitations of using only smoothness, leading valuation distributions, logarithmic size, and finite menus to resolve Erdős #1102. Unlike the prior [prime-square multiplier barrier](factorial-prime-square-multiplier-barrier.md) and [sparse-seam exact masks](factorial-squarefree-masks-with-sparse-seams.md), the main perturbation here is n-smooth and has only a polylogarithmic logarithmic size change; its scope is one row and prescribed owners, not exact exclusion of unassigned square factors or across-row recurrence.

Fix a finite menu of K distinct nonzero shifts c_i. For every sufficiently large n, choose any K distinct primes p_i∈(n,2n] (possible by PNT). Put M=∏p_i². For each i, p_i∤c_i n!, so CRT specifies a unit a mod M via a≡−c_i/(n!) mod p_i². Then any positive u≡a mod M gives actual exterior p_i²|n!u+c_i simultaneously. We prove the existence of n-smooth such u with log u=O_K(log²n) unconditionally, for every fixed K. Under Dirichlet GRH we get a much shorter multiplier made of distinct primes in (n/2,n], even for growing menus, as detailed below.

## 1. Uniform character cancellation for these bounded-rank moduli

**Lemma.** Fix K and t>1. For any K distinct primes p_i∈(n,2n] and every nonprincipal Dirichlet character χ modulo M=∏p_i², one has
```
|Σ_(x∈I∩Z) χ(x)| ≪_(K,t) X n^(−δ)
```
for some fixed δ(K,t)>0, where X=n^t and I is any interval of length at most X. This uses only Weil bounds for complete rational-function sums over a single prime field and repeated van der Corput with shifts divisible by individual p_i. There is no GRH assumption. All characters (including imprimitive ones) are treated. The method is the standard q-van der Corput/Postnikov framework specialized to a bounded number of prime-square factors; see related work [Irving, Character sums to smooth moduli](https://arxiv.org/abs/1503.07156), and [Chang, Short character sums for composite moduli](https://math.ucr.edu/~mcc/paper/143%20Char060114.pdf). No general character-sum novelty is claimed.

**Differencing framework.** For a function f bounded by one on a finite interval and zero outside it, define Δ_a f(x)=f(x+a) overline(f(x)). Given H≥2 and H d≤X, shift-average the sum S=Σ_x f(x) over h=1,…,H, then use Cauchy-Schwarz on the union of shifts of the support (length O(X)). Expanding the squared average gives
```
(|S|/X)^2 ≪ 1/H + (1/H) Σ_(1≤h<H) |Σ_x Δ_(hd) f(x)|/X.
```
Apply this successively with fixed steps d_1,…,d_r, provided each Hd_i≤X, and use Jensen on each iteration. Inductively for r≥1,
```
(|S|/X)^(2^r) ≪_r 1/H + H^(−r) Σ_(1≤h_i<H) |Σ_x Δ_(h_r d_r)…Δ_(h_1 d_1) f(x)|/X.
```
Indeed square the previous bound, use Jensen to move the square inside the tuple average, and apply the one-step bound to each correlation (its support is still the intersection of finitely many translates of the original interval, and hence a consecutive interval of length at most X). The r=0 case needs no bound. Let H=floor(n^η), η fixed with 0<η<min(1,t−1)/2. All steps chosen below are primes p_i, so their shift ranges are O(nH)=o(X). The tuple correlation is a product over the 2^r subset sums s_ε=Σ ε_l h_l d_l of shifted values χ(x+s_ε) or their complex conjugates, with alternating signs (or zero where a support intersection or unit condition fails).

**Killing the unwanted components.** Write χ=∏χ_i by CRT, each χ_i modulo p_i², and select one nonprincipal component χ_j. On the principal unit group of p_i², any χ_i has form χ_i(1+p_i y)=exp(2πi a_i y/p_i) for fixed a_i mod p_i (a_i=0 in the tame case). Hence on units x one has
χ_i(x+h p_i) overline(χ_i(x)) = exp(2πi a_i h x^(−1)/p_i).
This is periodic modulo p_i. Thus two successive differences with steps h p_i and h' p_i kill χ_i, giving 1 on units, regardless of tame or wild type. It remains true with arbitrary pre-existing shifts of x and conjugations, since on each shifted unit factor the identical identity applies; equivalently multiplicative difference operators commute on unit products. For each i≠j use two such differencing steps, both base d=p_i. Because the number of underlying shifted factors is bounded by a constant depending only on K, points x for which any of their arguments is zero modulo a killed p_i number O_K(X/n+1) on the surviving interval. Outside those masks, every component except χ_j is now identically one. There are at most 2(K−1) steps so far.

**Remaining tame component.** If χ_j is nonprincipal but tame, it is a nontrivial multiplicative character of F_(p_j). For all but O_K(H^(r−1)) differencing tuples, the subset sums of all r current shifts are distinct modulo p_j: each equality between two different subsets is a linear congruence with some coefficient ±d_l nonzero modulo p_j (because current d_l=p_i≠p_j), and holding other h's fixed determines at most one h_l∈[1,H). If r=0 there is only one subset sum and no collision. On a good tuple the final periodic function modulo p_j is a multiplicative character of a product of distinct linear factors with exponents +1 or −1. Those valuations are not all divisible by the character order, so the Weil rational-function bound is O_K(√p_j) for its complete sum, with zero values assigned at roots or poles.

**Remaining wild component.** If χ_j is wild, a_j≠0 mod p_j. Take one extra difference with base step p_j. Provided the subset sums of the earlier shifts are distinct modulo p_j (the same bad-tuple bound, independent of the last h), the final function away from its finitely many poles is
```
exp((2πi/p_j) a_j h Σ_ε (±1)/(x+s_ε)).
```
Here 1≤h<H<p_j, each pole is simple and its coefficient nonzero. Thus the rational function cannot be of Artin-Schreier form g^p−g+constant, whose poles have order divisible by p. The Weil additive rational-function bound gives O_K(√p_j) for the complete sum. This also applies when there were no earlier shifts (K=1), with just one simple pole. The tame component of χ_j has disappeared in this last difference.

In either case the periodic function on a good tuple has its sum on every interval of length ≤X bounded by O_K(X/√n+n), by full periods and at most one remainder of length p_j≤2n counted trivially. Reintroducing killed-component masks changes this by O_K(X/n+1). Thus its normalized absolute value is O_K(n^(−min(1/2,t−1))). Bad tuples have proportion O_K(1/H), and normalized correlation at most 1. Substituting into iterated differencing with r≤2K−1 gives a fixed power saving (constant losses absorbed), proving the lemma. The tame K=1,r=0 case uses the direct periodic sum. Standard complete rational-function bounds used here are precisely the multiplicative and additive Weil bounds in their nondegenerate cases, with at most O_K(1) distinct linear factors or simple poles. See for instance the rational-function statements in [Cochrane et al., Using Stepanov's method for exponential sums](https://www.math.ksu.edu/~cochrane/research/stepmix.pdf).

## 2. Unconditional smooth multiplier: Fourier inversion

Take any fixed 1<t<√e, X=floor(n^t), and let S be all n-smooth positive integers up to X. They are units mod M because all p_i>n. Since t<2, a non-smooth m≤X has exactly one prime factor >n, so the non-smooth count is Σ_(n<p≤X)floor(X/p)=X(log t+o(1)) by Mertens reciprocal-prime asymptotic and π(X)=o(X). Thus |S|=(1−log t+o(1))X>X/2.

For every nonprincipal χ mod M, the lemma gives cancellation o(X) over the entire interval [1,X]. Removing non-smooth integers at cost at most their count yields
```
|(1/|S|)Σ_(u∈S)χ(u)| ≤ (log t+o(1))/(1−log t+o(1)) ≤ θ<1
```
uniformly. Take k=C_K log n independent samples from S. Their product Fourier coefficients are kth powers, bounded by θ^k. Probability that the product equals any specified unit a mod M is ≥1/φ(M)−θ^k>0 for sufficiently large C_K, by character orthogonality and M≤(2n)^(2K). Choose u as one such product. It is n-smooth and log u≤k t log n=O_K(log²n). Then F'=n!u itself is n-smooth, changes at most O_K(log²n) factorial prime-valuation coordinates (total increase in exponents is at most log u/log2), and has all prescribed actual exterior square owners p_i simultaneously. The weighted valuation-mass ratios at **every** depth subset (even a moving subset) also agree up to o(1). Indeed, if the changed primes are q_1<…<q_s with s=O_K(log²n), the original log mass on that support is at most n Σ_(i≤s) log(q_i)/(q_i−1)≤n Σ_(i≤s) log(i+1)/i=O_K(n(loglog n)^2), using q_i≥i+1 and the monotonic decrease of log x/(x−1). The new mass on that support differs by at most log u=O_K(log²n), so any reallocation is o(log(n!)). Nevertheless the exact factorial exponents were perturbed.

**Sharper fixed-menu height.** The same proof allows X=n(log n)^B and H=floor((log n)^(B/2)) for any fixed B>0. Since p_i≤2n, shifts still satisfy Hd_i=o(X); collision proportion is O_K(1/H), good normalized correlations are O_K(n^(−1/2)+n/X)=O_K(n^(−1/2)+(log n)^(−B)), and the same fixed number of differencing steps gives O_K((log n)^(−δ_K)) for some δ_K>0 (with B fixed). The proportion of non-smooth integers up to X is now at most Σ_(n<p≤X)1/p=O_B(loglog n/log n), from Σ_(p≤x)log p/(p−1)=log x+O(1). Thus the normalized character mean on smooth integers is O_K((log n)^(−δ'_K)) for some δ'_K>0. Character orthogonality needs only k=O_K(log n/loglog n) samples, giving the improved unconditional bound log u=O_K(log² n/loglog n) for every fixed menu.

**A modest unconditional growing-menu range.** For any fixed 0<κ<1/log 4, the previous X=n^t choice works uniformly for K≤κ loglog n (natural logarithms), even when the shifts vary subject to unit CRT target. To see this, use the same differencing argument with normalized tuple averages B_j at step j: Jensen and the one-step bound give B_(j−1)^2≤C(1/H+B_j) with absolute C. The final number of steps r≤2K−1; collision count has proportion O(4^r/H), the mask proportion is O(K2^r/n), and the complete Weil bound has multiplicative constant O(2^r) (the number of distinct linear factors/simple poles). All factors K,2^r,4^r are at most powers of log n in this range. Thus for fixed t>1 and η as before, the final average B_r is ≤n^(−δ_0) for some fixed δ_0>0, reducing δ_0 if necessary so that H^(−1)≤n^(−δ_0). Iterating gives B_0≤C' n^(−δ_0/2^r) with absolute C' chosen so C'^2≥C(C'+1). Since 2^r≤4^K≤(log n)^(κ log4), the result is o(1) uniformly. The smooth proportion >1/2 still gives fixed normalized bias θ<1, and k=O(K log n) samples cover all unit classes modulo M. Thus logu=O(K log²n) unconditionally in this slowly growing range. This does not permit arbitrary fast-growing menus.

A simpler unconditional variant for arbitrary fixed K preserves the small-prime factorial exponents **exactly** but permits one exterior prime factor in u: choose q0∈(2n,3n), impose u≡1 mod q0 as well as u≡a mod M, then Linnik gives a prime u≪(Mq0)^L in this reduced class. It necessarily exceeds n, and log u=O_K(log n). This shows size plus exact small-prime valuations alone do not contradict the menu either.

## 3. Conditional growing menus with distinct prime multiplier factors

Assume Dirichlet GRH in this section alone. Fix 0<κ<1/4 and allow 1≤K≤n^κ. Shifts and p_i may now vary with n, provided distinct exterior primes p_i∈(n,2n] can be chosen with p_i∤c_i (e.g. all shifts positive and <n). The CRT target is then again a unit a mod M. Let P be the number of primes ℓ in (n/2,n], and S' this set of primes, all units mod M. Here P∼n/(2log n). The standard GRH prime-character bound Σ_(ℓ≤x)χ(ℓ)logℓ=O(√x log²(xM)) for nonprincipal χ (via its primitive conductor ≤M and harmless imprimitive correction) implies uniformly
```
ε=max_(χ≠1) |(1/P)Σ_(ℓ∈S')χ(ℓ)| ≪ n^(−1/2) K² log^C n
 ≤ n^(−1/2+2κ+o(1)).
```
For clarity the factor K² comes from log² M=O(K² log²n), since M≤(2n)^(2K). Imprimitive primes are >n and so absent from S'.

Choose k=ceil(C_κ K) with fixed C_κ>2/(1/2−2κ). For each nonprincipal χ, let e_k be the kth elementary symmetric sum of the P unit values χ(ℓ), so e_k/binom(P,k) is the Fourier coefficient of the product of a uniformly random k-element subset of S'. For |z|=r<1 the product generating function satisfies
```
|∏_(ℓ∈S')(1+z χ(ℓ))| ≤ exp(P ε r + P r²/(1−r)),
```
using log(1+w)=w+O(|w|²/(1−|w|)) and the first power sum. Cauchy's coefficient bound and binom(P,k)≥(P/k)^k give
```
|e_k|/binom(P,k) ≤ [C max(ε,√(k/P))]^k.
```
Indeed take r=min(k/(P ε),√(k/P),1/2), with the first omitted if ε=0. Then P ε r≤k, P r²≤k, and k/(Pr)=max(ε,√(k/P),2k/P)≪max(ε,√(k/P)); also k=o(P) as κ<1/4. Thus the exponential factor contributes only an absolute constant to the kth root. Now √(k/P)≤n^(−(1−κ)/2+o(1)), so either term is at most n^(−1/2+2κ+o(1)), uniformly. The resulting Fourier bias is n^(−(1/2−2κ−o(1))k) < 1/φ(M), since M≤(2n)^(2K) and C_κ chosen with strict margin. Character orthogonality therefore supplies the target a as a product u of k distinct primes ℓ∈(n/2,n]. For fixed K this changes only O_K(1) factorial valuation coordinates by increments of one and gives log u=O_K(log n). For growing K≤n^κ it changes O_κ(K) coordinates and log u=O_κ(K log n)=o(n). In all cases F'=n!u remains n-smooth and satisfies the entire menu of actual p_i² owners, while its weighted factorial valuation masses at fixed residues differ by only O_κ(K log n)=o(log(n!)), since all changed primes originally had depth one.

These constructions establish a scoped diagnostic about perturbations. They neither realize the menu at u=1 nor assert that true n! has any particular exterior owner. They do not prove eventual squarefulness or squarefree recurrence for any fixed shifted factorial. The unconditional theorem holds for each fixed K and the specified logarithmically growing range; the polynomially growing menu statement explicitly assumes GRH and requires the unit CRT target.
