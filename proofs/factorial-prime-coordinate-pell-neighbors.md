# Prime coordinates in neighboring Pell kernels of actual factorial square owners

*AI-assisted research note.* This refines quadratic neighboring-kernel screens for **actual** prime-square divisors of fixed shifted factorials, including isolated owners. It concerns particular sparse prime families, not unrestricted squarefree infinitude. The earlier [neighbor-kernel owner bound](factorial-neighbor-kernel-isolated-owners.md) and [global higher-degree polynomial core bound](factorial-global-polynomial-neighbor-cores.md) already supply broader input counts in several regimes. The new feature here is a per-core prime-coordinate Pell index classification, uniform without a height cutoff in the stated subclasses.

Write sf(M) for the positive squarefree part of a positive integer M. Fix an integer j≥1. For a prime p put

    a = sf(p^(2j)−1),   b = sf(p^(2j)+1).

Neither kernel is 1, since the integers immediately on either side of a nontrivial square are not squares.

## Positive norm

For squarefree a>1, let ε_a=x_0+y_0√a>1 be the fundamental positive integral Pell unit of norm one, x_0≥2, y_0≥1. Every positive integral solution of x²−a y²=1 has coordinate x_k=T_k(x_0) for k≥1, where T_k is the Chebyshev polynomial (T_k(cosh t)=cosh kt).

Suppose x_k=p^j with p>j. Write k=2^v d with d odd. By Chebyshev composition, x_k=T_d(x_(2^v)). For odd d, T_d(X) is an odd integer polynomial, and T_d(X)/X has constant term ±d (from T'_d(0)=d sin(dπ/2)). Hence x_(2^v) divides p^j, so x_(2^v)=p^u for some u≥1. If d>1, the quotient is a nontrivial p-power: the strict inequality T_d(x)>x^d for x>1 and d>1 follows from the addition formulas for hyperbolic cosine. Reducing the quotient modulo p forces p|d. The same strict inequality implies d≤j, contradicting p>j. Therefore **k is a power of two**.

For p in any polynomial-sized band [X,X^B], fixed B>1, the relation k log ε_a=j log p+O(1) confines k to a bounded multiplicative range. Consequently each a supplies O_B(1) candidate primes in the entire band; equivalently there are at most a bounded number of doubling indices, not one estimate for each prime dyad.

### Global uniqueness for fixed j≥2

For even j the uniqueness conclusion is already classical, more precisely: [Cohn, *The Diophantine equation x⁴−Dy²=1, II* (1997)](https://doi.org/10.4064/aa-78-4-401-403), sharpening Ljunggren, gives at most one positive solution for squarefree D, with the exception D=1785 and x=13,239 (see also the precise statement in [Bennett–Walsh, Theorem 1.1](https://personal.math.ubc.ca/~bennett/paper15.pdf)). Apply it with x=p^(j/2). The argument below is an alternative qualitative route using the prime-power index lemma; the odd-j case uses a different fixed-curve reduction. No novelty is claimed for the classical quartic uniqueness itself.

If j≥3 and k≥2, doubling gives p^j+1=2 x_(k/2)^2. The fixed integral curve 2u²=t^j+1 has genus at least one and is nonsingular in its smooth projective model, since t^j+1 is separable. Siegel's integral point theorem shows that only finitely many integer t can occur; these exceptions are independent of a. Thus for sufficiently large p one has k=1, and there is at most one such prime per a.

If j=2 and k≥4, two doublings give

    p² = 8u⁴−8u²+1.

The polynomial on the right is separable (its values at the zeros of its derivative are nonzero), so its fixed genus-one curve has only finitely many integral points. For sufficiently large p only k=1,2 remain. If the same a gives two distinct large primes, the coordinates must be q²=x_0 and p²=x_2, so p²=2q⁴−1. This is again a fixed separable genus-one quartic with finitely many integral points. Excluding the finite union of these prime coordinates, **there is at most one prime per a globally** for every fixed j≥2.

For j=1 any nonfundamental prime coordinate satisfies p+1=2u²; hence the subclass sf(p+1)≠2 has one prime per a globally. Also for v≥2 one has

    v₂(x_4−1)=v₂(8x_0²(x_0²−1))≥5,
    x_(2k)−1 = 2(x_k−1)(x_k+1).

After the first two doublings the coordinate is odd, so each subsequent doubling adds at least two to this valuation. Thus v₂(p−1)≥2v+1 when k=2^v, v≥2. A fixed upper bound on v₂(p−1) gives only O(1) possible primes per a, with no restriction on their magnitudes. The same conclusion holds for fixed odd j, since v₂(p^j−1)=v₂(p−1).

## Negative norm

If x²−b y²=−1 is solvable, let ε_b=x_0+y_0√b be its least positive integral negative-norm unit. Its positive negative-norm powers have odd indices k and rational coordinate x_k=sinh(k log ε_b). For odd k, expanding (x_0+y_0√b)^k using b y_0²=x_0²+1 gives x_k=x_0 R_k(x_0²), where R_k is an integer polynomial with R_k(0)=k and x_k>x_0^k for k>1.

If x_0>1 and x_k=p^j with p>j, then x_0=p^u, u≥1, and the nontrivial quotient at k>1 forces p|k by reduction modulo p. Growth again gives k≤j, impossible. Hence **k=1** and at most one prime per b globally.

For even j, the global uniqueness of the negative-neighbor core is likewise a special case of Ljunggren's theorem on x⁴+1=Dy², discussed in [Cohn (1997)](https://doi.org/10.1090/S0025-5718-97-00851-X). The case x_0=1 occurs only for b=2. For every fixed j≥2 the equation p^(2j)+1=2y² is a fixed separable positive-genus curve, so all its integral prime coordinates form a finite set by Siegel. Thus the one-prime-per-b conclusion, after a finite uniform exception, holds for all b when j≥2.

For j=1, b=2, the odd index k must be prime unless k=1 (whose prime coordinate is not admissible). Indeed, if k=de with odd d,e>1, then the negative-norm coordinate x_d>1 divides x_k by expanding its e-th power. The same quotient/growth argument, now based at x_d, excludes this when x_k=p and p is prime. Since k log ε_2=log p+O(1), the prime number theorem bounds this exceptional kernel's candidate primes in [X,X^B] by O_B(log X/loglog X), and below exp(o(X^(1/3) log X)) by o(X^(1/3)).

A simultaneous restriction repairs the exceptional b=2 even with no prime height bound: a nonfundamental positive coordinate p=2u²−1 with p²+1=2z² would give

    z²=2u⁴−2u²+1,

another fixed separable genus-one curve. Except for finitely many primes, such p must be the fundamental positive coordinate for a=sf(p²−1), so each a supplies at most one. Hence for j=1 the joint restriction a≤A, b≤B admits at most O(A+B+1) primes globally.

## Application to actual fixed factorial square owners

Let c be a fixed nonzero integer and let X≤n≤2X. For sufficiently large n, an actual prime-square witness p²|n!+c with p²∤c satisfies p>n (and for squarefree c this covers every possible witness). For each such p, at most O(X^(2/3)) physical rows can hit. To recall the elementary proof, for a fixed positive gap h between successive hits, their starts satisfy

    product_{i=1}^h (n+i) ≡ 1 mod p.

The polynomial has degree h, so there are at most h starts of that fixed gap, all distinct modulo p. Sum over h≤X^(1/3), and use the disjoint length budget X for the larger successive gaps.

Thus an entire prime menu containing o(X^(1/3)) candidates contributes only o(X) bad rows. In particular, with any A(X)=o(X^(1/3)), the following classes of **actual** square owners can be excluded simultaneously on density-one rows:

- For fixed j≥2, a≤A or b≤A, at **all** prime heights. Higher-degree polynomial-core estimates already supply the aggregate bound here; the per-core index classification above is a separate stronger statement.
- For j=1, a≤A, at all prime heights provided either sf(p+1)≠2 or v₂(p−1) is bounded by a fixed constant.
- For j=1, b≤A, at all prime heights with b≠2; the remaining b=2 subclass with a≤A is also cleared globally.
- In any fixed polynomial band X<p≤X^B, either a≤A or b≤A, for every fixed j≥1, without the exceptional restrictions. For the quadratic positive case the earlier Pell height estimate also yields the aggregate order O_B(A)+o(X^(1/3)) by splitting off very small a and using ε_a≥√a; we do not claim that the cutoff order alone is new.

All these statements hold for c=2 and c=3 in particular. They do not bound generic intermediate prime-square owners.

## Simultaneous kernel sizes via the checked radical inequality

The [independently checked classical abc bound](https://math.mit.edu/~drew/abc/#effectiveabc) gives another simple compatibility restriction. Writing the two neighbors as a times a square and b times a square,

    rad(p^(4j)−1)
       ≤ sqrt(ab) sqrt(p^(4j)−1) < p^(2j) sqrt(ab).

Apply abc to (p^(4j)−1)+1=p^(4j), whose total radical is bounded above by p^(2j+1) sqrt(ab). For fixed j and every ε>0, choosing the abc exponent sufficiently close to one gives

    ab ≥ p^(4j−2−ε)

for all sufficiently large p. In particular for j=1 at least one neighbor core is ≥p^(1−o(1)); small cores on both sides cannot cover the generic prime region. This compatibility is independent of the factorial contact.

For completeness, applying the same checked inequality separately to p^(2j)±1 gives a,b≥p^(2j−2−o(1)) for fixed j: the radical of the neighbor is at most p^j times the square root of its core, and p supplies one additional prime factor in the abc triple. Consequently the j≥2 small-core exclusion is also an eventual pointwise consequence of abc, whereas the Pell index classification is unconditional and the quadratic j=1 subclasses are the main new screening application.

Reference for the fixed-curve finiteness input: the classical Siegel theorem on integral points of positive-genus affine curves, e.g. Hindry and Silverman, *Diophantine Geometry: An Introduction*. No effectiveness of the finite exceptions is asserted.
