# Growing shift menus: normalized factorial contact bands and union-owner density

This is an unconditional necessary owner-inventory bound, not a proof that any fixed shift has infinitely many squarefree values. It strengthens the [direct actual square-owner bank criterion](factorial-actual-square-owner-bank-density.md) and the constant for one shift. All primes counted are actual exterior owners of covered occurrences.

## Statement

Fix an integer e>=2 and constants eta>0, rho_*<1. For each integer X tending to infinity let C_X be a nonempty finite set of distinct nonzero signed integers with |c|<=X^eta. Let R_X be the number of distinct signed rational ratios c'/c, c,c' in C_X, and assume R_X<=X^rho_*. Put rho_X=log R_X/log X and a_X=(1-rho_X)/3. (R_X>=1.) An occurrence (n,c) in this statement satisfies 1<=n<=X, c in C_X, n>2 max_{b in C_X}|b|. A square-owner occurrence means that there exists a prime p>n with p^e | n!+c.

Take any set S_X of such occurrences, and any finite set of distinct primes each of which owns an occurrence of S_X and which together cover S_X (each occurrence has at least one chosen owner). Define V_X(u)=#{chosen p: log p<=u},
u0=(X/R_X)^(1/3) log X, U=log(X!+X^eta)/e,
A_X=sup_{u0<=u<=U} V_X(u)(log u)^2/u.
For sufficiently large X (and nonempty occurrence ranges), U>u0. Then uniformly over the menus, subsets and covering banks,

|S_X|/X <= [ (1/e)(1/a_X-1-log(1/a_X)) + o(1) ] A_X.       (1)

The error depends only on e, eta, rho_*. If S_X is empty the conclusion is automatic. In particular for fixed menus (or subpolynomial ratio counts), the coefficient tends to (2-log 3)/e. If #C_X<=X^beta with beta<1/2, one may use rho_X<=2beta and the corresponding upper coefficient; the function 1/a-1-log(1/a) is decreasing on 0<a<1. The precise cutoff u0 should be used with the actual ratio count, or the larger bound as a smaller cutoff.

For any fixed finite menu C of K distinct signed squarefree shifts, all sufficiently large non-e-free rows have exterior owners: if q<=n and q^e divides n!+c, then either q does not divide c (impossible since q|n!) or, once n>=2|c|, v_q(n!)>=2 and v_q(c)=1, also impossible. Thus if EVERY shift in C is eventually non-e-free, then the sum of bad occurrences is K X-O_C(1) and every selected covering bank satisfies liminf A_X >= e K/(2-log 3). A finite menu with smaller normalized peak bank along an infinite subsequence must have some fixed shift with infinitely many e-free values (indeed positive upper density of e-free rows if the deficit is a fixed positive constant). Slowly growing menus can be treated uniformly by (1), but their good shifts need not be fixed.

## Proof

Assign an arbitrary chosen owner to each occurrence. For one p with assigned (n_i,c_i), n_i strictly increase: two labels at the same n would require p^e | c_i-c_j, yet |c_i-c_j|<=2 max|c|<n<p. All n_i<p, all labels p-units. Let M be its number of assigned occurrences, u=log p. A successive gap h=n_{i+1}-n_i has P_h(n_i)=prod_{j=1}^h (n_i+j) and c_i P_h(n_i)≡c_{i+1} mod p^e. The integer difference is nonzero because n_i>2 max|c|, P_h(n_i)>=n_i+1, |c_i|>=1. Its absolute value is <=2X^eta X^h. Consequently
h >= (e u-eta log X-log 2)/log X,
so for u>=u0 all gaps have h >= (1-o(1)) G, G=e u/log X. The o is uniform since a_X>= (1-rho_*)/3>0.

First, the global root cap: for a given h and ratio r=c'/c, there are at most h roots n<p of P_h(n)=r mod p. The leading coefficient is 1. Rational denominators are invertible modulo p. Thus there are at most R_X h assigned gaps of length h. Split at H=floor((X/R_X)^(1/3)), which tends uniformly to infinity; short gaps <=R_X H(H+1)/2, long gaps <=X/H. This gives M <= C X^(2/3) R_X^(1/3) for an absolute constant C. The simple physical gap bound for u>=u0 is M<=1+(1+o(1))X/G.

### Elementary improved physical gap bound (uniform on compact alpha ranges)

Set alpha=log u/log X. Suppose alpha lies in any fixed compact subinterval [alpha_-,alpha_+] of (0,1). Thus log G=(alpha+o(1))log X and G=o(X) uniformly. Fix small epsilon>0. We show all but o(X/G) gaps have h >= ((1-epsilon)/(1-alpha))G unless that cutoff lies below the minimum gap (in which case the assertion is automatic). When needed, fix an auxiliary small delta>0 and send it to zero after X.

Partition the normalized gap range h/G from the lower bound 1-o(1) up to T=(1-epsilon)/(1-alpha) into O_{epsilon,alpha_-,alpha_+}(1) bands [r_j,r_{j+1}] with uniform positive slack r_{j+1}<1+alpha r_j. To see this explicitly, choose small tau>0 depending on epsilon and alpha_+; start r_0=1-tau (below the physical minimum for large X), and repeatedly increase by a fixed small step d>0 less than epsilon/4, truncating at T. For r_j<=T one has 1-(1-alpha)r_j>=epsilon. Thus margin 1+alpha r_j-r_{j+1}>=epsilon-d. If T<r_0 the range is empty. T is uniformly bounded.

For a band define D=floor(r_j G)!; it divides every P_h(n_i) in the band, and is p-coprime because h<n_{i+1}<p. Write the normalized rational Q_i=c_i P_h(n_i)/c_{i+1}, which is congruent to 1 modulo p^e. For two gaps i,j in a common band their cross difference
c_i c_{j+1} P_{h_i}(n_i) - c_j c_{i+1} P_{h_j}(n_j)
is an integer divisible by D p^e. Its absolute value is <= 2 X^(2eta) X^(r_{j+1}G). But Stirling gives log D = (alpha r_j+o(1)) G log X, and e u=G log X. By the uniform strict band margin, the displayed absolute bound is less than D p^e for large X. Thus the difference vanishes exactly, so ALL normalized products Q_i in a band are one and the same rational Q, irrespective of their labels, even of sign.

We next bound the number of such gaps by elementary prime-factor counting. If every gap start lies below delta X, disjointness and the minimum length >=(1-o(1))G give at most (delta+o(1))X/G+1 gaps (the final one may cross delta X). Otherwise choose a gap in this band starting n>=delta X, with h between positive constants times G. Its binomial B=binom(n+h,h)=P_h(n)/h! satisfies
log B >= h log(n/h) = (1-alpha+o(1)) h log X.
By Legendre, each q-adic valuation contributes at most one unit per level: v_q(B)=sum_{k>=1}(floor((n+h)/q^k)-floor(n/q^k)-floor(h/q^k)), each summand 0 or 1. In particular q^{v_q(B)}<=n+h<=X and every prime contributes at most log X to log B.

Choose c0>0 sufficiently small depending on alpha_+, and Y=c0 h log h. Chebyshev's elementary bound pi(Y)<=C_1 Y/log Y shows that primes q<=Y contribute at most (1-alpha_+) h log X/4, for sufficiently small c0. Hence at least kappa h distinct primes q>Y divide B, for some fixed kappa>0. All divide the product P_h(n). Omitting those which divide the gap's end label (at most eta log X/log Y=O_{eta,alpha_-}(1)), we obtain a set L with |L|>=kappa h/2, all q>=c_2 G log G and v_q(Q)>0. This statement uses positive prime valuations, so it is true for negative rational Q as well.

For every other gap in this band, Q=c_start P/c_end. For q in L absent from P, v_q(c_start)>0, so at most O_{eta,alpha_-}(1) primes of L can be missing. Conversely each q dividing a gap product divides an integer of that gap; since successive assigned gaps are disjoint intervals of integers in [1,X], at most floor(X/q) gaps can contain that prime. If m is the band size, then double-counting gives
m (|L|-O_{eta,alpha_-}(1)) <= sum_{q in L} floor(X/q) <= |L| X/(c_2 G log G).
As |L| tends uniformly to infinity, m=O(X/(G log G))=o(X/G). This argument neither needs shifts coprime to each other nor a fixed number of ratios in a band, and uses no short-interval prime theorem.

Combining finitely many bands, the number of gaps below T G is O(delta X/G)+o(X/G). First choose delta arbitrarily small and then take X large; the bound is o(X/G) uniformly. Longer gaps consume their lengths within at most X, so
M <= 1+ (1-alpha)/(1-epsilon) X/G + o(X/G).
Let epsilon tend to zero after X. Equivalently, uniformly on any fixed compact alpha range, M<=1+(1-alpha+o(1)) X log X/(e u). This also holds when T is below minimum because the baseline long-gap estimate is at most X/(T G).

### Integrating the finite actual bank

Let L_X=log X. From the root cap the contribution of primes with u<=u0 is at most
C X L_X/u0 * V_X(u0) <= C A_X X L_X/(log u0)^2 = O(A_X X/L_X),
since log u0=a_X L_X+log L_X is uniformly comparable to L_X. Also every chosen prime has u<=U, since p^e divides n!+c bounded by X!+X^eta. The +1 in physical bounds contributes V_X(U)<=A_X U/(log U)^2=O(A_X X/L_X).

For u>u0, trim a fixed small delta>0 at the ends of the alpha interval [a_X,1]. On compact interior a_X+delta<=alpha<=1-delta, use the refined bound; elsewhere use baseline. Precisely, take a piecewise weight w(alpha)=1-alpha+o(1) on the interior, w=1+o(1) elsewhere, with errors uniform there. Abel partial summation on each piece for w(alpha)/u against dV_X(u), bounding V_X(u)<=A_X u/(log u)^2, gives the main term
(A_X X L_X/e) integral_{u0}^{U} [w(log u/L_X)/(u(log u)^2)] du
=(A_X X/e) integral_{a_X+o(1)}^{1+o(1)} w(alpha)/alpha^2 d alpha.
Indeed the endpoint contributions are O(A_X X/L_X), and the extra derivative of w (linear on interior, constant elsewhere) brings an additional 1/L_X, hence O(A_X X/L_X) too. The upward change of w at the upper trim endpoint is handled by treating pieces separately; no incorrect monotonicity claim across it. Bounds are uniform since a_X stays bounded away from zero. Trimmed lengths contribute O(delta A_X X), and delta can tend to zero after X. The remaining integral is
integral_{a_X}^1 (1-alpha)/alpha^2 d alpha
= 1/a_X-1+log a_X = 1/a_X-1-log(1/a_X).
Combining with the arbitrary assignment, whose multiplicities sum to |S_X|, proves (1).

## Scope

This proof improves the upper incidence per selected actual prime by comparing rational-normalized consecutive products and using many large prime factors of one binomial rather than grouping repeated shifts or relying on probabilistic residue assumptions. It extends the full coefficient to growing polynomially bounded menus with ratio count X^rho, rho<1. It gives a quantitative lower burden on any putative all-bad covering bank. It does not give an upper bound on the unrestricted actual bank or resolve the fixed-shift squarefree-infinitude case of #1102. The local theorem for e>=2 does not require c squarefree; that hypothesis only removes interior prime-power obstructions in the stated fixed-menu consequence.
