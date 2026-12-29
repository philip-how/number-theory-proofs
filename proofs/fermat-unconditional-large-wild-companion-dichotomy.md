# Unconditional large wild-log companion or large square mass on actual prime ranks

AI-assisted partial proof, 29 December 2026. Combining an elementary two-linear-form upper sieve with the [uniform growing logistic profile sieve](https://github.com/philip-how/number-theory-proofs/blob/eec6385cd31ae36e796215de6d9a41e7649f7727/proofs/fermat-uniform-growing-prime-rank-profile-sieve.md) removes the assumption that the number of low-splitting companion primes is bounded. We prove an actual row dichotomy: either a large factor with shallow weighted p-adic log exists, or the total square multiplicity at small factors is large. For an isolated owner of modest depth in the small-index range the large factor is an actual ordinary companion, with no hypotheses on the other companion indices. This is not yet an exclusion of the owner itself.

## 1. Statement

Fix dyadic P≥1, B=2^P, C=2P. Let 0<ε<3/2 and 0<γ<θ<1 be fixed. In dyad X<Q≤2X put L=log X, β=3/2−ε, choose a fixed κ>0 so small that κ²β<γ, and set
  K=floor(κ √(L/log L)),  T=floor(L^β).
Choose an auxiliary prime p in (2K,4K+2) as in the growing-profile theorem; for large X p∤B+1. Put δ=ord_p B and m=floor(θ log X/log p). Consider actual prime ranks Q≡1 modδ. In the actual normalized row
  M_Q=(B^Q+1)/(B+1)=∏ r_i^{e_i},       r_i=1+C Q t_i,
all factors are native as before. Call a factor wild-low if v_p(e_i log_p r_i)<m, where the principal p-adic log is used. This is a subset of the earlier low-index bank v_p(t_i)<m: if t_i is divisible by p^m then r_i≡1 modp^m and its log contribution is deep. The wild-low definition is legitimate for the growing profile sieve, whose argument actually uses only that every OMITTED factor has e_i log_p r_i divisible by p^m, see the explanation below. Small means t_i≤T. For a proportion 1−o(1) of these ranks, at least one of the following holds:

(i) There is an actual native wild-low factor r_i with t_i>T, of height r_i>1+C Q T, roughly Q(log Q)^(3/2−ε). Its weighted p-adic log fails the depth-m condition, which is stronger than failure to split at the growing cyclotomic level p^m.

(ii) The total multiplicity of all actual small wild-low factors is ≥p, while their distinct count is ≤K/2. Hence their excess square mass satisfies
  Σ_{t_i≤T, v_p(e_i log_p r_i)<m} (e_i−1) ≥ p−K/2 > 3K/2.
In particular their excess-power logarithmic mass is at least (p−K/2) log(CQ), of order ≥ L^(3/2)/√log L.

For an actual singleton repeated row M_Q=r^e H with H squarefree coprime to r and e≤K (in particular e=2), (ii) is impossible; thus (i) necessarily occurs. If the repeated owner's index satisfies t_r≤T, this large factor is an ACTUAL exact-once ordinary companion q with v_p(q^(p−1)−1)<m. No bound on the other companion heights, number, or splitting depths is required. Moreover, even with unrestricted depth, if the owner itself is wild-deep (its weighted log has depth≥m), the wild-low bank consists solely of ordinary companions, so (i) necessarily forces such an ordinary factor regardless of the owner's size. For an arbitrary singleton repeated row we thus have the disjunction of a high wild-low ordinary companion, a high wild-low repeated owner, or a wild-low repeated owner with small index and exponent e−1≥p−K/2. For an actual fully squarefree row (i) holds. These are necessary conditions, not exclusion of the repeated factor.

## 2. Uniform elementary count of small native factors

We first prove that a relative-density-one set of these ranks has ≤K/2 distinct small native factors, even ignoring splitting. This part needs only the two-prime upper sieve, not the native order condition; any small factor supplies simultaneous primes Q and 1+C t Q for some t≤T.

We give the uniform bound in the range δ,T≤L^A for any fixed A, which includes the present choices. Fix t≥1. Parameterize Q=1+δ u with u in an interval of length Y=X/δ+O(1). The two linear forms are
  L₁(u)=1+δ u,   L₂(u)=1+C t+C t δ u.
A prime ℓ|δ with ℓ|1+C t makes the second form a constant zero modulo ℓ, so there are no simultaneous primes in the given range, since ℓ≤δ is small and L₂>X. Discard this trivial obstruction. Otherwise the number ν(ℓ) of excluded residue roots is 0 for ℓ|δ, 1 for ℓ|Ct and ℓ∤δ, and 2 for all odd ℓ∤Ctδ. The two roots in the last case are distinct because L₂=Ct L₁+1. At ℓ=2, since C is even, the second form is always odd; ν(2)=0 or1 according as 2 divides δ or not. In particular ν(ℓ)<ℓ. For squarefree d the exact count of u with d|L₁L₂ is Y g(d)+O(ν(d)), g(d)=ν(d)/d, by CRT, with ν multiplicative.

Use the Selberg upper-bound sieve at z=X^(1/10) on these residues (all simultaneous prime candidates are >z). For completeness its standard optimized weights on squarefree d<z are
  λ_d=μ(d)·G_d(z/d) /G(z) ·∏_{ℓ|d}(1−g(ℓ))^(−1),
where
  G_d(y)=Σ_{n<y,(n,d)=1} μ²(n)∏_{ℓ|n} g(ℓ)/(1−g(ℓ)),
  G(z)=G_1(z).
Primes with g(ℓ)=0 may be omitted from the sieve. The Selberg quadratic main term is Y/G(z); the weights satisfy |λ_d|≤1 because summing all divisors of d against n<z/d in G(z) gives G(z)≥G_d(z/d)∏(1−g(ℓ))^(−1). Expanding the square majorant and grouping by [d₁,d₂] gives
  # simultaneous primes ≤ Y/G(z)+O(Σ_{d<z²}3^{ω(d)}ν(d)).
The error is O(z² log^5 z), since ν(d)≤2^{ω(d)} and 6^{ω(d)}≤τ_6(d). This is negligible compared to X/(δ log²X).

Here is a uniform lower bound for G(z). Define b(ℓ)=g(ℓ)/(1−g(ℓ))=ν(ℓ)/(ℓ−ν(ℓ)), and the multiplicative squarefree-supported function b(d). Its Dirichlet convolution can be written b=(τ(n)/n)*k, where the Euler polynomial of k at ℓ is
  (1+b(ℓ)x)(1−x/ℓ)^2
 =1+(b(ℓ)−2/ℓ)x+(1/ℓ²−2b(ℓ)/ℓ)x²+(b(ℓ)/ℓ²)x³.
At generic primes ν=2 all nonconstant coefficients are O(ℓ^−2), with cubic O(ℓ^−3). At bad primes dividing 2Ctδ, the linear coefficient is O(1/ℓ) and higher coefficients O(ℓ^−2). Hence
  Σ_n |k(n)|(1+log² n) ≪ (log log X)^{O(1)}
uniformly for δ,t≤L^A: the absolute Euler product and its first two logarithmic moments at generic primes converge absolutely, and the finite bad-prime products/moments are bounded by powers of log(2Ctδ)=O(log L), using the elementary Mertens prime harmonic bound. For example product factors 1+O(1/ℓ) over ℓ|2Ctδ are bounded by a fixed power of log(2Ctδ); the first/second logarithmic derivatives are bounded by fixed powers of the same log.

Using the elementary divisor-sum asymptotic Σ_{n≤w}τ(n)/n=(log²w)/2+O(log(2w)), convolution and these absolute moments give
  G(z)=(A₀/2) log² z + O(log z·(log log X)^{O(1)}),
  A₀=Σ_n k(n)=∏_ℓ (1−1/ℓ)^2/(1−ν(ℓ)/ℓ).
The tail of the sum defining A₀ above z is O(Σ|k(n)|log²n/(log z)²), so is absorbed. All factors of A₀ are positive and its inverse is at most (log log X)^{O(1)}, again by Mertens, because only the bad prime factors can reduce it below the generic dimension-two constant. Thus G(z)≫A₀ log² X uniformly.

At an odd generic prime the factor of A₀^−1 is c_ℓ=ℓ(ℓ−2)/(ℓ−1)^2, whose infinite product is positive. For ℓ|Ct not δ, the ν=1 factor relative to c_ℓ is (ℓ−1)/(ℓ−2); for ℓ|δ where ν=0 it is ℓ/(ℓ−2). Multiplying by φ(δ)/δ converts the latter factor to (ℓ−1)/(ℓ−2). The prime 2 contributes only a bounded factor. Consequently the sieve gives the uniform bound
  # {X<Q≤2X, Q≡1 modδ, Q and 1+CtQ prime}
     ≪ X/[φ(δ) (log X)^2] · ∏_{ℓ|Ctδ,ℓ>2} (ℓ−1)/(ℓ−2).       (1)
All constants depend at most on fixed C,A. Note that this overcounts native factors, retaining no base-2 order condition.

## 3. Mean bound and the actual row dichotomy

Sum (1) over 1≤t≤T. The multiplicative weight from Ctδ is bounded by the weight of Cδ times the weight of t. The latter has uniformly bounded mean:
  Σ_{t≤T}∏_{ℓ|t,ℓ>2}(1+1/(ℓ−2))
   = Σ_{t≤T} Σ_{d|t, d odd squarefree} ∏_{ℓ|d}1/(ℓ−2)
   ≤ T ∏_{ℓ>2}(1+1/[ℓ(ℓ−2)]) ≪ T.
The fixed progression weight ∏_{ℓ|Cδ}(ℓ−1)/(ℓ−2) is at most (log log X)^{O(1)}, uniformly since δ=O(K) is polylogarithmic. Hence the total count, summed over all prime ranks in the AP and all simultaneous prime t≤T, is
  O( X T (log log X)^{O(1)} /[φ(δ)(log X)^2] ).
The actual native small-factor count per rank is bounded by this two-prime candidate count. By Siegel–Walfisz the denominator count of prime ranks Q≡1 modδ is uniformly (1+o(1))X/[φ(δ)log X], because δ≤p−1=O(K)≪√log X. Therefore the mean number of small native factors is
  O(T (log log X)^{O(1)}/L).
Markov's inequality bounds the relative fraction with more than K/2 small factors by
  O( T (log L)^{O(1)}/(K L) )
  = O( L^(−ε) (log L)^{O(1)} ) =o(1),
using the stated T=L^(3/2−ε), K≈κ√(L/log L). This is a density-one count of **all** actual small distinct factors, independent of e_i.

The growing-profile theorem applies to the WILD-low bank simultaneously since K²=o(L), p as specified, m as specified, and T≤ceil(exp(γ L/K²)) by κ²β<γ. To justify the variant explicitly, the only role of 'low/deep' in the growing theorem is the identity log_p M_Q−Σ_i e_i log_p(1+CQt_i)≡0 modp^m over the retained tuple. This identity holds exactly when every omitted contribution is divisible by p^m, as in the present wild-low definition. The pseudo-index inversion, Vandermonde separation, global pole case, analytic interval bound and tuple enumeration never assume v_p(t_i)<m for a retained factor; they take arbitrary positive bounded t_i with positive multiplicities. Thus the same proof excludes on a relative-density-one subset the ENTIRE wild-low bank having distinct count≤K, total multiplicity≤p−1, and every index at most that exponential cutoff. Deletion to smaller m is valid for weighted log depths too. On the common density-one set, suppose (i) fails, i.e. every wild-low factor is small. The actual wild-low bank then has distinct count≤K/2 and all indices≤T. The only possible failure of the growing-profile constraints is total mass≥p. Subtracting the distinct count gives (ii), and its logarithmic version follows because every actual native factor is >CQ. For a genuine singleton repeated of depth≤K the total wild-low mass when all wild-low factors are small is at most K/2+K−1<p, contradiction. If its index is also small, the larger wild-low factor necessarily has exponent one; its log depth equals v_p(q^(p−1)−1) by the local principal-log identity for p-units. If the repeated factor is omitted as wild-deep, the entire retained bank consists of distinct exact-once primes, so its mass equals its count and (ii) is impossible at any owner depth. If no large ordinary wild-low factor exists at an arbitrary singleton, either (i) is furnished by the owner or (ii) implies that it is retained, small, and contributes all excess e−1≥p−K/2. This proves the stronger disjunction.

The modulus p^m is of size X^θ up to one factor p. Thus (i) is an actual wild-depth restriction on the forced high companion, and not just an observation that a huge integer has a large prime factor. Nevertheless an arbitrary isolated repeated owner need not be small or of modest depth, and even the existence of the indicated exact-once companion does not exclude that square owner. No fixed-shift squarefree-infinitude case is resolved.
