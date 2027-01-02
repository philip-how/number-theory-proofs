# Uniform small-prime character equidistribution for actual factorial owners and cofactors

2 January 2027. AI-assisted partial theorem. A different consequence of the ordinary rational/Hecke large sieve: rather than only inventorying locally trivial classes, amplify a nonzero character mean on one explicit test interval. This gives a distribution restriction on EACH retained actual singleton squareowner of sub-superpolynomial height, and on arbitrary rough prime combinations of actual factors. It is not an exclusion of those owners.

## Theorem

Fix a finite menu C of signed nonzero integer shifts. Fix an integer r>=2, let K=Q(zeta_r) and t=phi(r) (use K=Q,t=1 for r=2). Choose a constant 0<delta<1/(12t) and epsilon>0 with 2/3+4t delta+epsilon<1. Put

    D=floor(exp(delta (log X)^2/loglog X)),
    Q_0=C_r D^t,
    T≈Q_0²,        k=ceil(log T/log X),        y=T^(1/k)<=X,

where Q_0 is any fixed-constant conductor bound as in the established higher-power Kummer theorem (for r=2 one may use Q_0=4D). For rational primes q in I=(y/2,y] with q≡1 mod r choose one prime ideal 𝔭_q above each q in K (for r=2 take ordinary positive odd primes). Write P=#I among these split primes, so P≫_r y/log y and y=X^(1-o(1)). The choices of ideals and interval are fixed before constructing the exceptional rows.

Outside O_(C,r,delta,epsilon)(X^(2/3+4t delta+epsilon)) actual physical rows n∈[X,2X], the following uniform assertion holds. Form ANY signed positive rational monomial a in actual exterior prime divisors of normalized B_c(n)=n!/|c|+sgn(c) from arbitrary retained physical source rows, with arbitrary integer exponents. Suppose its r-free representative d=d_r(a)>1 has radical <=D. Let chi_d denote the Kummer character over K of its class, defined via the r-th power residue symbol at unramified prime ideals (the same as a's symbol at primes in I). Then

    |P^(-1) sum_(q in I) chi_d(𝔭_q)| <= 1/loglog X.             (1)

A fixed sign multiplier may also be included, treating the two signs as separate candidate families; for the assertion below positive classes suffice.

In particular, for a fixed PRIME ell=r, every actual retained exterior prime p<=D has its ell-th power residue symbols over the chosen split primes I asymptotically equidistributed in mu_ell:

    # {q in I : chi_p(𝔭_q)=zeta}/P = 1/ell+O_ell(1/loglog X)
    for each zeta∈mu_ell.                                    (2)

The same uniform distribution holds for arbitrary rough actual-prime monomials of nontrivial ell-class and radical <=D. If p^e|B_c(n) is a genuine actual owner removal with ell∤e and p<=D, its normalized cofactor U=B_c(n)/p^e satisfies the same distribution for the ell-th power residue symbol of sgn(c) U. Indeed modulo every q∈I (q<=X<=n) the exact B congruence gives sgn(c) U ≡p^(−e), whose symbol is a permutation of the mu_ell values. Thus for a genuine squareowner e=2 and any fixed odd prime ell, sgn(c)U is an ell-th-power residue at asymptotic fraction 1/ell of these small split primes, not nearly all. Since −1 is an ell-th power for odd ell, the sign can then be ignored. A fixed finite menu of ell's is allowed by unioning exceptional sets and using the corresponding height ranges/intervals.

## 1. Character amplification in one prime bin

Consider all rough positive r-free integers d>1 with rad(d)<=D, not only those whose characters are locally trivial. Their distinct Kummer characters of fixed sign have primitive conductor norm Nf<=C_r rad(d)^t<=Q_0 as established in the higher-power kernel theorem: at tame constituent primes conductor exponent at most one, at finitely many primes above r a fixed bound, and distinctness follows from unramified valuations modulo r. For r=2 use the primitive quadratic character of Q(sqrt(sigma d)) with fundamental discriminant conductor at most 4d; this is the character giving the quadratic power-residue symbol at the odd test primes. Every test ideal 𝔭_q is coprime to these conductors since q<=X, q∤r, whereas all d constituents exceed X.

Put e_X=1/loglog X. Call a candidate bad if

    |sum_(q in I) chi_d(𝔭_q)| > e_X P.

Form ordered products of k chosen prime ideals from the test bin I, with repetitions allowed. Their norms are <=T by y^k=T. Let w_𝔞 be the number of ordered tuples giving the same product ideal 𝔞 (a positive integer in rational case). Distinct rational split primes give unique chosen prime ideals, and ideal/integer factorization gives w_𝔞<=k!. Then

    sum_𝔞 w_𝔞 = P^k,
    sum_𝔞 w_𝔞² <= k! P^k,
    sum_𝔞 w_𝔞 chi_d(𝔞) = (sum_(q in I) chi_d(𝔭_q))^k.

Every bad candidate therefore has the last weighted sum of magnitude >e_X^k P^k, regardless of phases. There is no need to require a real character or positivity of its individual symbol values.

In the number field split the test products by the finitely many ideal classes. Some class component of the bad candidate's weighted sum has magnitude at least e_X^k P^k/h_K, by the triangle inequality. For each class fix an integral ideal b in its inverse class, coprime to primes over r; its norm is fixed, and for large X it is also coprime to every rough candidate conductor. Multiply the ideals in that class by b and choose balanced integral generators as in the independently checked Hecke sieve. The resulting principal ideals are distinct and norms O_K(T); generators have all integral basis coordinates O_K(T^(1/t)). Their coefficients inherit w_𝔞. Principal values acquire only the fixed phase chi_d(b), or reciprocal convention, so no magnitude loss. At most h_K primitive Hecke characters restrict to the same primitive residue character. Apply the established ordinary number-field primitive large sieve with conductor bound Q_0 and coefficient box size O_K(T^(1/t)); since T≈Q_0² the right side is O_K(T sum w_𝔞²) after summing over the fixed ideal classes. The rational case uses the usual ordinary primitive LS directly.

Each bad candidate contributes at least |e_X^k P^k/h_K|² to this summed left side (drop conductor weights≥1). Thus

    #bad candidates <<_r T k!/(e_X^(2k) P^k)
                    <<_r (C_r k log X/e_X²)^k.              (3)

The second inequality uses P≫_r y/log X and y^k=T, and k!<=k^k. Since

    k=(2t delta+o(1)) log X/loglog X,
    log(C_r k log X/e_X²)=(2+o(1)) loglog X,

the number of bad classes per sign is X^(4t delta+o(1)). This deliberately uses the single-bin test rather than the improved multiscale smooth inventory: factorization of the kth character sum avoids any phase cancellation problem across bin assignments.

## 2. Transfer and actual residue symbols

Choose one rational constituent prime p(d)>X from each bad nontrivial candidate d, and discard every original row n∈[X,2X] with any selected exterior prime contact p(d)|n!+c for a member of the fixed menu, n<p(d). For each p,c the factorial residue gap bound is O(X^(2/3)) physical rows uniformly (degree-h transfer polynomial for consecutive gap h, sum small gaps, large gaps paces, optimize h≈X^(1/3)). Thus the exceptional count is as stated.

If an actual rough-prime rational monomial a from retained rows had a bad nontrivial r-free representative d with rad(d)<=D, its selected prime has a nonzero net valuation modulo r, so occurs in at least one genuine original prime factor from some retained row. That row would have been excluded, contradiction. All inequalities are simultaneous over arbitrary monomials. For test primes q∈I, a and d differ by an r-th power of a q-unit, so have precisely the same residue symbols. This proves (1).

When r=ell is prime and d>1, every nontrivial character power chi_d^j (1<=j<=ell−1) is the Kummer character of the ell-free class of d^j, with the same rough radical and nontriviality. That class is itself represented by the corresponding power of the actual rational monomial, so (1) applies to all these powers on the same retained set and same chosen test ideals. Fourier inversion on the finite cyclic group mu_ell gives (2), with the stated O_ell(e_X) error. For an individual prime p<=D, its class and all nontrivial powers are admissible monomials with radical p; for a genuine normalized cofactor the exact congruence above transfers the residue symbols pointwise.

## Scope

This is a density-one-in-physical-rows, uniform-in-actual-owners equidistribution assertion over one bin of small split primes in a sub-superpolynomial height range. It does not assert a general least nonresidue theorem for all integers of this size or independent random behavior of owner events. A cofactor's broad small-prime residue profile is a necessary constraint, compatible with generic large and nonsquarefree values; neither named fixed-shift squarefree-infinitude case is closed.
