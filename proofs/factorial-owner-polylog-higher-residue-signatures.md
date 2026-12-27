# Higher-power local signatures of actual factorial prime-square owners

AI-assisted internally checked partial proof, 27 December 2026. Unconditional. A quantitative local arithmetic restriction on actual exterior prime-power divisors, including the singleton p² case, and on comparisons with adaptively chosen rational numbers. This does not exclude a general square owner or settle fixed-shift squarefree infinitude.

## 1. Universal exceptional set of local quadratic signatures

Fix K>0, β≥0 and A> max(2+2β, 3K(1+2β)). Let X tend to infinity, Y=(log X)^A, P=X^K (a constant multiple of this cutoff works identically), η=(log X)^(-β). For conclusions asserting o(1) errors take β>0; for β=0 use any fixed η∈(0,1) instead. Fix an integer modulus L divisible by 8. Let B be all primes ℓ∈[Y,2Y] with ℓ≡1 mod L, and M=#B ≍_L Y/log Y by the prime number theorem in the fixed progression.

For odd positive squarefree D≤P, write S_D=Σ_(ℓ∈B)(D/ℓ), allowing the zero value at ℓ|D. The number of these D for which |S_D|≥η M is
at most X^[K(1+2β)/A+ε]
for every fixed ε>0 and sufficiently large X, with a constant depending on the fixed parameters. In particular this exceptional bank may include D=1, which is harmless below.

Proof: take r=ceil(log P/log(2Y)), N=floor((2Y)^r). Then r∼K log X/(A loglog X), N=X^(K+o(1)), and r≪M. For each D put x_ℓ=(D/ℓ)∈{−1,0,+1} and E_r(D)=Σ_(I⊂B, |I|=r)∏_(ℓ∈I)x_ℓ. When |S_D|≥η M, change all signs if necessary (this multiplies E_r by (−1)^r) and let S=|S_D|, M_−=# negative terms afterward. Zero terms contribute only factors 1. The exact generating function gives
E_r=[z^r](1−z²)^M_− (1+z)^S
    = Σ_(j=0)^floor(r/2) (−1)^j binom(M_−,j) binom(S,r−2j)
in absolute value if signs were changed. As S≥η M and A>2+2β, we have r<S/2 eventually, and M r²/S²≪ (log X)^(2+2β−A)/loglog X=o(1). Compare all j≥1 to the leading binom(S,r); the binomial ratio is at most (r/(S−r+1))^(2j). Therefore the total absolute relative error is at most exp(M r²/(S−r+1)²)−1=o(1), uniformly in D. In particular
|E_r(D)| ≥ (1/2) binom(S,r) ≥ (1/2)(η M/2)^r/r!.
No uniform-in-r moment estimate is assumed: this elementary coefficient argument allows r to grow.

Since every ℓ≡1 mod4, reciprocity gives (D/ℓ)=(ℓ/D). By unique factorization, E_r(D)=Σ_(u≤N)^* a_u (u/D), where a_u is 1 for products of exactly r distinct bank primes and 0 otherwise, with Σ|a_u|²=binom(M,r). The star denotes positive odd squarefree integers. Apply D. R. Heath-Brown, *A mean value estimate for real character sums*, Acta Arith. 72 (1995), 235–275, Theorem 1 (verified primary text p.237, https://matwbn.icm.edu.pl/ksiazki/aa/aa72/aa7234.pdf, DOI https://doi.org/10.4064/aa-72-3-235-275):
Σ_(D≤P)^* |Σ_(u≤N)^* a_u(u/D)|² ≪_ε (PN)^ε(P+N) Σ_(u≤N)^* |a_u|².
Thus the number of bad D is
≪_ε (PN)^ε(P+N) 4^(r+1) r!/(η^(2r) M^r).
Here log(P+N)−r log M=O(r loglog Y)=o(log X), while log(r!)=(K/A+o(1))log X and −2r log η=(2βK/A+o(1))log X. The fixed ε in the QLS can be chosen arbitrarily small in terms of K and the final desired ε, giving the displayed bound. All constants are independent of D. For fixed nonzero η use β=0 and log η constant, giving the same exponent K/A. One may multiply each x_ℓ by any prescribed signs w_ℓ; the same coefficient argument and QLS hold with a_u the product of those weights, although that optional weighted version is not needed for the adaptive result below.

## 2. Actual factorial incidence transfer

Fix a finite bank of nonzero integer shifts c. For each row X≤n≤2X, call p exterior if p>n and p|n!+c. For any fixed p>X, for all large X (so p∤c), the number of such n per c is O(X^(2/3)). Indeed take consecutive hit indices n<n+h in the available interval n<p. Dividing their factorial congruences gives ∏_(i=1)^h(n+i)=1 mod p. For a given integer h≥1, the nonzero degree-h polynomial ∏_(i=1)^h(Z+i)−1 has at most h roots in F_p, so actual short starts (distinct residues in the physical interval) number at most h. For H≈X^(1/3), the number of short successive gaps h≤H is O(H²), and long gaps are O(X/H) by disjointness of adjacent index intervals. Add the first hit. This proves the stated bound, uniform in p, and includes square and arbitrary power contacts. It uses no probabilistic assumption.

Form the bad exterior-prime bank of every p>X dividing some bad odd squarefree D≤P of §1. Each D contains at most floor(K)+1 primes >X, so this bank has size O(X^[K(1+2β)/A+ε]). Remove every factorial row in [X,2X] that has any exterior contact with one of those primes, for any of the fixed finite shifts. The number removed is
O(X^[2/3+K(1+2β)/A+ε]).
The strict hypothesis A>3K(1+2β) makes this o(X) for an appropriate positive ε. On every retained row, the following uniform rule holds:

If D≤P is odd positive squarefree and contains any exterior prime divisor p of an actual shifted factorial at any retained row (from the fixed shifts), then |Σ_(ℓ∈B)(D/ℓ)|<η M.

Crucially D itself need not divide that factorial, and may contain arbitrary additional primes or come from an adaptive choice of rational number. No union bound over such rational choices is needed. The removal is based only on D's prime factors and actual first-power incidence. This theorem is local to one dyadic row block; the error summation gives density-one row statements when using a corresponding bank for each dyadic block. No single row-specific varying bank claim is required.

## 3. Exact higher-power cofactor signature

For a retained row n and fixed c, let B0 be a positive integer supported on primes >n with B0^d | S=n!+c for a fixed integer d≥1, and put T=S/B0^d. For all test primes ℓ in the bank, ℓ<n for X large and ℓ∤cB0, hence T/c≡B0^(−d) modulo ℓ. Choose L divisible by 2d. The local 2d-th-power sign is therefore exactly
(T/c)^((ℓ−1)/(2d)) = (B0/ℓ) ∈ {+1,−1} mod ℓ.             (1)
Here division and powering are in F_ℓ^×. The sign +1 occurs exactly when T/c is a 2d-th power in F_ℓ^×; it is automatically a d-th power. The sign depends only on D0=sf(B0). If D0=1, it is identically +1. If D0>1 and D0≤P, D0 contains an actual exterior prime and the rule in §2 forces (1) balanced: both signs occur in (1/2+O(η))M places.

For an actual p² divisor, take d=2, B0=p, T=(n!+c)/p². In particular for a true singleton exact depth two with T squarefree, there is no hypothesis on the algebraic nature, height, or factor count of T: its normalized quartic sign is balanced on the bank for every actual owner p≤X^K of every retained row. With c=±1, this is the quartic sign of sT. For the normalized factorial F=n!/|c| and S'=F+s, if B0^d|S' and T'=S'/B0^d, the identical conclusion holds for the sign of sT', since F≡0 modulo the bank. Thus if a prospective cofactor is a local fourth power at all, or at more than (1/2+η/2) of, these test primes, its polynomial-height square owner is excluded on the retained rows. This is a local behavior criterion, not a statement that arbitrary actual squarefree cofactors must satisfy it.

The formula also applies to composite squarepart bases B0, with no bound on B0 itself beyond the squarefree part D0. All exponent parity data of B0 are tested exactly by (1).

## 4. Simultaneous local signatures and adaptive smooth probes

Fix C≥1, integers t≥1, u≥0, a positive real height exponent B, and a fixed collection of allowed d. Take K>tC+2uB (the strict inequality absorbs cutoffs such as (2X)^C without changing any conclusion), L a fixed multiple of 8 and all 2d. On retained rows select any t'≤t distinct actual exterior primes p_i≤(2X)^C, each having the indicated power contact p_i^(d_i) | n_i!+c_i; the physical rows and shifts may differ in the same dyadic block, and d_i are allowed fixed choices. Define T_i=(n_i!+c_i)/p_i^(d_i). Its signature x_i(ℓ)=(T_i/c_i)^((ℓ−1)/(2d_i)) equals (p_i/ℓ) by (1). For any nonempty subset of indices, the product signature is the quadratic symbol of a squarefree product of those primes, bounded by (2X)^(tC) and containing an actual owner. It is therefore unbiased up to ηM. Fourier expansion on the finite Boolean cube gives each of the 2^t' sign patterns frequency
2^(−t') M+O_t(η M).
In particular distinct prime-owner signatures have Hamming separation (1/2+O(η))M. If the same prime owns more than one row or appears at multiple power depths, its normalized signature is identical exactly; this is a local depth-aware shared-prime detector, not a way to compute owners without access to their cofactors. More generally any finite family of exterior bases B_i with the products of their relevant squarefree parts bounded by P yields a distribution uniform, up to O_t(ηM), on the sign subspace prescribed by their squareclass relations.

Now permit u'≤u positive rational probes R_j=a_j/b_j in lowest terms, each a_j,b_j≤X^B, chosen *after seeing* the rows, owners or cofactors. Suppose none of the selected owner primes divides any a_j b_j to odd exponent; in particular one may choose arbitrary n_min-smooth rational probes, with n_min=min selected row index. Discard bank primes dividing any a_j b_j; at most O_{u,B}(log X/log Y) are lost, which is o(η M) since A>2+2β. For remaining ℓ, set y_j(ℓ)=(R_j/ℓ)=(a_j b_j/ℓ). For a nonempty subset I of owner indices and any subset J of probe indices, the mixed product x_I y_J equals (D/ℓ) on this remaining bank, where D is the odd squarefree kernel of ∏_(i∈I)p_i ∏_(j∈J)a_j b_j. Since ℓ≡1 mod8, its deleted factor 2 has character one. D≤X^K for large X by the height budget, and each selected p_i remains as a factor of D by the odd-exponent exclusion on probes. Thus the mixed sum is O(η M) by §2; the discarded ℓ contribute at most their number. This is uniform in the adaptive choices of rows, primes, and R_j, because the same bad-D bank was removed in advance.

Consequently for any owner sign pattern a and any probe pattern b, their joint count among remaining bank primes equals
2^(−t') #{ℓ: probe pattern b}+O_{t,u}(η M).
This follows by expanding the indicator of both patterns and retaining the terms with empty owner subset; every other mixed term is bounded above. No uniform relative error is claimed for arbitrarily rare probe patterns.

In particular for a true singleton p² owner and any rational R of polynomial height ≤X^B with p appearing to even total exponent in its numerator and denominator, the normalized cofactor's quartic sign and the quartic sign of R² (equal to (R/ℓ)) agree on only (1/2+O(η)) of the test primes where R is a unit. Thus T/c cannot belong to the same local quartic class as R² on the entire bank, nor even on a fraction bounded above one half by a fixed positive amount. R need not be fixed, and no menu-size bound for these smooth probes is needed beyond height and parity; the exterior factor p remains in the universal discriminant D. Likewise any Boolean predictor based on a bounded list of these probe signs has correlation O_{t,u}(η) with an independent nonempty product of owner signatures. This excludes a form of local small-height smooth compression of the actual cofactor on the bank. It does not say that an arbitrary actual cofactor admits such a compression.

## 5. Scope and quantitative choices

For a single owner p≤X^C without probes, take K>C arbitrary and A>3K(1+2β); for example β>0 arbitrarily small and A>3C with a suitable margin suffice. With t owners and u probes of height X^B take K>tC+2uB and the same condition on A. All parameters are fixed before X tends to infinity; implicit constants can depend on them and the finite shift list. This is unconditional using the prime number theorem in a fixed progression and Heath-Brown's exact quadratic large sieve. No unproved independence assumption, no uniform-in-growing-modulus sieve constant, and no assertion about factorial residues at p² under variable p are used. The p²-sensitive sign arises from exact cancellation of an actual divisor p² in the cofactor; the analytic input only controls quadratic symbols of polynomial-height discriminants. The result detects and restricts actual repeated factors via arbitrary cofactors' local behavior, but unrestricted singleton square-owner exclusion remains open.


## Addendum: cubic, quartic and sextic versions of actual factorial divisor signatures

AI-assisted internally checked addendum, 27 December 2026, to the quadratic signature theorem above. Unconditional. The quadratic result there allows arbitrary squarefree class products and adaptive rational probes. The present complex extension is narrower in factorization (dual input must be squarefree), but stronger in local depth: full cubic, quartic and sextic signatures already on polylogarithmic test banks, including joint quadratic/cubic signs. No general square exclusion.

### 1. Primary inputs and dual form

Baier–Young, *Mean values with cubic characters*, J. Number Theory 130 (2010), 879–903, Theorems 1.4 and 1.5, DOI https://doi.org/10.1016/j.jnt.2009.11.007, primary arXiv https://arxiv.org/pdf/0804.2233 (verified Theorem 1.4 lines 143–172 and Theorem 1.5 lines 249–253): the dyadic operator with entries χ(m), where m squarefree, (m,3)=1, M<m≤2M, and primitive χ modulo Q<q≤2Q of order dividing 3 or 6 respectively, has squared norm at most
≪_ε (QM)^ε [Q+Q^(1/3)M^(5/3)+M^(12/5)].
We use just the fourth term in their minimum. For Q exponent at least M^(5/2), this is ≪_ε (QM)^ε Q. The star restriction on m is essential and is retained below.

Gao–Zhao, *Large sieve inequalities for quartic characters*, Q. J. Math. 63 (2012), 891–917, DOI https://doi.org/10.1093/qmath/har018, Theorem 1.2 in primary arXiv:1101.3646v2 or https://pure.mpg.de/rest/items/item_3121769/component/file_3121770/content (verified lines171–203): on the same squarefree m restriction (and we may impose (m,2)=1) and primitive characters of exact order 4,
≪_ε (QM)^ε [Q+Q^(1/2)M+M^(17/7)].
For Q≥M^(17/7), this is ≪_ε (QM)^ε Q. For exact order 2 use the ordinary quadratic large sieve, including its dyadic primitive character corollary, or the elementary quadratic reciprocity approach in the main draft.

Fix j∈{3,4,6}. Put λ=5/2 for j=3,6 and λ=17/7 for j=4. The dual form, summing squarefree positive D≤P coprime to 6 and arbitrary coefficients b_χ on primitive characters of conductor q≤N with order dividing j but nonprincipal, is
Σ_D^* |Σ_χ b_χ χ(D)|² ≪_ε N (NP)^ε Σ_χ |b_χ|²,    N≥P^λ.
For j=4 apply the cited quartic bound to order 4 and quadratic bound to order 2, using Cauchy for the two subfamilies. For all j, dyadically subdivide D and conductors q, apply Hilbert space duality on each block, and absorb the O(log(NP)) dyadic factors in ε. The bounds are monotone in both scale parameters, so the common bound at (N,P) works even for smaller dyads. Duality gives the conjugate of χ(D), which is equivalent by conjugating coefficients and the absolute square. No cubefree-but-nonsquarefree D are included.

### 2. Amplification with complex local symbols

Let fixed K>0, β>0, P=X^K (constant multiples allowed), η=(log X)^(-β), Y=(log X)^A with A>max(2+2β,3λK(1+2β)). Take the fixed progression ℓ≡1 mod L, L divisible by 8 and j; bank B all such primes in [Y,2Y], M=#B≍Y/logY. Fix for each ℓ a character χ_ℓ of exact order j modulo ℓ; choose either orientation as desired and keep it fixed. For 1≤a<j, the character ψ_ℓ=χ_ℓ^a is nonprincipal, hence primitive because its modulus is prime, and its order divides j.

For squarefree positive D≤P, (D,6)=1, set S=Σ_(ℓ∈B) ψ_ℓ(D). At most two things about its terms matter: they are complex numbers of absolute value≤1, and their products over distinct primes are primitive characters evaluated at D. Let r=ceil(log(P^λ)/log(2Y)), N=floor((2Y)^r)=X^(λK+o(1)). The coefficient
E_r=[z^r]∏_(ℓ∈B)(1+ψ_ℓ(D)z)
is a sum of binom(M,r) distinct primitive characters (each conductor is the product of its chosen primes, by conductors' coprimality), with b_χ=1.

We need a lower bound when |S|≥ηM, even with complex terms. Set P_b=Σ ψ_ℓ(D)^b, so |P_b|≤M and
∏(1+ψ_ℓ(D)z)= exp(S z) exp(Σ_(b≥2)(−1)^(b−1)P_b z^b/b)
as a formal series. Let g_s be the coefficients of the second exponential, g_0=1. Comparing [z^r] with the leading S^r/r!, and setting t=r/|S|, gives relative error
≤ Σ_(s≥1) |g_s| t^s
≤ exp(Σ_(b≥2) M t^b/b)−1 = o(1),
since t→0 and M t²≪r²/(η²M)=o(1) by A>2+2β. The first inequality uses (r)_s≤r^s. Hence |E_r|≥(1/2)|S|^r/r! eventually, uniformly even if some χ_ℓ(D)=0.

The dual sieve gives
# {D: |S|≥ηM} ≪_ε N (NP)^ε binom(M,r) (r!)²/(η M)^(2r)
≪_ε N (NP)^ε r!/(η^(2r) M^r).
Constants such as 4 are immaterial. Here log N−r log M=o(log X), log r!=(λK/A+o(1))log X, and −2r log η=(2βλK/A+o(1))log X. Thus the bad squarefree D count is at most
X^[λK(1+2β)/A+ε].
Sum the fixed j−1 choices of a. Transfer to actual physical rows exactly as in main draft §2, removing every exterior prime factor of each bad D and then its O(X^(2/3)) contact fiber for the fixed shifts. The row exception is O(X^[2/3+λK(1+2β)/A+ε])=o(X). On retained rows, every squarefree D≤P coprime6 that contains any of their actual exterior primes satisfies |Σ_ℓ χ_ℓ(D)^a|<η M for all a=1,…,j−1.

### 3. Actual signatures

Fix d≥1 and enlarge L to a multiple of jd. For any actual prime-power p^d|n!+c at a retained row, T=(n!+c)/p^d, and p≤X^K, exact local cancellation gives
(T/c)^((ℓ−1)/(jd)) = p^(-(ℓ−1)/j) mod ℓ.
Identify μ_j(F_ℓ) with the complex jth roots of unity in the unique way making p^{(ℓ−1)/j} correspond to χ_ℓ(p) for every nonzero p mod ℓ (choose the isomorphism via a primitive root; existence because both are exact order j). The local jd-power signature is then χ_ℓ(p)^−1. Applying all Fourier powers on μ_j, the frequency of each of the j values is M/j+O_j(ηM), uniformly for every such actual divisor. In particular T/c is always a dth power modulo the bank, and is a jd-th power in only a fraction 1/j+O(η) of the bank.

For a true singleton exact depth two p² with squarefree cofactor, take d=2 and bank modulus a multiple of 24 (all the tests can be imposed simultaneously). The main quadratic theorem and this cubic, quartic, sextic addendum imply actual normalized cofactor local fourth-, sixth-, eighth-, and twelfth-power residue frequencies 1/2, 1/3, 1/4, 1/6, up to o(1). More precisely the complete μ_j distributions are uniform for j=2,3,4,6; μ6 includes the joint quadratic/cubic distribution, not merely separate marginal frequencies. No joint μ12 uniform claim is made. Choosing a bank exponent A>(15/2)K(1+2β) and A>2+2β suffices for all four results, since 17/7<5/2. 
This also gives exact local multiplicity sensitivity: if U=(n!+c)/p^h removes the full prime power, and fixed test m satisfies j=m/gcd(h,m)∈{2,3,4,6}, then the mth residue symbol of U/c on primes ℓ≡1 mod m is uniform over the subgroup of order j, because raising character values to h/gcd(h,m) permutes μ_j. If j=1 the symbol is identically 1. In particular for 2- and 3-power tests at fixed levels this distinguishes the 2-adic or 3-adic valuation of actual multiplicity h. It makes no fixed-level claim for orders with prime factors >3.

The same argument applies with p replaced by an exterior supported positive squarefree B0 where B0^d divides the shifted integer, B0≤P, B0>1, and T=S/B0^d: D=B0 is in the retained universal rule. More generally if all prime exponents of B0 are congruent to a fixed e modulo j, coprime to j, the squarefree product of its primes may be used instead within the height limit. Arbitrary mixed exponents modulo 3 or 4 are not covered by the squarefree input of the cited dual sieve.

### 4. Adaptive integer local class probes

An exterior owner p^d on a retained row, cofactor T, may be compared with any positive squarefree integer R coprime6, p∤R, and pR≤P, chosen adaptively. Ask when T/c and R^d lie in the same local jd-th-power coset, at test primes not dividing R. This is equivalent under the fixed identification to χ_ℓ(p)^−1=χ_ℓ(R), hence χ_ℓ(pR)=1. The integer D=pR is squarefree, contains the actual owner p, and is within the uniform retained range. Its jth signatures are balanced by §2. Only O(log X/log Y) bank primes divide R, which is o(ηM) under the assumed exponent. Therefore the two local classes match on exactly 1/j+O(η) of the bank, in particular not on the entire bank or any fraction exceeding 1/j by a fixed positive margin.

The direction R^d (not necessarily R^(−d)) is important for j>2: matching the inverse class introduces pR^(j−1), generally not squarefree, and the cited sieve does not cover it. Likewise no adaptive general rational probes or arbitrary mixed-power multiowner signature products are claimed here; those are available for the main quadratic result because its symbol has order 2. The present addendum is distinct because it gives stronger local residue-depth information for actual divisors without requiring a cofactor shape beyond exact division, and for adaptive squarefree integer probes in the stated direction.

### 5. Scope

All statements are actual fixed-shift exterior-contact restrictions, with the same finite menu allowed as in the main theorem only for convenience of the row removal. The analytic inputs control characters on small polynomial-height bases, not factorial residues themselves. The local higher-power signature may be arbitrary-looking for a generic cofactor; the theorem shows it must be quantitatively balanced on the retained rows, not that such a cofactor cannot exist. In particular no general fixed-shift singleton square owner is excluded.


## Addendum: slowly superpolynomial signature height via explicit quadratic large sieve

AI-assisted internally checked addendum, 27 December 2026, to the quadratic-sign theorem above. Unconditional relative only to the named published/preprint analytic input below. This extends its quadratic-sign portion, not the cubic/sextic/quartic character families.

## 1. Explicit input and enlarged range

Zihao Liu, *Explicit quadratic large sieve inequality*, arXiv:2505.09637, Theorem 1 and equation (36), https://arxiv.org/pdf/2505.09637 (verified primary lines188–209 and 1629–1656), proves an absolute C_0 such that the full-range quadratic large sieve for positive odd squarefree variables has upper bound
exp_4(C_0/ε) (PN)^ε (P+N) Σ_u^* |a_u|².
We use equation (36) directly, not the abstract's subsequent corollary formatting. Here exp_4 means four iterated exponentials and log_4 four iterated natural logarithms. Its explicit constant allows an ε tending to zero with X.

Let g=g(X)→∞ satisfy g=o(log_4 X), and put
P=X^g, Y=exp(A g loglog X), η=(log X)^(-β), with fixed β>0 and A>3(1+2β).
Use the same fixed congruence bank ℓ∈[Y,2Y], ℓ≡1 mod L (8|L). Note Y=X^o(1)<X and M=#bank ≍_L Y/log Y. Put r=ceil(log P/log(2Y)) and N=floor((2Y)^r). Then
r∼log X/(A loglog X), N=P X^o(1),
and Mr²/(ηM)²≪r²/(η²M)=o(1).
Exactly the growing-r real (or complex coefficient) argument of the main theorem applies to any squarefree odd D≤P with |Σ(D/ℓ)|≥ηM. It yields the same count with the explicit large sieve:
#bad D ≪ exp_4(C_0/ε) (PN)^ε(P+N) 4^(r+1) r!/(η^(2r) M^r).
Choose ε=2C_0/log_4 X (positive once sufficiently large). Then log exp_4(C_0/ε)=exp_3((log_4 X)/2)=o(log X). Also log((PN)^ε)=(2+o(1))ε g log X=o(log X). Finally
log(P+N)−r log M=O(r loglog Y)=o(log X),
log(r!)=(1/A+o(1))log X,
−2r logη=(2β/A+o(1))log X.
Consequently #bad D≤X^[(1+2β)/A+o(1)]. Each D contains O(g+1)=X^o(1) exterior primes p>X. The actual first-power contact fiber bound O(X^(2/3)) from the main theorem gives exceptional physical rows
O(X^[2/3+(1+2β)/A+o(1)])=o(X).
Every retained row is valid for the main theorem's uniform rule with any odd squarefree D≤X^g containing any retained actual exterior prime. All exact local higher-power signs (the quadratic part) and adaptive probes follow with the corresponding combined height budgets.

One can even take g=κ log_4 X for sufficiently small absolute κ>0. Then the log large-sieve loss is at most (4C_0 κ+o(1))log X with the same ε. Choose A fixed with (1+2β)/A<1/6 and κ small with 4C_0κ<1/6−(1+2β)/A (or more simply A large, κ small so the total is <1/3). The same proof gives exceptional rows
X^[2/3+(1+2β)/A+4C_0κ+o(1)]=o(X).
This is only an existence constant κ, since the primary theorem does not give a numerical C_0. Thus a slowly superpolynomial range p≤X^(κ log_4 X) is possible. The bank remains X^o(1) and lies below all physical row indices. This does not address genuinely exponential-in-n owner heights.

## 2. Consequences for actual cofactors

For any p² | n!+c, p>n and p≤X^g, the quartic sign of T/c, T=(n!+c)/p², is balanced within η over this enlarged subpolynomial bank except on the stated o(X) physical rows. This holds for arbitrary cofactor T including actual singleton squarefree cofactor. The same applies to B^d divisor where odd squarefree kernel of B is nontrivial and at most X^g, all its primes exterior.

For adaptive positive rational R with p appearing only to even exponent and combined odd squarefree kernel sf(p num(R) den(R))≤X^g (for instance p≤X^(g/2), rational height at most X^(g/4)), the local quartic sign of T/c is nearly orthogonal to (R/ℓ); hence it matches the local quartic class of R² on only (1/2+O(η)) of tests. Bank primes dividing R are at most O(g log X/log Y)=O(log X/loglog X), negligible relative to ηM. In particular matching across an entire bank requires a much larger smooth representation height unless it carries p in odd exponent, extending the polynomial-height compression restriction.

For fixed C, one may take t=t(X)→∞ with tC≤g and t=O(log_4 X), and any t distinct actual exterior owners p_i≤X^C from retained rows. Every nontrivial product has height≤X^g and contains actual owner primes, so all nontrivial Boolean Fourier sums of their quartic sign vectors are <ηM. The joint pattern frequency is 2^(−t)M+O(ηM), hence relative error O(2^tη)=o(1) even at these growing t (η=(log X)^−β, since t=O(log_4 X)). This statement uses no new large sieve moment and no asymptotic in d or the fixed progression L.

Scope: actual polynomial and slowly-superpolynomial exterior square owners are subject to these local sign constraints. No claim is made that their arbitrary cofactors violate the constraints, or that a square owner is absent. Thus fixed-shift squarefree infinitude is still open.
