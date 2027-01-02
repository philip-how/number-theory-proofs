# Quadratic-large-sieve squarefree-kernel lower bounds for arbitrary nondegenerate integer binary recurrences

2 January 2027. Companion to the independently checked quadratic-large-sieve theorem for fixed shifted powers and integer-base binary exponentials. Its algebraic multiplicity and residue arguments extend to all ordinary nondegenerate integer-coefficient binary recurrences with distinct nonzero roots, including complex conjugate roots. This broadens the actual polynomial kernel conclusion beyond rational bases. It is not a squarefree-infinitude theorem.

## Statement

Let (u_n) be an integer sequence satisfying a fixed recurrence
    u_(n+2)=B u_(n+1)+C u_n,    B,C∈Z,
whose two roots α,β of t²−Bt−C are distinct and nonzero, and whose Binet form
    u_n=A α^n+D β^n
has A,D nonzero and α/β not a root of unity. (All four numbers lie in a fixed field K0=Q(α,β) of degree at most two.) The terms are integer by hypothesis, and at most one index has u_n=0 because the ratio is nontorsion. Let T_n=sf(|u_n|) for nonzero terms, i.e. the cofactor after removing the maximal square. Put β0=15/(32 sqrt(e)).

For every fixed 0<γ<1/β0=32 sqrt(e)/15≈3.517, one has
    T_n>n^γ
for relative density one of both integer and prime exponents. The exceptional count on [X,2X] is O(X^(1−κ)+X/(log X)^(α_s−o(1))) for some κ>0 and α_s>1; the stronger superpolylog zero-order-gap estimate also applies.

Moreover the number of n∈[X,2X] with actual |u_n|=H p², p prime and H≤n^γ, is O(X^(1−κ)). The same statements hold at every fixed even power depth, since its maximal-power-free cofactor contains the squarefree kernel. These conclusions include Fibonacci and Lucas sequences, general real or complex-conjugate algebraic roots, arbitrary nonzero signs of the terms, and the prior rational-base cases. No assertion on squarefree infinitude is made.

## 1. Uniform S-unit multiplicity for a fixed squarefree cofactor

Fix positive squarefree T. Split n=2k+s, s∈{0,1}, and signs σ∈{+1,−1} of u_n. Write σu_n=T x², x>0 integer. Choose ξ=(σ T A α^s)^(1/2) in the field K=K0(ξ), of degree at most four, and put
    U_−=T x−ξ α^k,    U_+=T x+ξ α^k.
Their product is
    T² x²−σ T A α^n=σ T D β^n ≠0,
and their difference 2 ξ α^k is nonzero. Fix a finite set of rational primes P0 containing 2 and all primes beneath nonunit valuations of the fixed nonzero algebraic numbers α,β,A,D in K0. Let S be the archimedean places of K and the places over P0 and primes dividing T. Its size is O(1+ω(T)) uniformly in T since the field degree is bounded. Outside S all the fixed numbers and T are units, and ξ is a unit by ξ²=σ T A α^s. Thus U_± are integral outside S; their product is an S-unit, so each itself is an S-unit. Their difference is also an S-unit. (This handles denominators of Binet coefficients without requiring they be algebraic integers.)

The nondegenerate two-variable equation
    U_+/(U_+−U_−) − U_−/(U_+−U_−) = 1
therefore has at most exp(O(1+ω(T))) possible solution pairs by the uniform Evertse–Schlickewei–Schmidt theorem for a subgroup of finite rank (Annals of Mathematics 155 (2002), Theorem 1.1, https://annals.math.princeton.edu/2002/155-3/p04 ). The subgroup is the square of the S-unit group, rank O(1+|S|), and the nonzero summands summing to 1 exclude vanishing subsums. Each solution determines x/α^k exactly, since the fixed nonzero numbers T,ξ and the two root factors are known. Substituting in the original equation then determines
    T (x/α^k)²−σ A α^s = σ D β^s (β/α)^(2k).
The right side is nonzero and (β/α)^(2k) is injective in integer k, by the nontorsion ratio hypothesis. Thus each solution supplies at most one exponent. Summing over the four sign/residue options, there are exp(O(1+ω(T))) possible n for every fixed T, independently of its squarefree status; in particular for T≤X^γ this is X^o(1) uniformly by the standard maximal-order estimate for ω(T). This is the same actual-cofactor multiplicity mechanism as the checked rational-base proof, with fixed bounded-degree extension and fixed denominator support.

## 2. Smooth-predecessor residue palettes in split primes

Choose α_s,β_s so max(1,γ)<α_s<1/β0, β0<β_s<1/α_s, and Q=(log X)^α_s. Use the fixed-modulus smooth-shifted-prime theorem of Jha–Nath–Tron, Theorem 5.1, explicit primary indexed statement at https://www.impan.pl/shop/en/publication/transaction/download/product/116623#page=12 : for any fixed positive integer a, β_s>β0, there are t≫Q/(log Q)^C primes q∈(Q,2Q] with a|q−1 and P^+(q−1)≤Q^β_s. Take a equal to the absolute discriminant of K0 if K0 is quadratic, or a=1 if K0=Q. Quadratic reciprocity guarantees such primes split in K0 (ramified primes are absent for large Q). Discard P0 and any fixed exceptional primes. For each q choose one prime above q, reducing α,β,A,D to units in its residue field F_q. The reduction of the Binet expression equals actual u_n modulo q because u_n is integer. In particular u_n mod q is frozen by the exponent class modulo the even common M constructed from all prime powers supported on primes ≤Q^β_s up to 2Q. As previously log M=O(Q^β_s)=o(log X).

Define zero-rich classes as before. If two exponents n_1>n_2 are zero at a shared q, cancellation of the reduced Binet equations gives (α/β)^(n_1−n_2)=1 at the chosen prime above q. Thus q divides the nonzero rational integer Norm_(K0/Q)(α^(n_1−n_2)−β^(n_1−n_2)); in the rational case the norm is the same integer. Its magnitude is at most exp(C_0 (n_1−n_2)) for a fixed C_0 because the roots are integral (the recurrence has integer coefficients) and all conjugates have fixed bounded magnitudes. Therefore zero-rich exponents sharing ≫t distinct primes have gap ≫t log Q, so number O(X/(log X)^(α_s−o(1)))=o(X/log X). The stronger checked reciprocal-divisor-tail spacing argument also applies verbatim: for each fixed multiplicative order j of the reduced ratio α/β, q≡1 mod j and q divides the same fixed norm at j, bounding small orders by O(j/log Q) primes. All shared orders divide the gap, and the earlier Rankin reciprocal divisor sum then gives the superpolylogarithmic spacing. No equidistribution of algebraic-root orders is assumed.

On a good exponent class retain ≥t/4 nonzero palette primes. For actual T_n x²=σ u_n, split σ signs. At each retained q, T_n,x units and Legendre sign (T_n/q)=(σ u_n/q) is fixed. The quadratic large sieve on positive odd squarefree T_n (split T_n=a or2a and absorb (2/q) into the signs), using products of k≈(γ/α_s)log X/log log X retained q at level D_s≈X^γ, gives O(X^(γ/α_s+η)) candidate squarefree T per good class for arbitrarily small fixed η. This is exactly the previous independently checked HB sieve, with no change in its character or conductor restrictions. The multiplicity lemma in §1 supplies X^o(1) actual indices per T; summing over M=X^o(1) classes gives a power-saving count since γ<α_s. Combine with zero-rich exceptions to establish the density-one assertion. Sign splitting is a factor of at most two.

## 3. Prime-squareowner power saving and exponential growth

To avoid bad-zero exceptions for a prime-root relation |u_n|=H p² with H≤n^γ, we need p>2Q for sufficiently large n. In fact every nondegenerate integer binary recurrence in our hypotheses has |u_n|≥exp(c0 n) eventually for some c0>0. Let R=max(|α|,|β|)>1: if both roots had modulus ≤1, their algebraic-integral conjugates are among the roots (or the roots are rational integers), and Kronecker's theorem would make every nonzero root a root of unity, contradicting the nontorsion ratio. If the dominant modulus is strictly larger, exponential growth follows by one term dominating. If the moduli are equal, write
    |u_n|=|D| R^n |1+(A/D)(α/β)^n|.
The nontorsion ratio makes the inner number nonzero except possibly one n. Standard Baker–Wüstholz/Matveev complex linear forms in logarithms for fixed algebraic numbers give a lower bound n^(−C_1) for its nonzero absolute value. Explicitly if the inner number is small, choose a branch of log of (α/β)^n divided by −D/A close to zero; this is a nonzero linear form in fixed logarithms of α/β, −D/A and −1 with integer coefficients O(n), the last accounting for multiples of 2πi, so the standard fixed-number logarithmic bound applies. If it is not small the bound is automatic. This is a named classical input only for the prime-root claim on equal-modulus recurrences. Thus |u_n| grows exponentially even there, and p>2Q follows from H polynomial.

Every palette zero then divides the original H (since p is a unit), so there are at most log H/log Q=o(t) zero primes and the exponent is in a good class. Its true squarefree kernel T_n is ≤H; applying the same good-class sieve and multiplicity argument gives O(X^(1−κ)) such actual prime-owner exponents. For even higher fixed depth the same exponential lower bound ensures p≫Q and the squarefree kernel is still at most its cofactor; the argument is unchanged.

The named analytic and Diophantine inputs are not re-proved, and the stronger arbitrary smooth-predecessor claims sometimes discussed are not required. No novelty-priority statement is made. The conclusion is a polynomial lower bound on actual squarefree kernels of binary recurrences (not the radical counting all prime factors), on density-one exponent sets; smaller-height squareowners remain a very large unresolved sector.
