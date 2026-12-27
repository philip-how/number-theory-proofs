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
