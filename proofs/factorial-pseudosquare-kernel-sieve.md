# Density-one superpolynomial exterior squarefree kernel of shifted factorials

2 January 2027. AI-assisted research note, internally cross-checked but not independently peer-reviewed. An unconditional density-one large **odd-valuation kernel** result for literal fixed shifted factorials, using the quadratic large sieve and actual physical exterior-prime incidence. This rules out an extreme large-square-divisor window irrespective of cofactor shape. It is not squarefreeness of the full value.

## Theorem

Fix any finite menu of signed nonzero integers c. For each sufficiently large n define

    B_c(n)=n!/|c|+sgn(c),        d_c(n)=sf(B_c(n)),

where sf is the positive squarefree kernel formed from prime factors of **odd valuation**, not the radical. The quotient n!/|c| is an integer for all sufficiently large n; B_c(n)>0. All prime factors of B_c(n) exceed n.

For every fixed A>0, all but O_(A,c)(X^(33/34)) physical rows X≤n≤2X have simultaneously

    d_c(n)>X^A.                                               (1)

More quantitatively there is an absolute constant delta>0 such that, with log_4 X denoting the fourth iterated natural logarithm,

    d_c(n)>exp(delta log X log_4 X)                            (2)

for every menu member, outside O_c(X^(33/34)) physical rows for large X. The explicit iterated-log version uses Liu's explicit quadratic large sieve theorem stated below. The fixed-A statement uses only the classical quadratic large sieve and the fixed polynomial-factorial counting result.

Consequently on a set of density one, every square divisor z² of the normalized B_c(n), including every genuine exterior prime-square owner p²|n!+c, satisfies simultaneously

    z < sqrt(B_c(n)) exp(−(delta/2+o(1)) log n log_4 n).

Equivalently the actual normalized cofactor B_c(n)/z² exceeds exp((delta+o(1)) log n log_4 n), with a fixed positive delta (or decrease delta for statements on n instead of X). The square divisor can have arbitrary support and depth. A fixed factor |c| in the original n!+c is harmless; the statement concerns its exterior normalized part. This gives a superpolynomial exclusion at the very top of the square-root height range, not an exclusion of exterior square divisors at lower heights.

## 1. Actual normalized kernels are prescribed local-sign characters

For all large n, the factorial n!/|c| contains every rational prime q≤n and is divisible by 8. Indeed the only removed valuations are those of the finitely many prime divisors of fixed |c|, for which the factorial valuations tend to infinity. Thus

    B_c(n) ≡ sigma mod q for every q≤n,     B_c(n) ≡ sigma mod 8,

where sigma=sgn(c). Write B_c(n)=d u² with d positive squarefree and u positive integer. All prime factors of d and u exceed n, so u is odd and coprime to every q≤n. Thus d≡sigma mod8 and for each odd prime q≤n,

    (d/q)=(sigma/q).

If sigma=1, d≡1 mod4 and reciprocity gives (q/d)=1. If sigma=−1, d≡3 mod4 and quadratic reciprocity gives

    (q/d)=(d/q)(−1)^((q−1)/2)=(−1/q)^2=1.

In both cases for any odd squarefree integer m all of whose constituent primes are ≤n,

    (m/d)=1.                                                (3)

Here the symbols with composite odd denominator are Jacobi symbols. This uses positive squarefree d as the quadratic-character modulus even for negative original shift, and makes the test family's phase identical for both signs.

## 2. Count a short-height list of all possible rough kernels

Fix X large, real a≥1 and D=floor(X^a), with a either fixed or the slowly growing parameter specified later. Only consider d>1 here. The admissible candidate d≤D are odd squarefree integers with all prime factors >X and (m/d)=1 for all odd squarefree X-smooth m. We construct a large family of such m≤D, using just PNT rather than a smooth-number asymptotic.

Put k=ceil(a) and y=D^(1/k)≤X. For each product of k distinct primes in (y/2,y] take m equal to their product. These primes are odd for large X and their products are distinct by unique factorization. Every m is odd squarefree, X-smooth and ≤D. In the parameter ranges below, y→infinity rapidly (y≥X^(1/2+o(1))) and k is at most O(log_4 X). PNT gives at least P≍y/log y primes in that interval. Hence the set S of their products satisfies

    |S|=binom(P,k) ≥ (P/k)^k
        ≥ D/(C k log X)^k,                                 (4)

for an absolute constant C and sufficiently large X. The logarithmic loss k log(C k log X) is o(log X) for fixed a and for a=O(log_4 X).

Apply Heath-Brown's quadratic large sieve (A mean value estimate for real character sums, Acta Arithmetica 72 (1995), Theorem 1; DOI 10.4064/aa-72-3-235-275). In its odd-squarefree form, for arbitrary coefficients a_m,

    sum_(d≤D)^* |sum_(m≤D)^* a_m (m/d)|²
       <<_epsilon D^(2epsilon) D sum_(m≤D)^* |a_m|²,          (5)

where stars restrict to odd positive squarefree integers and epsilon>0 is fixed. Put a_m=1_S(m). Every admissible d contributes exactly |S|² by (3), whereas the coefficient square norm is |S|. Therefore the number of admissible candidate kernels is at most

    O_epsilon(D^(2epsilon) (C k log X)^k).                   (6)

For any fixed a=A≥1 and any desired zeta>0, take epsilon sufficiently small in terms of A,zeta. Equations (4)-(6) yield O_(A,zeta)(X^zeta) possible nontrivial kernels. For 0<A<1 there are none, since a nontrivial exterior d has a prime factor >X.

### Explicit superpolynomial variant

Use the explicit epsilon-dependence from Zihao Liu, Explicit quadratic large sieve inequality, [arXiv:2505.09637v2](https://arxiv.org/html/2505.09637v2) (27 January 2026), Theorem 1. This theorem gives for dyadic odd-squarefree sums with d in (M,2M], m in (N,2N], its large sieve factor at most

    exp_4(C_0/epsilon) (MN)^epsilon (M+N),

for an absolute constant C_0>0, exp_4 fourfold iterated exponential. We use Theorem 1 directly, rather than relying on a possibly ambiguous typography of the later corollary. Partition d,m≤D into O(log(2D)) dyadic blocks plus the singleton 1. Cauchy–Schwarz over input blocks and summing over output blocks give (5) with the explicit additional prefactor

    O((log(2D))² exp_4(C_0/epsilon))

in place of its implicit constant. The singleton 1 contribution is at most the base large sieve bound up to an absolute factor: for d=1 its square is at most D sum|a_m|², and for m=1 contribution to each d at most |a_1|², with at most D d. Our actual test m all exceed one.

Set L=log_4 X, epsilon=2C_1/L for a fixed C_1>=max(C_0,1), and a=delta L with delta>0 a sufficiently small absolute constant. These choices are made only for X so large that a≥1 and L is defined. Because C_0/epsilon≤L/2,

    log(exp_4(C_0/epsilon)) ≤ exp_3(L/2) = o(log X),

using log X=exp_3(L). The dyadic prefactor and the test loss from (4) are also X^o(1), whereas

    D^(2epsilon) ≤ X^(4C_1 delta).

Fix for example zeta=1/10 and choose delta so small that 4C_1 delta<zeta/2. With large X all o(1) exponent costs are then absorbed. Thus the number of nontrivial admissible d≤D=floor(X^(delta log_4 X)) is O(X^zeta), with absolute constants in these estimates. This proves the same small candidate-bank conclusion at the explicit superpolynomial height.

## 3. Transfer to actual factorial rows, not merely candidate residue patterns

For each candidate d>1 in either small inventory choose one constituent prime p|d (>X). For each fixed c, any physical row n∈[X,2X] with d_c(n)=d necessarily has p>n and p|n!+c, since p|B_c(n) and c is fixed. For fixed p,c, the number of physical such contacts is O(X^(2/3)), uniformly. To recall the elementary gap proof, list the contact rows in increasing order. A consecutive gap h forces

    product_(i=1)^h(n+i)−1=0 mod p,

a nonzero monic polynomial of degree h. Starting rows are distinct residues since n<p, hence at most h of them for each fixed gap h. The small gaps h≤H contribute O(H²), larger gaps O(X/H) since the gaps sum at most X. Take H=ceil(X^(1/3)), adding the first row. This proves the physical count.

Union over the small kernel inventory and finite shifts. For fixed A we obtain O_(A,c,zeta)(X^(2/3+zeta)) original rows with 1<d_c(n)≤X^A. For the explicit superpolynomial height the same bound holds with zeta=1/10. In particular this exponent is less than 33/34.

We also remove d_c(n)=1. For negative shift this is impossible since B_c(n)≡7 mod8. For positive shift c, d_c(n)=1 implies

    n! = c(u²−1),

where the right side is a fixed integer polynomial of degree two. The published Theorem 1.1 of H. M. Bui, K. Pratt, A. Zaharescu, Power savings for counting solutions to polynomial-factorial equations, Advances in Mathematics 422 (2023), 109021, [arXiv:2204.08423](https://arxiv.org/abs/2204.08423), bounds the number of n in [X,2X] solving such an equation by O_c(X^(33/34)); no abc is assumed. This avoids reliance on any recent complete Brocard proof claim and applies uniformly across the finite fixed shift list.

Combining proves (1)-(2). Dyadic summation gives density one as X→infinity. If z²|B_c(n), then d_c(n)|B_c(n)/z² (subtracting an even exponent does not change the odd parity part). Hence z²≤B_c(n)/d_c(n), proving the actual square-divisor restriction. Replacing dyad X by row n in the asymptotic formulation is harmless since log n=log X+O(1), log_4 n=log_4 X+o(1).

## Scope and comparison

The proof uses no restricted algebraic cofactor-shape assumption. In particular it is distinct from the prior signed near-square cofactor norm results, which eliminate prescribed K t²+d profiles where K is a kernel of the factorial itself. This theorem concerns the kernel of the actual normalized **shifted value** and does not assert any near-square structure of its cofactor. For c squarefree, the kernel of n!+c is exactly |c| d_c(n) because all normalized factors are exterior for sufficiently large n. The new restriction excludes the extreme square-root neighborhood by a factor larger than every fixed polynomial in n, but still allows p² owners at intermediate and polynomial heights. No fixed-shift squarefree-infinitude conclusion follows.
