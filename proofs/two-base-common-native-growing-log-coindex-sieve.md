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


---

## Addendum: Fixed-rank Kummer coindex-tightness and growing-log common-contact sieve

2 January 2027. Independently checked within this project. Unconditional deductions from the classical Murty–Petersen Chebotarev Bombieri–Vinogradov theorem and ordinary upper-bound sieves. This extends the two-base result to any fixed number of multiplicatively independent rational bases and removes the loss from peeling ramified congruences. More importantly, it gives a quantitative restriction on all actual common small-prime coindex components, without requiring the other bases to have the original native rank. It is not a theorem excluding unrestricted isolated base-2 Wieferich owners.

**Theorem 1 (common-index tightness).** Fix rational nonzero bases a_1,...,a_g, g≥2, multiplicatively independent modulo signs, and a positive integer C. There is a fixed finite set S of rational primes, depending only on these data, with the following property. For any fixed H>0 and 1≤D<Y, count all pairs (r,p) with r∈[X,2X] prime, p prime away from base denominators, ord_p(a_1)=Cr, p=1+Ckr, k≤H log X, and some integer d in (D,Y] coprime to S dividing
    gcd(k, i_p(a_2),...,i_p(a_g)),
where i_p(a)=(p−1)/ord_p(a) is the actual residual index. Then the limit superior of the count divided by X/log X is O_{bases,C}(H D^{1−g}), uniformly in the fixed finite upper cutoff Y. No primality, squarefreeness, or exact-once assumption on d is needed. Equivalently, with the same upper bound one may require that the entire gcd's component supported on primes ≤Y outside S exceed D (including arbitrary powers). For this equivalent statement take a divisor in (D,D Y] by multiplying prime factors of that component one at a time; each multiplying prime is ≤Y.

Thus for every fixed H, arbitrarily slowly growing cutoffs can make the common small-prime component of the residual indices tight, even though none of the auxiliary bases is required to be Wieferich or to have order Cr. The theorem is on actual prime factors of the native base-1 row; it does not require a candidate model of its order.

**Theorem 2 (arbitrary-rank common native rows).** Fix additionally positive integers C_2,...,C_g, and take S to contain their prime divisors. There exists H(X)→∞, as slowly as desired, such that on relative-density-one prime ranks r∈[X,2X] there is no p with
    ord_p(a_1)=Cr,    a_i^(C_i r)≡1 mod p (2≤i≤g),
    p=1+Ckr,        k≤H(X) log X.
In particular for each fixed H the number of such pairs with k≤H log X is o(X/log X). This includes common native square contacts, but second and subsequent contacts need only be ordinary. Bases can be any fixed independent rationals, not just distinct rational primes.

## 1. Kummer degree and exact maximal abelian subfield

Write the rational prime valuations v_q(a_i), ignoring signs. Their matrix has rank g over Q by the assumed independence; choose g rational-prime rows with nonsingular integer determinant Δ. Let S contain 2, the prime support of all a_i, the primes dividing Δ and C (and the fixed C_i for Theorem 2). For any fixed positive d coprime to S, put
    K_d=Q(ζ_d),     L_d=K_d(a_1^(1/d),...,a_g^(1/d)).
For d=1 all are Q. Since d is odd, roots exist as real signed roots if desired; the choice does not affect the field. The support primes are unramified in K_d. If ∏ a_i^{e_i} is a dth power in K_d, taking valuations at primes over the chosen g rational primes yields Δ-matrix times (e_i) ≡0 mod d. Invertibility mod d gives every e_i≡0 mod d. By elementary Kummer theory (base contains μ_d), the subgroup generated by the a_i in K_d^×/(K_d^×)^d is isomorphic to (Z/d)^g and [L_d:K_d]=d^g, with Galois group of this extension the dual (Z/d)^g. Consequently [L_d:Q]=d^g φ(d); it is Galois over Q. Ramification is confined to S∪{primes dividing d}; to see this for rational radicands, replace each by an integer times a rational dth power, e.g. (A/B)·B^d=A B^(d−1), and use discriminants of the polynomial x^d−A B^(d−1).

The maximal abelian-over-Q subfield of L_d is exactly K_d. Indeed the commutator subgroup lies inside the translation subgroup Gal(L_d/K_d), because the quotient is abelian. A lift σ of the cyclotomic automorphism ζ_d↦ζ_d^(-1) conjugates each translation τ to τ^(-1): this follows by evaluating on the selected dth roots, since σ sends each radical to a root of unity times itself and translations fix roots of unity. Hence στσ^(-1)τ^(-1)=τ^(-2). As d odd, squaring is invertible on translations; the commutator subgroup contains them all. No assumption that the semidirect product splits is needed.

Now if q_b is any positive integer multiple of d supported on S∪{primes dividing d}, form
    M=L_d·Q(ζ_{q_b}).
As Q(ζ_{q_b}) is abelian over Q and contains K_d, its intersection with L_d is exactly K_d. Therefore [M:Q]=d^g φ(q_b). Moreover M/K_d is abelian, as the compositum of two abelian extensions of K_d, so the fixed field of a largest abelian subgroup of Gal(M/Q) has degree at most φ(d). The extra cyclotomic conductor does NOT worsen this degree bound.

## 2. Fixed-field Chebotarev BV and upper bound per coindex

Use M. Ram Murty and K. L. Petersen, *A Bombieri–Vinogradov theorem for all number fields*, Trans. AMS 365 (2013), 4987–5032, Theorem 0.2 (equiv. 4.1), primary PDF https://www.math.fsu.edu/~aluffi/archive/paper443.pdf. For fixed Galois M/Q and a largest abelian subgroup with fixed field E, the theorem gives Chebotarev BV for the split conjugacy class at level 1/max([E:Q]−2,2)−ε, restricting moduli q to M∩Q(ζ_q)=Q. Specifically the sum over q of maximum absolute errors, for y≤x and coprime residue classes mod q, from the split-prime main term π(y)/([M:Q] φ(q)), is O_{M,A,ε}(x/log^A x) for each fixed A. All fields used below are fixed at each limiting stage.

Fix d coprime S and d|k. Define q_b=(Ck)_{S∪supp(d)} (the entire prime-power factor on these primes) and q_g=Ck/q_b. If a genuine p satisfies the Theorem 1 conditions with d dividing the indicated indices, then d divides i_p(a_1)=k and all other indices. Thus all a_i are dth powers mod p in the cyclic group F_p^×. Since p≡1 mod d, the polynomials x^d−a_i split completely, so p splits completely in L_d when p is outside the finitely many ramified primes. Also p≡1 mod q_b, hence p splits in M=L_d Q(ζ_{q_b}). This incorporates the entire ramified congruence in the field rather than dropping it.

For each k consider p in the interval (CkX,2CkX+1], p≡1 mod q_g and splitting completely in M. The actual p then has (p−1)/q_g=q_b r. Sieve this quotient by primes ℓ≤z outside S∪supp(Ck), with z=X^{1/(B φ(d))} for a sufficiently large absolute constant B. All actual p survive, since ℓ∤q_b and ℓ<X≤r. Put R=X^{1/(8φ(d))}. For squarefree sieve divisors e≤R composed of selected primes, the quotient divisibility is exactly p≡1 mod q_g e. These moduli are coprime to the rational ramification of M, hence M∩Q(ζ_{q_g e})=Q by Minkowski (intersection unramified everywhere finite). For k≤H log X and fixed d, q_g e≤X^{1/(4φ(d))} for large X, within the MP level.

The main term on divisibility by e is
    Y_k/[d^g φ(q_b) φ(q_g) φ(e)],
    Y_k=π(2 CkX+1)−π(CkX)≪_C kX/log X.
The local sieve density g(ℓ)=1/(ℓ−1) gives upper product ≪_S (k/φ(k))/log z; deleting primes dividing k costs a factor ≪ k/φ(k), by Mertens and the convergent correction ∏(1+O(1/ℓ²)) over ℓ>2. The dimension-one upper sieve/fundamental lemma gives weights supported on e≤R with |λ_e|≤1 and upper main product bounded by an absolute constant multiple of this product, because log R/log z is a fixed sufficiently large ratio. See e.g. Lemma 3.2 of Tao–Teräväinen, JLMS 106 (2022), DOI 10.1112/jlms.12663.

Since φ(q_b)φ(q_g)=φ(Ck), the resulting main term per k is
    ≪_{S,C} X f(k) φ(d)/(d^g (log X)^2),     f(k)=(k/φ(k))².        (1)
The implied constant is independent of d and q_b. The factor φ(d) comes from the level-limited sieving range and cancels only one power of d in the degree gain. For fixed d and q_b, the MP error is uniform in k under the stated cutoff: moduli q_g e distinct for fixed k; absolute sum per k is O_{M,A,H}(X log X/log^A X), using endpoint bound O_{C,H}(X log X). Endpoint error O(1) per e is also negligible after summing up to R. For a fixed finite d-menu and any fixed cutoff q_b≤T there are only finitely many M, so summing over O(log X) k yields o(X/log X) for A≥5. No uniform MP error in growing fields is invoked.

To account for q_b>T, apply the ordinary two-linear-form upper sieve to r and Ckr+1, giving per k ≪_C X f(k)/log²X. For each fixed d, q_b≤C·k_{S∪supp(d)} and
    ∑_{k≤Z, q_b>T} f(k) ≪_{d,S,C} Z T^(-1/2).
Indeed the multiplicative function f(k) k_{S∪supp(d)}^(1/2) has nonnegative divisor-convolution coefficients, and its mean is bounded by a convergent Euler product: local prime-power contribution geometric at the finite selected primes, and 1+O(1/ℓ²) elsewhere. Count multiples and use Markov. Therefore for each fixed finite d-menu we can first let X→∞ with T fixed, then T→∞, removing the exceptional q_b truncation after the limit. The constant in (1) remains independent of d throughout. This is the only role of q_b truncation.

## 3. Uniform finite-menu tail: proof of Theorem 1

The multiplicative weight f has bounded mean, because its positive divisor-convolution coefficients are supported on squarefree numbers with prime values f(ℓ)−1=O(1/ℓ), so the reciprocal sum of the coefficients converges. Also f(uv)≤f(u)f(v). Thus for all d and Z,
    ∑_{k≤Z, d|k} f(k) ≤ f(d) ∑_{j≤Z/d} f(j) ≪ Z f(d)/d.
Take Z=H log X. Sum (1) over k divisible by each d in a fixed finite menu ℒ⊂(D,Y] coprime to S. Include the MP errors and q_b>T direct-sieve bounds; let X→∞ and then T→∞ as justified in §2. Counting pairs (r,p) by the possible k and d is an upper bound (overcounts allowed), and yields
    limsup (log X)/X · number of pairs
       ≪_{S,C} H ∑_{d∈ℒ} f(d) φ(d)/d^(g+1)
       ≤ C_{S,C} H ∑_{d>D} f(d)/d^g
       ≪_{S,C,g} H D^(1−g).
The last step is partial summation using ∑_{m≤Z} f(m)≪Z and g≥2. This bound is uniform in the fixed menu's upper cutoff Y. Taking ℒ all integers in (D,Y] proves the first form. The smooth-part statement follows by extracting a divisor in (D,DY] if the component supported on primes ≤Y outside S exceeds D. This completes Theorem 1.

For example, at any fixed H, g=2, an arbitrarily large (fixed-probe) common residual-index component supported on small primes must be rare, with relative density upper bound O(H/D). A slow diagonal can make D(X),Y(X),H(X) diverge simultaneously while the exceptional relative proportion vanishes: choose integer stages H=t, D=t², Y=t³ and use the fixed-stage estimate with margin before advancing. This is an assertion only for the indicated slowly growing component; it does not bound the entire unrestricted gcd without an estimate uniform in truly growing fields.

## 4. Density-one growing-log actual common ranks: proof of Theorem 2

For any fixed H, choose a large fixed D. Then choose a second fixed cutoff Y. On actual common rank contacts with r>X sufficiently large (r>Y), for every prime ℓ≤Y outside S dividing k, the auxiliary order ord_p(a_i) divides C_i r and is coprime to ℓ. Since ℓ|p−1, it follows ℓ|i_p(a_i). Therefore
    d_Y(k)=∏_{ℓ≤Y,ℓ∉S,ℓ|k} ℓ
divides every common residual index. If d_Y(k)>D, Theorem 1 smooth-part bound counts such contacts with relative limit superior O(H D^(1−g)).

If d_Y(k)≤D, ignore all order conditions and use the direct two-linear sieve. The limiting average of f(k)/d_Y(k) satisfies
    lim_{Z→∞} Z^(-1)∑_{k≤Z} f(k)/d_Y(k) ≪_S 1/log Y.
Indeed the divisor-convolution reciprocal coefficients are absolutely summable for fixed Y (finite modified primes, and the usual f elsewhere), so the mean is the Euler product. At a modified prime ℓ, the local factor is
    (1−1/ℓ)(1 + f(ℓ)/[ℓ²(1−1/ℓ)])
      = 1−1/ℓ+O(1/ℓ²).
Elsewhere it is 1+O(1/ℓ²). Mertens gives the claimed bound uniformly in Y. Hence the average of f(k) restricted to d_Y(k)≤D is ≪_S D/log Y by the pointwise inequality 1_{d_Y≤D}≤D/d_Y. The direct sieve gives corresponding relative limsup O(H D/log Y). First choose D large, then Y large (both fixed as X→∞), to make both bounds arbitrarily small. Thus the total number of actual common pairs is o(X/log X) for every fixed H. By PNT and the standard slow diagonal, one can take H(X)→∞ so that the excluded prime ranks have relative density zero. This completes Theorem 2.

For only one independent base the main term (1) has φ(d)/d instead of φ(d)/d^g; this is generally not a power gain. The d-menu tail ∑ f(d) φ(d)/d² no longer converges and the above argument does not imply growing-log single-native-owner exclusion. It also does not force any auxiliary base to share an index with a base-2 Wieferich prime. Those are genuine remaining obstacles, not assumed hypotheses.
