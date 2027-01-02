# Unconditional growing-log coindex sieve for actual two-base common rank contacts

2 January 2027. AI-assisted partial result. Independently proof-checked within this project; no priority claim. The single-base native problem still has a degree-loss obstruction in known Chebotarev Bombieri–Vinogradov sieves; two genuinely independent base powers overcome that loss. This is unconditional and works already at first contact, hence includes simultaneous square contacts, but it does not imply that an isolated base-2 W owner supplies the missing independent-base contact.

**Theorem.** Fix positive integers C_1,C_2. There exists a function H(X)→∞ (which may be chosen as slowly growing as desired) such that on a relative-density-one set of primes r∈[X,2X] there is no actual prime p with
    ord_p(2)=C_1 r,       3^(C_2 r)≡1 (mod p),
    p=1+C_1 k r,        k≤H(X) log X.
In fact for every fixed H_0>0 the number of such r with k≤H_0 log X is o(X/log X). The result applies in particular to a common native prime p of a fixed plus-color 2^(2^s r)+1 and a signed homogeneous 3-base row of any fixed binary color, by choosing C_1=2^{s+1} and C_2 a fixed power of 2 containing the other order. Neither p nor its second-base contact needs to be Wieferich for the bound. No GRH used.

The proof uses only a fixed finite collection of Kummer fields at each stage, an explicit field-degree tradeoff in an established unconditional BV theorem, and elementary weighted coindex averages. Its logarithmic improvement over the ordinary two-linear-form sieve is nontrivial for genuine common contacts, not a generic shift model.

## 1. Fixed independent Kummer fields and BV level

Let d be any fixed squarefree odd integer coprime to 6 C_1 C_2. Put
    L_d=Q(ζ_d,2^{1/d},3^{1/d}).
For d=1 use Q. For d>1 this is Galois over Q of degree d² φ(d), with abelian subgroup Gal(L_d/Q(ζ_d))≅(Z/d)^2. Indeed 2,3 unramified in Q(ζ_d) as d coprime 6; x^d−2 is Eisenstein at any prime over 2, giving degree d. Its splitting field over Q(ζ_d) ramifies only above 2,d (discriminant divides a power of 2d), so primes over 3 remain unramified there and x^d−3 is Eisenstein at any of them. Thus adjoining the second radical contributes another degree d, and both sets of roots of unity already present give the claimed abelian subgroup. Rational ramification of L_d is confined to primes dividing 6d, by the cyclotomic discriminant and the discriminants of x^d−2, x^d−3.

Use M. Ram Murty and K. L. Petersen, *A Bombieri–Vinogradov theorem for all number fields*, Trans. AMS 365 (2013), 4987–5032, Theorem 0.2 (equiv. Theorem 4.1), primary PDF https://www.math.fsu.edu/~aluffi/archive/paper443.pdf pages 1–2 (exact theorem checked). For a fixed Galois extension L/Q with conjugacy class {1}, let E be the fixed field of a largest abelian subgroup of Gal(L/Q). It gives a Bombieri–Vinogradov estimate for primes in this Chebotarev class in congruence classes modulo q, summed over q≤x^{1/max([E:Q]−2,2)−ε}, restricted to q with L∩Q(ζ_q)=Q. Explicitly the sum of the maximum over y≤x and coprime a of
    |π_split,L(y;q,a) − π(y)/([L:Q] φ(q))|
is O_{L,A,ε}(x/(log x)^A) for every fixed A. The prime counting function here is the rational one (base field Q).

In L_d we can take [E:Q]≤φ(d), since an abelian subgroup of order d² is available. Thus level at least 1/max(φ(d)−2,2), and e.g. moduli q≤X^{1/(4φ(d))} are available for endpoints x≥X (with fixed d). If gcd(q,6d)=1, L_d∩Q(ζ_q)=Q: their intersection is unramified at every finite rational prime as their finite ramification sets are disjoint. No nontrivial number field over Q has this property, by Minkowski discriminant bound. This addresses the disjoint-field premise exactly; we do not apply BV to moduli containing d or other ramified factors.

For an actual common contact with d|k, since d coprime C_1 C_2 r, both bases are dth powers mod p. For 2 this follows from ord_p2=C_1 r dividing (p−1)/d=C_1 r·k/d. For 3 its order divides both C_2 r and p−1 and is coprime d, hence divides (p−1)/d; all these assertions are in the cyclic group F_p^×. Moreover p≡1 mod d. It follows the polynomials x^d−2 and x^d−3 split into distinct linear factors mod p, and ζ_d roots are also present; equivalently p splits completely in L_d for p∤6d. This is a consequence of the two actual native-order constraints. In the single-base version only degree dφ(d) is obtained, with the same level penalty φ(d), so the key d saving below would be absent.

## 2. A two-base Selberg upper sieve with ramified factors peeled

Fix a coindex k and one fixed d|k as above. Let q_bad be the entire (6d)-part of C_1 k (all its prime-power factors whose underlying primes divide 6d), and q_good=(C_1 k)/q_bad. Then gcd(q_good,6d)=1. An actual p=1+C_1kr yields a prime p splitting completely in L_d, in the interval
    C_1 k X+1 ≤ p≤2 C_1 k X+1,
with p≡1 mod q_good, and t=(p−1)/q_good=q_bad r.

Upper bound by counting all splitting primes in this interval congruent to 1 mod q_good for which t is not divisible by any selected prime ℓ≤z coprime to 6C_1 k. This includes every actual p: selected ℓ< X≤r and ℓ∤q_bad. We have DROPPED the congruence p≡1 mod q_bad from the counting set, not assumed an invalid disjointness of fields. That loss is retained in the main term.

Choose upper sieve level R=X^{1/(8φ(d))}, z=X^{1/(B_1 φ(d))} for fixed sufficiently large absolute B_1 so log R/log z is a large fixed constant. For squarefree e≤R supported on selected primes, e|t iff p≡1 mod q_good e, and (q_good e,6d)=1. Also gcd(e,q_good)=1. The BV main term for the interval is
    Y_k / (d² φ(d) φ(q_good) φ(e)),
    Y_k=π(2C_1 k X+1)−π(C_1 k X),
where harmless endpoint changes have O(1) effect. Here Y_k≪_{C_1} k X/log X uniformly in the intended polylog k range. The sieve local function is g(ℓ)=1/(ℓ−1) for selected ℓ>2. The standard dimension-one upper-bound sieve/fundamental lemma main product is
    ≪ ∏_{ℓ≤z, ℓ∤6C_1k}(1−1/(ℓ−1))
    ≪_{C_1} (k/φ(k))/log z.
Indeed the product over all ℓ>2 is ≪1/log z by Mertens, and deleting factors at primes dividing 6C_1k multiplies it by ≪_{C_1} k/φ(k), since each correction ratio relative to (1−1/ℓ)^{-1} is 1+O(1/ℓ²). The dimension condition is uniform in k and d, and standard upper weights supported on squarefree e≤R have |λ_e|≤1, since the level-to-sieving prime exponent is fixed large. For a fundamental-lemma reference see Tao–Teräväinen, *The Hardy–Littlewood–Chowla conjecture in the presence of a Siegel zero*, JLMS 106 (2022), Lemma 3.2, DOI 10.1112/jlms.12663 (also used in the earlier checked ordinary coindex sieve).

Hence the sieve main term for this k is at most a constant times
    [k X/(d² φ(d) φ(q_good) log X)]
        · (k/φ(k)) · (φ(d)/log X)
    ≪_{C_1} X q_bad (k/φ(k))²/(d² (log X)²).               (1)
The last inequality follows from k/φ(q_good)=(q_bad/C_1) q_good/φ(q_good)≤(q_bad/C_1) C_1k/φ(C_1k)≪_{C_1} q_bad k/φ(k). The φ(d) from the BV-limited sieve level is explicitly retained and cancels ONE field-degree factor, not both independent radical factors.

Error: for fixed d and k, the moduli q_good e are distinct as e varies; the absolute sum of errors weighted by |λ_e|≤1 is bounded by the Murty–Petersen BV sum (twice for interval endpoints). For all k≤H_0 log X with fixed H_0, q_good e≤C_1 H_0 log X· X^{1/(8φ(d))}≤X^{1/(4φ(d))} for large X, and the upper endpoint bound x≤O_{C_1,H_0}(X log X). Thus per k error ≪_{d,A,H_0} X log X/(log X)^A, and summing O(log X) k and finitely many d yields o(X/log X) by choosing fixed A≥5. Endpoint O(1) differences can either be included in the interval counts (take p endpoints precisely) or summed over e≤R, k≤H_0 log X, negligible because R≤X^{1/8}. All use of d here is fixed at each stage; no uniform field-discriminant estimate in increasing d is asserted.

## 3. Choose exact-once small prime divisor product d(k)

Fix a large Y and define M_Y=∏_{ℓ≤Y, ℓ∤6C_1C_2} ℓ. For any k set
    d(k)=∏_{ℓ|M_Y, v_ℓ(k)=1} ℓ.
This is a fixed finite menu of odd squarefree divisors, each coprime 6C_1C_2. Every prime dividing d(k) occurs exactly once in C_1k because also coprime C_1. Put k_6=2^{v_2(k)}3^{v_3(k)}. If k_6≤T for a fixed T, then the q_bad of §2 satisfies
    q_bad = (C_1)_6 · k_6 · d(k) ≤ C_1 T d(k).
Therefore (1) is bounded by
    O_{C_1}( T X f(k)/(d(k)(log X)^2) ),       f(k)=(k/φ(k))².

Two elementary mean estimates are needed, with Z→∞:

(i) For every fixed T, Σ_{k≤Z, k_6>T} f(k) ≪ Z T^{-1/2} with absolute constant. Indeed f(k) k_6^{1/2} is multiplicative with nonnegative divisor-convolution coefficients (prime-power values nondecreasing). Its mean is bounded uniformly by the convergent product ∏_ℓ (1+Σ_{a≥1}(g(ℓ^a)−g(ℓ^{a−1}))/ℓ^a) with g(k)=f(k)k_6^{1/2}. At ℓ=2,3 the series converges geometrically, elsewhere local factors are 1+O(1/ℓ²). Count multiples and apply Markov in k_6.

(ii) For fixed Y, limsup_{Z→∞} Z^{-1} Σ_{k≤Z} f(k)/d(k) ≪_{C_1,C_2} 1/log Y, with implied constant independent of Y. The multiplicative function f(k)/d(k) has divisor convolution coefficients with absolutely summable reciprocal magnitudes: away from the finite M_Y, only the first prime exponent differs from zero, by O(1/ℓ); at primes in M_Y only the first two increments are nonzero, a finite set. Thus its mean is the product of local factors
    (1−1/ℓ)∑_{a≥0} f(ℓ^a) w_ℓ(a)/ℓ^a,
where w_ℓ(a)=1/ℓ if ℓ|M_Y and a=1, otherwise 1. At primes outside M_Y this is 1+O(1/ℓ²). At ℓ in M_Y, writing c_ℓ=(1−1/ℓ)^−2,
    factor = (1−1/ℓ)[1+c_ℓ/ℓ²+c_ℓ/(ℓ²(1−1/ℓ))]
           = 1−1/ℓ+O(1/ℓ²).
Mertens bounds the product over ℓ≤Y by O_{C_1,C_2}(1/log Y). The fixed finite excluded primes produce a constant. The limit and the product formula follow directly by summing the divisor convolution and dominated convergence; no uniform in increasing Y asymptotic is required.

## 4. Unconditional density-one logarithmic improvement

Fix arbitrary H_0>0 and put Z=H_0 log X. For k_6>T use the ordinary direct two-linear-form sieve for r prime and C_1kr+1 prime; its uniform count per k is ≪_{C_1} f(k) X/(log X)², as in the earlier audited coindex quantile. This needs no actual second-base condition. Summing by (i) costs
    ≪_{C_1} H_0 T^−1/2 X/log X.
For k_6≤T apply §2 with d(k), finite once Y fixed. Sum (1) with q_bad≤C_1 T d, use (ii) and the BV error, obtaining
    ≪_{C_1,C_2} H_0 T/log Y · X/log X + o_{Y,T,H_0}(X/log X).
Given any ε>0 and H_0 fixed, first choose T sufficiently large to make the first coefficient <ε, then Y sufficiently large to make H_0 T/log Y times its absolute constant <ε. Let X→∞ with T,Y fixed. Since ε arbitrary, total count is o(X/log X) for every fixed H_0. The prime number theorem gives relative-density-one. A standard diagonal then chooses H(X)→∞ slowly: for each integer H_0 choose X_0(H_0) beyond which excluded relative proportion ≤1/H_0; increase thresholds strictly and set H to the largest stage reached (optionally cap by any previously prescribed divergent function). All constants remain legitimate for fixed stage. This proves the theorem.

It is crucial that there are TWO actual independent base membership conditions; the second one can be any fixed-order-dividing relation 3^(C_2 r)≡1, not necessarily native and not necessarily square. A singleton native base-2 W prime does not automatically satisfy that additional condition. For a single radical field [L:Q]=d φ(d) instead of d² φ(d), the level-dependent factor φ(d) in (1) leaves q_bad/d instead of q_bad/d², eliminating the 1/d average gain after q_bad includes d. This identifies a precise obstruction to deriving the analogous unconditional growing-log cutoff for single-base native owners by the present BV method. Under GRH the previous repository corridor already gives much larger single-base coindex catalogues; no new GRH claim and no fixed-shift squarefree-infinitude claim.
