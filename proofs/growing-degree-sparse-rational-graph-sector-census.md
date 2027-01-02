# Growing-degree sparse rational graph census by angular root counts

2 January 2027. A further coefficient-height-independent graph-transfer tool, different from the fixed-degree integer-evaluation-band lemma: the degree may grow almost linearly in exponent scale, provided the polynomial has sufficiently few nonzero terms. It uses an elementary argument-principle sector estimate plus Descartes' rule, not S-unit theory. It is intended for future graph production with growing exponents and sparse support. No such graph is asserted for arbitrary actual squareowners.

## 1. Sector bound for a sparse complex polynomial

Let F(z)=sum_(i=1)^t a_i z^(e_i) be nonzero, all a_i complex nonzero, 0<=e_1<...<e_t=d integers. Count nonzero roots with multiplicity. For 0<phi<=1/4, the number with |arg z|<=phi is

    O(t+d phi),                                      (1)

with absolute implied constant, independent of coefficients. Here is a proof. Choose boundary angles θ_-<−phi and θ_+>phi arbitrarily close to ±phi, avoiding all arguments of the finite nonzero root set. In each boundary ray z=r exp(iθ), r>0, F is never zero. Rotate by a constant phase exp(−iψ) chosen so its imaginary part along this ray is not identically zero (possible since F(r exp(iθ)) is nonzero somewhere). The imaginary part is a real polynomial in r with at most t nonzero terms. By Descartes' rule it has at most t−1 positive real zeros (even multiplicities are harmless). Along a radial segment the continuous argument of the rotated F can therefore cross a multiple of π at most t−1 times except tangencies; in particular its net argument change in absolute value is O(tπ), since between such zeros the imaginary part has fixed sign and the continuous argument stays in a half-plane interval of width π. The constant phase rotation does not change this net variation.

Apply the argument principle to the annular sector r0<=|z|<=R0 with those angles, outer circle large and inner circle small. On the outer arc F(z)/(a_t z^d) tends uniformly to 1 as R0→∞, so the arc argument change tends to d(θ_+−θ_-). On the inner arc the corresponding smallest monomial gives the opposite change −e_1(θ_+−θ_-). The radial changes are O(tπ) uniformly as radii tend to the extremes. The total divided by 2π counts all nonzero roots inside the open sector, giving (d−e_1)(θ_+−θ_-)/(2π)+O(t). Let the boundary angles approach ±phi through root-free choices from outside to include possible boundary roots. This proves (1). The zero root of multiplicity e_1 is omitted, and contributes to real log variation only through a monomial factor.

## 2. Real positive dyadic magnitude spread

Take P>=2, and restrict y to integers in [P,2P]. Discard any integer within complex distance <1/2 of a root of F. Such a root has magnitude comparable to P and argument of magnitude O(1/P), and each root excludes at most one integer. By (1) (or the trivial degree bound for bounded small P) the discarded set has cardinality

    O(t+d/P).                                      (2)

For all remaining y,z in [P,2P], f values are nonzero, and

    |log|F(y)|−log|F(z)|| <= O(d+t log(2P)).        (3)

Proof via factorization. The leading coefficient cancels in F(y)/F(z). Roots w of |w|<P/2 or |w|>4P have both distances to y,z comparable within an absolute factor. The same holds for |w|~P at args away from zero (e.g. ≥1/4 in absolute value), since the distance to the positive real interval is >=cP there. These roots, including zeros at 0, cost O(1) per multiplicity.

For |w|∈[P/2,4P] and |arg w|=theta<=1/4, all remaining y have distance >=1/2 and also >=|Im w|>=c P theta. The triangle inequality then bounds each ratio (both directions) by
    1 + |y−z|/min(|y−w|,|z−w|)
        <= C / max(1/P,theta).
Its logarithmic cost is O(1+log(1/max(1/P,theta))). Sum this over the near-angle roots by integrating their cumulative count: the logarithmic contribution is bounded by
    ∫_(1/P)^1 O(t+d u) du/u = O(t log P+d).
Here for angles u>1/4 use the trivial bound d; on [1/P,1/4] use (1). Roots of angle exactly zero are included by the cutoff max. This proves (3) uniformly in all coefficient values, including very near cancellations at a few integers (precisely the discarded ones).

For a rational function f=F/G with numerators/denominators of degrees at most d and at most t terms each, discard the two exceptional sets. Its nonzero magnitude logarithmic spread is O(d+t log(2P)) by subtracting the two logs, and the number of exceptional integer arguments remains O(t+d/P). The same proof handles any comparable dyadic band [cP,CP] with fixed c,C positive, adjusting constants.

## 3. Exponential graph transfer and prime exponent rows

For b>=2 fixed, any distinct integer exponents n with
    b^n=f(y),   y integer in [P,2P], f(y)>0 defined,
are therefore bounded in number by
    O_b(1+d+t log(2P))
even when coefficients have completely arbitrary size or prime support. More structurally, outside O(t+d/P) exceptional exponents they all lie in ONE interval of length O_b(d+t log(2P)). If n is prime and restricted [X,2X], the prime count in this interval is at most O(H/log(2+H)) for H=2+d+t log(2P) by the usual uniform upper bound for primes in arbitrary intervals (Brun–Titchmarsh, or the elementary one-dimensional Bonferroni sieve with an extra polyloglog factor if desired). Thus
    #prime exponents <<_b t+d/P + H/log(2+H).            (4)
If the displayed interval width H is larger than X, of course use the trivial prime count of the physical row dyad instead. Formula (4) counts exponent rows, not the number of y values with a given n. Each exceptional y gives at most one n regardless of coefficient heights.

In particular for actual p²|b^n+c, y=p−a in a comparable positive dyadic prime band P>X, any literal rational graph relation of degree d=d(X), at most t=t(X) terms in numerator and denominator, gives relative-density-zero among prime n∈[X,2X] whenever d=o(X) and t log P=o(X). Indeed exceptional count t+d/P=o(X/log X), as log P>=log X and d/P=o(1); for H=o(X), H/log(2+H)=o(X/log X) (split H≥sqrt X or smaller). This allows degrees as large as X/log P when log P→∞, PROVIDED the graph support is sparse enough that t=o(X/log P). A dense relation with t~d~X/log P at the critical scale does NOT meet the strict sparsity condition. No ordinary period assumption or bad-prime support is needed for this forward graph row census.

The fixed-degree multivariate/nonlinear coefficient-independent band lemma remains useful when auxiliary variables besides p−a occur; this sparse-degree refinement is one-variable positive real and exploits the angular root count. It does not produce a relation itself, nor prove that the growing-degree determinant leaves a sufficiently sparse support. A menu of graphs may be combined only within the actual cumulative row bound (4). No generic ordinary singleton or fixed-shift squarefree-infinitude result is claimed.
