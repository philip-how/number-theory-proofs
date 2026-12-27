# Uniform mixed-radical branch-separator house at actual shifted-power square owners

*AI-assisted proof, 27 December 2026.* Extends the [pure native owner house barrier](dyadic-native-owner-integral-separator-house.md) to every fixed positive shift c and actual prime square p²|2^n+c with p>2n, including ordinary and Wieferich owners. It is not a digit-cycle or singleton-exclusion claim.

Assume p>2n, p∤6, p²|2^n+3. Let d=ord_p(2), and choose s∈{1,...,p−1} with ns≡−1 modp. Put a=2·3^s, λ=a^(1/p), K=Q(λ), maximal ring O_K. From actual lift q_p(3)=n q_p(2) modp, so q_p(a)=q_p(2)+s q_p(3)=0. Thus a is a pth power in Q_p: its principal unit part is in 1+p²Z_p and its Teichmüller part is a pth power; take λ_0∈Q_p with λ_0^p=a, λ_0≡a modp. The extension K has degree p by Eisenstein at 2. At p it has exactly two degree-one branches P_1,P_2 with local fields Q_p and Q_p(ζ_p), since the other p−1 roots are λ_0 times primitive pth roots. At 2,3 it is totally tamely ramified of degree p: at 2 Eisenstein, at 3 any extension containing λ has ramification divisible by p since v_3(λ)=s/p with gcd(s,p)=1. There is no other ramified prime, by disc(X^p−a).

Let Λ be the additive integral lattice with basis
   η_i=λ^i/3^floor(si/p), i=0,...,p−1.
Each η_i is integral (only denominator 3, compensated by the fractional λ valuation there). The discriminant of Z[λ] is ±p^p a^(p−1). The change of basis divides last discriminant by 3^{2Σ_i floor(si/p)}, and Σ_i floor(si/p)=(s−1)(p−1)/2 by the permutation of residues si modp. Thus |disc Λ|=p^p 2^(p−1)3^(p−1). At 2 and3 the maximal discriminant valuations are p−1 by tame total ramification; at p the local discriminant exponent is p−2 from Q_p(ζ_p) plus the linear branch. Hence [O_K:Λ]=p.

Put ω=(λ−a)^(p−1)/p. This is integral at primes not p; at the linear p branch λ_0−a has valuation at least1, so ω is integral and zero modulo P_1. At the ramified p branch put λ=λ_0 ζ_p: λ−a has normalized valuation1, with leading term λ_0(ζ_p−1) because λ_0−a has valuation at least p−1. The normalized quotient (ζ_p−1)^(p−1)/p is −1 modulo the uniformizer (use Φ_p(1)=p, or expansion Φ_p(1+T)), and λ_0^(p−1)≡1; hence ω≡−1 modulo P_2. Every η_i has identical reductions at P_1,P_2 since λ has identical reduction a and 3 is a unit. It follows that ω∉Λ, so O_K=Λ+Zω. Every nontrivial coset separates the two branches, and conversely, because ω has residue difference −1.

Write any separating γ=Σ_i c_i η_i. By the binomial coefficients modp, for some nonzero coset j∈F_p,
   c_i ≡ (j/p) a^(−i) 3^floor(si/p) (mod Z),
where the numerator expression is first reduced modulo p to an ordinary integer. Here a^{p−1−i}≡a^(−i) modp. Write r_i=si modp in [0,p−1], e_i=(i+n r_i)/p=ceil(n r_i/p), which is integral since ns≡−1 modp and i is least residue of −n r_i. Let ℓ=(1+ns)/p. Actual tame relation −3≡2^n modp implies
   a^(−i)3^floor(si/p)
   =2^(−i)3^(−si+floor(si/p))
   ≡(−1)^{r_i} 2^(−ℓ i+n floor(si/p))
   =(−1)^{r_i} 2^(−e_i) modp.
Indeed p≡1 modulo d and −i−nsi=−ℓ p i; parity si−floor(si/p)≡r_i since p odd. Also −ℓ i+n floor(si/p)=−(i+n r_i)/p.

Consequently r_i runs over 0,...,p−1 and e_i=ceil(n r_i/p) is a Beatty grouping. For each e=1,...,n, the block of r yielding e consists of consecutive integers, at least floor(p/n) (also at e=n with r≤p−1). Since p>2n, each parity occurs at least p/(4n) times there (floor(floor(p/n)/2)≥p/(4n) for p/n≥2). In particular each residue j2^(−e) occurs in the coefficient list at least p/(4n) times even ignoring negative-sign repetitions from odd r. Let D=min(d,n). There are D distinct residues j2^(−e). Each occurs at least p/(8D) times: if d≥n all n exponents distinct; otherwise each of the d residues occurs as e runs 1..n at least floor(n/d)≥n/(2d) times. If some negative-sign coincidences occur this only increases multiplicity. Centered absolute representatives u_e of D distinct nonzero residues satisfy Σ u_e²≥D³/12: the smallest possible centered absolute values have ±1,±2,..., giving at least that lower bound also for odd D.

The embeddings λ→λζ_p^v give exact Fourier identity
   Σ_{σ:K→C}|σγ|² = p Σ_{i=0}^{p−1}|c_i|² 2^(2i/p) 3^(2 frac(si/p)).
All weights are ≥1. For the D residues just indexed, each coefficient absolute value is at least centered absolute numerator/p, hence
   Σ_σ |σγ|² ≥ p * (p/(8D)) * (D³/12)/p² = D²/96.
Therefore every integral element separating the two p branches has house at least D/√(96 p). This is nontrivial for actual p² owner at p≪min(d,n)^2; e.g. d≥n^α and p≤n^(2α−δ) forces house≫n^{δ/2}. No generic assumption on d, no small separator known, and no squareowner or fixed-shift squarefree-infinitude exclusion. Unlike the +1 native case the residues form an exponent/parity Beatty grouping, not an exact cyclic base-two digit representative; inversion of 3 in the natural mixed radical would destroy archimedean height control, so no digit-cycle claim is made.

## Stronger uniform height barrier (root's doubling observation)

The preceding D-dependent bound is dominated for small d by a uniform doubling bound, requiring only p>2n and actual p²≤2^n+3. Put K_0=ceil(log₂ p), so K_0≤n for all sufficiently large n by the latter size inequality. For any block of K_0 consecutive exponents e, read the residues j2^(−e) backwards, so each step doubles the preceding centered representative modulo p. If every centered absolute value were <p/4, each step would be ordinary integer doubling (no wrap since |2u|<p/2). After K_0−1 steps from a nonzero integer the absolute value would be at least 2^(K_0−1)≥p/2, contradiction. Hence each such block contains an exponent e with centered |j2^(−e)|≥p/4. Among e=1,...,n there are at least floor(n/K_0)≥n/(2K_0) such exponents, using disjoint blocks.

For each large exponent e, *every* r_i with ceil(n r_i/p)=e gives a coefficient absolute value at least 1/4, because the extra sign (−1)^r_i does not change the centered magnitude. Its r-block has at least floor(p/n)≥p/(2n) members. Distinct e-blocks of r are disjoint. Thus at least p/(4K_0) coefficients have |c_i|≥1/4. By Fourier orthogonality and weights ≥1,
   house(γ)^2 ≥ (1/p) Σ_σ |σγ|² = Σ_i |c_i|² 2^(2i/p)3^(2 frac(si/p)) ≥ p/(64K_0).
In particular every integral branch separator has house at least (1/8)√(p/K_0) ≫ √(p/log p), independent of d, uniformly through ALL actual heights p>2n. Combined with the preceding estimate one can take max(D/√(96p), √(p/(64K_0))). The all-height divergence does not assert existence of small separators under a singleton hypothesis, and so is a genuine independent-target height obstruction but not a squareowner exclusion.

## General fixed positive odd shift

Let c≥1 be fixed odd, p>2n and sufficiently large compared to the valuations v_ℓ(c), p∤2c, p²|2^n+c. Choose s as above, a=2c^s, λ^p=a, and η_i=λ^i/∏_{ℓ|c}ℓ^{floor(s v_ℓ(c)i/p)}. Local at 2 and each ℓ|c the λ valuations have numerator coprime p (since p>max v_ℓ(c), s≠0 modp), so tame total ramification, and the denominator lattice basis is integral. The discriminant lattice computation at each ℓ cancels (s v_ℓ(c)−1)(p−1) valuation by the sum of floors, leaving ℓ exponent p−1. At 2 exponent p−1; at p exponent p. q_p(a)=q_p(2)+s q_p(c)=0 by actual lift and ns≡−1 (this does not require q_p(2) nonzero), hence same linear and cyclotomic p-branches with maximal discr exponent p−2. Thus natural lattice index p and ω=(λ−a)^(p−1)/p is the same separator. Fourier weights for η_i are 2^(2i/p)∏ℓℓ^{2 frac(s v_ℓ(c)i/p)}≥1.

Write si=p f_i+r_i and e_i=(i+n r_i)/p=ceil(nr_i/p) as above. The denominator product is c^f_i times M(r_i), where
   M(r)=∏_{ℓ|c}ℓ^{floor(v_ℓ(c)r/p)}.
Therefore residue numerator of each coset coefficient is exactly j(−1)^r_i 2^(−e_i)M(r_i) modp, by actual −c≡2^n and the previous calculation with 3 replaced by c. M(r) is a nondecreasing divisibility chain of positive integers dividing c; it has at most J=1+Σ_{ℓ|c}v_ℓ(c) distinct values (each change increases at least one bounded valuation).

Each e-block 1≤e≤n comprises consecutive r of cardinality ≥floor(p/n)≥p/(2n). Pick one modal value M_e of M(r) within each block. At least p/(2nJ) coefficient labels there have that M_e, and because the blocks are consecutive and ordered, M_e divides M_{e+1}. Set centered x_e representing jM_e2^(−e) modp (nonzero because p∤c). Put k_e=M_{e+1}/M_e in [1,c]. Then k_e x_e≡2 x_{e+1} modp. If all |x_e|<p/(c+2) in a consecutive block, these equations are literal integer equalities: the absolute difference is <p. Reading backwards along any whole block of L=ceil(log₂p)+ceil(log₂c)+2 such small entries would give |x_first|=2^(L−1)|x_last|/(M_last/M_first)≥2^(L−1)/c>p, impossible. Thus each full length-L block contains a large centered value |x_e|≥p/(c+2). Actual p²≤2^n+c ensures L≤n for sufficiently large n at fixed c. Hence ≥n/(2L) large e, each supplying ≥p/(2nJ) distinct coefficients of absolute magnitude ≥1/(c+2), ignoring the extra parity sign. Fourier house bound:
   house(γ)^2 ≥ p/[4JL(c+2)^2].
In particular every integral separator has house≫_c √(p/log p), uniformly at all actual p>2n. No forced low separator or singleton exclusion. If a fixed positive even c has c=2^v c_0 with odd c_0, then for n>v, p²|2^n+c at odd p iff p²|2^(n−v)+c_0; apply with exponent n−v. Thus the height obstruction extends to each fixed positive shift after harmless powers-of-two normalization, for p>2n and sufficiently large n.


## Exact coefficient diagnostic

For the actual ordinary +3 owner n=395, p=937, direct modular calculation gives 2^n ≡ 877966 = −3 (mod p²), 2^(p−1) ≡553768 (mod p²), and s=102. The mixed-radical Fermat quotient vanishes as predicted. The coefficient-numerator simplification was independently checked for all 937 basis indices: every e=1,...,395 occurs with multiplicity 2 or 3. This is a test case, not a proof replacement or a claim that the owner is unique.
