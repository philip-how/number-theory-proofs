# Actual independent fixed-shift contacts avoid short rational index relations on density-one rows

1 January 2027. Fix integers a≥2, c≠0 with |c|>1 and gcd(a,c)=1, hence a and −c multiplicatively independent modulo sign. Let N_n=a^n+c. The following exclusion concerns actual prime divisors (not just squares), at arbitrary heights, whose exponent n has a short affine relation modulo that same prime. It provides a new polynomially growing near-rational corridor restriction, not elimination of all high singleton owners.

Let X≥3, 1≤U,V≤X, V<X, Y>max(U,2), and 0<θ≤1 fixed. Define a counted pair to be X<n≤2X, prime p>Y dividing N_n, with at least one relation
    p | u n+v,   1≤u≤U, |v|≤V  (integers).
Then the number of such actual pairs is at most
    ≪_{a,c,θ} UV (X Y^{-2/3}+X^θ)
          + (U³V X^{2−2θ}+U²V² X^{1−θ})/log X.       (1)
If Y≥X^θ, omit the first term entirely. The bound counts pairs, not merely center rows, and is uniform for growing U,V. As N_n is coprime to ac, all relevant primes are units for the base and target.

Consequently, for fixed nonnegative α,β,γ with U=X^α,V=X^β,Y=X^γ, if
    5α+3β<1,   α+β<2γ/3,
then on all but O(X^{1−ε}) center rows (some ε>0 depends on the parameters), simultaneously every actual prime divisor p>X^γ has no such relation. This holds on relative-density-one prime rows as well. The optimized θ is (2+2α)/3. For the high-owner region p≥X, the simpler sufficient restrictions
    3α+β<1,   2α+2β<1
follow from the direct large-p bound with θ=1 (allow Y slightly below X or include p=X harmlessly). In particular any fixed ε>0 gives no actual p≥X on the rational index corridors with 1≤u≤X^{1/4−ε}, |v|≤X^{1/4−ε}, on relative-density-one prime and density-one integer rows. These statements include every repeated owner in the stated sectors, regardless of native or ordinary status.

## 1. Actual supporting order spectrum

For each prime p dividing some N_n, d_p=ord_p a and −c∈<a> mod p; their joint order is d_p. The elementary rank-two collision inventory gives
    Σ_{p>Y, supporting} 1/(p d_p) ≪_{a,c} Y^{-2/3}.       (2)
For completeness, on a dyadic height band p~Z, count supporting primes with d_p≤D by collision of the (ceil√D+1)^2 monomials a^i(−c)^j in a group of size≤D. The product of O(D) nonzero relation numerators has logarithmic size O_{a,c}(D^{3/2}) by rational multiplicative independence. Since p~Z, their number is O(D^{3/2}/log Z). Summing 1/d_p by dyadic bands up to D=Z^{2/3} gives O(Z^{1/3}/log Z) (a weaker O(Z^{1/3}) suffices); the remaining primes contribute ≤O(Z/D). Divide by p~Z and sum over prime-height dyads to get (2).

For Y<p≤X^θ, an actual p|N_n fixes the unique tame exponent class n modulo d_p if any. Since p>U≥u, u is a unit modulo p, so the relation p|un+v fixes n modulo p. As p∤d_p, CRT yields at most one affine residue class modulo p d_p. For each u,v the row count is ≪X/(p d_p)+1. Summing using (2), and counting the at most (2V+1)U=O(UV) relations, proves the first term.

## 2. Large primes transfer to actual small two-base markers

Let p>X^θ and p|un+v. Since V<X<n and u≥1, un+v>0. Write un+v=pk with k positive. For each u,
    k≤(2uX+V)/X^θ≤3u X^{1−θ}.
The actual tame contact gives a^{un}≡(−c)^u mod p. Fermat gives a^{pk}≡a^k mod p, hence
    a^{k-v}≡(−c)^u mod p.
Thus p divides the nonzero integer marker
    B_{u,v,k}=a^{max(v-k,0)}[(−c)^u−a^{k-v}].
This clears any negative exponent, and is nonzero by independence (u≥1). Its log absolute height is O_{a,c}(1+u+k+V). Each such marker has at most O_{a,c,θ}((1+u+k+V)/log X) prime divisors exceeding X^θ, as each contributes ≥θ log X to its log radical. A choice of u,v,k,p determines at most one center n=(pk−v)/u. This counts actual pairs directly, with harmless overcounting across relation choices.

Sum over u≤U, |v|≤V and k≤3uX^{1−θ}. Since X^{1−θ}≥1, the contribution to the count is
    ≪ V/log X · Σ_{u≤U} [u² X^{2−2θ}+(u+V+1)u X^{1−θ}]
    ≪ (U³V X^{2−2θ}+U²V² X^{1−θ})/log X.
This proves (1). Notice we did NOT sum a +1 residue count over all high primes; their actual transfer to smaller integer markers absorbs the rounding.

In the high sector p≥X, the same calculation uses k≤3u, with θ=1. If α=β=0 the actual p large is impossible pointwise by bounded marker size, not just negligible density. More generally, for fixed integers u,k>0 and |v|≤H, p|N_n and un+v=pk imply log p≪_{a,c}u+k+H. Thus around each fixed rational ratio p/n=u/k, the actual prime-contact corridor has logarithmic additive exclusion for sufficiently small constants, uniformly at every depth. The polynomial corridor result counts a much wider collection simultaneously on density-one rows.

## 3. Arithmetic refinement for actual square contacts

If in addition p²|N_n and p|un+v, then
    (−c)^u a^v≡a^{pk} mod p².
Raising to p−1 gives
    ((−c)^u a^v)^{p−1}≡1 mod p²,
even for signed v (the bases are p-units). Thus every such actual square contact is a genuine mixed Wieferich prime for the corresponding fixed or moving rational base a^v(−c)^u; the base is never ±1 by independence. This is an exact square-sensitive restriction beyond the first-power counting bound, not a rarity theorem for mixed Wieferich primes. If the actual tame contact is specified, this mixed relation is equivalent to p² contact when p∤u: taking principal logarithms modulo p² gives u times the original principal-digit difference, which vanishes iff the difference vanishes. A short relation does not imply either base is individually Wieferich.

## 4. Exponent bookkeeping

Divide (1) by X. For U=X^α,V=X^β,Y=X^γ, the first relative term is X^{α+β−2γ/3}, and the rounding term X^{α+β+θ−1}; the two large-marker terms have exponents 3α+β+1−2θ and 2α+2β−θ. Setting θ=(2+2α)/3 balances rounding and main-marker exponents at (5α+3β−1)/3. Under 5α+3β<1, θ<1 and the remaining exponent 2α+2β−θ=(4α+6β−2)/3<0 as well. With strict assumptions all errors have fixed power saving; log factors are immaterial, including on prime-center sampling. When p≥X the small-prime contribution is not needed and the conditions in the statement make the two θ=1 terms power-saving.

This is a necessary actual contact exclusion in polynomially large rational strips. It does not cover high p whose associated affine relation requires larger coefficients; the existence of a generic small relation by pigeonhole or Dirichlet approximation does not meet these simultaneous size bounds. In particular no unrestricted fixed-shift squarefree infinitude claim follows.

## 5. Stronger large-prime count using the rational index integrality

The direct marker count above can be sharpened by exploiting that the recovered center n must be an integer. This improves the polynomial corridor to simultaneous coefficients of size X^{1/3−ε} in the high-owner region p≥X. More generally, for every fixed ε>0 the large-prime term in (1) can be replaced by
    ≪_{a,c,θ,ε} X^ε [ (U³+U²V)X^{2−2θ} + U V² X^{1−θ} ].       (3)
The log saving is discarded to simplify the expression; X^ε absorbs uniform divisor estimates.

Indeed for each u write t=k−v, so the actual marker now depends only on u,t:
    a^t≡(−c)^u mod p,   n=[p t+(p−1)v]/u.
Let g=gcd(p−1,u), a positive divisor of u. Integer n forces g|t. Dividing the congruence mod u by g also forces v into a single residue class modulo u/g (because (p−1)/g is invertible there). For fixed u,t,p, the restrictions |v|≤V and X<n≤2X limit v to an interval of length O(min(V,u X^{1−θ})), since p−1≫X^θ. Put K=uX^{1−θ}, M=min(V,K). Then the number of eligible v is O(1+Mg/u). The exponent marker parameter |t|≤3K+V and g≤u≤K. Among these t multiples of g, the sum of log heights of the nonzero integer markers after clearing denominators is O((K+V)^2/g) (there are O((K+V)/g) choices, each log height O(K+V)). Each prime p>X^θ divides some such marker, with at most its log height divided by θ log X primes per marker. Hence for fixed u,g, summing over eligible t and p with gcd exactly g and then v gives count
    ≪ (K+V)^2 (1/g+M/u)/log X.
No equidistribution in progression p≡1 mod g is assumed; retaining the marker prime bound for this subset is sufficient. Sum over g|u and use τ(u)=O_ε(X^ε) uniformly u≤X. Expanding (K+V)^2≤2(K²+V²), use M≤V on the K² M/u term and M≤K on the V² M/u term. Summing over u≤U gives
    Σ K² ≪ U³ X^{2−2θ},
    Σ V² ≤ U V²,
    Σ K² M/u ≪ U²V X^{2−2θ},
    Σ V² M/u ≪ U V² X^{1−θ}.
This proves (3) since θ≤1. If Y≥X^θ, it covers all primes in the claimed range.

Set U=X^α,V=X^β. In the large sector p≥X (θ=1), it suffices now that
    3α<1,  2α+β<1,  α+2β<1.
In particular α=β=1/3−ε works, uniformly on all but power-saving many integer or prime center rows. For general Y=X^γ and mixed smaller heights, the first term of (1) is unchanged. Balance rounding with (3) using
    θ=(2+max(2α−β,α))/3.
It lies in (0,1) under the following strict sufficient conditions:
    α+β<2γ/3,
    5α+2β<1 if β≤α, or 4α+3β<1 if β≥α.
The relative main marker and rounding exponent is then [3α+3β+max(2α−β,α)−1]/3<0; the remaining exponent α+2β−θ is also negative (when β≥α, 2α+6β−2<0 by the stated condition; if β≤α, α+7β<2 follows from 5α+2β<1 and β≤α). Choose the small divisor-loss exponent in (3) below the strict margins.

Thus a genuine actual prime divisor in either the high native or ordinary sector, on the stated density-one rows, cannot have a moderately short rational index relation of these simultaneous lengths. This uses a divisibility compatibility unique to the actual recovered n, not just a count of prime factors of arbitrary S-unit markers. The larger generic relation from Dirichlet remains outside the established corridor.

## 6. Stronger ordinary-squareowner corridor

For actual square contacts at odd p with v_p(a^{d_p}−1)=1, the same proof improves in two ways. In this section the low prime cutoff Y need not exceed U: the low sector makes no use of p>U, while the high sector explicitly takes X^θ>U. First, the lifted contact (if it exists) already fixes a unique residue class n modulo p d_p, regardless of which small rational index relation is chosen. Consequently for Y<p≤X^θ the number of rows with even one such actual ordinary square contact (with or without an affine index relation) is
    O(X Y^−2/3 + X^θ),
without the factor UV. This is simply the rank-two supporting-prime reciprocal sum together with one rounding error per prime.

Second, for p>X^θ>2V, any fixed u and marker exponent t=k−v from Section 5 fixes p among prime divisors of the nonzero marker a^t−(−c)^u. For any of those p, all physical square contacts share a single n residue mod p. Hence v≡−u n mod p can take at most one value in [−V,V]. The recovered n=(p(t+v)−v)/u is then unique, if integral and in range. Since |t|≤3u X^{1−θ}+V, the marker inventory summed over u,t bounds this high sector by
    O((U³ X^{2−2θ}+U V²)/log X).
This holds without any divisor-count loss and without assuming the affine form primitive, provided p>U as in the main theorem. The log height of each nonzero marker is O(u+|t|), and θ≤1 makes u≤uX^{1−θ}. The count is for actual square contacts, so no artificial lifted-phase condition is being imposed.

In particular for U=X^α, V=X^β, Y=X^γ, γ>0, α<1/3 and α+2β<1, choose a fixed θ with
    max(α,β,(1+3α)/2)<θ<1.
The union of both height sectors has a power-saving exceptional set on integer rows and prime-center rows (the latter by the prime number theorem). The same high bound applies directly for p>X by θ=1, without the low-prime term. These conditions remove the simultaneous constraint on UV relative to Y, sharpen the asymmetric high-height region, and are strictly stronger for ordinary square contacts than the all-prime-divisor corridor. For example, even a lower cut-off Y=(log X)^A with A>3/2 gives a relative-density-zero exception on prime-center rows, using the ordinary low-sector bound and the high polynomial saving.

For unknown common-Wieferich primes with v_p(a^{d_p}−1)≥2, the lifted square contact does not generally fix a unique n mod p. The extra restrictions in this section do not apply to them; the earlier all-prime-divisor corridor remains valid. Neither of these results rules out high ordinary contacts lacking short rational index relations.
