# Sparse universal local power tests over fixed cyclotomic fields

AI-assisted proof note, 22 December 2026. This extends the [quadratic universal test divisor](factorial-universal-local-tests-and-carry-class-rank.md) to fixed odd-prime power classes (classes modulo rth powers for an odd prime r). All estimates in the test construction are unconditional. The carry application is structural, not an actual square-owner exclusion.

## The fixed-order test lemma

Fix an odd prime r, put K=Q(ζ_r), and let Z tend to infinity. There exists a positive integer B_r with

    log B_r ≪_r log Z (loglog Z)^2,
    max prime dividing B_r ≤ exp(C_r log Z loglog Z),

such that every positive r-power-free integer D with 1<D≤Z has some rational prime q|B_r for which D is a nonzero non-rth-power residue modulo q. The selected primes all satisfy q≡1 mod r and do not divide the D for which they serve as witnesses.

For each such D, Kummer theory and abelian class field theory attach the finite-order primitive Hecke character χ_D of K given by the rth-power residue symbol of D; it has exact odd order r. Distinct rational r-power classes give distinct Kummer characters: if D/E is an rth power in K, its norm (D/E)^(r−1) is an rth power in Q and gcd(r,r−1)=1. Its conductor norm is bounded by Z^{O_r(1)}. Indeed the relative discriminant of K(D^(1/r))/K divides the discriminant ideal of X^r−D, supported by r and D with bounded exponents, and the conductor-discriminant theorem bounds each nontrivial character's conductor by that relative discriminant. Every prime ideal of degree one over a rational q∤rD has q≡1 mod r; χ_D there equals 1 iff D is an rth power in F_q^*. A value 0 at a ramified prime does not count as a nonresidue witness; we account for such primes below.

### 1. Multiplicative moment sieve in the fixed field

Use [W. Duke, Some Problems in Multidimensional Analytic Number Theory, Acta Arithmetica 52 (1989), Theorem 1.3, p. 209](https://www.math.ucla.edu/~wdduke/preprints/some.pdf). For primitive finite-order Hecke characters of a fixed number field with conductor norm at most Q, it gives a fixed-field hybrid moment bound with (N+Q²) log^{O_K(1)}(2Q) for an integrated t-range containing [−1,1]. The 1D Sobolev bound at t=0, applied to the polynomial Σ a_𝔞 χ(𝔞)(N𝔞)^{it} and its derivative with coefficients i log(N𝔞)a_𝔞, gives the discrete consequence

    Σ_{Nf≤Q} Σ_{χ mod f primitive, finite order} |Σ_{N𝔞≤N} a_𝔞 χ(𝔞)|²
        ≪_K (N+Q²) log^{O_K(1)}(2QN) Σ |a_𝔞|².

Put L=log Z, Q=Z^{C_r} with C_r sufficiently large for the entire family. For ℓ between C log L and L, take Y=exp(ℓ) and the pool S of degree-one prime ideals with norms between Y/2 and Y. Its size s≍_K Y/log Y by the fixed-field prime ideal theorem, since higher-degree primes are negligible. Let j=ceil(2 log Q/ℓ)+1. Raising its character sum to power j gives the ordered prime-ideal product coefficients a_𝔞≤j!, Σa_𝔞=s^j and Σ|a_𝔞|²≤j!s^j, by unique factorization of ideals. Since N=ceil(Y^j)≥Q², the sieve shows that the number of χ_D with |Σ_{𝔮∈S}χ_D(𝔮)|>s/2 is at most

    O_K(4^j j!(Y/s)^j log^{O_K(1)}(2QY^j))
                  = exp(O_r(L log L/ℓ)).

For other characters the fraction with value 1 is at most 3/4, since the real mean is ≤1/2 and all real parts are ≥−1. The fraction of ramified samples is o(1): the number of prime ideals dividing a conductor of norm ≤Q is O_r(L), while s≫L² by choice of C. Thus the combined failure fraction χ_D∈{0,1} is at most 4/5 for sufficiently large Z.

### 2. Multistage sampling

Start at ℓ_0=C log L and double the logarithmic scale up to the last ℓ_J≤L, with ℓ_J>L/2. Sample O(L) degree-one prime ideals from the first pool; since the target family has at most Z members and every nonexceptional character fails a random test with probability at most 4/5, the union bound gives a finite sample witnessing every nonexceptional target. Thereafter only the preceding exceptional family remains, with cardinality log bounded by O_r(L log L/ℓ_{j−1}). Choose O_r(1+L log L/ℓ_{j−1}) independent samples at stage j to witness all its current nonexceptional members. At each stage the logarithmic prime cost is O_r(L log L). There are O(log L) stages, and the final residual family has cardinality L^{O_r(1)}.

### 3. Final uniform sampler without GRH

For completeness we justify a final uniform test pool beyond those initial moment scales. For fixed K, the standard Hecke zero-free region for a nonreal primitive character of order r has no exceptional real zero, and takes the form

    β ≤ 1−c_K/log(Nf (|γ|+3)^[K:Q]).

One can obtain this from the Hecke logarithmic derivative formula and the trigonometric inequality 3+4cos θ+cos2θ≥0, since χ² is also nonprincipal; see [Thorner–Zaman, Explicit results on the distribution of zeros of Hecke L-functions, Lemmas 2.1, 2.4, 2.5](https://arxiv.org/pdf/1510.08086) for the underlying derivative and zero-count bounds. Specifically these give, at a putative zero β+iγ and σ>1, an upper bound 3/(σ−1)−4/(σ−β)+O_K(log(Nf(|γ|+3)^d)) for the nonnegative combination of logarithmic derivatives of the principal, χ and χ² functions. Choosing σ−1 and 1−β sufficiently small multiples of the reciprocal log conductor contradicts nonnegativity. This establishes the asserted region with fixed-field constants.

Take a fixed smooth nonnegative weight w supported in [1/2,1] with positive integral, and Y=exp(C'_r L log L). The usual smooth explicit formula applied to −L'/L gives the weighted von Mangoldt sum of χ as −Σ_ρ Y^ρ ŵ(ρ), plus bounded trivial-zero and archimedean terms. Here ŵ is the Mellin transform, rapidly decreasing with |Im ρ| uniformly over 0≤Re ρ≤1. The fixed-field unit-height zero count is O_K(log(Nf(|γ|+3)^d)). Thus Σ|ŵ(ρ)|=O_r(L), and the tail |γ|>exp(√L) contributes O_r(Y L exp(−√L)), by rapid decay. At lower heights the zero-free region gives β≤1−c'_r/L. Their contribution is O_r(Y L^(1−c'_r C'_r))=o(Y) for sufficiently large fixed C'_r. Prime powers and prime ideals of higher residue degree contribute O_K(√Y log²Y) and may be removed. The fixed-field prime ideal theorem for the principal character gives the total degree-one weight asymptotic to Y∫w. Hence in the probability measure proportional to w(N𝔮/Y) log N𝔮 the mean of every χ_D is o(1), uniformly in D≤Z. Ramified prime weight is O_r(L log Y)=o(Y). Every remaining target therefore fails a weighted sample with probability at most 4/5. O_r(log L) samples suffice for the residual family by the same union bound, costing O_r(L(log L)^2).

Take B_r as the product of the underlying rational primes of all selected ideals (or their radical). Multiplicities or repetition can only decrease the size on taking the radical. Its log height is O_r(L(log L)^2), its largest prime is at most the final Y, and each target has the specified nonzero nonresidue witness. This proves the lemma without any Riemann-hypothesis assumption.

## Carry application at actual exterior owners

With Z=exp(κ_r log n/(loglog n)^2) for sufficiently small κ_r, the test divisor B_r is ≤n^δ for any prescribed fixed δ>0, and every prime dividing it is n^{o(1)}. Thus it can be included in the small factor B_0 of the carry construction while leaving ample factorial valuations. Fix r, take H=n, use B divisible by B_r (and 16) of the form B_0·2^b and choose central labels t exactly as in the quadratic proof. At polynomial actual owner heights, all Bt divide n!, and P=p² gives positive true carries K_t=Bt−P coprime to B. For each q|B_r, K_t/P≡−1 mod q, itself an rth-power unit because r is odd. Consequently every nontrivial class in the F_r-span of the rational normalized carries K_t/P has positive r-power-free representative >Z. Indeed that representative remains a unit rth power modulo every q in the test divisor, otherwise the lemma would give a witnessing q. If the owner has depth e divisible by r and P=p^e instead, K_t itself is locally an rth-power unit and no normalization by P is necessary.

The rank statement also extends: for P=p², fix a core D of K_t. The unit congruence D y^r≡−P mod B has at most r^{ω(B)+1} roots modulo B for fixed odd prime r (at each odd prime power use cyclicity, and powers of two have no r-torsion). Since y≤P^(1/r)≤p<B, each root contributes at most one y and label. With B_0≤n^δ, ω(B)=o(log n), so the Θ(n) central labels give n^{1−o(1)} distinct classes; multiplication by the single class P^(−1) preserves distinctness. Their span has rank at least (1−o(1))log_r n, with all nontrivial representatives above the universal cutoff. If P=p^e for a fixed multiple e of r the same proof works since y≤P^(1/r)<B for B≍P/n and p>n (asymptotically), and no normalization is needed.

For arbitrary larger actual square-owner heights the same minimum-class obstruction (not the logarithmic rank estimate unless the prime-support count is small) persists: the test divisor can be reserved in the smooth B construction of §6 of the companion note, using the named rational abc height bound there. For the polynomial-height assertion here, neither abc nor GRH was invoked. This gives a genuine local power-class restriction on whole carry banks, not an argument that the owner cannot exist.
