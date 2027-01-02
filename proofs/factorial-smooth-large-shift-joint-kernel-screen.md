# Positive-proportion smooth moving translations beyond the index-scale: large exterior-kernel height

2 January 2027. A further genuine moving-shift sector from the [growing-menu joint kernel theorem](factorial-sharp-joint-squareclass-growing-menu-sieve.md). Uses the named lossless dyadic quadratic large sieve of Jiang, Lau and Tang, arXiv:2612.48721v1 (30 December 2026), Theorem 1.1; the ordinary large-sieve alternative has coefficient halved. This result allows shift height bigger than n and explicitly retains positive squarefree shifts. It is not a fixed-shift squarefree-infinitude theorem.

## Statement

Put kappa=6/pi² and

    delta_*=exp(kappa/(1+kappa))=1.459... .

Fix any 0<delta<delta_*. Then there exist constants 0<beta<1<A<2beta and epsilon>0 such that, for large X, writing

    C=floor(X^A),  y=X^beta,
    M_X={1<=c<=C : c squarefree and every prime factor of c<=y},
    D=exp(delta (log X)^2/loglog X),

one can retain a set of actual labels (n,c), n integer in [X,2X], c in M_X, such that:

- For all but o(X) physical rows, at least epsilon C positive squarefree shifts are retained.
- Every retained normalized value B_c(n)=n!/c+1 has squarefree kernel >D.
- Every arbitrary rational signed product of retained normalized values (including different rows, any integer exponents, any support) has squarefree kernel either 1 or >D.
- Every actual exterior square divisor z²|n!+c at those labels satisfies z² < B_c(n)/D. Since c is squarefree and n!/c is divisible by all small primes, failures of squarefreeness of n!+c are exclusively exterior; thus the actual positive moving translations have no repeated prime in their extreme square-root height interval.

If all y-smooth shifts (not necessarily squarefree) are admitted, replace delta_* by sqrt(e)=1.6487... and the exterior-normalized conclusion is unchanged. The same theorem independent of JLT follows using the ordinary primitive-character large sieve and replacing delta_* by delta_*/2 (or sqrt(e)/2). The improvement of the coefficient above 1 in the squarefree moving-menu case specifically uses JLT Theorem 1.1 as a named recent preprint input.

## Proof

Choose constants gamma>delta, A>gamma, beta<1, A<2beta, gamma>1, A>1, with

    log gamma < kappa(1−log(A/beta)).                   (1)

For delta>=1 they exist by continuity: send A and gamma down to delta and beta up to 1, and the desired strict inequality becomes log delta < kappa(1−log delta), equivalent to delta<delta_*. For delta<1 simply choose A,gamma slightly above 1 and beta close to 1. Set epsilon_0 equal to the positive gap on the right of (1) minus its left.

Uniform normalization holds although c may exceed X: every prime q|c is <=X^beta, and v_q(n!)>=floor(X/q)>=X^(1−beta)−1≫log X whereas v_q(c)<=A log X/log q. Thus n!/c is integral, divisible by every prime <=n and by 8, uniformly over the menu. Every B_c(n) is a positive q-unit congruent to 1 at q<=n. It follows that any positive rational product of normalized values has positive squarefree kernel d with all constituents >X, d≡1 mod8, (d/q)=1 for every odd prime q<=X. This is exactly the candidate condition in the preceding joint kernel theorem. By the squarefree multiscale test count and JLT lossless large sieve (Section 3 of the growing-menu theorem), the number of nontrivial candidate kernels d<=D is X^(delta+o(1)); the inventory is independent of C, beta or the menu. Choose one prime p|d from each such candidate.

### Menu cardinality

Since A<2beta, every integer c<=C has at most one prime factor q>y counted with multiplicity. In particular if c is squarefree and contains q>y, write c=q m; then m<=C/q<q, and c is squarefree iff m is. The elementary count of squarefree integers <=t is kappa t+O(sqrt t). Therefore

    |M_X| = kappa C − sum_(y<q<=C prime) [kappa C/q+O(sqrt(C/q))]
             +O(sqrt C)
           = (kappa(1−log(A/beta))+o(1)) C.

Here Mertens' theorem for primes gives sum_(y<q<=C)1/q=log(log C/log y)+o(1)=log(A/beta)+o(1). The error term sqrt C sum_(q<=C)q^(−1/2)=O(C/log C) follows by partial summation from the PNT. This argument counts all shifts exactly once in the subtraction because y²>C.

Without squarefreeness, replace the elementary squarefree count by floor(t); the same unique large-prime factor argument gives |M_X|=(1−log(A/beta)+o(1))C. This also proves the stated non-squarefree normalization variant with the modified (1).

### Ordinary-contact deletion and large selected primes, pointwise

Fix any physical row n. First delete every label admitting an actual exterior ordinary contact p|n!+c, n<p<=X^gamma. For each such p the c's in [1,C] lie in a single residue class modulo p, so at most C/p+1 labels can be deleted. Restricting to our menu can only help. Summing over all primes X<p<=X^gamma gives at most

    C(log gamma+o(1)) + pi(X^gamma)
      = C(log gamma+o(1)),

because gamma<A. This is uniform in the physical row and requires no distribution of factorial residues.

For every selected candidate prime p>X^gamma, remove all labels with p|n!+c. The bound per such prime is <=C/X^gamma+1, even if p is far larger than C. Since their total number is <=X^(delta+o(1)), the cost on each physical row is at most

    X^(delta+o(1))(C/X^gamma+1)=o(C)

by gamma>delta and A>gamma. The selected primes p<=X^gamma have already been dealt with by the first deletion whenever they are exterior (which is necessary for a constituent of any actual normalized label). Every physical row now retains at least (epsilon_0+o(1)) C labels.

If some joint rational product of the remaining labels had a nontrivial kernel d<=D, its selected p would be incident to some input label through odd net valuation. This contradicts the two-stage deletion. The argument works even when many shifts at one row share small exterior primes: no uniqueness of c at fixed p is used here.

### Exact squares and owner-height restriction

The uniform BPZ specialization in Section 4 of the growing-menu proof bounds the number of exact normalized square rows for each positive c<=X^A by O_eta(X^(1−eta)), for any fixed eta<17−12sqrt(2). The approximation proof only requires log c=O(log X), not A<1. Thus there are O(C X^(1−eta)) square labels in the entire rectangle. Removing them after the pointwise ordinary-contact deletion leaves >=(epsilon_0/2) C labels on all but O_eta(X^(1−eta)) physical rows by Markov's inequality. Choose epsilon=epsilon_0/2 (or any smaller positive value, to absorb the o-term).

For these labels the nontrivial kernel d exceeds D; hence every square divisor z² of B_c(n) has z²<=B_c(n)/d<B_c(n)/D. An exterior prime p>n is coprime to c, so a repeated exterior prime of n!+c is equally a repeated prime of B_c(n). Since c is squarefree and B_c(n) coprime to c, all squarefreeness failures must be exterior. This proves the theorem.

If desired, one can explicitly retain a large independent same-row subfamily: each label's normalized squarefree kernel consists of primes >n; after the first deletion all such primes exceed X^gamma, and any given prime can divide at most C/X^gamma+1 labels at a fixed n. A basis of the column space of the incidence matrix of the surviving nonzero kernels has supports covering every surviving label. Therefore same-row squareclass rank is at least epsilon C/(C/X^gamma+1) ≫X^gamma on almost all rows. This improves on simply counting labels, without incorrectly asserting pairwise coprimality when c can exceed n.

## Scope

This strengthens the moving-translation height screen beyond D=exp((1−o(1))(log X)^2/loglog X) while keeping positive squarefree actual shifts. The need to delete ordinary contacts (not just repeated primes) makes the Mertens harmonic budget the bottleneck in this proof. It does not provide a fixed c that repeatedly survives, and even retained labels may possess smaller isolated repeated owners. In the squarefree case delta_* is a sufficient upper coefficient for this elementary deletion scheme, not an optimal barrier.

## Later sharpening: every physical row, not merely almost all

The uniform exact normalized square count per row is now available directly by the weighted sign/simplex Gram argument (same-row specialization of [the fixed-discriminant Gram bound, §1](factorial-sharp-quadratic-sieve-parity-kernel.md)). For any fixed polynomial c height, there are O_A(log X) such shifts at EACH row, uniformly even in the present smooth menu with A>1. In that proof put N=n and H=0. The same-row solutions have distinct positive square roots because c↦n!/c+1 is strictly monotone. The agreement gap is w_2/2−O_A(log X)≫X, since the factorial itself is identical across labels; the same diagonal subtraction gives k=O_A(log X). Consequently the exact-square removal at the end of this proof costs O(log X)=o(C) on each physical row, and the stated positive proportion of labels can in fact be retained on EVERY sufficiently large physical row. There is no need for BPZ, Markov, or any exceptional physical rows in this sharpened moving joint result. The joint deletion constants delta_* and sqrt(e) are unchanged. The separate prior uniform fixed-discriminant recurrence and inventory yield stronger individual cutoffs, but do not imply this unrestricted joint-product statement.
