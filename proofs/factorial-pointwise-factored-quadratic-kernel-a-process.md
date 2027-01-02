# Pointwise exclusion of moderately factored quadratic cofactor kernels via q-A processes

2 January 2027. Elementary iterative van der Corput bound with named classical Weil completion. This strengthens the pointwise Burgess polynomial-size cutoff for a different sector (moderately many exterior prime constituents of controlled sizes), not the density-one superpolynomial joint sieve or an arbitrary singleton owner theorem.

Fix 0<κ<1/log 2 and δ>0. Let U be any nonzero rational number that is a local square in Q_q for every rational prime q≤n. Let D be the signed squarefree integral representative of its rational squareclass. For all sufficiently large n, if D≠1, its distinct prime constituents p_1,...,p_k ordered increasingly CANNOT satisfy all three inequalities

    k≤κ log log n,
    p_i≤n^(√e−δ) for i<k,
    p_k≤n^(2√e−δ).                                      (1)

In particular take any genuine normalized row U=(n!+c)/(c Z²) for fixed signed nonzero integer c and any actual square erasure Z²|(n!+c). Then U is locally square at every q≤n for large n (n!/c divisible by each q with depth sufficient at 2), so (1) excludes the corresponding actual erased cofactor shape pointwise. The same applies uniformly to every polynomial-height signed shift c if cutoff n is replaced by n/(C log n) (or to arbitrary signed mixed normalized products under the moving-shift cutoff of §6 of the pointwise Kummer note). When all p_i fall below n^(√e−δ), product |D| may reach exp(κ(√e−δ) log n loglog n), well beyond the pointwise Burgess n^(4√e−ε) cutoff. No claim of necessity for arbitrary kernels: the stated sector may fail via one too-large prime, many primes, or several medium primes.

## 1. Elementary iterative A-process bound

Since U is local square at all q≤n, D has no prime factors ≤n and D≡1 mod8 (dyadic local square, D odd). Its nonprincipal primitive quadratic character χ has odd squarefree conductor |D|, and factors as ∏ χ_i with χ_i nonprincipal Legendre characters mod p_i. The sign of D is immaterial: odd fundamental discriminant D gives exactly a primitive character modulo |D|, with each local factor nonprincipal quadratic. Replace each χ_i's zero value by 1, writing f_i; these are periodic functions of absolute value1. On an interval of length x, the product f=∏ f_i differs from χ at at most ∑(x/p_i+1) points, so their sums differ by O(k(x/n+1)).

Choose fixed 1<u<√e close enough to √e that u>√e−δ/2 and 2u>2√e−δ/2 (if δ is large reduce it). Set x=floor(n^u), H=floor(n^a) for a fixed small 0<a<min(δ/4,1/2). Then H p_i≤x for every i<k and H<n<p_k. We show uniformly for every integer interval I of length ≤x,

    |∑_(m∈I) f(m)|/x = o(1).                             (2)

For any sequence g of absolute value≤1 on I, extended by zero, and any positive step q with Hq≤x, the usual finite-shift Cauchy–Schwarz inequality gives

    (|∑ g|/x)² ≤ 4(1/H + (1/H)∑_(h=1)^(H−1) |∑_m g(m+hq) conjugate(g(m))|/x).       (3)

Indeed sum ∑_(h=1)^H g(m+hq) over the union of shifted intervals (length≤x+Hq≤2x), obtaining H∑g. Cauchy expands its square into H diagonal terms ≤Hx and pair differences h q with multiplicities H−h. Each correlation sum runs over a contiguous interval I∩(I−hq), length≤x. This proves (3), constant 4 sufficient. No uniformity issue from an empty interval.

Apply (3) at step q=p_1. In each nonzero correlation, the factor f_1 disappears exactly because it is periodic of period p_1 and unimodular. The remaining factors become products of shifted f_i and their conjugates. Apply (3) to each such sum at step q=p_2, and so on for k−1 steps, each time eliminating the chosen periodic factor. At the final step, the correlation sum is over a contiguous interval of length≤x and has factors only

    ∏_(S⊂{1,...,k−1}) f_k(m+∑_(i∈S) h_i p_i),          (4)

with each h_i∈{1,...,H−1}. Complex conjugations do not affect these real ±1-valued functions. If some h_i=0 in an averaging extension, mark such tuples bad; we can instead take uniform mean over h=1,...,H−1 as in (3). For completeness, iteration of (3), Jensen, and (a+b)^j≤2^(j−1)(a^j+b^j) gives a fixed absolute C such that

    (|∑ f|/x)^(2^(k−1)) ≤ C^(2^(k−1)) (H^−1 + E_(h_1,...,h_(k−1)) |S_final|/x).    (5)

One direct proof of this bookkeeping is backwards recursion of conditional means: at each stage R_before≤2(H^−1+E R_after)^(1/2). Since sqrt is concave, if there are j remaining steps, induction bounds R_before by C_j(H^−1+E_all R_final)^(1/2^j), with C_j≤2 sqrt(1+C_(j−1)), taking C_0=1 and all C_j≤5. This follows by replacing H^-1 by (H^-1+E)^a when 0<a≤1 (if the base exceeds1 the desired bound is trivial), and Jensen. Raising to 2^j proves (5) with C=5. This form makes the dependence on k explicit.

## 2. Last-prime root collisions and Weil

Call an h-tuple bad if two distinct subset sums ∑_(i∈S) h_i p_i coincide mod p_k. For any nonzero coefficient pattern ε_i∈{−1,0,1}, choose one nonzero coordinate. With other h's fixed, the congruence ∑ ε_i h_i p_i=0 mod p_k has at most one solution for that h among 1,...,H−1 because p_i≠p_k and H<p_k. Union introduces at most 3^(k−1) nonzero patterns, so bad fraction is O(3^k/H). The sum (4) on bad tuples is at most x in absolute value.

On any good tuple, the polynomial ∏_(S) (m+∑_(i∈S) h_i p_i) has degree J=2^(k−1) and J distinct roots mod p_k. Thus it is not a square polynomial. The classical Weil bound for multiplicative character sums (including an optional additive linear twist) gives absolute bound O((J+1)√p_k) for its complete character sums mod p_k (the additive twist at frequency zero is standard as well). By completing any incomplete residue interval with the elementary Fourier kernel whose L1 norm is O(log p_k), the character sum on a physical interval of length ≤x is bounded by

    O((J+1)(x/√p_k + √p_k log p_k)).

The replacement of zeros by1 in (4) differs only at its J root classes, contributing O(J(x/p_k+1)); all terms are covered. By p_k>n and p_k≤n^(2√e−δ), our choice of u ensures √p_k/x≤n^−δ/4+o(1). Moreover J≤exp(κ log2 loglog n)=(log n)^(κ log2); all degree factors and logarithms are n^o(1). The bound just displayed, divided by x, is O(n^−b) for some fixed b>0 depending δ,u. The bad tuple fraction 3^k/H is also O(n^−a/2), since k=O(loglog n). Thus the right-hand base in (5) is O(n^−b') for fixed b'>0. Taking 2^(k−1)-th roots yields

    |∑ f|/x ≪ exp(−c log n / 2^(k−1))=o(1),

because κ log2<1. This proves (2); for k=1 it is simply the last-prime Weil/completion bound for χ_1, with no shifts. Returning to original χ costs only O(k(x/n+1))=o(x).

## 3. Smooth positivity contradicts the character sum

Every rational prime q≤n has χ(q)=1 by local squareness of U (no conductor support there). Therefore all n-smooth integers m≤x have χ(m)=1. As x=n^u+O(1), 1<u<√e, the proportion of these is 1−log u+o(1)>1/2. For completeness count their complement by the unique prime factor q>n (since x<n²): ∑_(n<q≤x) floor(x/q)=x(log u+o(1)) from PNT/Mertens, with O(π(x)) rounding loss. Hence ∑_(m≤x)χ(m)≥x(1−2log u+o(1))≫x. This contradicts (2). All estimates uniform in the nontrivial D satisfying (1).

The sole substantive classical input beyond elementary PNT and finite-shift Cauchy is Weil's complete quadratic character bound and its elementary additive Fourier interval completion. We do not cite or presume a general smooth-modulus theorem at conductor primes larger than test interval power; the explicit A-process proof handles this factored sector directly. Local-square hypothesis is exact for actual factorial normalized rows; removing a literal squareowner does not change the class. As before this is a cofactor radical sector exclusion, not a generic squareowner frequency bound.
