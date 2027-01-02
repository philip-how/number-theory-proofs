# Shifted-prime divisor tails for native low-coindex square owners

2 January 2027. AI-assisted partial theorem for Erdős #1102, not a resolution of the fixed-shift problem. A uniform shifted-prime-divisor count and an elementary multiplicity moment remove an infinite family of native Wieferich obstructions on positive-density sets of odd multipliers, without any primality restriction. The main mechanism does not need GRH or a bound on the number of Wieferich primes.

## 1. Main counting statements

Use the uniform bound of McNew–Pollack–Pomerance as recorded in Kevin Ford, *Integers divisible by a large shifted prime*, Acta Arith. 178 (2017), 163–180, Theorem A(i), https://arxiv.org/abs/1604.00281 . Let δ=1−(1+log log2)/log2=0.086071... . Write N(x,y)=#{n≤x: p−1|n for some prime p>y}; then for 3≤y≤x, N(x,y)≪x/(log y)^δ. We use this weaker form of the stated bound only.

For odd p put D_p=ord_p2, d_p=odd part of D_p, A_p=(p−1)/d_p.

**Theorem 1.** For any fixed 0<α<δ, each fixed ε∈(0,δ−α), all X≥1 and sufficiently large Y,
    #{m≤X: ∃ odd prime p>Y, d_p|m, A_p≤(log p)^α}
       ≪_{α,ε} X/(log Y)^{δ−α−ε}.
For any fixed signed binary color s the same estimate holds when the condition on A_p is replaced with k_p=(p−1)/D_p≤(log p)^α on its actual owner primes, with a color-dependent constant. More generally the simultaneous estimate over all s≤σ log_2 log p holds with exponent δ−α−σ−ε when α+σ<δ and 0<ε<δ−α−σ.

**Theorem 2 (near-endpoint).** For any C>δ log 2, put
    K_C(p)=(log p)^δ exp(−C log log p/log log log p)
at large p. For some η>0 depending only on C, uniformly X≥1 and large Y,
    #{m≤X: ∃ odd prime p>Y, d_p|m, A_p≤K_C(p)}
       ≪_C X exp(−η log log Y/log log log Y).
Same estimate for any fixed signed binary color on its actual coindex k_p≤K_C(p), with a color-dependent constant. Arbitrary varying binary colors are covered whenever the total multiplier A_p meets the stated cutoff.

In the plus family 2^{2^s m}+1 for odd m, an odd p is an actual contacting prime precisely when D_p=2^{s+1}d_p and d_p|m; for the minus family 2^{2^s m}−1, its order must have binary part at most 2^s and d_p|m. Thus A_p is k_p times the binary part, explaining the color-specific statements. Neither theorem requires p to be Wieferich.

## 2. Auxiliary multiplication counts the maximum multiplier, not their sum

For reals y≥3 and K≥1, define M(X,y,K) to count m≤X such that p−1|A m for at least one prime p>y and integer A≤K. No order or further p restriction needed. Fix a positive integer q≥2 (moment order). We prove
    M(X,y,K) ≪_q X K (log y)^{-δ(1−1/q)}
                   (log(2K))^{(2^q−1)/q} .                  (2)
Take U=ceil(2K), Z=U X. If a witness A≤K exists for m, every t≤U multiple of A gives n=t m≤Z with p−1|n. There are floor(U/A)≥U/(2K) such t. Thus the number of pairs (m,t) with m≤X,t≤U and n=t m in the shifted-prime-divisor set is at least M(X,y,K) U/(2K). On the other hand each counted n has at most τ_U(n)=∑_{d|n,d≤U}1 such representations. Hölder gives
    M(X,y,K) U/(2K)
       ≤ ∑_{n≤Z, n in shifted-prime set} τ_U(n)
       ≤ N(Z,y)^{1−1/q} (∑_{n≤Z} τ_U(n)^q)^{1/q}.
If y≤Z use the named upper bound; if y>Z but actual witnesses remain possible (only p−1≤Z, p>y), enlarge the set to threshold y/2, applying upper bound there as soon as y/2≤Z, and otherwise there are no pairs for y large. This handles every X,K,y uniformly, changing only absolute constants.

The moment has an elementary exact upper estimate:
    ∑_{n≤Z} τ_U(n)^q ≤ Z ∑_{a_1,...,a_q≤U} 1/lcm(a_1,...,a_q)
      ≤ Z ∏_{ℓ≤U prime} [∑_{e≥0} ((e+1)^q−e^q)/ℓ^e]
      ≪_q Z (log(2U))^{2^q−1}.
The first inequality follows by expanding the q-th power and counting multiples of the lcm (≤Z/lcm, valid also if larger than Z). For the product relax each a_i to arbitrary positive U-smooth integer, so for each prime ℓ the number of q exponent vectors with maximum e is exactly (e+1)^q−e^q (including 1 at e=0). Nonnegative sums factor absolutely for the finite prime set. For fixed q, the local factor is 1+(2^q−1)/ℓ+O_q(1/ℓ²), since the remaining polynomial-in-e series is O_q(ℓ^-2) uniformly ℓ≥2; Euler multiplication and Mertens prove the last bound. Substitution in Hölder, Z=U X, cancellation of U gives (2).

This auxiliary multiplication saves a full factor K compared with summing over A separately, up to any prescribed fixed loss δ/q in the logarithmic saving and a power of log K.

## 3. Double-exponential bands recover full α<δ

Divide p>Y by 2^j≤log p<2^{j+1}. For each band use y=exp(2^j)/2, K=2^{α(j+1)} (constant factors harmless) and (2). Since d_p|m and A_p≤K implies p−1|A_p m, it bounds the band count by
  ≪_q X 2^{j(α−δ(1−1/q))}(j+1)^{(2^q−1)/q}.
For fixed ε>0 choose fixed q sufficiently large that δ/q<ε/2. The remaining polynomial in j is ≤2^{ε j/2} up to constant depending q,ε,α. Summing from floor(log_2 log Y) proves Theorem 1. No uniform-in-growing-q estimates are used. For fixed color A_p=2^u k_p with fixed u=s+1 for plus or u≤s for minus, so K only changes by constant. Growing s≤σ log_2 log p gives K≪2^{(α+σ)j}, exact same proof.

## 4. Uniform moment constant

For real K≥1 take U=ceil(2K), Z=UX. Write τ_U(n)=#{d|n:d≤U}. For integer q≥2 expansion in divisors, counting multiples of their lcm, and relaxation to arbitrary U-smooth divisors give
    ∑_{n≤Z} τ_U(n)^q ≤ Z H(U,q),
    H(U,q)=∏_{ℓ≤U prime}∑_{e≥0}((e+1)^q−e^q)/ℓ^e.
This is exactly the moment in §2, but now q grows. For small primes ℓ≤2^{q+1}, bound each local factor by ∑(e+1)^q/2^e. The elementary maximum of x^q exp(−(log2)x/2) for real x≥1 is at most (C_0 q)^q for an absolute C_0; splitting the denominator 2^e into two square-root factors and summing the other geometric series yields local log-factor O(q log(q+1)). There are at most 2^{q+1} such primes. For larger primes ℓ>2^{q+1}, use (e+1)^q≤2^{qe} for e≥1, so the local factor is
    1+(2^q−1)/ℓ + O(4^q/ℓ²)
with absolute constant, since 2^q/ℓ≤1/2. Apply log(1+x)≤x and ∑_{n>2^{q+1}}1/n²≪2^{-q}, together with the uniform Mertens upper bound ∑_{ℓ≤U}1/ℓ≤log log(3U)+O(1). Consequently
    log H(U,q) ≪ 2^q [q log(q+1)+log log(3U)]
with absolute implied constant for every q≥2, U≥2.          (4)

As in the §2, if M(X,y,K) counts m≤X with a prime p>y and some A≤K satisfying p−1|A m, each such m gives ≥U/(2K) distinct choices of t≤U with t multiple of A and n=t m in the shifted-prime-divisor set. A given n has ≤τ_U(n) representations. Hölder, the named N bound and the moment estimate yield
    M(X,y,K) ≪ X K (log y)^{-δ(1−1/q)} H(U,q)^{1/q}.       (5)
All constants absolute: the N bound's constant is raised to exponent 1−1/q≤1, the Hölder factor 2K is exact. As before if y>Z use y/2 as threshold (p−1≤Z), with zero count when y/2>Z for y sufficiently large, and a uniform constant to replace log(y/2) by log y. This verifies growing-q use.

## 5. Growing q and dyadic summation

Fix p-band 2^j≤log p<2^{j+1}, put L=j log2, y=exp(2^j)/2. For any actual witness meeting the theorem cutoff (including fixed multiplicative color factors), choose integer K as the ceiling of its upper bound throughout this band. The function exp(δ L−C L/log L) is increasing for large L, and evaluating at L+log2 gives
    log K ≤ δ L−C L/log L+O_C(1).
Also log log y = L+o(1) and log log(3U)=O(log L). Choose a fixed c∈(0,1) with C>δ log2/c, and take q=floor(c log L/log2), q≥2 for sufficiently large L. Then
    δ L/q = (δ log2/c+o(1)) L/log L,
    log H(U,q)/q ≪ L^c log(q+1)+L^c log L/q
                   =o(L/log L).
Taking logarithms in (5) after dividing by X, or just exponentiating the bound if M=0, gives
    M(X,y,K)/X ≪ exp(−(C−δ log2/c+o(1)) L/log L).
In particular for some fixed a>0, each band contributes ≪X exp(−a j/log j). Their sum for j≥J is ≪exp(−a' J/log J) for some a'>0: partition by 2^k J≤j<2^{k+1}J, k≥0; since (2^k J)/log(2^k J) ≥(2^{k/2}J)/(2log J) for large J uniformly k≥0, exponential decay absorbs the at-most 2^k J terms in each interval and the resulting sum is bounded by a constant exponential of −J/log J. Taking J=floor(log_2 log Y) proves Theorem 2. All constants independent of X and Y, and no dependence on actual prime order beyond the shifted-divisor implication.

One can also select q=floor((log L−3 log log L)/log2) to approach the exact coefficient δ log2 rather than first fixing c; the displayed c proof already proves every C>δ log2. Neither C=δ log2 nor C below it is asserted.

## 6. Actual square-owner densities, including high-coindex criterion

Fix a signed binary color s and restrict to odd m. Its seed factor is 2^{2^s}+1 (plus) or 2^{2^s}−1 (minus). Assume the seed is squarefree (the value 1 is allowed). For p contacting this color, the square-owner moduli are exactly p d_p for ordinary primes (v_p(2^{p−1}−1)=1) and d_p for native Wieferich primes (v_p(2^{p−1}−1)≥2). This follows from LTE on the order, since p∤D_p and the exponent's factor 2 is a unit at odd p. For plus, the even order has midpoint 2^{D_p/2}≡−1 mod p, and v_p(2^{D_p/2}+1)=v_p(2^{D_p}−1); odd multiples preserve the valuation by LTE. For minus apply LTE to 2^{D_p} directly. All ordinary moduli have odd value ≥3, and a W modulus d_p=1 would put p² in the seed and is absent under the assumption.

The ordinary moduli have summable reciprocals even if all binary colors are combined: for any fixed full order D≥2, all primes p of that order have p≡1 mod D and divide 2^D−1. For p≤D² their total reciprocal sum is ≤D^{-1}∑_{1≤k≤D}1/k≪log(2D)/D. For p>D² there are at most D distinct primes dividing 2^D−1, by its size, and their sum of reciprocals is ≤1/D. Consequently
    ∑_{p odd} 1/(p d_p) ≪ ∑_{u≥0, d≥1 odd, 2^u d≥2} log(2^{u+1}d)/(2^u d²)<∞.
The last sum converges by geometric summation in u and the convergence of ∑log(2d)/d². In particular ordinary forbidden multiple tails past p>Y tend uniformly to zero as a fraction of m≤X.

Partition native W owners into low and high actual coindices with either the strict fixed-power cutoff of Theorem 1 or the near-endpoint cutoff of Theorem 2. Both the ordinary forbidden multiple tail and the LOW-coindex W forbidden multiple tail past p>Y converge uniformly to zero in the density count, even if the reciprocal sum of LOW W distinct labels is not known convergent. The same is true relative to odd m, up to at most a constant factor.

For completeness, for every finite set of forbidden odd divisibility moduli all ≥3, its avoidance has positive relative density among odd m, since m≡1 modulo twice their lcm is admissible. For any finite collection of moduli the events of avoiding them are decreasing functions of independent truncated prime valuations on a uniform residue class modulo their lcm (and conditioning on odd m does not change the odd valuations). Harris's inequality for independent coordinates applies. It follows by the usual induction from the one-variable covariance identity: two monotone functions in the same direction have nonnegative covariance, and conditioning on all but one coordinate preserves monotonicity in the remaining coordinates. The same holds for intersections of avoidance events.

Choose Y_0 large enough that the ordinary plus LOW W tail beyond Y_0 excludes <1/2 of all odd m, uniformly in the limiting finite truncations. The finite prefix has some positive CRT density β_0. Any finite tail truncation's avoidance event has density ≥1/2; Harris gives combined density ≥β_0/2. Uniform tail convergence implies the full infinite avoidance event has natural density, as finite truncation densities converge and omitted sets have uniformly vanishing upper density. Its density is ≥β_0/2. Thus a positive-density set simultaneously avoids all ordinary squares and ALL native LOW-coindex W squares.

**Conditional full-density criterion.** For SOME fixed R≥2 suppose the reciprocals of the distinct HIGH-coindex W odd-rank labels having every prime divisor >R form a convergent series. Then there is a positive relative natural density of m odd for which the full value in this color is squarefree. Indeed add finitely many moduli (all odd primes ≤R) to the finite prefix; on this R-rough set every other high label with a prime divisor ≤R cannot activate. The remaining high-label tails have uniform decay by summable reciprocals (bounding their multiples by X/d). Incorporate every finite collection of these labels in the finite prefix and the convergent infinite remainder in the tail/Harris proof. This proves even a positive-density squarefree set restricted to R-rough m. In particular failure of squarefree infinitude in a squarefree-seed color forces divergence of the distinct HIGH-coindex label reciprocal series after discarding all ranks divisible by any prime ≤R, for EVERY fixed R. No such divergence or convergence established here.

For a finite menu of signed colors whose seeds are squarefree, the exact same argument applies jointly, taking the union of their finitely many families of labels and using the uniform count plus finite union bound. Without that assumption the argument still yields positive-density avoidance of all ordinary and low-coindex **nonseed** W labels, but a W label d=1 cannot be eliminated by choice of m. In particular no blanket squarefree-seed assertion for every unknown Fermat seed.

The low-sector tail bound is a density result, not a reciprocal summability claim: for instance Artin's conjecture in the progression p≡3 mod8 would give positive-density prime orders D_p=p−1, resulting in divergent rank reciprocal sum even though these low-coindex labels have uniformly vanishing multiple tails. This example concerns all order labels, not specifically the unknown W subset. Allowing arbitrarily large A in the shifted-prime-divisor argument without using actual order information cannot exclude all labels: by Dirichlet p≡1 mod 2d is possible for each odd d. The remaining high-coindex native problem is not solved by this method.
