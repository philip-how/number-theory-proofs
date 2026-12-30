# Gradated actual +3 divisor cutoff from neighboring radical support

AI-assisted proof note, 30 December 2026, independently AI-checked. Uses the named independently checked Effective Subspace input via [the fixed-rank effective gcd theorem](effective-gcd-many-generators.md). Unlike fixed-base sparse profiles, these tests concern the radical supports of actual neighbors or cyclotomic-neighbor factors of a genuine divisor m of 2^n+3. They give no unrestricted squarefree-infinitude result. The prior [structured-neighbor theorem](structured-neighbor-prime-factor-height.md) used one auxiliary generator, while the present fixed-rank hierarchy uses simultaneous independent generators and a joint log-radical budget.

Write R(n)=log_3 n/log_2 n (iterated logs with fixed lower truncations). Fix ε∈(0,1) and s≥1. Suppose m>3 is a positive integer dividing 2^n+3. It is automatically odd and coprime to 3. For each row allow distinct nonzero integers j_i,1≤i≤s, with |j_i|<m/2 and gcd(j_i,m)=1. Assume
    log rad(∏_(i=1)^s |j_i(m+j_i)|) ≤ n^(1−ε),
and that the s+1 positive rational numbers
    x=(2^n/3)^2,   y_i=((m+j_i)/|j_i|)^2
are multiplicatively independent. Then
    log m ≪_(ε,s) n R(n)^s.
A sufficient condition for independence is that for each i, some prime q_i|m+j_i divides neither 6, any j_l, nor any difference j_i−j_l,l≠i; its valuation coordinate is then private to y_i and forces its coefficient in any relation to vanish before using x≠1. In the specific fixed cases s=1,j=±1 or s=2,j_1=−1,j_2=+1 no extra independence assumption is needed for large m, as proved below.

Proof. Each generator's reduced numerator-minus-denominator difference is divisible by m, since m is coprime to6 and all j_i, gcd(m+j_i,j_i)=1, 2^n≡−3 mod m, and (m+j_i)²≡j_i² mod m. Thus the gcd G of these s+1 differences satisfies log G≥log m. Use exact parameters of (1) of the linked effective gcd-many theorem: fixed rank r=s+1, n_0=1+h(x)≍n, n_i=1+h(y_i)≍log m (m/2<m+j_i<3m/2 and gcd), product P≪_s n(log m)^s, maximum N≍_s n since m≤2^n+3, prime-support log mass B0≤log rad(∏|j_i(m+j_i)|)+O(1)≪n^(1−ε). Consequently ρ=N/(1+B0)≫_s n^ε and ≤O_s(n). The theorem gives
    log m ≤ log G ≪ P^(1/(s+1)) · (log_3 ρ/log_2 ρ)^(s/(s+1))
           ≪ [n (log m)^s]^(1/(s+1)) R(n)^(s/(s+1)).
Raise to s+1 and divide by (log m)^s to get the stated bound. This applies to every actual divisor, not just primes or ordinary primes. In particular m=p^h at any actual depth gives a bound for h log p.

Automatic rank two for either neighbor ±1: x has opposite signs at primes 2 and3, while (m±1)^2 is an integer >1 with nonnegative valuations, so their nonzero vectors cannot be proportional. Thus for either neighbor with log rad(m±1)≤n^(1−ε), log m≪n R(n).

Automatic rank three for both neighbors for every m≥19: the neighbors share no odd prime. If either contains a prime ℓ>3, this valuation belongs to only one of the two neighbor generators and not x; in a relation its exponent is zero. The remaining neighbor generator is independent of x by the rank-two argument. If neither has a prime>3, the two coprime consecutive integers (m−1)/2,(m+1)/2, both >1, must be powers of 2 and3, since support is in {2,3}. The power of 2 has exponent A≥3 because both integers ≥9; write the power of 3 as 3^B. The equation 2^A−3^B=1 is impossible modulo8. The other ordering 3^B−2^A=1 forces B even modulo8; then (3^(B/2)−1)(3^(B/2)+1)=2^A are two positive powers of2 differing by2, so the pair is 2,4, hence 3^B=9,2^A=8, giving m=17, excluded. Thus the three generators are independent for all m≥19. In particular whenever log rad((m−1)(m+1))≤n^(1−ε), log m≪n R(n)^2.

## Cyclotomic neighbor hierarchy

Fix any nonempty finite set of distinct positive indices I, and suppose m≥19, m|2^n+3, and
    log rad(∏_(d∈I) Φ_d(m)) ≤ n^(1−ε).
Then
    log m ≪_(ε,I) n R(n)^|I|.
Indeed replace the moving-neighbor generators above by y_d=Φ_d(m)^2 for every d∈I, keeping x. All y_d≡1 mod m since the cyclotomic constant terms are ±1. Their heights are comparable to log m with constants depending on I, and their joint support mass is bounded by hypothesis. It remains to show independence of x and all the y_d. For each d∈I,d>2, the classical [Bang–Zsigmondy theorem](https://doi.org/10.1007/BF01692444) provides a primitive prime q_d dividing m^d−1 (the exception m=2,d=6 is excluded by m≥19). Then ord_(q_d)(m)=d, so q_d>3, and q_d divides Φ_d(m) but no Φ_e(m) with e<d because such a factor divides m^e−1. Distinct d have distinct q_d. In a relation among the y_d and x, start with the largest d>2 and evaluate at q_d: x and all smaller factors have valuation zero, and larger coefficients already vanish. This forces its coefficient zero. Descend to d≤2; x and whichever of y_1=(m−1)^2, y_2=(m+1)^2 is present are independent, jointly if both by the preceding automatic rank-three result. Thus apply (1) of the effective gcd-many theorem exactly as above with rank |I|+1. In particular take I={d:d|L} for a fixed positive integer L: the support condition becomes log rad(m^L−1)≤n^(1−ε) by cyclotomic factorization, and |I|=τ(L). For L=2^J this triangular primitive prime argument is elementary without Zsigmondy: the factors m−1,m+1,m^(2^j)+1 (1≤j<J) share no odd primes, while each new factor has v2=1 and no prime3, so has a private odd prime>3.

In particular for J≥1 the bound is log m≪_(ε,J)n R(n)^(J+1) if log rad(m^(2^J)−1)≤n^(1−ε). Taking m=p^h at any actual prime-power depth gives h log p≪n R(n)^(J+1) under the corresponding radical bound. For r≥3 (s≥2 here), n R(n)^s=o(n/log_2 n) as (log_3 n)^2/log_2 n→0. Thus at the same square-owner depth this genuinely sharpens the currently recorded strongest generic named-ABC logarithmic owner-height cap in the structured multi-neighbor sector only. The rank-two nR(n) bound is not stronger than that latest generic ABC bound, although it applies to first-power divisors unconditionally on the stated named Subspace input. No rank or L growing with n is claimed; constants depend on fixed rank. No statement that arbitrary actual owner primes have such neighbor radical bounds.

## Comparison with the additional named ABC input (30 December correction)

The comparison above is with a **generic** ABC square-owner cap, not the strongest consequence of ABC under the smooth-neighbor hypotheses of this note. The fixed-rank gcd argument itself uses the named Effective Subspace input only. If one additionally invokes the [named checked effective rational ABC statement](https://github.com/openai/math/blob/0a7d702ba75d/lean/ComparatorChallenges/EffectiveABC.lean) under its usual radical-bound interpretation (see [threshold discussion](effective-abc-high-square-witnesses.md)), there is a stronger alternative for the cyclotomic support profiles.

For each fixed d≥1, apply that radical bound to the coprime identity 1+(m^d−1)=m^d. It gives

    log rad(m^d−1) ≥ d log m−log rad(m)−o(log m).

The product of the other cyclotomic factors Φ_e(m), e|d, e≠d, has logarithm (d−φ(d))log m+O_d(1). Subtracting its maximal possible radical contribution therefore gives

    log rad Φ_d(m) ≥ φ(d)log m−log rad(m)−o(log m).

If the selected indices I contain any d≥3, then φ(d)≥2 and log rad(m)≤log m, so the stated joint support bound already forces log m≪n^(1−ε) with ABC. If I contains both 1 and 2, the same conclusion follows directly from the radical bound for m²−1. For a true prime-power divisor m=p^h with h≥2, even a single selected d suffices: log rad(m)=log p≤(1/2)log m and φ(d)≥1. These specialized ABC alternatives are asymptotically stronger than the fixed-rank n R(n)^|I| bound. Thus the value of the hierarchy is its separate derivation from the named Effective Subspace theorem without the additional ABC input, together with its gradated fixed-rank structure; no superiority to ABC under the same additional cyclotomic support conditions is claimed.
