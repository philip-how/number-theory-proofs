# Repeated rough composite contacts: average-fibre and multi-prime refinements

This is a counting result about rough composite divisors of factorial shifts, not a row-count theorem or a fixed-shift squarefree-infinitude result.

Fix a nonzero integer polynomial f. Let F(n)=|n!+f(n)|, ignoring F(n)=0, and let R_{k,J}(x) count distinct integers d≤x for which d divides F(n) at some integer n≥1, P^-(d)>n, and at least J distinct primes p satisfy p^k|d (k≥2, J≥1). Here P^- denotes the least prime factor. Write λ=(k−1)J and L=log x.

For fixed k,J,

R_{k,J}(x) ≤ x exp(−(C_{k,J}−o(1))√(L log L)),

where C=√(5/3) when λ=1 and C=2√(λ−3/5) otherwise. For moving integers k,J with λ→∞ and λ=o(L/log L),

R_{k,J}(x) ≤ x exp(−(2−o(1))√(λ L log L)).

All implied constants in the latter statement may depend on f but not k,J. The o(1) is along such a sequence of parameters.

In addition, for fixed j≥2 and k≥2, the number of these divisors having exactly j distinct prime factors and at least one prime of multiplicity ≥k is

O_{f,j,k,ε}(x^{(j+3/5)/(j+k−2/5)+ε}).

The proof combines the rough-divisor Rankin argument of [factorial-repeated-composite-divisor-count.md](factorial-repeated-composite-divisor-count.md) with the depth-one average-fibre theorem of [factorial-residue-fibre-average.md](factorial-residue-fibre-average.md). Specifically, if g(q) counts 1≤n<q with q|F(n), then g(q)≪_f q^{2/3} and

Σ_{P≤q<2P} g(q) ≪_f P^{8/5}(log(3P))^{O_f(1)}

(prime q), with finite exceptional primes absorbed into constants. Ignoring F(n)=0 cannot increase g. Factorial residues for n<q are units, so there is no loss from the unit-domain proviso in the fibre theorem.

## 1. Euler product bound

The number of distinct primes p>n dividing F(n) is O_f(n), since log F(n)≪_f n log(3n). For 0<δ<1/10 and s=1−δ, uniformly for n≤Z (Z≥3),

log ∏_{p>n,p|F(n)} (1−p^{−s})^{−1}
 ≪_f 1+ Z^δ(log Z)^{δ−1} loglog(3Z).

Indeed log(1−p^{-s})^{-1}≪p^{-s}. For n≤exp(1/δ), the O_f(n) bound and p>n give O_f(n^δ)=O_f(1). Otherwise split at n log n. Partial summation with the elementary Chebyshev bound π(y)≪y/log y gives

Σ_{n<p≤n log n} 1/p ≪ loglog(3n)/log n.

Thus the small-prime contribution is O_f(n^δ(log n)^{δ−1}loglog(3n)); the remainder is O_f(n(n log n)^{−s})=O_f(n^δ(log n)^{δ−1}). For u=log n≥1/δ, e^{δu}u^{δ−1} is increasing, as is loglog(3n); hence replace n by Z.

## 2. Rankin with the smallest designated repeated prime

Any counted d admits J chosen distinct repeated primes. Overcount by all choices, denoting their smallest prime by q. Then n<q. For a fixed n,q, each of the remaining J−1 primes is ≥q, divides F(n), and their number of choices with each weighted by p^{-ks} is bounded by

(C_f q^{1−ks})^{J−1}.

We may use ordered choices throughout. After removing one k-th power of each designated prime, the remaining factor d' uses only primes dividing F(n) and exceeding n; unrestricted geometric sums over these primes overcount its divisibility constraint. Rankin's bound 1_{d≤x}≤(x/d)^s gives, in a q-range I,

R_{k,J}(x;I) ≤ x^s C_f^{J−1}
Σ_{q∈I} g(q) q^{J−1−kJs}
 sup_{n<q,F(n)≠0}∏_{p>n,p|F(n)}(1−p^{-s})^{-1}.

This estimate uses only the first-order contact q|F(n), despite counting higher powers in d. The same d or n occurring multiple times is harmless.

For a large pivot q≥Y, a simpler bound does not refer to n at all. All J chosen primes are ≥Y, hence counting multiples of their product of k-th powers yields

R_{k,J}(x;q≥Y) ≤ x(Σ_{m≥Y} m^{-k})^J ≤ x 2^J(Y−1)^{−λ}

for integer Y≥2 (the integral bound also works when k grows). We may partition with real Y using ceiling and adjust Y−1; later Y is exponential and log(Y−1)=log Y+o(1).

## 3. Fixed parameters

Let S=√(L log L), and choose fixed ε∈(0,1/2), η>0 small, A>η. For small pivot q<exp(ηS), use δ=(1−ε)log L/(ηS). Section 1 gives a uniform Euler log bound o(S). Since s>.9 for x large, the pointwise fibre bound yields a convergent sum:

Σ_q g(q)q^{J−1−kJs} ≪_f Σ_{m≥2}m^{−1/3+J(1−ks)} ≪_f 1.

Indeed k≥2 and s>.9 give exponent≤−17/15<−1. The small pivot range contributes at most x exp(−((1−ε)/η−o(1))S).

For medium pivots exp(t)≤q<exp(t+1), ηS≤t≤AS, take δ=(1−ε)log L/t. Section 1 with Z=exp(t+1) gives Euler log o(S) uniformly. The average fibre bound (a bounded number of dyadic intervals covers this stratum) gives Σ g(q) ≪_f exp(8t/5)(t+1)^{O_f(1)}. Since J−1−kJs<0, use q≥exp(t), and absorb the correction kJδt=O_{k,J}(log L). Thus, writing a=t/S, a stratum contributes at most

x exp(−((1−ε)/a+(λ−3/5)a−o(1))S).

Using intervals beginning exactly at ηS with unit width, truncated at AS if necessary, avoids a boundary loss. The O(S) intervals have negligible cost in the logarithm. Large pivots q≥exp(AS) contribute at most x exp(−(λ A−o(1))S).

When λ=1 choose A=√(5/3). At ε=0, a^{-1}+(2/5)a decreases on 0<a≤A and equals A at A. For small ε the lower bound throughout η≤a≤A is at least A−ε/η. Choose η sufficiently small that the small-pivot exponent exceeds A, then let ε→0. When λ≥2, the AM–GM inequality gives a medium-pivot exponent ≥2√((1−ε)(λ−3/5)). Choose A with λA≥2√(λ−3/5), and η sufficiently small, then let ε→0. This proves the asserted fixed-parameter constants.

## 4. Moving parameters

Suppose λ→∞ and λ=o(L/log L). Define S_λ=√(L log L/λ), Λ=λ S_λ, so S_λ/log L→∞ and λ log L=o(Λ). With fixed ε,η,A use the identical partition and δ choices, replacing S by S_λ. In small and medium ranges δ→0 uniformly. Section 1 with Z=exp(t+1), t comparable to S_λ, gives Euler log

O_f(1+L^{1−ε} t^{δ−1} log(3t))=o(Λ).

Indeed t^δ=L^{o(1)}, log(3t)=O(log L), and S_λ Λ=L log L. The small range uses t=ηS_λ. Also C_f^J and 2^J cost O_f(λ) in the logarithm since J≤λ; kJ≤2λ; kJδt=O(λ log L)=o(Λ). The convergent pointwise sum in §3 was bounded uniformly in k,J. Polynomial factors from the average-fibre theorem and the number of strata contribute o(Λ).

The small-pivot exponent in units Λ is (1−ε)/η−o(1), the medium exponent is

(1−ε)/a+(1−3/(5λ))a−o(1) ≥2√((1−ε)(1−3/(5λ)))−o(1),

and the large-pivot exponent is A−o(1). Take A=3 and η small, then let ε→0. This proves the moving theorem, with no hidden dependence on fixed k or J in the error estimates.

## 5. A fixed number of distinct prime factors

Fix j≥2. For a repeated q≤Y choose its other j−1 prime factors among primes exceeding n and dividing F(n), in O_{f,j}(q^{j−1}) ways for each row n<q. Exponents of those primes and q are each bounded by log x/log 2, so this counts at most

O_{f,j}((log x)^j Σ_{q≤Y} g(q)q^{j−1})
 = O_{f,j}(Y^{j+3/5}(log(3Y))^{O_f(1)}(log x)^j).

The final estimate follows by dyadic summation of the average fibre bound. If no repeated prime q≤Y exists, count all multiples of q^k for q>Y, at most O_k(xY^{−(k−1)}). Balance with Y=x^{1/(j+k−2/5)} and absorb logarithms into x^ε. This proves the stated bound. For example j=k=2 gives exponent 13/18+ε, including contacts of the form q²r with distinct primes q,r (and allowing higher multiplicities).

## Scope

No claim is made about the number of actual rows having a repeated exterior prime, since d can be much larger than x and infinitely many rows may have just one repeated prime. These estimates restrict the supply of repeated rough moduli, including multi-prime and large-depth regimes, not the unrestricted singleton-owner problem. They are unconditional but do not establish fixed-shift squarefree infinitude.

## 6. Saturated repeated-multiplicity budget: a power-saving law

There is a different regime at the scale L/log L. Suppose k,J vary with x and

α_x=(k−1)J log L/L → α>0,   β_x=kJ log L/L → β<∞.

Necessarily α≤β≤2α. If β>1, eventually no such rough divisor exists. If β≤1, then

R_{k,J}(x) ≤ x^{1−C(α,β)+o(1)},

where C(α,β)=2√α−α if β≤√α, and C(α,β)=β+α/β−α if √α≤β≤1.

In particular, at β=1 there are at most x^{o(1)} candidate moduli. This range admits a direct combinatorial proof, without the averaged fibre estimate.

Let K=kJ. For a counted divisor d and witness n, since K→∞ and F(n) is finite for each fixed n, we have n→∞. For large n, F(n)≤2n!≤2n^n. The designated prime powers yield

(n+1)^K ≤ d ≤ F(n) ≤ 2n^n.

Thus K≤n (take logs and use integrality). Moreover (n+1)^K≤x. Therefore b=log n/log L lies in

log K/log L ≤ b ≤ 1/β_x.

The lower bound tends to 1; if β>1 there are eventually no such rows. For β≤1, the possible n number at most exp(L/K)=L^{O(1)}.

With a row fixed, let Ω(d) count prime factors with multiplicity, and ω(d) count distinct prime factors. Since all primes dividing d exceed n,

Ω(d)≤U=L/log(n+1),     Ω(d)−ω(d)≥λ,

so h=ω(d)≤U−λ. There are at most C_f n eligible primes dividing F(n). To count all such divisors at a fixed h, choose at most (e C_f n/h)^h unordered sets of labels and then at most 2^{floor(U)} exponent vectors (the sum of the numbers of compositions of integers l≤floor(U) into h positive parts). Empty choices when h exceeds the number of eligible primes can simply be dropped.

Write T=L/log L. Uniformly in this b-interval, U≤T/b=O(T) and h≤T(1/b−α_x). Also

h log(e C_f n/h)
= h[(b−1)log L+loglog L+log(e C_f)] +h log(T/h)
≤ (b−1)_+ (1/b−α_x)L+o(L),

using h log(T/h)≤T/e for every h>0. The error is uniform since b stays in a compact positive interval, h=O(T), and no choices exist if 1/b−α_x<0. The exponent-vector count, number of h values, and number of witness n all cost exp(o(L)). Hence the exponent of x in the final count is at most the maximum of (b−1)(1/b−α) over 1≤b≤1/β, plus o(1).

This is 1 minus the minimum of 1/b+α b−α. The minimum is attained at 1/√α if β≤√α and at 1/β otherwise. This proves the stated power saving, again for candidate moduli rather than the unrestricted row-owner problem.
