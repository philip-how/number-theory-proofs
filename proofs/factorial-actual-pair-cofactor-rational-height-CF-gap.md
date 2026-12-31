# Sharp elementary cofactor-ratio height and giant continued-fraction digit between actual factorial rows

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.*

This concerns exact positive cofactors obtained after removing actual divisors (in particular prime squares) from two distinct fixed-shift factorial rows. It does not require a named spectral or abc bound, any simple-prime profile, or primality of the removed factors. It does not exclude a singleton owner.

Let n<m, V=n!+c, V'=m!+c' positive, c,c' nonzero integers, and let P|V, Q|V' be arbitrary positive integer divisors. Put U=V/P, U'=V'/Q, A=m!/n!, and Delta=c'−A c. Assume Delta≠0 (automatic for fixed nonzero shift c'=c and m>n). Then

    gcd(U,U') | Delta.

Indeed gcd divides V,V' and hence V'−A V=Delta. Write R=U'/U=a/b in reduced positive terms. Consequently
    a ≥ (m!+c')/(Q |Delta|),    b ≥ (n!+c)/(P |Delta|).       (1)

For fixed nonzero c=c', sufficiently large n, this yields a≥n!/(2|c|Q) for **every** lag m−n, since |Delta|=|c|(A−1)<|c|A. Similarly b≥n!/(2|c| P A). In particular for moderate removed divisors log P,log Q=o(log n!), the ratio has full factorial logarithmic height at least (1−o(1)) log n!, independently of the lag. This is stronger at the pair level and in this restricted height regime than general private-simple-mass height bounds; it does not give their many-row or arbitrary-exponent extensions. It also implies no equal-cofactor recurrence between distinct rows whenever the larger-row removed divisor Q<n!/(2|c|), with no restriction on the earlier P. For actual p²,q² removals of polynomial prime heights, exact cofactors are distinct across all distinct sufficiently late rows in comparable dyads.

## Exact factorial ratio as a continued-fraction convergent

Define the rational factorial comparator
    R₀=A P/Q = u/v,     g=gcd(A P,Q),     v=Q/g.
The exact difference is
    R−R₀ = P Delta/[Q(n!+c)] ≠0.                   (2)
If
    P Q |Delta| < g²(n!+c)/2,
then |R−R₀|<1/(2v²), hence by Legendre R₀ is a regular continued-fraction convergent of R, using a finite expansion of the rational R that contains this proper convergent. It has a next denominator v_next. The standard error inequality for a proper convergent gives
    |R−R₀| ≥ 1/[v(v+v_next)].
(For a rational tail, equality or a stronger bound is harmless.) Therefore if a_next is the next positive continued-fraction digit,
    v_next ≥ Q(n!+c)/(v P |Delta|)−v
           = g(n!+c)/(P |Delta|)−v,
    a_next ≥ g²(n!+c)/(P Q |Delta|)−2,              (3)
using v_next=a_next v+v_prev and 0≤v_prev≤v. These lower bounds refer to the expansion containing the comparator; if R has the two usual rational expansions, the final digit ambiguity does not affect existence of this giant digit.

For fixed c=c', log P,log Q=o(n log n) and m−n=o(n), A has log=o(n log n), and (3) gives a next digit at least exp((1−o(1))n log n). More generally for m≤(2−ε)n and fixed ε∈(0,1), log P,log Q=o(n log n), log A≤(1−ε+o(1))n log n, giving next digit ≥exp((ε−o(1))n log n). The direction of approximation is also fixed under a common shift: for c>0, R<R₀; for c<0, R>R₀. All statements apply to actual p²,q² owners regardless of additional repeated factors in U,U'. For two owners of the same row and shift Delta=0, so the cofactor ratio is precisely the ratio of removed divisors, not a giant-digit comparison.

## Parity-kernel spacing for bounded total squareparts

For fixed c≠0 normalize F_n=n!/|c|+s, s=sign(c), which is integral for large n and prime to every prime ≤n. Write F_n=D_n x_n² with positive squarefree D_n and integer x_n. If the same D>1 occurs at n<m, then D divides A−1: subtract F_m−A F_n=s(1−A), and both F_i are divisible by D. Thus

    log D ≤ log(A−1) < (m−n)log m.                (4)

If x_n has log x_n=o(n log n), then log D=(1−o(1))n log n. Therefore any shared class between such an earlier row and a later row forces m≥(2−o(1))n when m≤2n (otherwise the inequality is already satisfied). In particular in any block [X,(2−ε)X] with fixed ε>0 and a uniform subfactorial bound log x_n=o(X log X), the parity kernels of these actual rows are pairwise distinct, unconditionally. This includes every actual singleton depth-two owner p² of polynomial height with squarefree cofactor in the normalized F_n: then x_n=p. The same holds when there are arbitrarily many repeated factors but their full square multiplier has the stated height bound. No such bound on the full square multiplier is assumed for arbitrary rows, and a single moderate p² owner alone does not enforce it.

The spacing (4) complements the uniform fixed-kernel O(log²X) moving-shift Gram recurrence, but does not provide a squarefree-infinitude proof. The pair ratio and continued-fraction statements above likewise detect exact arithmetic relations between actual cofactors, not their individual existence.

## Exact determinant and the entire continued-fraction tail

Retain the reduced fractions R=a/b, R₀=u/v, and put h=gcd(U,U') (not row length). Their determinant is exactly

    a v−b u = (U'Q−U A P)/(h g) = Delta/(h g).            (5)

Consequently the stronger product h g divides Delta; in (1) one may insert a factor g on both right hand sides. When the same actual p² divisor is removed at both rows, P=Q=p² and g=p²; thus h p² divides Delta exactly. Distinct prime-square owners p,q with q>m have g=1, since q cannot divide A or p.

The proper comparator-convergent R₀=u/v has a previous convergent u₀/v₀ (use the usual initial 1/0 if necessary), with unimodular determinant. The continued-fraction complete quotient t immediately after R₀ satisfies

    R=(u t+u₀)/(v t+v₀),
    t=(a v₀−b u₀)/(b u−a v).

The numerator and denominator are integers, and the denominator in lowest terms therefore divides |Delta|/(hg). Its floor is the giant prescribed next digit from (3). All later digits are those of the fractional part of this rational t: each is at most |Delta|/(hg), and their number is O(log(2+|Delta|/(hg))) by the usual Euclidean/Fibonacci growth bound. There is no tail if t is integral. All digits through R₀ itself are bounded by max(u,v) (up to the usual final expansion ambiguity which can only split a last digit), at most max(A P,Q).

In particular at consecutive actual rows m=n+1 with fixed c and polynomial-height removed divisors, the full continued fraction of the rational cofactor ratio (in an expansion containing the proper comparator) has exactly one factorial-scale digit, at least exp((1−o(1))n log n); every earlier digit is polynomially bounded in n, and every subsequent digit is at most |c| n. This is an exact global Euclidean signature between genuine adjacent-row cofactors, even if each contains additional repeated primes. For lag m−n=o(n) and log P,log Q=o(n log n), every digit apart from the designated giant one has log height o(n log n). This remains a relation between actual rows and does not prohibit either owner.
