# Arbitrarily smooth prime predecessors with a prescribed fixed factor

A source-based adaptation of the published OpenAI smooth-predecessor proof. This is an extension of the mathematical source argument, NOT a claim that the existing Lean formalization already proves the extension. The original source/Lean theorem counts primes 2u+1 with u supported on primes above (log x)^20, so it actually does not give primes 1 mod arbitrary fixed modulus. The change below is to run the exact same sieve with 2 replaced by a fixed even coefficient.

**Claim.** Fix an even positive integer A0 and any fixed 0<delta<1/4. For all sufficiently large x there are x^(1−o(1)) primes p=A0 u+1 with x<=u<=2x and P^+(u)<=x^delta. In particular p≡1 mod A0 and P^+(p−1)<=x^delta eventually. Consequently for every fixed M and delta>0 a near-full-power count of primes in an interval (a_M x,b_M x] with p≡1 mod M and P^+(p−1)<=x^delta holds, by taking A0=lcm(2,M) and reducing delta if necessary. All constants may depend on the fixed coefficient. No uniform delta→0 or moving A0 conclusion is claimed.

## 1. Exact source dependencies

Use OpenAI, "Weighted dilation graphs, smooth shifted primes and totient fibers", dated September 24, 2026, source commit a2bbc6fd79ca59f967fa6599169d1e688ca75185 in openai/math. Exact source files:
- https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Weighted-Dilation-Graphs-Smooth-Shifted-Primes-and-Totient-Fibers-September-24-2026/build/sections/04-shifted-correlations.tex (blob fa02face363e1bdbbf8e20a4b1a44ac07c37865f). Theorem label thm:shift, lifted shift cancellation, is used without change.
- https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Weighted-Dilation-Graphs-Smooth-Shifted-Primes-and-Totient-Fibers-September-24-2026/build/sections/05-type-ii.tex (blob 691fdb02da72e5e6bde7eb562083ee50096c5197). Theorem label thm:typeii, adapted below only in the determinant parametrization and fixed constants.
- https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Weighted-Dilation-Graphs-Smooth-Shifted-Primes-and-Totient-Fibers-September-24-2026/build/sections/06-prime-extraction.tex (blob 123c55cb9b0b7a44474ab326120f1d3b16013b72). Candidate mass, Type I, proxy construction, density integrals, composite subtraction, balanced upper sieve and parameter closure.

Notation below follows this source. In particular L=log x, T_log=log L, W=exp(sqrt L), A(u) is its nonnegative marked candidate weight (not the fixed even coefficient A0), Psi its fixed smooth support within [1,2], X_A=sum A(u) Psi(u/x). The entire candidate mass proposition is unaffected by A0: it is a statement about u, all of whose prime factors are in [L^20,x^delta]. The weight A(u) is pointwise exp(O(sqrt L)) on u~x, and X_A≫x L^(−C_A). The harmonic group and band constructions, lifted shift theorem, and all ordinary rough-integer proxies remain the original ones; no group prime residue restriction is inserted.

## 2. Fixed-coefficient Type II

The original thm:typeii proves power-log saving for sums of A(u)Psi(u/x)alpha_m beta_n over mn=2u+1, m~U,n~V, UV~x, both scales within fixed interior exponent bounds. Same statement for

    mn=A0 u+1                                             (A)

holds with constants also depending on A0. Here ~ means bounded above and below by fixed positive constants, so UV~x incorporates A0.

Check all changes, referencing exact labels of the source.

(a) Its preliminary removal of large P-part uses that u~x and the number of W-rough divisors of 2u+1 is exp(O(sqrt L)); for A0 u+1 the exact same bound follows from log(A0 u+1)=L+O_A0(1). Every pure candidate estimate and slot allocation depends only on u, not its linear image. The pre-Cauchy absolute bound using sum tau(u)tau(2u+1) ≪x L^O(1) becomes sum tau(u)tau(A0u+1), bounded by the same Cauchy-Schwarz/divisor moments because u→A0u+1 is injective into integers O_A0(x).

(b) Smooth allocation and Fourier separation give the exact separated B0 expression of source label typeii-separated-B with inner constraint now mn=A0 e h+1. Its e range EL^(−C_s)<=e<=E=UL^(−K0), all coefficient exponents, and Cauchy outside EV~x L^(−K0) remain unchanged. The diagonal m=m' forces h=h'; e divides (mn−1)/A0. Bound sum tau(h)^2 by tau(mn−1)^3 exactly as original. Collect by v=mn~x, v−1 ordinary shifted integer, yielding same x L^O(1) diagonal bound with exponent independent of K0. Thus K0 choice unchanged.

(c) Off diagonal equations mn=A0eh+1, m'n=A0eh'+1 imply n is a unit modulo A0 e and m'−m=A0 e k for a nonzero integer k. Their difference gives h'−h=k n. Set z=m'h. Then exactly

    mh'−m'h = k(mn−A0eh)=k,
    z=m'h,      z+k=mh'.

The bound 0<|k|≪L^(K0+C_s) is unchanged. Conversely pick k,z, rough m,m', h,h' with z=m'h,z+k=mh', m'≡m mod A0|k| and e=(m'−m)/(A0k)>0. Then

    m(h'−h)=k(A0 e h+1).

Since every prime factor of m is >W, (m,k)=1 for large x. Thus m|A0eh+1 and n=(A0eh+1)/m positive integral, h'−h=k n and m'n=A0eh'+1. This is the exact bijection of source label typeii-determinant/typeii-converse-identity with 2 replaced by A0; no extra congruence or condition omitted.

Both rough factors m,m' are units modulo A0|k| for large x, because A0 fixed and k polylogarithmic. Thus impose congruence using complete Dirichlet characters modulo A0|k| rather than 2|k|. The character moduli are still fixed powers of L (enlarge exponent to absorb A0). The pulled-back smooth cutoffs now use

    e=(m'−m)/(A0k),
    n=(m'−m)z/(kmm')+1/m.

The second formula is literally identical to source label typeii-pulled-back. The e derivatives gain only a fixed constant. Thus the subsequent smooth Fourier separation in log(m/U),log(m'/U),log(z/Z), dyadic z scales x L^O(1), absolute error control by divisor moments, and lifted shift theorem all apply unchanged. Crucially the same discrepancy-bearing alpha appears in both endpoints; no new character of the group-prime part is introduced. The extra characters on m have modulus A0|k| and are within the original endpoint hypothesis. This verifies all uses of the coefficient 2 in thm:typeii.

## 3. Type I and preliminary sieve

Set N_u=A0u+1. For squarefree d coprime to A0, N_u≡0 mod d specifies the unit class u≡−A0^(−1) mod d. The proof of source prop:typeI uses only character orthogonality on a unit class, then absolute bounds uniform in the unit class (the phase multiplying nonprincipal terms has modulus one). Thus with

    r_A0(d)=sum_(d|N_u) A(u)Psi(u/x) − X_A/phi(d)

on squarefree d coprime A0, precisely the same estimate

    sum_(d<=x^vartheta, (d,A0)=1) mu²(d)|r_A0(d)|
                  ≪ x L^(−D)+X_A L^(−18)

holds for fixed vartheta<1/2, D>0. This is a restriction of the same conductor and imprimitive-character estimates to (d,A0)=1, and the coprime mass error is identical. For d sharing a prime with A0 there are no values divisible by d; omit these primes entirely from the sieve. Since A0 even, prime 2 is omitted as before.

Replace V_1(y) by

    V_A0(y)=product_(p<=y, p∤A0)(1−1/(p−1)),

so V_A0(y)~S_A0 V(y) with

    S_A0 = [2 product_(p>=3)(1−1/(p−1)^2)]
               * product_(p|A0,p>2)(1−1/(p−1))^(−1) >0.

Here V(y)=product_(p<=y)(1−1/p) is UNCHANGED. The finite extra product is independent of x. We always omit primes dividing A0 in the fixed-coefficient sieve densities, not in ordinary roughness proxies. The elementary sieve lemma still has g(p)=1/(p−1) for all sieve primes and the same remainder-sum and uniform upper-product hypotheses; optional omitted primes can be viewed as g=0. Therefore the preliminary sieve proof (source eq:presieve-mass) becomes

    sum_(P^−(N_u)>x^b1) A(u)Psi(u/x)
       ≥ (S_A0 X_A/L){e^(−gamma_E)/b1 [1−O(exp(−c/b1))]+o(1)}.

No support change to u is necessary; gcd(N_u,A0)=1 identically. Constants may depend on A0 and the candidate geometry, still uniform in small b1 and first chosen kappa as required.

## 4. Unbalanced composites, proxies and subtraction

All ordinary roughness/prime proxy lemmas of the source concern m and use PNT, short logarithmic cells, rough integer counts, and characters, independently of how N_u is formed. Keep them literal. Their discrepancy is exactly what the generalized Type II in section 2 needs. The source's exponent meshes and density integral are unchanged: N_u~A0 x gives log N_u/L=1+O_A0(1/L), so the strict interior exponent slack, cofactor windows and continuous limits are the same. All appearances of N_u~x only assert fixed multiplicative comparability. Terms with a given least prime p in (x^gamma,x^gamma'] are handled by m=N_u/p, and generalized Type II replaces I_gamma(m) by B_gamma(m) at error o(X_A/L), summing fixed bins and dyads.

The rough proxy upper bound is the same, involving

    (constant)/(L V(W)) * sum_p sum_(p|N_u,P^−(N_u)>W) A(u)Psi(u/x).

Since p>W eventually exceeds all prime factors of A0, include it as before. Sieve primes l<=W omit l|A0, with base mass X_A/(p−1), local density 1/(l−1), and remainder r_A0(pd). Distinct p,d give distinct products exactly as original, p the unique prime factor >W. Generalized Type I yields

    sum_(x^gamma<p<=x^gamma') sum_(p|N_u,P^−(N_u)>W) A(u)Psi(u/x)
     = X_A V_A0(W) sum_(x^gamma<p<=x^gamma')1/(p−1)
             + o(X_A V(W)).

Dividing by V(W) now produces S_A0 rather than S. The bin integration and subtraction of the ordinary density integral therefore leave the same positive coefficient 1 (the one-prime contribution) times S_A0. The source eq:prime-balanced-mass consequently gives at least S_A0 X_A/(2L) on primes and composites with least prime exceeding x^(1/2−kappa), for sufficiently small b1 chosen after kappa. All proxy constants and finite summation costs remain independent of its final cell precision, as the generalized Type II proof has the same parameter order.

## 5. Balanced composite upper bound

This is the only other stage whose local lattice conditions explicitly use N_u=2u+1. We verify the replacements. A composite with least prime >x^(1/2−kappa) still has exactly two prime factors counted with multiplicity, since N_u=O_A0(x) and 3(1/2−kappa)>1. Both are in the original B_kappa=[x^(1/2−2kappa),x^(1/2+2kappa)] eventually. Generalized Type II twice replaces the two prime indicators exactly as source, giving bound constant/(L²V(W)²) times positive rough-pair count with mn=A0u+1, plus o(X_A/L). The constant is independent of kappa,b1 and later precision, possibly depending A0.

For each dyadic pair, use exactly the original micro-band assignment, D1 product and mask majorant (labels micro-choice, assignment-size, mask-majorant); these concern u and not N_u. The condition D1|u now implies mn≡1 mod A0 D1. Drop the factor A0 in this congruence to obtain upper-bound box count mn≡1 mod D1, as in original. For odd prime l not dividing A0 D1, the equivalence l|u iff mn≡1 mod l holds on actual pairs since A0 invertible mod l. Thus the same disjoint bad residue sets mn≡0 (roughness, l<=W) and mn≡1 (u banned) give

    nu(l)=(2l−1) 1_(l<=W) + (l−1) 1_(l banned).

Ignore every prime factor of A0 in the two-variable upper sieve; dropping these finitely many conditions only enlarges the upper bound and costs a fixed Euler factor. D1 has all prime factors ≥L^20, so eventually (D1,A0)=1. The base lattice congruence modulo D1 gives phi(D1) solution pairs and the exact same CRT count phi(D1)nu(d) modulo D1 d for sieve product d, with d squarefree coprime A0 D1. Thus lattice errors are still bounded by the source (pair-lattice-error)

    ≪ L^O(1)((M1+M2)D + D1 D²),

with box side sizes M_i and D=x^(10theta). The product M1 M2~A0x only changes the fixed constant in area. The main product inequality (pair-sieve-product) acquires at most a fixed factor prod_(l|A0)(1−1/l)^(-3), since all density factors originally bounded by the indicated powers and those primes now omitted. Every P prime is eventually coprime A0; expectation over allowed-mask factors still ≤H_P by source Euler comparison. Summing assignment main and error terms as in source gives O_A0(X_A V(W)²) per dyadic pair. The rough-slot uniformity and early micro-band geometry are unchanged. Number of pairs is O_A0(kappa L+1). Hence the entire balanced contribution is

    C_bal,A0 (kappa+L^(-1)) X_A/L + o(X_A/L).

The constant may depend on A0 but is independent of kappa,b1, rough-slot late index and later precisions; the proof above shows exactly that only fixed finite sieve factors and scale comparisons changed.

## 6. Choice order and conclusion

Use the source's closing choice order with A0 fixed at the very start along with delta. Choose candidate geometry exactly as in source; choose kappa sufficiently small that C_bal,A0 kappa < S_A0/4; then b1, rough slot placement, bin mesh, Type II saving, and proxy cell precision exactly as ordered there. The preceding estimates leave a positive multiple of X_A/L on prime values of A0u+1. Candidate mass lower bound and pointwise upper bound unchanged, and u→A0u+1 is injective; therefore at least

    x L^(−C_A−1) exp(−O(sqrt L))=x^(1−o(1))

distinct primes. Their p−1=A0u has largest prime factor at most max(P^+(A0),x^delta)=x^delta eventually. Their range [A0x+1,2A0x+1] has fixed comparability to x, enough for all palette applications. This proves the fixed-one progression claim using the exact lifted-shift analytic input from the original preprint. It does not automatically imply arbitrary other reduced residues or fixed nonabelian splitting conditions, which would require additional modifications beyond the fixed coefficient.
