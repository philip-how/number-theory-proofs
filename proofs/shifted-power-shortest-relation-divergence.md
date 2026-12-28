# Finite directed unbounded-contact set forces divergence of inverse-square shortest tame relations

AI-assisted unconditional necessary condition, 28 December 2026. Strengthens the preceding nearly quadratic logarithmic native-count obstruction by replacing every global counting bound with a summability criterion involving actual shortest relation vectors. In particular it handles arbitrary irregular native-height counts. It is still a necessary condition/conditional recurrence theorem, not an unrestricted squarefree solution.

**Theorem.** Fix even a≥2 and odd b with |b|>1, gcd(a,b)=1. Let S={odd p∤ab: b∈<a mod p>} and E⊂S the primes with unbounded individual contact depths in a^n−b. For p∈S define the actual tame relation lattice and its shortest scaled length by
    Λ_p={(i,j)∈Z²: a^i≡b^j mod p},
    ℓ_p=min_{(i,j)∈Λ_p\{0}} max(3|i|,|j|).
If E is finite, then
                         Σ_{p∈S\E} 1/ℓ_p² =∞.              (1)
Consequently
                         Σ_{p∈S\E} 1/(log p)² =∞.           (2)
Equivalently, for the native contact-height counting function N(t)=#{p∈S\E:log p≤t}, the integral ∫_{2}^{∞} N(t) t^(-3) dt diverges. All primes in S\E are base-a Wieferich with exact original contact depth s_b<s_a. Thus if Σ_{p native to base a}1/(log p)^2 converges, EVERY fixed odd coprime shift |b|>1 has infinitely many distinct unbounded contact primes. For base2, the usual ±1 elementary case and extraction of the fixed 2-power from even shifts extend the corollary to all fixed nonzero shifts. No GRH/ABC used in the implication. The underlying global native reciprocal-log sum is not proved convergent.

The ℓ criterion (1) is stronger than the height criterion (2), since log p≪_{a,b} ℓ_p from the nonzero relation numerator. It permits convergence even for a large global native count if actual shortest relations happen to be long.

## 1. Fixed grid and sieve facts

Use the fixed exceptional-prime stabilization, frozen finite subset product, and two-dimensional actual grid of the preceding unanchored-grid theorem ([public proof](shifted-power-unbounded-contact-quadratic-native-growth.md)). Restated essentials:

Let d_p=ord_p(a). At a tame contact for p outside finite E, the odd-prime order lifting formula shows s_a>s_b, else unbounded lifts exist; principal-unit comparison then gives exact s_b. Pick n0 positive and large prime r0>all p∈E, and stabilize p∈E valuations in F0=a^n0−b^r0 by fixed exponent congruences n≡n0 mod H_n, r≡r0 mod H_r. H_r is reduced because its component orders divide p^h(p−1) for p<r0. For large T, use grid 1≤n≤U=floor(T/3), r prime in (T/2,T], with these fixed progressions. Grid size ≫UT/log T, every pair reduced. All rows F=a^n−b^r are nonzero and odd. Every prime factor of F outside S is 1 mod r because the coset of b in F_p^×/<a> has order r when b^r∈<a> but b not. Hence the S-part V of |F| satisfies V≡±(a^n−b) mod r.

Freeze additionally finitely many p∈S\E with d_p≤Z, no new progressions. For r>all frozen primes their valuations in grid rows are exact s_b when hit, so if no unfrozen native p appears, V ranges over a fixed finite set. The residue condition then forces a^n modr into a fixed finite set of targets. For almost all r in the prime block, ord_r(a)>sqrtT/(logT)^2 by the elementary product ∏_{k≤sqrtT/log²T}(a^k−1). Hence only o(U) choices n can hit those fixed targets per retained r. Altogether nearly every grid row must contain some unfrozen true native p. The sieve upper bounds can ignore the fixed progressions.

For a grid hit of p, a^n=b^r modp, so (n,r)∈Λ_p. Lattice determinant is d_p; it has projection onto r-coordinate equal to Z. In scaled norm max(|n|/U,|r|/T), let λ_p be shortest nonzero vector norm. Because T/4≤U≤T/3 for large T,
                       ℓ_p/T ≤ λ_p ≤ (4/3)ℓ_p/T.            (3)
Also d_p≥λ_p² UT by Blichfeldt, and consequently d_p≫ℓ_p². The logarithm of p is ≪ℓ_p by the rational relation numerator.

We use the following exact lattice prime-sieve upper bounds already proved self-contained in the preceding theorem. If d_p≤U, hits in this grid total at most O(UT/(d_p logT)) using the per-r progression bound. If d_p>U, let v shortest scaled vector; for λ<1 its second coordinate m=|v_2| is nonzero. Complete v to lattice basis v,w; gcd(v_2,w_2)=1 by projection. Each grid point i v+j w satisfies |j|≤J_0=2λ UT/d_p (determinant bound). Each line has O(1/λ) consecutive i choices; prime r along reduced line has at most O((m/φ(m))/(λ log(1/λ))) hits by the elementary Selberg interval sieve, valid for λ tending to zero (including polylogarithmic line length). Nonreduced lines yield at most one prime. If J_0≥(logT)^{C0} for a sufficiently large absolute fixed C0, the same elementary sieve bounds reduced line indices by O(J_0 φ(m)/m); thus totient factors cancel, yielding
                  #hits ≪ UT/[d_p log(1/λ)]                 (4)
in these many-line cases (λ→0, λ log(1/λ) bounded). If J_0<(log T)^C0, raw bound
                  #hits ≪ (logT)^C0/λ                       (5)
in few-line cases (λ<1). For any λ, scaled packing gives O((1+1/λ)^2) hits. These facts are deterministic geometry + one-variable sieve, not distribution of discrete logs.

## 2. Assume convergent shortest-vector sum

Suppose contrary to (1) that Σ_{p∈S\E}ℓ_p^{-2}<∞. Then Σ 1/d_p<∞. Choose fixed Z large AFTER the E-stabilization congruences so that Σ_{p:d_p>Z}1/d_p is a sufficiently small constant relative to grid lower bound. All unfrozen p with d_p≤U together hit at most one quarter of the grid, by the first bound in §1.

For integer k≥0 put
                   F_k = 2^{-2k} #{p∈S\E : ℓ_p≤2^k}.
Then Σ_k F_k<∞ by geometric summation of each prime's contribution over weakly increasing dyadic length cutoffs (all ℓ_p≥1). In particular F_k bounded; count ℓ_p≤L is O(L²). We show there is an unbounded sequence of T along which all higher-rank owners hit only o(T²/logT) grid rows, a contradiction.

Take T=2^J, J integer large. For grid hitters λ≤1 because a grid point itself is a nonzero lattice vector of scaled norm ≤1. On dyadic bands λ∈(2^{-i-1},2^{-i}], i≥0, (3) gives ℓ_p≤2^{J-i}; hence count per band ≤2^{2(J-i)}F_{J-i} (only i≤J possible because λ≥1/T for nonzero integer vector). Fix constant B0>C0+3.

**Long vectors:** λ≥(log T)^(-B0). Packing gives O(2^{2i}) hits per p in band i. Summed over these bands,
                       ≪ T² Σ_{0≤i≤C log J} F_{J-i}         (6)
for some fixed C. This counts only compatible p but enlarged full contact set harmless.

**Few-line short vectors:** λ<(log T)^(-B0), J_0<(logT)^C0. Bound (5) and F bounded give ≤O(2^{-i}T²(logT)^C0) hits in band i. Sum geometric 2^{-i}≲(logT)^(-B0) to obtain o(T²/logT). This uses no regular height count.

**Medium many-line vectors:** T^(-1/4)≤λ<(log T)^(-B0), J_0≥(logT)^C0. On band i, d_p≥λ²UT≫2^{-2i}T², so sum 1/d_p over that band ≤O(F_{J-i}). Also log(1/λ)≍i. Hence by (4), total
                     ≪ T² Σ_{1≤i≤J/4+1} F_{J-i}/i.         (7)
We harmlessly enlarge the index range at its lower edge. No extra factor from prime moduli remains because coprime-line sieve cancels it.

**Short many-line vectors:** λ<T^(-1/4), J_0≥(logT)^C0, d>U. By (4) and convergent Σ1/d, total ≪(UT/logT) Σ_{d>U}1/d=o(T²/logT).

Thus only (6),(7) remain. Define
               A_J=Σ_{0≤i≤C log J} F_{J-i}
                     + Σ_{1≤i≤J/4+1} F_{J-i}/i.
We prove there are infinitely many J with J A_J→0.

## 3. Dyadic block averaging

For integer M large and J∈[M,2M], all indices k=J−i of these sums lie in [M/2,3M]. For each fixed k, its multiplicity in the first sum over J is O(log M); its total weight in second sum is at most Σ_{i≤M}1/i=O(log M). Hence
          Σ_{J=M}^{2M} A_J ≪ (log M) Σ_{M/2≤k≤3M}F_k.
Set M=2^h, G_h=Σ_{2^(h−1)≤k≤3·2^h}F_k. These bands have bounded overlap as h varies, so Σ_h G_h<∞. Therefore liminf_{h→∞} h G_h=0 (else harmonic divergence). Along a subsequence of h, the average of J A_J over J∈[M,2M] is bounded by O((log M)G_h)=o(1), since J≤2M and the interval has ≍M terms. Pick one J in each such block with J A_J=o(1). The blocks tend to infinity.

For these T=2^J, (6)+(7)=o(T²/J)=o(T²/log T). Including the other lattice categories and low-order tail, only a small fraction of the grid can have an unfrozen native contact, contradiction to §1. This proves (1). Since ℓ_p≳log p, divergence (1) implies (2), and the integral equivalence follows by partial summation/geometric dyadic bins.

## Scope

This is a distribution-free necessary divergence theorem, not merely a consequence of a regular asymptotic W_a(X) count. It is strictly stronger than excluding every O(t²/(log t)^(1+ε)) bound, and subsumes all finite iterated-log endpoint variants. It also strengthens the target from height to actual shortest lattice-vector length. Convergence of inverse-square logheight sum for all base-2 Wieferich primes would yield every fixed dyadic shift's infinitely many distinct unbounded contacts without GRH or ABC, but that convergence is unproved; the known/count-density bounds are vastly insufficient. It does not resolve fixed-shift squarefree infinitude.

## Quantitative strengthening: tower-scale mass and iterated-log-star divergence

The qualitative divergence theorem admits a fully unconditional (under finite E) quantitative rate:
  Σ_{p∈S\\E, ℓ_p≤L} 1/ℓ_p² ≫_{a,b,E} log^* L,
  Σ_{p∈S\\E, p≤X} 1/(log p)² ≫_{a,b,E} log^* X,
for large arguments, where log^* is the number of base-two logarithms needed to reduce the argument to ≤2. No summability/count hypothesis in this lower bound. This is very slow, but does give a necessary mass in every explicitly chosen tower-scale height interval, rather than mere divergence.

Proof. Keep finite E stabilizing progressions fixed. For a given large T freeze additionally ALL native contact primes p outside E with d_p≤Z=floor(c_0(log T)^(2/3)), where c_0>0 sufficiently small depending only on a,b. The aggregate depth-weighted rank-two inventory gives
                   Σ_{p∈S\\E,d_p≤Z} s_b(p)log p ≪ Z^(3/2).
For completeness, since s_a>s_b for each such p, the group <a,b> modulo p^{s_b} consists of prime-to-p-order units and reduces injectively to the tame subgroup of order d_p. A box of side ceil(sqrt Z)+1 gives a nonzero rational relation a^i b^j−1 with numerator divisible by p^{s_b}; multiply all nonzero numerator heights, giving O(Z^{3/2}) in log. Also p≤a^Z<T/2 for all frozen p and large T, so grid prime r>T/2 differs from each, and frozen hits have exact s_b. The total possible frozen product, including stabilized E contribution, is ≤T^(1/5) for c_0 small enough and T large. If no unfrozen native factor, V equals an integer ≤T^(1/5), so a^n modr lies in O(T^(1/5)) residue classes b±m. On primes r with ord_r(a)>sqrtT/(logT)^2, these account for O(T^(7/10)(logT)^2)=o(U) exponents n per r. Thus nearly every grid row needs an unfrozen native factor even with this growing cutoff Z.

Fix a large integer H_outer (distinct from the fixed exponent congruence moduli). Define
   L0=2^(H_outer/7),     L1=2^(3·2^(2H_outer)),
   B_outer=Σ_{p∈S\\E, L0≤ℓ_p≤L1} 1/ℓ_p².
We prove B_outer bounded below by a positive constant for every sufficiently large H_outer. Suppose B_outer≤δ0, a sufficiently small fixed constant to be chosen. For h∈[H_outer,2H_outer] integer, M=2^h, choose J∈[M,2M], T=2^J as below. Then Z≫2^(2H_outer/3), and every grid hitter has ℓ_p≤T≤L1. Unconditional short-relation numerator inventory gives
                 # {p∈S\\E:ℓ_p<L0} ≪ L0³,
since each such p divides some nonzero numerator a^i b^(−j)−1 for |i|,|j|≤L0, product logheight O(L0³), and logp≥log2. Thus the sum of 1/d over actual unfrozen grid primes with ℓ<L0 is O(L0³/Z)=o(1) uniformly in h,J (3/7<2/3). For the other actual grid primes d≫ℓ² gives total 1/d ≪B_outer≤Cδ0. Hence low d≤U and short many-line λ<T^-1/4 together cover at most O(δ0)·(UT/logT)+o(grid), by the same basic per-r bound and sieve (4), respectively. Constants uniform because the E progressions are fixed. No summability needed.

For few-line λ<(log T)^(-B), primes with ℓ≥L0 and ≤L T (dyadic λ∼L) number at most (L T)^2 B_outer≤(L T)^2, so (5) and geometric L sum give o(grid), exactly as before. Those with ℓ<L0 number O(L0³), each cost at most O(T(log T)^C0) hits because λ≥1/T. Their total o(grid) uniformly in h,J, since L0³ and (logT)^C0 are merely exponential in H_outer, while T is double exponential.

For the long/medium averaging let F_k as in §2 but split it into contributions from ℓ<L0 and L0≤ℓ≤L1. For k appearing in long/medium bands (k∈[M/2,3M]), primes with ℓ>L1 never contribute, and small-ℓ contribution is ≤CL0³·2^(-2k), negligible uniformly. For the truncated middle contribution, Σ_k F_k^(middle)≪B_outer by geometric summation. With G_h=Σ_{k∈[2^(h−1),3·2^h]}F_k, bounded overlap therefore gives
                    Σ_{h=H_outer}^{2H_outer} G_h ≪ B_outer+o(1).
Since Σ_{h=H_outer}^{2H_outer}1/h≥constant, some h has h G_h≪B_outer+o(1). The exact dyadic block averaging of §3 then selects J∈[M,2M] with J A_J≪B_outer+o(1). At this T, long/medium hit total ≤Cδ0·(T²/logT)+o(grid). Combining every category, choose δ0 small relative to the fixed grid lower-density constant so that fewer than half grid rows covered by any unfrozen p, whereas nearly all rows need one. This is a contradiction. Thus B_outer≥δ0 for every sufficiently large H_outer.

Finally choose H_1 large, H_{j+1}=ceil(22·2^(2H_j)). The intervals [2^(H_j/7), 2^(3·2^(2H_j))] are disjoint since H_{j+1}/7>3·2^(2H_j). Each carries at least δ0 mass. Also log^* H_{j+1}≤log^* H_j+2 for large H_j, since 2H_j+log_2(22)≤2^{H_j}; the upper endpoint of interval j has log-star at most log^* H_j+3. Monotonicity therefore gives cumulative ell mass ≫log^* L for all large L, including between intervals. Since log p≪ell_p, the analogous height sum is ≥constant times ell mass through (log X)/constant, hence ≫log^* X. This concludes the quantitative strengthening; still no arbitrary fixed-shift recurrence theorem absent an independent upper bound on actual native mass.

As a direct further corollary of the disjoint tower intervals, define log^* with a lower cutoff 1 in denominators. Since the j-th interval has upper log-star O(j), each supplies ≥constant/j to the weighted sum. Hence finite E already forces
  Σ_{p∈S\E} 1/[ell_p² max(1,log^* ell_p)] =∞,
  Σ_{p∈S\E} 1/[(log p)² max(1,log^*(log p))] =∞.
The latter follows from log p≤C ell_p and log-star(C ell_p)≤log-star ell_p+O(1). Thus even convergence of this more weakly weighted global native sum suffices for directed infinitely many unbounded contacts. Same fixed tower-interval proof, no extra input.
