# A thin usable-prime sieve on varying-stride prime-offset rays

Unconditional supplement to the prime-offset anchored sieve (not a fixed-shift squarefree-infinitude proof). The stride L already contains all primes up to Z=ζ log X. This forces any prime contact to be an unusually high-power residue of a fixed rational target. An elementary Selberg upper-bound sieve, using unconditional effective Chebotarev only for small composita, makes that support thin by a factor loglog X.

## 1. Result

Keep the fixed finite affine-exponential menu, common fully squarefree anchor n0, and varying-stride construction n=n0+Lr from the prime-offset growing-cutoff theorem. Its stride is L=∏_{q≤Z}q^{max(1,floor(log Y/log q))}, where Z=ζ log X and Y=κ log X loglog X logloglog X, L≤X^ε for fixed 0<ε<1/4. Put N=floor((X−n0)/L). Assume the fixed rational targets u_i=−B_i/(A_i a_i^{n0}) are all different from 1 and −1.

Then the positive lower relative proportion of prime offsets r∈[N/2,N] satisfying all of the prior low-height all-prime avoidance, new-prime tame-rank avoidance, global nonordinary-lift reduction, finite direction rank extension where imposed, and primitive residue branch cutoff can additionally be required to avoid **every ordinary-prime square p² through p≤K=κ' N loglog X** in every family, for some fixed κ'>0. The prime p is ordinary here relative to its family a_i. All primes, including unknown nonordinary ones, still have the smaller complete height cutoff Y of the preceding theorem. No assertion is made about ordinary square owners above K or remaining nonordinary square owners above Y. The conclusion uses no generalized Riemann hypothesis.

## 2. Fixed rational Kummer fields: disjointness and a uniform discriminant bound

Fix one rational u≠±1,0. Let S be the finite set of primes dividing the numerator or denominator of u. Exclude 2, the primes in S, and the finitely many primes dividing the greatest common divisor of the nonzero valuations v_t(u), t∈S. Denote this finite excluded set by S0.

For an odd prime ℓ∉S0, take K_ℓ=Q(ζ_ℓ,u^(1/ℓ)). The extension over Q(ζ_ℓ) has degree ℓ: choose t∈S with v_t(u) not divisible by ℓ; since t≠ℓ, the cyclotomic extension is unramified there, so the valuation of u is still not divisible by ℓ and u is not an ℓth power in Q(ζ_ℓ). Prime-degree Kummer theory gives irreducibility and degree ℓ. The field K_ℓ is Galois over Q, of degree ℓ(ℓ−1), with group the full affine semidirect product C_ℓ ⋊ (Z/ℓZ)^× and cyclic translation subgroup C_ℓ fixing the cyclotomic field.

For distinct allowed ℓ these fields are jointly linearly disjoint. To prove this, induct in increasing ℓ. The old compositum has degree dividing the product of the old j(j−1), so its degree is not divisible by the new larger prime ℓ. The intersection with K_ℓ is Galois over Q and its Galois quotient has order coprime to ℓ; thus it kills the translation subgroup C_ℓ and the intersection lies inside Q(ζ_ℓ). Each old field is unramified outside the old index j and S: at primes outside these sets the cyclotomic extension and the polynomial x^j−u are unramified, the latter having unit constant term and unit discriminant locally. Hence the old compositum is unramified at ℓ, while every nontrivial subfield of Q(ζ_ℓ) is ramified at ℓ (it is totally ramified there). The intersection is Q. This proves the joint product Galois group despite the possible common ramification at the primes in S.

Let rd denote root discriminant. Uniformly in these ℓ,

  log rd(K_ℓ) ≤ 2 log ℓ + ∑_{t∈S} log t.

At each t∈S the ramification is tame: the cyclotomic subfield is unramified there, and the relative extension has prime degree ℓ≠t. Its discriminant exponent divided by the absolute degree is at most 1. At ℓ, u is a local unit. The relative discriminant over Q(ζ_ℓ) at its unique prime above ℓ divides the discriminant of the integral local polynomial x^ℓ−u, of valuation ℓ(ℓ−1) in that cyclotomic local field. (The discriminant is ±ℓ^ℓ u^(ℓ−1).) The norm of that prime is ℓ. The cyclotomic absolute discriminant contributes ℓ(ℓ−2) log ℓ to log |disc K_ℓ| after extension, and the relative contribution is at most ℓ(ℓ−1) log ℓ; dividing by ℓ(ℓ−1) yields at most 2 log ℓ. No other primes ramify.

For positive squarefree d with prime factors outside S0 let K_d be the compositum of K_ℓ, ℓ|d (K_1=Q). Its degree n_d≤d². Its root discriminant satisfies

  log rd(K_d) ≤ C_u log d,    log Δ_d ≤ C_u n_d log d       (A)

for a fixed C_u, where Δ_d=|disc K_d|. Indeed root discriminants of disjoint composita are bounded by the product: products of integral bases give a full rank integral lattice whose discriminant is the corresponding tensor product discriminant, and the maximal order has discriminant dividing that by a square index. Apply the preceding local estimates and ∑_{ℓ|d}logℓ=log d; the fixed support contribution per ℓ is bounded by a constant times log ℓ since ℓ≥3. This also shows why shared support ramification is harmless.

## 3. The excluded Frobenius conditions and effective unconditional counts

For ℓ∉S0 and p∤u an odd prime, mark ℓ as *bad at p* if p≡1 mod ℓ but u is not an ℓth power modulo p. (A prime p=ℓ is never bad at ℓ.) If p is unramified in K_ℓ, this is exactly the conjugacy-stable set of nonidentity translations in the full affine Galois group: p≡1 mod ℓ forces identity on the cyclotomic field, and a root of x^ℓ−u exists then if and only if the translation is identity. The bad density is therefore (ℓ−1)/(ℓ(ℓ−1))=1/ℓ.

By disjointness, simultaneous bad conditions for all ℓ|d give a union of conjugacy classes in K_d of exact density 1/d. Primes in the support S are omitted throughout; the other possible ramified primes divide d and cannot satisfy all these conditions because a prime p=ℓ is not itself bad at ℓ. For d=1 the intersection condition is vacuous apart from the fixed omissions.

We need this count uniformly for squarefree d≤R² with R=(log X)^ρ, where ρ>0 is a sufficiently small constant depending on u. Here and below the prime-count argument x is in a range with log x comparable to log X, in particular x=K=κ' N loglog X with N≥(1+o(1))X^(1−ε). We claim, unconditionally, that

  #{p≤x, p∤u, every ℓ|d bad at p}
    = Li(x)/d + O_u(x exp(−c_u(log X)^η))                 (B)

for some c_u,η>0 and every such d, including d=1.

Use the classical unconditional effective Chebotarev theorem of [Lagarias–Odlyzko, Theorems 1.3 and 1.4](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf). For a conjugacy class in a Galois number field L/Q of degree n>1, discriminant ∆, when log x≥10n(log ∆)^2 its counting error is at most the possible exceptional-zero term (class fraction) Li(x^β) plus O(x exp(−c sqrt(log x/n))). The exceptional zero, if present, satisfies 1−β≫min(1/(4 log∆),1/rd(L)) because L/Q is normal. These are the unconditional effective estimates; no GRH is invoked.

For d≤R², (A) gives n_d≤R^4=(log X)^(4ρ), log∆_d≪_u R^4 log R, and rd(K_d)≤R^(2C_u). Choose ρ sufficiently small that 12ρ<1/2 and 4ρ,2C_uρ<1/4. Then the required threshold log x≥10 n_d(log∆_d)^2 holds for large X, and a possible β satisfies 1−β≫_u (log X)^(-1/3). Its contribution is O_u(x exp(−c(log X)^(2/3))) in this range. The ordinary error is likewise exp-small in a fixed positive power of log X since n_d≤(log X)^(4ρ). There are at most n_d conjugacy classes, a polylogarithmic factor; summing their errors over the required union preserves an error of the displayed type (with adjusted constants). This proves (B) for d>1. For d=1 use the classical quantitative prime number theorem (de la Vallée Poussin zero-free region), omitting finitely many primes. All constants may depend on the fixed target u but not on d or x in the stated range.

## 4. Selberg upper bound with the small-compositum counts

Let D_R consist of the squarefree positive integers d≤R with no prime factor in S0. Because d≤R, all its prime factors are among the chosen ℓ≤R. The set D_R is divisor-closed. For each prime p∤u let D(p) be the product of all allowed bad ℓ≤R at p; we want to bound the number with D(p)=1.

For real weights λ_d supported on D_R and λ_1=1,

  1_{D(p)=1} ≤ (∑_{d|D(p), d∈mathcal D} λ_d)^2.

Define

  G=∑_{k∈mathcal D} μ(k)^2/φ(k),
  y_k=μ(k)/(φ(k)G) for k∈mathcal D, and y_k=0 otherwise,
  λ_d/d=∑_{k∈mathcal D, d|k} μ(k/d)y_k for d∈mathcal D.

Finite Möbius inversion gives y_k=∑_{d∈mathcal D,k|d} λ_d/d and λ_1=1. Indeed the set is divisor-closed, so summing over intermediate divisors in the inversion gives the usual identity. For squarefree d one also has |λ_d| ≤ d/φ(d) ≤ R: writing k=dm, μ(k/d)μ(k)=μ(d), and the sum over admissible m≤R/d of 1/φ(m) is at most G.

For the main quadratic form use the elementary identity gcd(d,e)=∑_{k|d,k|e}φ(k):

  ∑_{d,e∈mathcal D} λ_d λ_e/[d,e]
   = ∑_{k∈mathcal D} φ(k)(∑_{d∈mathcal D,k|d}λ_d/d)^2
   = ∑_{k∈mathcal D} φ(k)y_k²
   = 1/G.

Since [d,e] is squarefree and ≤R², apply (B) to every pair d,e. The total error is bounded by O_u((∑|λ_d|)^2 x exp(−c_u(log X)^η)), which remains negligible relative to x/(log x log R), because ∑|λ_d|≤R² and R is a fixed power of log X.

Finally G≫_u log R. In fact φ(k)≤k, and the elementary squarefree count with fixed coprimality support gives

  ∑_{k≤t,(k,P_0)=1} μ(k)^2 = C_{P_0} t + O_{P_0}(sqrt t),   C_{P_0}>0,

where P_0 is the product of the finite excluded primes. This follows from μ²(k)=∑_{m²|k}μ(m), counting the coprime residues modulo P_0, and the convergent Euler product. Partial summation gives ∑_{k∈mathcal D}1/k≫log R. We have proved the supported-prime bound

  #{p≤x, p∤u, no allowed ℓ≤R bad at p}
      ≪_u x/(log x log R) ≪_u x/(log x loglog X).       (C)

This is an unconditional upper-bound sieve; effective Chebotarev was used only for products of sifted primes up to R², rather than for the full, much larger compositum.

## 5. Why every contact must belong to this thin support

In the varying-stride theorem L contains every prime ℓ≤Z=ζ log X. Take ρ<1 as above for every fixed target u_i (the same sufficiently small ρ works for all of them). Then R≤Z eventually and ℓ|L for all sifted ℓ. A prime divisor p of F_i(n0+Lr) is coprime to A_i a_i B_i, hence to u_i, and satisfies

  u_i ≡ a_i^(Lr) mod p.

If ℓ|L, this is an ℓth power mod p. Thus no allowed ℓ≤R can be bad at such p, for the fixed target u_i. In particular every prime that can possibly own a square on any row of the chosen prime-offset ray belongs to the supported set counted in (C). The support bound holds for *all* such primes, regardless of ordinariness or the residue of r; only its application to repeated ordinary square contacts will be used below.

## 6. Transfer to a superlinear ordinary-prime cutoff

Start with the positive proportion of prime offsets provided by the previous varying-stride theorem, including finite extra direction constraints if required. Write its lower count as ≥c0 N/log N for large X, with c0>0 fixed. No p≤Y owns a square there.

For an ordinary p>Y for family i, p∤L. The base a_i^L is ordinary at p (Fermat quotient L Q_p(a_i)≠0), so the exact period in r of a solvable square-contact class is p D_p, where D_p=ord_p(a_i^L). Solubility implies ord_p(u_i)|D_p. In particular

  1/(p D_p) ≤ 1/(p ord_p(u_i)),
  1/φ(p D_p) ≤ 1/φ(p ord_p(u_i)),

the latter by φ divisibility when the integer arguments divide each other. The elementary dyadic rank-product bounds for the fixed rational nonroot u_i, using the nonzero numerator of u_i^m−1, give respectively tails O_u(Y^(-1/2)/log Y) and O_u(Y^(-1/2) loglog(3Y)/log Y), exactly as in the ordinary menu sieve. These bounds are uniform in L.

For Y<p≤N^(1/4), any prime r∈[N/2,N] in a contact class is reduced modulo pD_p (all its prime factors are ≤p). Brun–Titchmarsh, with pD_p≤N^(1/2), bounds the loss by O(N/log N) times the latter tail, hence o(N/log N). For N^(1/4)<p≤K use the integer interval bound N/(p D_p)+1 for each soluble class. Its first term summed over these primes and the finite families is o(N/log N) by the first rank tail. Charge the remaining +1 only for the supported primes in each family, not for every prime.

Now take K=κ' N loglog X. The uniform support bound (C), summed over the finite menu, bounds that final charge by

  O_{fixed targets}(K/(log K loglog X))
    = O_{fixed targets}(κ' N/log N).

Choose κ'>0 sufficiently small after c0 and the fixed targets; the charge is at most c0 N/(4 log N) for sufficiently large X. All other losses are lower order, so a positive proportion still survives. The argument subtracts no new constraints at nonordinary p>Y; they remain the simultaneous nonordinary obstruction identified in the earlier theorem. Large ordinary square owners with p>K are also still unrestricted. This proves the claimed superlinear ordinary cutoff without any conjectural prime distribution.
