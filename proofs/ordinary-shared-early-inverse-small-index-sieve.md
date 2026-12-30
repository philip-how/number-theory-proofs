# A sieve on genuine early reciprocal prime-index pairs at small residual index

30 Dec 2026. The argument passed separate AI proof audits; it is not a singleton square-owner theorem. The only non-elementary inputs below are the classical unconditional (ineffective) Siegel lower bound for real primitive Dirichlet characters and Siegel–Walfisz theorem in polylogarithmic modulus. No GRH or wild-digit distribution is assumed.

Fix multiplicatively independent integers a,b≥2 and a single sign ε∈{−1,+1}. Consider an actual odd prime p∤ab, ordinary for a (v_p(a^(p−1)−1)=1), satisfying
    p²|a^n+ε b,   p²|b^m+ε a,
where n,m are odd prime integers with n,m<p (index 2, if allowed, contributes only finitely many shared p for these independent bases). Write d=ord_p(a), k=(p−1)/d.

**Theorem.** For any fixed 0<δ<1, the number of such distinct actual p∈(X,2X] with k≤(log X)^(1−δ) is O_δ(X/(log X)^(1+δ/2)) as X→∞, with the finitely many base-dependent small exceptions irrelevant. In particular the count is o(X/log X), and this actual shared-prime bank restricted to k≤(log p)^A for any A<1 has convergent reciprocal sum Σ_p 1/p. For A<1/2 the reciprocal sums of the corresponding early prime index labels also converge, counting actual pairs with multiplicity.

There is additionally a prime-prefix version: among prime indices n,m≤X, the count of actual shared ordinary p>X with k≤(log X)^(1−δ) and their implicated row labels/pairs is O_δ(X/(log X)^(1+δ/2)). This improves only the small residual-index sector of the joint reciprocal owner problem. It does not exclude an ordinary square owner of just one family: its reciprocal exponent need not be early or prime.

## 1. Exact inverse determinant as a rough quadratic value

Index 2 can be removed without asymptotic loss for independent bases, since a²+εb and b²+εa are nonzero fixed integers and any such shared prime must divide one of them. For n,m odd, substituting the reciprocal contacts gives a^(nm)≡a modp², because (−ε)^(m+1)=1. The full ordinary order is pd, so pd|nm−1. Put j=(nm−1)/(pd), a positive integer. Since n,m<p, nm−1<p(p−1), hence 1≤j<k and k=1 is impossible. Moreover each of n,m>d: nm=1+jpd>pd and the other factor is less than p.

Write p=1+kd. Then
    nm=f(d)=1+j d+k j d².
Its discriminant Δ=j²−4kj=j(j−4k)<0 is nonsquare. Thus p and f(d) are both free of small prime divisors when p∼X and k polylogarithmic: the prime p exceeds X, and the two prime factors n,m exceed d≥(X−1)/k. We sieve the integer d, not the discrete logarithm n. This uses the necessary exact determinant only; any extra requirements of the square contact can only reduce the count.

## 2. A uniform elementary upper sieve

Fix k≤K=(log X)^(1−δ), 1≤j<k. All candidates have d in the real interval I=((X−1)/k,(2X−1)/k] of length Y=X/k. Write g(T)=1+kT and f(T)=1+jT+kjT².

Call a prime l good if l∤6kjΔ. At a good l (hence l≥5), the number ν(l) of roots of g(T)f(T) modl equals
    ν(l)=2+χ(l),
where χ is the primitive quadratic character attached to the negative discriminant square class Δ (conductor ≤4|Δ|=O(K²)). Indeed g has one root, f has 1+χ(l), and their roots cannot overlap since f(T)=1+jT g(T). In particular 1≤ν(l)≤3<l. Extend ν multiplicatively to squarefree products of good primes (CRT).

Let z=X^(1/20), y=z^(1/12), and let P_y be the product of good l≤y. All actual pairs above are free of these primes in g(d)f(d) because d,n,m,p≫X/K>y. For completeness, the elementary Selberg weight calculation yields the following uniform bound, without a black-box sieve error:

    #{t∈I∩Z : gcd(g(t)f(t),P_y)=1}
        ≤ Y/G(z)+O(z^6),

where w(s)=ν(s)/s, h(s)=∏_(l|s)(1/w(l)−1) for squarefree s|P_y (empty products 1), and
    G(z)=Σ_(s|P_y,s≤z) 1/h(s).

Indeed take real λ_s supported on these s with λ_1=1 and majorize the sifted indicator by (Σ_(s|g(t)f(t)) λ_s)². The count of t in each root class modulo [s,u] gives main quadratic form
    Y Σ_(s,u) λ_s λ_u w([s,u])
and error O(Σ_(s,u)|λ_s λ_u|ν([s,u])). Since w([s,u])=w(s)w(u)/w(gcd(s,u)) and 1/w(gcd(s,u))=Σ_(v|gcd(s,u))h(v), this quadratic form divided by Y equals Σ_v h(v) Z_v² with Z_v=Σ_(s:v|s) λ_s w(s). Choose Z_v=μ(v)/(h(v)G(z)) and recover λ by finite Möbius inversion on multiples. Then λ_1=Σ_v μ(v) Z_v=1 and the main form equals 1/G(z). More explicitly
    λ_s w(s)= μ(s)/(h(s)G(z)) Σ_(v|P_y,v≤z/s,(v,s)=1) 1/h(v).
Thus |λ_s|≤1/(w(s)h(s))=∏_(l|s)(1−w(l))^(-1)≤s. Consequently each error summand is ≤su·[s,u]≤z⁴ and there are O(z²) terms, giving the asserted O(z⁶) uniformly. The interval endpoints only contribute the standard O(1) per residue class.

To lower-bound G, sum the positive weights 1/h(s) over ALL divisors of P_y, giving product V(y)^(-1), where
    V(y)=∏_(good l≤y)(1−ν(l)/l).
Under the probability distribution proportional to these weights, the prime inclusions are independent with probability w(l)=ν(l)/l. The expected log s is at most 3 Σ_(l≤y) (log l)/l≤4 log y for large y by Mertens' prime sum. Since y=z^(1/12), Markov shows that at least half the weight lies on s≤z. Hence G(z)≥V(y)^(-1)/2.

## 3. Uniform singular factor and summation

At good l the local roots ν(l) are as above. The standard logarithm expansion (uniform since l≥5, ν≤3), Mertens and the excluded finite primes yield
    V(y) ≪ (log y)^(-2)
              exp(−Σ_(l≤y prime) χ(l)/l + 3 Σ_(l|6kjΔ) 1/l).
The omitted-prime sum is O(log log(3|6kjΔ|))=O(log_3 X) uniformly for polylogarithmic K, giving a factor (log_2 X)^O(1).

By Siegel–Walfisz, for a primitive nonprincipal χ of conductor q≪K²≤(log X)^2 and all t≥y=X^(1/240), its prime character sum is O_A(t/(log t)^A) for any fixed A (conductors lie below an appropriate fixed power of log t). Partial summation makes Σ_(l>y)χ(l)/l uniformly O(1), indeed tending to zero. The Euler product at 1 then gives
    Σ_(l≤y) χ(l)/l = log L(1,χ)+O(1)
uniformly, higher prime powers contributing bounded total. Siegel's unconditional lower bound says L(1,χ)≫_η q^(−η) for every fixed η>0 (ineffective). Thus
    V(y) ≪_η K^(2η) (log_2 X)^C/(log X)^2
with an absolute fixed C and the uniform constants depending only on η and the fixed polylogarithmic modulus exponent. References for these classical inputs: Davenport, Multiplicative Number Theory (Siegel theorem and Siegel–Walfisz); also Tao's analytic number theory lectures, https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/ . No GRH or effective version of Siegel is used.

Combining the elementary weight bound and product estimate, for each k,j the integer d count is
    ≪_η (X/k) K^(2η) (log_2 X)^C/(log X)^2 + X^(3/10).
Sum over 1≤j<k≤K. The main sum over j,k costs ≤K in Σ_k (k−1)/k, and the error is O(K²X^(3/10)). With η=δ/8, K≤(log X)^(1−δ), the main term is
    ≪_δ X (log_2 X)^C /(log X)^(1+3δ/4)
    = O_δ(X/(log X)^(1+δ/2)).
The error is negligible. This proves the p-dyad assertion. Each actual p supplies at most one pair of indices below p: its full ordinary period is pd≥p in the original family; in the reciprocal family b is also ordinary since n Q_p(a)=Q_p(b) modp and n<p, and its full period is at least p. Thus pair counting causes no hidden multiplicity in the reciprocal-sum conclusions.

For every A<1 choose any δ with 0<δ<1−A and cover p-dyads; k≤(log p)^A implies k≤(log X)^(1−δ) for all large X. The dyadic count bound is summable after division by X, proving convergence of Σ_p1/p. If A<1/2, use the unsimplified bound with K=(log(2X))^A and arbitrarily small η. Since n,m>d>(X−1)/K, the reciprocal mass of the actual index pairs is bounded by a constant times
    (K/X) [X K^(1+2η)(log_2 X)^C/(log X)^2 + K²X^(3/10)].
This is dyadwise summable upon choosing η small enough that 2−A(2+2η)>1. If A≤0, the range k≥2 is eventually empty (or one can use any A'>0 below 1/2).

## 4. Prime-prefix version with p above the prefix

For actual n,m≤X prime, p>X, k≤K as stated, pd≤X²−1 implies p≤1+X sqrt K. On any dyad P<p≤2P with P≥X, the determinant multiplier now satisfies j≤2k(X/P)² because p(p−1)≥P²/2. For each k,j, run precisely the same sieve on d in ((P−1)/k,(2P−1)/k]; all possible prime n,m satisfy n,m>d≫P/K and so pass the small-prime sieve. The uniform per-(k,j) bound has P in place of X and log P≍log X. The summed main term in this dyad is at most
    O_η( (X²/P) K^(1+2η)(log_2 X)^C/(log X)^2 ),
because each k has at most 2k(X/P)² admissible j values (zero if that bound is below 1). The dyadic main terms sum geometrically to the same bound with X in place of X²/P. The error sums O(K² (X sqrt K)^(3/10) log(2K))=o(X/log X). Thus the same O_δ(X/log^(1+δ/2) X) restriction holds. At most one contact per direction up to X for each p>X again controls the implicated prime-index row labels.

## 5. Comparison and scope

The determinant pd|nm−1 and the common-depth/shared-ordinary restrictions are already in [reciprocal shared-owner rank restrictions](reciprocal-shifted-power-shared-owner-rank-restrictions.md), §§1,2,6, and the later signed reciprocal depth extension. Those use rank inventory to exclude large p relative to a common exponent bound, conditional Kummer screens, and at most two prime factor pairs of a determinant value. The present refinement uses the extra primality of BOTH early indices to make the determinant product 1+jpd a rough irreducible quadratic in d, then an elementary upper sieve of joint linear and quadratic values for polylogarithmically small residual index. It intentionally allows every p and d of the resulting arithmetic shape, without modelling or counting the wild phase separately.

The result does not concern a single family’s ordinary high square divisor with no small reciprocal inverse prime index. A genuine square at prime n<p often has its least reciprocal inverse above p, or has nonreduced tame phase and no inverse at all. Thus this sieve does NOT bound the arbitrary earliest ordinary prime-square witness population for 2^n+3, and no fixed shift squarefree infinitude follows.


## 6. Logarithmic endpoint refinement

Keep the hypotheses and definitions of the earlier sections. Here use the additional classical Landau–Page lower-bound version: among primitive real quadratic characters of conductor at most Q, all but at most one have L(1,χ)≫1/log(2Q), with an absolute constant. This follows from the two-character inequality max(L(1,χ_1),L(1,χ_2))≫1/log(q_1 q_2) for distinct primitive real quadratic characters. Alternatively derive directly from Tao's [analytic number theory notes, Theorem 53, Exercise 54, and Lemma 59](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/): Lemma 59 shows L(1,χ)≤c/log q implies a real zero β≥1−C L(1,χ) for absolute constants; if q≤Q and L(1,χ)≤c'/log Q with c' sufficiently small, then β≥1−C c'/log Q, where Page gives at most one primitive real character. Thus the required lower bound is uniform in q≤Q, including when q≪Q. A precise formalized statement with an explicit constant is documented in [CslibFrontier LandauLowerBound](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/NumberTheory/DirichletL/LandauLowerBound.html), theorem max_norm_LFunction_one_ge_of_isPrimitive; this note invokes the classical Landau–Page inequality, not a new verification of that formalization. The usual quadratic class number formula handles the possible exceptional negative discriminant. The endpoint argument below can in fact avoid the ineffective Siegel–Walfisz input: a direct Euler-product comparison at s>1 and an elementary derivative estimate suffice in this range. The analytic bounds in the endpoint itself are effective (no explicit numerical constants for the final count are computed).

**Refinement.** For every fixed B>2, the dyadic early shared prime population with
    k≤K=(log X)/(log_2 X)^B
has convergent reciprocal sum, and in the dyad is bounded by
    O_B( X (log_3 X)^3 /[log X (log_2 X)^(B−1)] )
for large X (after harmless enlargement of constants). The prime-prefix analogue n,m≤X, p>X, with the same K, gives the same bound for shared p and implicated prime-row labels/pairs. The statement remains restricted to actual shared ordinary p² with both prime exponents below p (or p above the entire prefix). It does not cover a single-family large ordinary owner.

Proof. Use the same elementary sieve per (k,j) and the same root count ν(l)=2+χ_Δ(l), Δ=j(j−4k)<0. First sharpen the omitted-prime factor in the product estimate. For any integer N≥3,
    Σ_(l|N prime) 1/l ≤ log log log N + O(1)
with harmless lower cutoffs, by splitting at log N: use Mertens below this point, and at most log N/log log N distinct larger prime divisors each contributing ≤1/log N. For N=|6kjΔ|=O(K⁴), this bounds exp(3Σ_(l|N)1/l) by O((log log(3K))³). We next obtain the Euler-product comparison without Siegel–Walfisz, using precisely B>2. Let y=X^(1/240) as in the sieve and σ=1+1/log y (in the p-prefix dyads replace X by P, with log P≍log X). The absolutely convergent Euler product gives
    log L(σ,χ)=Σ_(l≤y prime) χ(l)/l + O(1)
uniformly. Indeed the higher prime powers contribute O(1); the difference from replacing l^(-σ) by l^(-1) for l≤y is bounded by (σ−1)Σ_(l≤y)log l/l=O(1); and by Chebyshev and partial summation the absolute tail Σ_(l>y)l^(-σ) is bounded by a constant times y^(1−σ)/log y + σ∫_y∞t^(-σ)/log t dt=O(1), using u=log t/log y in the integral.

For a nonprincipal character of conductor q, uniformly for real σ≥1,
    |L'(σ,χ)| ≪ (log(2q))².
This follows by splitting the derivative Dirichlet series at q: the finite part costs Σ_(n≤q)log n/n≪log²(2q), and the tail uses the periodic character-sum bound |Σ_(n≤t)χ(n)|≤q and partial summation, giving O(log(2q)+1) because the derivative of (log t)t^(-σ) has integrable magnitude. The bound is uniform on [1,1+1/log y], by absolute convergence for σ>1 and continuity at 1 (or uniform conditional convergence via the same tail estimate). All discriminants in this sieve are negative, so the quadratic class number formula gives L(1,χ)≫q^(-1/2)≫1/K for q≤16K². Consequently
    |L(σ,χ)−L(1,χ)|/L(1,χ)
        ≪ K log²(2K)/log X
        ≪ (log_2 X)^(2−B)=o(1).
In particular L(σ,χ)≥L(1,χ)/2 for all such characters, eventually and uniformly. This is the comparison needed for an upper bound on the sieve product, since exp(−Σχ(l)/l)≪1/L(σ,χ)≪1/L(1,χ). Thus the per-(k,j) bound from the elementary weights becomes
    ≪ (X/k) (log log(3K))³ [log X]^(-2) / L(1,χ_Δ) + X^(3/10).        (E1)

Choose the possible exceptional primitive quadratic character once among all conductors ≤16K² by the stated Landau–Page inequality. For nonexceptional (k,j), inverse L is O(log(2K)). Their main terms in (E1) sum to
    O(X K log(2K)(log log(3K))³ /log²X),                             (E2)
using Σ_(k≤K)Σ_(1≤j<k)1/k≤K.

If there is an exceptional character occurring here, it is the character of one fixed negative squarefree square class −D, D≥1 (primitive quadratic characters determine their square classes). For its contributing integer pairs write
    j(4k−j)=D s²,    s≥1 integer,   s≤2K/√D .
For each s, the positive divisor j of D s² determines k uniquely by 4k=j+D s²/j. Also 4k≥2√D s by AM–GM. Therefore for any fixed η>0, using τ(u)≪_η u^η,
    Σ_(exceptional k,j) 1/k
        ≤ (2/√D) Σ_(1≤s≤2K/√D) τ(Ds²)/s
        ≪_η K^(2η) log(2K)/√D.                                    (E3)
The sum is empty if its endpoint is below 1. These bounds are uniform in D, which may vary with X. The negative quadratic class number formula is L(1,χ_{−D})=2π h/(w√|D_f|), with fundamental discriminant D_f of absolute value D or 4D, class number h≥1 and w≤6 roots of unity. Hence L(1,χ_{−D})^(-1)≪√D. Combining this with (E3), the exceptional main terms in (E1) cost at most
    O_η(X K^(2η) log(2K)(log log(3K))³ /log²X),                      (E4)
and the factor √D cancels. With η<1/4 this is dominated by (E2). If no exceptional character occurs, (E4) is unnecessary. No ineffective lower bound on its L-value is required for this summation.

With K≤log X/(log_2 X)^B, (E2) is the displayed theorem bound; errors O(K² X^(3/10)) are negligible. On X=2^h dividing the bound by X gives O((log log h)^3/[h (log h)^(B−1)]), summable since B>2. This proves the stronger reciprocal mass frontier (no new weighted index-sum claim at this endpoint).

For prime prefixes n,m≤X and p∼P≥X, keep one exceptional character for the full range of conductors up to 16K². As before j≤2k(X/P)^2, p≤1+X√K and log P≍log X. The nonexceptional main terms now gain the factor (X/P)^2 in the count of j and sum geometrically over P to the same (E2) total with X. For exceptional terms, even discarding the extra j restriction, apply (E3)–(E4) with P in place of X and sum over P≤O(X√K). This costs
    O_η(X K^(1/2+2η) log(2K)(log log(3K))³ /log²X).
Take η<1/4 so it is dominated by (E2). The previous sieve errors remain negligible. Ordinary period uniqueness yields the stated bound on implicated row labels and actual pairs. Neither conclusion prevents the reciprocal exponent of a generic singleton owner from being large or nonprime.
