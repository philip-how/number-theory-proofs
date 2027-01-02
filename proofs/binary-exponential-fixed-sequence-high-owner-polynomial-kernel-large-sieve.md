# Binary exponential rows with a small second base: actual high-owner and polynomial kernel exclusions

2 January 2027. Direct extension of the independently checked smooth-predecessor large-sieve/cofactor-injection proof from one fixed literal shifted-power sequence to a broader two-exponential family. Its elementary normalization and bad-zero spacing survive without a fixed constant shift. No squarefree-infinitude claim.

Fix integers b>d≥1 and a>0,c≠0, with d<sqrt(b), and put u_n=a b^n+c d^n (positive for all sufficiently large n). Fix 0<δ<δ0=(1−β0)/(1+β0), β0=15/(32 sqrt(e)). For every fixed depth m≥2:
* The number of integer n∈[X,2X] with actual u_n=A p^m, p prime, A≤n^(1+δ), is O(X^(1−κ)) for some κ>0.
* For relative density one of integer AND prime exponents, the cofactor after removing the maximal integer m-th power from u_n exceeds n^(1+δ). In particular for m=2 its squarefree kernel exceeds that polynomial bound.

The named inputs are exactly those of the preceding theorem: Lichtman's quantitative smooth shifted-prime theorem (square case), the fixed-modulus version Jha–Nath–Tron Theorem 5.1 (general fixed depth), and the arithmetic large sieve. We only explain the changed elementary steps.

Choose fixed ε>0 so small that log d/log b+ε(1−log d/log b)<1/2, and cover dyadic exponent intervals by a fixed number of windows n∈[(1−ε)N,N] with N∼X (possible by a fixed geometric scale factor). On each window set F=a b^N and normalize by K_n=b^(N−n)=f_n w_n^m with f_n m-free:
    F+c d^n b^(N−n) = (f_n A)(w_n x)^m
for every actual chosen original factorization u_n=A x^m. These literal normalized rows are distinct for distinct n, since d/b<1 and c≠0. Their deviations from F have magnitude O(F^ρ) for some fixed ρ<1/2: the exponent of b is (N−n)+n log d/log b ≤ N[ε+(1−ε)log d/log b]. Thus for fixed A and n mod m (which fixes f_n), at most one normalized row is possible for sufficiently large N, since consecutive m-th power multiples of f_n A near F have gap ≫F^(1−1/m)≥sqrt(F). This is the same actual cofactor multiplicity bound as before, now even across the smaller macroscopic exponent window.

Choose parameters α>1, β>β0 with αβ<1 and δ<(α−1)/(α+1). Put Q=(log N)^α. Take the same smooth-predecessor palette primes q∈(Q,2Q], q−1 Q^β-smooth, and q≡1 mod m for the fixed depth theorem. Drop the finitely many primes dividing abcd. The common exponent modulus M=prod_(ell≤Q^β)ell^floor(log(2Q)/log ell) has log M=o(log N), and contains m. Both b^n and d^n modulo each q depend only on n mod M because b,d are q-units. Thus original u_n modulo q is fixed on each exponent class. Any actual prime p with cofactor A≤N^(1+δ) is enormous, hence p>2Q. The exact local residue restriction on A is a single zero class if u_n≡0 mod q, or a coset of the nonzero m-th powers of size (q−1)/m otherwise. All arithmetic large sieve weights are at least 1. As before, t≫Q/(log Q)^C palette primes and products of k≈(1+δ)log N/(2α loglog N) such primes below D_s≈sqrt(N^(1+δ)) supply denominator at least
    N^((1+δ)(α−1)/(2α)−o(1)).
Thus the count of possible A per exponent class, and by literal normalization the count of actual prime-root exponents therein, is ≤N^((1+δ)(α+1)/(2α)+o(1)). Sum over M=N^o(1) classes to obtain a power saving; finitely many windows give the stated dyad bound.

For arbitrary integer roots, discard exponents for which ≥3t/4 palette primes divide u_n. Any two such exponents n_1>n_2 share ≥t/2 distinct primes q. Because q∤abcd, subtraction of their zero congruences after suitable unit multiplication gives
    q | b^(n_1−n_2)−d^(n_1−n_2).
Explicitly a(b^(n_1) d^(n_2)−b^(n_2) d^(n_1))≡0 and divide by a(bd)^(n_2). The product of all shared q exceeds Q^(t/2), while the displayed positive difference is <b^(n_1−n_2). Thus bad-zero spacing ≫t log Q, count O(N/(log N)^(α−o(1))+1)=o(N/log N), valid also on prime exponents. On every remaining exponent class at least t/4 palette primes see u_n≠0, so ANY chosen integer root is automatically a unit there and the same residue/large-sieve count applies. Removing the maximal integer m-th power then gives the claimed density-one kernel lower bound.

The restricted second-base condition d<sqrt(b) is exactly what allows the common normalized width below the consecutive-square spacing. The argument does not claim arbitrary binary recurrences or full m-power-freeness, nor does it solve the original fixed-shift squarefree question.

For a specified fixed depth m the second-base hypothesis can be weakened to d<b^(1−1/m). Replace the strict normalized width bound ρ<1/2 by ρ<1−1/m both in the choice of ε and the row-spacing argument. The same proof works unchanged because consecutive m-th-power multiples have spacing at least of order F^(1−1/m). In particular any fixed b>d≥1 satisfies this relaxed condition for every sufficiently large fixed depth m. The d<sqrt(b) hypothesis remains the simultaneous sufficient condition for all fixed m, including squares.
