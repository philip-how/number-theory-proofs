# Effective independent-base sparse divisor cutoff

AI-assisted proof note, 30 December 2026, independently AI-checked. This is an explicit consequence of the named independently checked Effective Subspace input via [the effective gcd theorem](effective-gcd-many-generators.md). It complements the qualitative [moving S-unit factor rigidity](dyadic-moving-s-unit-factor-rigidity.md), giving a quantitative rate for independently based two-term profiles. This is a direct actual-factor bound, including genuine square owners; it does not cover arbitrary owners.

Fix multiplicatively independent integers a,b≥2, fixed nonzero integer c, and fixed ε,η∈(0,1). Consider actual positive integer divisors m|a^n+c with
    m=(U b^k+V)/D,
where U,D≥1 and V≠0 are integers, n,k≥1,
    log max(U,|V|)≤k^(1−ε),   D≤b^((1−η)k).
For sufficiently large k,n,
    k ≪_(a,b,c,ε,η) n·(log_3 n)/(log_2 n).
Thus log m has the same upper bound. Fixed U,V,D are included. The argument uses the published fixed-rank effective gcd bound as explicitly named input, not an independent proof of its conventional interpretation. Classical ineffective gcd theorems give k=o(n); this bound has an iterated-log rate and permits the stated moving coefficients and denominator.

Proof. Normalize U=g u,V=g v with g=gcd(U,|V|), u≥1, v≠0 coprime. Since |V|≤exp(k^(1−ε))=o(b^k), we have U b^k+V=(1+o(1))U b^k. The denominator bound gives log m≥η k log b−o(1), while log m≤k log b+k^(1−ε)+o(1), so log m≍k. As m divides |a^n+c|≤2a^n for large n, k=O(n).

Use the positive rational generators x=(a^n/|c|)^2 and y=(u b^k/|v|)^2. They are multiplicatively independent for all sufficiently large n,k. Indeed choose two fixed prime coordinates where the valuation vectors of a,b have nonzero determinant Δ; the determinant of n val(a)−val(|c|) and k val(b)+val(u)−val(|v|) on those coordinates is nkΔ+O(n k^(1−ε)+k+k^(1−ε)), which is nonzero eventually. Squaring preserves independence. Their absolute logarithmic heights are 2n log a+O(1) and 2k log b+O(k^(1−ε)), respectively, by the height triangle inequality in both directions.

Write x=A1/B1,y=A2/B2 in lowest positive terms, and define G=gcd(|A1−B1|,|A2−B2|). The exact normalizations from (1) of the linked effective gcd-many-generators theorem are n_i=1+h(x_i) with x_1=x,x_2=y, P=n_1n_2≍nk, N=max(n_1,n_2)≍n, B0 the sum of logarithms of distinct primes in the combined reduced numerator/denominator support, and ρ=N/(1+B0). The support is contained in primes dividing a b c u v, so B0=O(k^(1−ε)+1) and ρ≫n^ε because k=O(n).

Let S consist of primes dividing a b c u v. For a prime p∉S, the full p^v_p(m) divides a^(2n)−c². The identity Dm=g(u b^k+v) also gives v_p(u b^k+v)≥v_p(m)−v_p(g), so p to at least that depth divides u² b^(2k)−v². Both squares of denominators and their cancellation factors are units at p. It follows that v_p(m)≤v_p(G)+v_p(g) outside S.

The S-part of m has logarithmic mass O(k^(1−ε)+1), uniformly despite moving coefficients: at primes dividing a or c, v_p(a^n+c) is eventually fixed v_p(c) if p|a, or zero if p|c,p∤a. At other primes p|b, use v_p(m)≤v_p(g)+v_p(u b^k+v); eventually k v_p(b)>v_p(v) since log|v|≤k^(1−ε), so the latter valuation equals v_p(v). At remaining primes of S, exactly one of u,v is divisible by p and p∤b, making u b^k+v a unit. Summing these contributions yields ≤log g+log|v|+O(1). Combining with the outside-S inequality gives
    log m ≤ log G + O(log g+log|v|+1)=log G+O(k^(1−ε)+1).

Apply the r=2 effective fixed-rank gcd bound (1) with the above quantities:
    log G ≪ P^(1/2)·(log_3 ρ/log_2 ρ)^(1/2)
           ≪ √(n k)·(log_3 n/log_2 n)^(1/2).
The last step uses n^ε≪ρ≪n and hence comparable iterated logs. Because log m≍k and the additive O(k^(1−ε)+1) is o(k), square and divide by k to conclude the stated bound.

For a true square owner p²|a^n+c, taking m=p in this result excludes any such independently-based sparse owner p above exp(C n log_3 n/log_2 n). This is stronger than older, weaker ABC caps, but is not stronger than the latest recorded generic named-ABC cap exp(O(n/log_2 n)). It is an ordinary-divisor theorem on its own fixed shape hypothesis, independent of the ABC application. All checked formal-theorem interpretations remain explicit.

Alternatively let m=(a^n+c)/p² be the actual cofactor (for all large n where the numerator is positive) and suppose it has the stated representation. Then log p ≥ n log(a)/2−O(n log_3 n/log_2 n), i.e. the owner must be near root scale. Under classical abc or the previously named effective ABC radical-deficit bound, that range is impossible for a true square owner, so these independently-based sparse cofactors are excluded entirely under that named input. This last corollary is conditional on the additional ABC input, not needed for the direct bound. Neither assertion controls arbitrary owner profiles.
