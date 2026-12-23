# Prime Pell-coordinate support bounds for actual factorial square owners

*AI-assisted partial result, 23 December 2026. No priority claim.* We bound explicit arithmetic subclasses of the actual exterior square-owner support. The prime-family counts are independent of the shift. Their density consequences hold separately for each fixed nonzero squarefree shift (not uniformly for growing shifts), apply to singleton owners as well as shared owners, and do not supply a bound for the unrestricted support. In particular this does not settle Erdős #1102.

The Pell-coordinate index classifications used below were already proved in [Prime coordinates in neighboring Pell kernels](factorial-prime-coordinate-pell-neighbors.md). Our additions are a prime-alphabet cardinality bound independent of the largest alphabet prime, and a global **critical support** bound from the doubling structure, rather than a bound in a fixed polynomial-sized prime band. We use the actual-support density theorem of [Actual exterior square-owner support](factorial-actual-square-owner-support-density.md). The use of Pell equations to count smooth neighboring numbers is classical (see D. H. Lehmer, [On a problem of Størmer](https://doi.org/10.1215/ijm/1256067456), Illinois J. Math. 8 (1964), 57–79); the elementary arguments here specialize to a prime rational coordinate.

All logarithms are natural. Write sf(M) for the positive squarefree part of a positive integer M. For a fixed c as above, let W_c be the set of primes p for which there is a physical row 1≤n<p satisfying n!+c≠0 and p²|n!+c. For any subfamily B of primes define W_{c,B}(Y)=#(W_c∩B∩[2,Y]) and L_B=limsup_{Y→∞} W_{c,B}(Y)(loglog Y)²/log Y. The linked actual-support theorem, whose proof is unchanged when restricted to any fixed subfamily B, bounds the upper natural density of rows having a square owner in B by min(1,0.77234 L_B). The simple coefficient-one version also suffices here. Thus L_B=0 clears these owners on density-one rows; it says nothing about owners outside B.

## 1. A bound depending on the alphabet cardinality alone

Let S be any finite set of primes, of cardinality s. Then

    #{p prime: all prime divisors of p²−1 lie in S} ≤ (s+1) 2^s,
    #{p prime: all prime divisors of p²+1 lie in S} ≤ 2^s+s.

There is no restriction on the largest prime in S.

For the first assertion write p²−D y²=1, with D=sf(p²−1)>1 and positive y. The squarefree D uses only primes in S, so there are at most 2^s possible D. For each D choose the positive fundamental norm-one Pell unit ε=x_1+y_1√D. All positive solutions are x_j+y_j√D=ε^j, j≥1. If j=dv with odd v>1, then x_j=T_v(x_d), where T_v is the integer Chebyshev polynomial, odd for odd v. Thus x_d|x_j, but 1<x_d<x_j; if x_j is prime this is impossible. Hence a prime coordinate has index j=2^k. Doubling gives

    x_{2j}=2x_j²−1,   y_{2j}=2x_j y_j,
    y_{2^k}=2^k y_1 ∏_{i=0}^{k−1} x_{2^i}.

The x_{2^i} for i≥0 are pairwise coprime: modulo any earlier x_{2^i}, the next coordinate is −1 and every subsequent one is 1. They are all >1. Consequently if every prime factor of y_{2^k} belongs to S, then k≤s. There are at most s+1 allowable indices per D, proving the first bound.

For the second assertion write p²−D y²=−1 with squarefree D>1 supported on S. If the negative Pell equation is solvable, all its positive solutions are the odd powers of its least positive integral unit of norm −1, ε=x_1+y_1√D. If x_1>1, expansion of an odd power shows x_1|x_j, and strict growth of positive coordinates excludes every odd j>1 when x_j is prime. Thus there is at most one prime coordinate per such D. The sole case x_1=1 is D=2, y_1=1. A prime coordinate then has index j an odd prime: an odd composite index has an odd proper divisor d>1 and x_d|x_j, 1<x_d<x_j. At this exceptional kernel the y_j are the Pell sequence U_j with U_0=0, U_1=1 and U_{j+1}=2U_j+U_{j−1}. Consecutive terms are coprime; the addition identity U_{m+n}=U_m U_{n+1}+U_{m−1}U_n, m≥1, gives gcd(U_m,U_{m+n})=gcd(U_m,U_n), hence gcd(U_m,U_n)=U_{gcd(m,n)}. Distinct prime indices therefore have pairwise coprime y_j>1. If all their factors belong to S, there are at most s such indices. Including these in addition to the at most 2^s other kernels proves the second bound (unused kernels only make the estimate weaker).

For a fixed prime subfamily B, suppose that for every sufficiently large Y all its members p≤Y have either p²−1 or p²+1 supported on a common alphabet S_Y. The reported bound holds for B whenever s_Y=|S_Y| obeys

    s_Y ≤ log_2(log Y) − (3+δ)log_2(loglog Y)

with fixed δ>0: indeed W_{c,B}(Y)≤(s_Y+2)2^{s_Y}+s_Y=o(log Y/(loglog Y)²). The same conclusion holds, more simply, if s_Y≤(1/log2−δ)loglog Y. This condition on a fixed family is essential; merely choosing a sparse new alphabet for a different set of primes at each Y does not define the required support.

For example, a fixed prime family with P^+(p²−1) or P^+(p²+1) at most

    (loglog p)(logloglog p)/log 2

for all sufficiently large p is cleared on density-one rows. Here P^+ denotes the largest prime factor. To include the endpoint coefficient 1/log2, let U=loglog Y and V=log U, y=UV/log2; the displayed cutoff increases eventually with p. Use S_Y={q prime:q≤y}, with any fixed exceptional small primes omitted from B (or included separately). The prime number theorem with its standard second-term expansion π(y)=y/log y+y/(log y)²+o(y/(log y)²) gives

    s_Y log2 = U [1 − (log V−loglog 2−1+o(1))/V + O((log V)²/V²)].

Thus U−s_Y log2≫ U log V/V, which is ≫log U. In particular 2^{s_Y}(s_Y+2)=o(e^U/U²), giving the asserted critical-support bound. The endpoint use of the second-order PNT is classical.

## 2. A critical bound for parity kernels, without bounding the square part

Fix a≥0 and K>0, and let B_- consist of primes p (sufficiently large that the following logarithms are well-defined) with

    D=sf(p²−1) ≤ K log p/(loglog p)^a.

Put T=log Y. Then the unrestricted prime count itself satisfies

    # (B_- ∩ [2,Y]) ≤ (12K/π²+o(1)) T/(log T)^a.       (2.1)

The o(1) is as Y→∞ with a and K fixed. In particular at a=2 we have L_{B_-}≤12K/π², and the **lower natural density of rows with no square owner from B_-** is at least max(0,1−0.77234·12K/π²). For a>2 it is one. This conclusion also holds if a=2 and K is replaced by any positive function tending to zero, by containment in the fixed-K families for every K>0. No restriction on P^+(p²−1) is needed.

Proof: for each fixed D>1 the prime coordinates are among the doubling indices of §1. The logarithms of successive doubling coordinates satisfy

    log x_{2j} = 2log x_j+log(2−x_j^(−2)) > 2log x_j.

Hence if all eligible primes p≤Y with this D are listed in decreasing order, the element with index i=0,1,... has log p≤T/2^i (even allowing arbitrary intervening ineligible doubling indices). The function g(t)=t/(log t)^a is increasing for t>e^a; omit the fixed finite set of smaller primes. If the i-th eligible prime exists, then

    D≤K g(T/2^i),    T/2^i≥t_0,

where t_0>max(e^a,e) is fixed. Each D contributes at most one coordinate at each index i. The number of squarefree positive integers ≤Z is (6/π²+o(1))Z as Z→∞, by the elementary Möbius squarefree count. Thus for each fixed i, the eligible D count divided by T/(log T)^a is at most (6K/π²+o(1))2^(−i).

Uniform summation is justified as follows. For i≤(log_2 T)/2 we have log(T/2^i)≥(log T)/2, so the number of D is at most K 2^a 2^(−i) T/(log T)^a. This is a summable geometric majorant after normalization. For larger i with T/2^i≥t_0, g(T/2^i)≤T/2^i because t_0>e and a≥0; summing the trivial D bound gives O_K(√T)=o(T/(log T)^a). Taking any fixed cutoff in the first range, then letting it grow, establishes (2.1) by ∑_{i≥0}2^(−i)=2.

The prior repo note already gives one prime per kernel for some subclasses, including sf(p+1)≠2. The summation here covers all positive Pell kernels and all prime heights at once, including nonfundamental singleton coordinates.

## 3. The negative parity kernel has a smaller critical logarithmic exponent

Fix a≥0, K>0. Let B_+ consist of primes p with

    D=sf(p²+1)>2,    D≤K log p/(loglog p)^a.

Let B_LR=(1/√2)∏_{q≡3 mod4}(1−q^(−2))^(−1/2), the Landau–Ramanujan constant. Then

    #(B_+∩[2,Y]) ≤ (2B_LR K/π²+o(1)) T/(log T)^(a+1/2).       (3.1)

Consequently a=3/2 already gives L_{B_+}≤2B_LR K/π², a>3/2 clears this family on density-one rows, and at the critical exponent a=3/2 the little-o version in K gives the same density-one conclusion. At fixed K the lower natural density of rows with no owner in B_+ is at least max(0,1−0.77234·2B_LR K/π²). The bound explicitly excludes the negative Pell kernel 2 when only the parity core is restricted; the alphabet argument in §1 does not require that exclusion.

Indeed, outside p=2, p²+1≡2 mod8, so D is even. Each odd prime divisor q of D satisfies p²≡−1 mod q and thus q≡1 mod4. By the classical sum-of-two-squares criterion D is a sum of two squares. Also D>2 gives at most one prime coordinate globally by the negative Pell classification (§1). Therefore with Z=K T/(log T)^a, the number of allowable p≤Y, apart from a fixed finite set, is at most the number of even squarefree sums of two squares ≤Z. To obtain the sharper squarefree constant, let b(m) be the indicator of sums of two squares and A(m) the indicator of odd squarefree integers supported on primes 1 mod4. The eligible even squarefree D are exactly twice those counted by A (this is only a necessary condition for integral negative Pell solvability, which suffices for an upper bound). By the Euler products, for real s>1,

    Σ A(m)m^(−s) / Σ b(m)m^(−s)
      = (1−2^(−s)) ∏_{q odd prime}(1−q^(−2s))
      = 1/[(1+2^(−s)) ζ(2s)].

Define h(d)=Σ_{2^l m²=d} (−1)^l μ(m), the sum over l≥0 and m≥1. Absolute convergence gives A=h*b (Dirichlet convolution) and Σ_d |h(d)|/d^(3/4)<∞. In particular the identity above shows Σ h(d)/d=1/[(1+1/2)ζ(2)]=4/π².

The Landau–Ramanujan theorem states Σ_{m≤X}b(m)∼B_LR X/√log X. See Landau's classical formula as recorded and referenced in Balog and Wooley, [Sums of two squares in short intervals](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/7C093B8E6F356E6E426FCA77FD737F1F/S0008414X00019003a.pdf/sums_of_two_squares_in_short_intervals.pdf), §1, equation (1.1). Therefore

    Σ_{m≤X} A(m) = Σ_{d≤X} h(d) Σ_{m≤X/d} b(m)
       ∼ (4B_LR/π²) X/√log X.

For completeness, for d≤√X the summand is bounded in absolute value by a constant times |h(d)|X/(d√log X); after normalization, dominated convergence applies using the Landau asymptotic for each fixed d. For d>√X the trivial bound on the inner count gives absolute contribution ≤X Σ_{d>√X}|h(d)|/d = O(X^(7/8)), by the absolute convergence at 3/4, negligible after normalization. This proves the claimed asymptotic directly.

Taking X=Z/2 gives the count of eligible D as (2B_LR/π²+o(1)) Z/√log Z. Since log Z∼log T for fixed a,K, this proves (3.1).

## 4. Explicit high-prime owner consequences

Fix any β>0. On a density-one set of rows, there is no actual square owner p≥exp(n^β) with sf(p²−1)≤a(n)n^β/(log n)^2, where a(n) is any fixed function tending to zero. The negative-neighbor analogue for sf(p²+1)>2 holds with a(n)n^β/(log n)^(3/2). Indeed t/(log t)^b increases eventually for b=2 or b=3/2. For every K>0 the respective conditions imply membership in the fixed family B_- or B_+ of that exponent and constant K once n is sufficiently large (the factor β^b is fixed). The upper density of offending rows is bounded by the corresponding constant times K, by §§2–3, and K→0 proves the claim.

Similarly for every fixed δ>0 the high owner range p≥exp(δ n log n) is cleared on density-one rows for sf(p²−1)≤a(n)n/log n and for 2<sf(p²+1)≤a(n)n/√log n, with a(n)→0. Apply the same monotonic comparison at t=δ n log n; the corresponding functions t/(log t)^b are asymptotic to δ n/(log n)^(b−1). These statements improve the small-core cutoff in this particular high-prime range, without making a new general claim about the prime height of actual owners.

The exceptional D=2 corresponds to prime Pell coordinates from odd prime indices, and cannot be included on the basis of parity-kernel size alone by this proof. The unrestricted prime families with larger neighboring parity kernels are likewise uncontrolled. The applications concern the existence of actual exterior prime-square owners in the specified arithmetic families only; no implication of fixed-shift squarefree infinitude follows without a comparable estimate for the complementary owner families.
