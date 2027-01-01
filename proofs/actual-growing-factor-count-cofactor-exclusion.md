# Unconditional small rational-cofactor exclusion with growing distinct factor count

1 January 2027. Removes the unproved mean H for a broad growing factor-count class. On density-one prime rows actual true singleton M_r≤r^(4/3−ε) must have more than (log r)^(1/4) distinct prime factors (see §4). This is not a generic restriction on ω(M_r) and does not alone close unrestricted squareowners.

## 1. Compatible moments with k bounded by a small power of log x, no roughness

Use the exact proof of [the compatible order-moment theorem](phase-compatible-rough-order-moments-actual-cofactor.md). Its only use of rough lower prime cutoff was to bound k and accumulating weighted divisor-sigma losses. Instead fix 0<v<t<1/2 and sum over squarefree compatible m≤x with ω(m)≤(log x)^v, with NO restriction on least prime. For fixed A,T multiplicatively independent the marker/phase insertion estimates are unchanged. Let L0=log x. Each insertion's divisor sigma loss has log O(L0^(1−t)(loglog L0)^O(1)); multiplied by k≤L0^v gives o(L0) since v<t. All dyadic band/length enumeration likewise subpower due v<1. Thus same optimized moments hold:

    Σ 1/D(m) ≪ x^(1−λ) for every λ<(1−t)/(a(t)+1−t),
    Σ 1/√D(m) ≪ x^(1/2+c) for every c>a_s(t)/(a_s(t)+1/2)−1/2,

where a(t)=1/2+1/(3−2t) and a_s(t)=1+1/[2(3−2t)]. No Y or ν. Small fixed k exceptions use exact compatible moments as before. In particular take t=1/50=.02, v=.015=3/200; then λ=.53, c=.205 are strict valid choices (limiting reciprocal saving ≈.53910, sqrt exponent ≈.70038). These explicit constants suffice for the application below uniformly for all fixed δ<1/3.

## 2. Cross-order graph with total bounded-growing k and polynomial selected product

For actual selected squarefree d≤X^γ, γ<1 fixed, with d≥X^α, α>0 fixed, and k=ω(d)≤C(log X)^{1/100}, use same cross-order graph directing p→q if p|D_q. Given upper primes, each lower reachable recursively as prime divisor of already determined larger order. Product of determined prime orders ≤product selected primes≤X^γ, so each step ≤O(log X) distinct candidate prime divisors (no roughness). At most k steps gives multiplicity E_X=exp(O((log X)^.01 loglog X)).

Let U upper product. Every lower prime is smaller than some upper prime by following ascending chain, hence d≤U^k, so log U≥log d/k≥c_α(log X)^.99. In particular E_X=U^o uniformly, and upper k≤C(log X)^.01 ≤(log U)^.015 for large X. Thus use moments of §1 at upper product dyad U, without roughness. For fixed k prefixes use prior stronger phase-compatible moments with o relative U. All upper products→∞; low case J/l<1 (l lower product) loses only E_X X U^{-a+o}=X exp(−c (log X)^.99), negligible versus X/logX. If J/l≥1, standard low-order count XJ (Ul)^−a power-saving whenever αa>δ. High count X^o[U+J√X U^c] as usual. Same CRT proof as no-strip graph: phase mod D_all fixes n mod every lower prime; gcd(n,l)|β bounded if congruence solvable, so j fixed modulo l/gcd(n,l), O(1+|β|J/l) choices. Thus also valid integer rows with small primes dividing β; on prime rows n>X>all selected primes trivial. Upper gcd(d_up,D_all)=1. Composite hyperbola applies since U→∞, D_up≤u<X, bounded gcd with β. No ELP stripping and no lower prime cutoff.

## 3. Unconditional actual cofactor profile exclusion

Fix setup: independent signed coprime shift A^n−T, actual positive divisor V|A^n−T, nontrivial fixed finite rational residue aV≡β modn, aV≠β, V≤n^(1+δ0), fixed δ0<1/3. Assume ω(V)≤(log n)^.01; consider squarefree V or sole repeated prime q^h with other factors simple. Partition j=(aV−β)/n into finitely many small exponent bins X^(δ−η)≤j≤O(X^δ) as before. Choose all upper δ<1/3; V≫X^(1+δ−η). For squarefree V select from full product. For singleton repeated q^h, prior all-status repeated power screen (no prime-factor cutoff assumption) gives q^h≤X^(6δ/5+small) on density-one rows, so full simple product S=V/q^h≫X^(1−δ/5−small). This exponent≥1−1/15>.93 uniformly δ<1/3. The selection threshold needed below α≈δ/.53≤.629, so full simple product certainly exceeds it with margin. Thus both cases have sufficient full squarefree mass, not merely rough mass.

Sort all simple primes decreasingly. Use adaptive prefix thresholds α_k slightly above δ/a_k for k≤K fixed (a1=2/3, a_k=(6k+2)/(11k)), generic α slightly above δ/.53 with α>all α_k (since .53<6/11). Prior unconditional forced prime smoothness q|V⇒q≤X^(1.5δ+small) holds for δ<1/3. If first crossing among k≤K, same γ bounds as prior proof: k1 γ≤1.5δ, k2 γ≤3δ, k≥3 γ≤11kδ/(6k−4), all with small margins. Use fixed-k cross graph in §2 (a_m≥a_k,c_m≤c_k); low threshold α_k a_k>δ, high γ<1 and δ+γ c_k<1/2 for δ<1/3. If no crossing through K, continue to X^α, length>K, final γ≤α(1+1/K) by decreasing sizes. Every selected prefix has ω(d)≤C(log X)^.01 and a positive fixed power lower bound (≥X^α in the growing-prefix case). Use no-rough growing compatible moments on upper product as in §§1–2, λ=.53,c=.205. For K large fixed and small margins, γ<1 and δ+γ c<1/2 because limiting bound δ (1+.205/.53) ≤(1/3)(1+.205/.53)<.463. Low αλ>δ. Thus all possible crossings counted in o(X/logX), even after finite exponent bins and polylog band summation. This excludes the hypothetical V profile.

In particular for any fixed ε>0, on relative-density-one prime rows in the fixed mismatch AP of true nonprivate M_r, simultaneously:

    if M_r≤r^(4/3−ε) and all repeated owners (if any) are confined to one prime,
    then ω(M_r)>(log r)^(1/100).

For true private singleton M squarefree, and true nonprivate singleton M has only its repeated owner, so both covered. More generally theorem holds for actual V of either profile independently of private definition. This is unconditional, no H, no ELP strip; factor count threshold tends to infinity much faster than typical order loglog n, but cannot delete exceptional high-factor-count candidate cofactors by generic counting because their rarity among all M≤n^(4/3−ε) is only subpower. Thus the unrestricted small-M branch could still consist of these high-factor-count profiles, and large M unaddressed. No fixed-shift squarefree theorem.

## 4. Stronger explicit exponent 1/4

The same argument in §§1–3 works with ω(V)≤(log n)^(1/4), using t=167/500=.334, v=667/2000=.3335 in §1, λ=.4175=167/400, c=.2084=521/2500. These constants satisfy strict λ<λ_max=.4176029116... and c>c_min=.2083541770... by direct substitution, and c/λ<1/2 (indeed 2c=.4168<.4175). The upper product satisfies log U≥c_α (log X)^(3/4) when full selected d≥X^α, hence k≤C(log X)^(1/4)≤(log U)^v eventually, since (3/4)v=.250125>1/4. Backward enumeration cost exp(O((log X)^(1/4) loglog X))=U^o. Generic γ≈δ/λ<(1/3)/.4175<.799, below guaranteed full simple product exponent 1−δ/5>.933. High condition δ+γc<1/2 follows strictly from δ<1/3 and c/λ<1/2; choose K sufficiently large and small fixed margins. All fixed-prefix thresholds unchanged since λ<6/11<a_k. Therefore the final unconditional profile conclusion strengthens to

    M_r≤r^(4/3−ε) and true singleton  ⇒  ω(M_r)>(log r)^(1/4)

on relative-density-one prime rows on mismatch AP. Same scope for arbitrary actual V squarefree or sole repeated owner. This is only a stronger growing-factor-count profile exclusion, not a bound for arbitrary factor count. No other changes to proof.
