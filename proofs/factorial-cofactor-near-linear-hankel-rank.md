# Near-linear Hankel rank of actual factorial cofactors at polynomial owner heights

*AI-assisted partial result, 24 December 2026.* This is a quantitative parameter refinement of the [factorial-basis arbitrary-subspace theorem](factorial-cofactor-factorial-basis-subspace-escape.md). Rather than choosing its two growth fractions α<δ fixed, use the exact coefficient and remainder bounds with q now growing. For polynomial-height owners this reaches rank n/(log n)^2 on every proportional late block. No generic singleton exclusion or squarefree-infinitude claim.

Fix 0<δ<1 and fixed c≠0. Let P>1 have at least one prime divisor p>n, and let A satisfy n^δ≤A≤n. Use either the adjusted mixed-radix digits of floor(n!/P), or, when P divides n!+c, the canonical ascending true cofactor digits read backwards. The physical start/endpoint a is restricted to a≥A, with the respective full word contained in the digit string. Write positive integers q,b,r and put
 J=(q+1)rb, W=J+b+1.
 There is an absolute constant C0 such that whenever W≤A/4 and
 log P+(3+1/q)log n ≤ (b+1)[ log A − (1+1/q)log W − C0 ],                  (1)
every real subspace V⊂R^W of dimension at most r contains at most J qualifying actual word vectors at distinct physical starts/endpoints, uniformly for all sufficiently large n. In this criterion q and b may grow freely subject to W≤A/4 and (1).

## 1. Uniform constants in the factorial-basis proof

Repeat Sections 1–4 of the linked factorial-basis theorem. In either rising/falling convention, the exact decomposition
 U(a)F_w(a)=A_w(a)+Σ_{i=0}^J u_i Σ_{k=0}^{W−1−i} w_{i+k}/∏_{l=0}^k(a±(i+l))
for U in the factorial polynomial basis has integer polynomial A_w(a). The Taylor expansion of only the k<b terms to inverse order b has integer matrix entries bounded by B=n exp(C_1 b) W^b with absolute C_1: Cauchy's circle radius 1/(2W) makes at most b factors each bounded by 2. At a≥A≥4W the error of these low terms is bounded by exp(C_2 b)W^b a^{−b−1} per summand, after including w and u separately. The high k≥b terms instead sum geometrically from a−W≥3a/4, and cost exp(O(b)) a^{−b−1}. All constants here are absolute and independent of q,b,r; the factor b from sums is absorbed in exp(O(b)).

Impose b coefficient equations per one of at most r independent actual word vectors spanning the qualifying words in V. The elementary collision proof with (q+1)rb+1 unknowns and at most rb equations gives a nonzero primitive factorial-basis integer vector u with
 ||u||∞≤H=max(2,ceil((4(J+1)B)^{1/q}))≤2(4(J+1)B)^{1/q}.
 This inequality holds also when q grows; in particular
 log H≤log 2+[log 4+log n+C_1 b+(b+1)log W]/q,
since J+1≤W. The imposed constraints apply to the words by real linearity and their individual polynomial truncations are integral. The basis change is triangular monic, so U remains nonzero modulo every prime.

For the terminal remainder multiply by U termwise by exact factorial ratio (a)_i/(a)_W, whose magnitude is ≤(a−W)^{−(W−i)}≤(a−W)^{−(b+1)}. At a≥4W this is exp(O(b)) a^{−b−1}. Together with the preceding inverse-series estimates, the integer R U(a)−P A_w(a) is bounded by
 P n H(J+1) exp(C_3 b) W^b a^{−b−1}+o(1).
 Its first term has logarithm
 ≤ log P+(1+1/q)log n+(b+1)(1+1/q)log W−(b+1)log a+C_4(b+1)
with absolute C_4: the only q-dependence is through 1/q≤1. The o(1) is the ascending true-cofactor correction |c U(a)|/a!, absent in the adjusted convention. Here U is in the falling basis, so exactly |c U(a)|/a!≤|c|H(J+1)/(a−J)!. Since W≤a/4 and b≤W, the above log H bound gives log[H(J+1)]≤O(log n+W)+(W+1)log a. Meanwhile log((a−J)!)≥(3a/4)log(3a/4)−3a/4, and a≥n^δ makes log n=o(a log a). Thus the correction is exp(−Ω(a log a)) uniformly. This checks the rising/falling errors even with W/a fixed rather than tending to zero.

Choose C0≥C_4. Inequality (1) makes the first term ≤n^{−2}. The integer is zero for all sufficiently large n. R is a unit at any exterior prime p|P, hence U(a) divisible by p^{v_p(P)} and in particular by p. All qualifying a are distinct modulo p>n, while primitive U is nonzero modulo p of degree≤J. This proves the criterion.

## 2. Near-linear ranks and extreme size tradeoff

Choose a fixed large L satisfying L≥4(C0+1) and e^L≥4, and put f=e^L. For each n choose
 q=max(1,ceil(2log n/L)),  b=ceil((8/L)(log P+4log n)).
 If W≤A/f, then log(A/W)≥L, and log W/q≤log n/q≤L/2. Thus the bracket in (1) is ≥L/2−C0≥L/4. By the definition of b, (b+1)L/4≥2(log P+4log n), more than sufficient for (1). Also
 W=(q+1)rb+b+1 ≤ C_L r log n (log P+log n)
uniformly for n sufficiently large and r≥1. Consequently all integer ranks satisfying
 1≤r ≤ c_* A/[log n (log P+log n)]                                 (2)
are admissible with a fixed absolute c_*>0 sufficiently small (say c_*≤1/(f C_L)); they obey W≤A/f. The subspace incidence property therefore holds throughout this range, with J,W=O(r log n(log P+log n)). This complements, rather than replaces, the linked fixed-power tradeoff: for smaller r at polynomial P, the linked theorem's W=O(r) is much shorter.

For every fixed M>0 and 0<θ<1, take P≤n^M, A=θ n rounded to an integer. If the interval of physical digit indices is a fixed positive proportion of n lying above A, one may decrease c_* further depending on its length fraction. Taking r=floor(c_M n/(log n)^2) then gives W+J smaller than that interval length. Its full Hankel matrix of consecutive W-word vectors has rank >r over R, and the digit block cannot obey any one solved homogeneous real linear recurrence of order at most r. This gives a near-linear lower bound Ω(n/(log n)^2) on exact real recurrence order of every such proportional late block, both adjusted and canonical true-cofactor conventions. A declared unsolved relation with lower actual leading order may discard at most its declared-order number of terminal digits; for declared r in this range that is o(n) and does not change the result.

For general superpolynomial heights, (2) also handles P up to exp(c_* A/(2log n)) at r=1 for sufficiently large n, still with true owner word multiplicity bounded by J. Taking A≈n, e.g. late half, reaches exp(c n/log n); this is nearly the full exp(n) scale but well below the factorial-exponential exp(Θ(n log n)) scale. The linked shorter-window theorem remains stronger for small ranks and moderate heights.

All constraints are on existing adjusted or canonical true cofactor digit strings. The theorem does not force such a string to have low recurrence rank, and no unrestricted actual exterior singleton owner or fixed-shift squarefree-infinitude statement follows.
