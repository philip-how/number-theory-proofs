# Fine-scale discriminants of central factorial-ratio fields

AI-assisted mathematical deduction, 30 December 2026. This complements the macro-scale [joint central factorial discriminant constants](joint-central-factorial-discriminant-constants.md) and the single-radical discriminant in §11 of [moving-cover central classification](moving-cofactor-central-cover-classification.md). The arithmetic input below is elementary (Legendre's formula, the usual Mertens and Chebyshev bounds, and tame ramification); the conclusion concerns actual central radical fields, not the squarefreeness of fixed shifted factorials.

## 1. Theorem: one adjacent ratio and a bank of disjoint adjacent blocks

Fix a positive integer s, integers m_i≥2, and κ>0. Let

    n=N_0<N_1<...<N_s=n+T,
    h_i=N_i−N_{i−1}≥κT,
    W_i=N_i!/N_{i−1}! (1≤i≤s).

All these are actual positive integer products of consecutive integers. We consider T=o(n), and write L=T log(n/T).

The estimates below hold in either of these two settings.

* **Uniform density-one:** for any fixed 0<δ<1, there is a set of all but o(N) integers n in [N,2N] on which the estimates hold uniformly for every integer 1≤T≤N^δ, and all block choices as above. The exceptional set is independent of the partition and of the algebraic data below.
* **Pointwise:** they hold for every sequence n,T with n^(1/4)=o(T), T=o(n). See the elementary determinant refinement in §3.

For each block the total logarithmic weight of its private primes p>T occurring with exact valuation one is

    sum_{p>T : v_p(W_i)=1} log p = (1+o(1)) h_i log(n/T).       (1)

Such primes divide exactly one integer in the entire span, so are private to the block. The total logarithmic weight, counted with valuations, of all p>T occurring more than once in the entire span is o(L).

Now let K=K_n be a varying number field of bounded absolute degree, containing the M-th roots of unity, M=lcm(m_i), and λ_i∈K^×. Assume

    log|disc K| + sum_i h(λ_i) = o(L),

where h(λ_i) denotes the absolute logarithmic Weil height, not the integer block length. Put A_i=λ_i W_i and

    E=K(A_1^(1/m_1),...,A_s^(1/m_s)).

For all sufficiently large rows (on the density-one set if appropriate), Kummer independence gives

    Gal(E/K)=G=product_i Z/m_i Z.

Write e_i for the standard coordinate generator. For any subgroup H of G, possibly moving with the row, let E_H=E^H, q=[G:H], and ord_H(e_i) the order of the image of e_i in G/H (1 for the identity). Then

    log|disc E_H|
      = [K:Q] q log(n/T) sum_i h_i (1−1/ord_H(e_i)) + o(L).    (2)

This is uniform over all H (there are finitely many). The coefficient is bounded below by a positive constant times L for every nontrivial quotient. In particular for a single block (even length one, in the density-one assertion), without needing roots of unity in K, the radical field K((λ(n+h)!/n!)^(1/m)) has degree m and logarithmic absolute discriminant

    [K:Q](m−1)h log(n/h)(1+o(1)).                             (3)

We use here the standard tame local discriminant formula, as in the preceding macro-scale note; no assumption on squarefree values of shifted factorials is made.

## 2. Small-prime mass, and uniform control of repeated large primes

Throughout this section n∈[N,2N] and T≤N^δ. For an interval of h_i integers in the whole span, Legendre's valuation count differs from h_i / p^k by at most one per power p^k≤3N. Hence

    sum_{p≤T} v_p(W_i) log p
      = h_i sum_{p≤T} log p/(p−1) + O(h_i+π(T)log(3N))
      = h_i log T + O(h_i+π(T)log(3N)).                       (4)

The negligible tail after the largest prime power is included in the error; the second equality uses the classical weighted Mertens estimate. When T≥loglog N, the error is o(h_i log N), uniformly, since h_i≥κT and π(T)≪T/log(2T). This suffices because log(n/T)≍_δ log N. For T smaller than loglog N, we need a density-one bound instead of the last pointwise floor error.

For a dyadic integer H=2^j with H≤T<2H, bound the total small-prime mass of every block by that of the prefix product over n+1,...,n+2H at primes p≤2H. Its expectation over uniform integer n∈[N,2N] is

    O(H log(2H) + H π(2H) log(3N)/N).

Indeed for each j and each prime power p^k≤3N the fraction of n with p^k|n+j is at most 1/p^k+O(1/N); sum the main and error terms. For H≤loglog N, Markov's inequality with threshold ε_N H log N, ε_N=(log N)^(−1/2), and a sum over these dyadic H gives an exceptional proportion tending to zero (the sum of log(2H) over these H is O((logloglog N)^2)). Thus the small-prime mass for all those tiny T is o(T log N) uniformly outside o(N) rows. Also h_i log T=o(h_i log N). This proves the asymptotic version of (4) with error o(h_i log(n/T)) for every T in the claimed density-one range.

We next control repeat mass uniformly, using a different dyadic upper bound. If p>T, at most one integer of the span is divisible by p. For H≤T<2H the repeat mass is therefore bounded by

    B_H(n) = sum_{1≤j≤2H} sum_{p>H} v_p(n+j) 1_{v_p(n+j)≥2} log p.

Since e 1_{e≥2}≤2 sum_{k≥2}1_{e≥k} for nonnegative integers e,

    E B_H ≪ H sum_{p>H} sum_{k≥2} log p/p^k
        + (H/N) sum_{k≥2, p^k≤3N} log p
        ≪ 1 + H log(3N)/sqrt(N).

Here the first bound follows from Chebyshev's estimate θ(x)≪x by partial summation, giving sum_{p>H} log p/p²≪1/H (with H=1 harmless); the second uses the prime-power cutoff. Markov with threshold ε_N H log N shows that the failure probability for H is

    O(1/(ε_N H log N)+1/(ε_N sqrt N)).

Summing over all dyadic H≤N^δ yields o(1), since sum 1/H≤2 and there are O(log N) dyads. Thus for a single density-one set, simultaneously for all T, B_H=o(T log N)=o(L); the entire span and every subblock share this bound.

Finally log W_i=h_i log n+O(h_i T/n). Subtract the small-prime mass (4), then subtract the repeated large-prime mass o(L)=o(h_i log(n/T)) using h_i≥κT. What remains is precisely the weight in (1). The argument used only the full prefix and deterministic per-block floor bounds, so there is no union over choices of partitions or shifted starting positions.

## 3. Pointwise estimate by divisor switching

For T=o(n) with T≫n^(1/3) (meaning T/n^(1/3)→∞), (4) holds with error O(T)=o(L). If p>T and p² divides an integer in (n,n+T], put that integer equal to p²r. Then r≤(n+T)/T². For fixed integer r, p lies in the interval

    sqrt(n/r) < p ≤ sqrt((n+T)/r),

of length at most T/(2 sqrt(nr)). Counting integer p, not just primes, and summing over r gives

    O(n/T²+1)=o(T)

possible pairs. Each contributes at most log(n+T) to the repeated valuation mass of the span, since p>T divides at most one term. When T≤sqrt(2n), log(n/T)≍log n, hence the repeat mass is o(L). When T>sqrt(2n), no such pair exists for large n because p²>2n>n+T. This proves (1) and the repeat bound pointwise in the stated range.

**Elementary determinant refinement to T≫n^(1/4).** In fact, in the same interval problem just considered, the number of integer pairs p>T, q≥1 with n<p²q≤n+T is

    O((n/T)^(1/3) + n^(1/8) T^(3/8) + log n) = o(T)          (6)

whenever T/n^(1/4)→∞ and T≤sqrt(2n). This estimate does not need primality. To prove it split p into dyads [P,2P), P≥T, P≤sqrt(n+T) (the last partial dyad is harmless). For a fixed p there is at most one integer q, since T/p²<1 for large T. Write f(x)=n/x². The points have q=f(p)+ε with 0<ε≤T/P², and f''(x) is bounded above and below by positive constant multiples of n/P⁴ on the dyad.

Partition the dyad into intervals of length at most L_0=c(P⁴/n)^(1/3), with a fixed sufficiently small constant c>0. Under the threshold T/n^(1/4)→∞ we have L_0→∞ uniformly, and L_0<P. For any three such integer points the absolute determinant of the three rows (1,p,q) is

    O(n L_0³/P⁴ + T L_0/P²) < 1.

The derivative bound (subtract the tangent at one endpoint) gives the first term; replacing the last coordinate by its error gives the second. The first is arbitrarily small by choosing c, and the second is O((T/n)^(1/3))=o(1) since P≥T. Thus the integer determinant vanishes and all points in each interval are collinear.

If an interval contains A≥3 collinear points choose the first, median and last, in increasing integer p. Their two consecutive gaps are each ≫A. The chord gap of f at the middle point is ≥c' (n/P⁴) times the product of these gaps by the lower bound on f'' (compare with a quadratic of that second derivative). Collinearity of the actual points means this gap is O(T/P²). Hence A≪1+sqrt(T) P/sqrt(n), also valid for A≤2. The dyad has O(P/L_0) intervals, so its integer-point count is

    O((n/P)^(1/3) + sqrt(T) n^(−1/6) P^(2/3)).

Independently, switching to q as above bounds the dyad count by O(n/P²+1): the possible q are ≤(n+T)/P², and for each q the interval for p intersected with this dyad has length O(TP/n)=O(1) since T≤P≤sqrt(n+T). Sum the first determinant term geometrically from P≥T to get O((n/T)^(1/3)). For the second take its minimum with the divisor-switch bound (use min(a+b,c)≤a+min(b,c)). The two variable terms balance at P_0=n^(7/16) T^(−3/16); sum the increasing term below P_0 and the decreasing term above it to get O(n^(1/8) T^(3/8)+log n), whether or not P_0 lies in the actual dyadic range. This proves (6). Both power terms are o(T) under T/n^(1/4)→∞. As before each repeated prime p>T has total valuation log weight at most log(n+T), and T≤sqrt(2n) gives log(n/T)≍log n. If T>sqrt(2n) no repeats are possible. The deterministic small-prime bound (4) has error O(T) for the new threshold just as for n^(1/3). This establishes the pointwise version of §1 at n^(1/4)=o(T), and so also the full central subfield and two-scale consequences below. The determinant argument is only an elementary large-square interval bound; we make no claim that this is the best exponent obtainable by the theory of squarefree numbers in short intervals.

## 4. Radical fields and discriminant subfields

Let d=[K:Q]. Call a rational prime p good if p>M, it is unramified in K, and each λ_i is a unit at every place of K above p. The total log weight of the nongood primes p>M is at most log|disc K|+2d sum_i h(λ_i)=o(L), using the standard numerator/denominator ideal norm height bound. For each block choose a good private exact-one prime, possible by (1). At a prime of K above it, valuations of A_j are 1 for j=i and 0 for all other j. In a relation

    product_i A_i^(M r_i/m_i) ∈ K^{×M}

this forces m_i|r_i. Thus the Kummer subgroup generated by A_i^{M/m_i} modulo M-th powers has size product m_i, and the stated product Galois group follows since K contains μ_M.

At a good private exact-one prime, pass to a finite unramified extension of the completion of K containing roots of the unit factors. The Kummer radicals there involve a single m_i-th root of a uniformizer; tame inertia is the cyclic subgroup generated by e_i in G. Its image in G/H has order ord_H(e_i). For a Galois extension of degree q over K, the relative discriminant exponent at each prime of K with tame inertia order e is q(1−1/e), by the tame different and the identity |G/H|=Σ ef over its completions. Summing over primes of K above good rational p gives the absolute log discriminant contribution d q(1−1/e)log p because p is unramified in K.

Every good prime p≤T has total log weight O(T)=o(L); the repeat primes p>T have total log weight o(L). Good primes dividing none of the W_i are unramified. Nongood p>M give a bounded tame exponent (relative ramification index divides |G|, whose prime factors divide M, so p>M is tame). For the finitely many p≤M the relative discriminant contribution is uniformly O(1) in bounded degrees: at each step in the tower of Kummer adjunctions scale the local radicand by a suitable m_i-th power of a uniformizer until its valuation is in [0,m_i−1]. The monic binomial discriminant then has valuation at most m_i v(m_i)+(m_i−1)^2, and the actual local field discriminants divide the corresponding polynomial discriminant (also for split factors, since cross-resultants are integral). The tower bounds the full field and therefore each quotient. The base field term q log|disc K| is o(L).

These errors and (1) give (2). Nontriviality of the quotient implies at least one e_i has order≥2, and h_i≥κT gives positivity. For the single radical with no roots-of-unity assumption, the private prime gives degree m by Eisenstein at valuation one; at good primes the same unramified unit/root-of-unity extension gives tame inertia m at valuation one (the relative different formula gives m−1 after summing over completions). The other contributions have the same bounds, yielding (3).

## 5. Two-scale central fields of a cluster of nearby factorials

Add to the adjacent block radicals of §1 a base radical (λ_0 n!)^(1/m_0), where m_0≥2 is fixed; include m_0 in M and assume h(λ_0)=o(L) as well. Its Kummer class is independent of the others. To see this, first choose a good prime in (3n/4,n]. Its log weight is asymptotic to n/4 by the prime number theorem, whereas the bad weight is o(L)=o(n). Such a prime has valuation one in n!, and none of its multiples is in (n,n+T] for T=o(n). Hence the base coordinate of any relation vanishes modulo m_0, and the private block primes then eliminate the other coordinates as above. The full group is G'=Z/m_0 Z × G with base coordinate e_0.

Let H be any subgroup of G', q=[G':H], and d_0=ord_{G'/H}(e_0). If d_0=1, the quotient factors through the adjacent block group and (2) is its exact fine-scale leading asymptotic. If d_0>1, put

    C_d0 = sum_{j≥1} (d_0−gcd(d_0,j))/(j(j+1)).

Then the exact macro-scale leading term is

    log|disc E^H| = [K:Q] q (C_d0/d_0) n + o(n).              (5)

Indeed the total log weight of all prime divisors of the W_i is O(L+T)=o(n) by (1) and the repeat and small-prime bounds. Away from this weight and the bad support, only the base factorial may ramify, and the inertia image has order d_0/gcd(d_0,v_p(n!)). Sum the tame formula using fixed Legendre valuation bands (n/(j+1),n/j] and PNT, followed by Chebyshev control of the small-prime tail, exactly as in the macro-scale note. This yields (5).

For a cluster of same-degree factorial radicals at n=N_0,...,N_s, the change of Kummer generators from individual shifted twists to the base and ratios is triangular: divide consecutive factorial radicands to form λ_i W_i. The small-height assumptions on both descriptions are equivalent up to constants. The common diagonal inertia in the original coordinates becomes precisely e_0, so quotients killing it have the finer scale L, while quotients retaining it have scale n with explicit constant (5). This resolves the zero-macro-constant sector for comparable adjacent blocks within one cluster. It does not cover arbitrarily incommensurate fine scales or resolve Erdős #1102.


## 6. Stronger pointwise threshold using Pandey's large-square estimate

The elementary pointwise exponent in §3 is not intended to compete with the modern theory of squarefree numbers in short intervals. We can import the stronger named analytic bound directly, without re-proving or claiming a new result on short squarefree intervals.

Mayank Pandey, [Squarefree numbers in short intervals, arXiv:2401.13981v2](https://arxiv.org/html/2401.13981v2), §2.1, equation (5) and its proof from Propositions 2.1–2.2, gives the following large-square estimate. For some sufficiently small fixed η>0, H≍X^(1/5−η), U=X^(2η), and every dyadic D between H/U and 2sqrt(X), the number of integers d∈[D,2D] with d²q∈[X,X+H] for some integer q is O(H/U), uniformly. In the proof the parameter is G=X/H^5≍X^(5η) (the displayed exponent η/5 in the proof is a typographical slip); G remains a fixed power of U, as required. To see the uniformity, Proposition 2.2 covers Δ=D/H up to X^(1/100); the first two inequalities of Proposition 2.1 cover Δ below and above sqrt(H) respectively after separating by a sufficiently large fixed power of U; the central window uses its third estimate with η sufficiently small, absorbing the fixed powers of G,U into the power saving. This is the bound explicitly obtained as equation (5) of the paper, not a deduction merely from the existence of a squarefree number.

Consequently the number of integer pairs d>H with d²q∈[X,X+H] is O(H X^(−2η)log X)=o(H): d occurs in O(log X) dyads and q is unique for each such d. The same holds for d≥cH for a fixed positive constant c, since this is still above H/U for large X.

For every n^(1/5−η)≤T=o(n), cover (n,n+T] by O(1+T/H) intervals of length H≈n^(1/5−η), padding the final interval if necessary. Their left endpoints X are all comparable to n, so the estimate applies uniformly; a prime p>T is among the counted d≥cH. Summing yields O(T n^(−2η)log n)=o(T) large repeated pairs. Their log weight with valuations is therefore o(T log(n/T)) just as in §3: if T≤sqrt(2n), log(n/T)≍log n, while if T>sqrt(2n) no repeats p>T are possible. The deterministic small-prime bound (4) has error O(T) throughout this new range. Thus all pointwise conclusions of §§1–5, including the full mixed radical quotient constants and the two-scale nearby-factorial constants, hold already for

    n^(1/5−η) ≤ T=o(n)

with the additional named input of Pandey's estimate.

For reference, Pandey subsequently gave [an explicit and Lean-formalized short-interval result](https://arxiv.org/abs/2608.06682) (2026). We use only the qualitative parameter in the cited 2024 proof here, neither its explicit later constants nor a local replay of that formalization. No fixed-shift squarefree recurrence follows from the field-discriminant application.
