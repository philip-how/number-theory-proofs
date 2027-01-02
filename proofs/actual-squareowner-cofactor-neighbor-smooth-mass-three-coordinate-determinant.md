# Actual cofactor-neighbor collective smooth mass: a three-coordinate square-owner determinant

2 January 2027. This is a separate actual exponent/prime/quotient restriction, complementing the predecessor-neighbor determinant. It allows the prime p and p−1 to have entirely unrestricted multiplicative support; retained smooth mass instead can lie in neighbors of its actual complementary integer C. It applies to all logarithmically high square owners, including the native Wieferich branch; the stated strongest density count is on native prime ranks.

## 1. Statement

Fix integers b≥2, c≠0 and finite menus of nonzero integer offsets a for cofactor neighbors and d for prime neighbors. Let R grow. At a native actual contact n∈(R,2R], p²|X+c, X=b^n (in the homogeneous plus-one application b=2,c=1, ord_p b=2n, so p fixes n), write

    C=(X+c)/p²>0,     y=log p,   y≥δ R^(1−ρ),     0≤ρ<1,

with δ>0 fixed. Select positive divisors V_a|C−a (only nonzero neighbor values), W_d|p−d. Divisibility of negative neighbors means divisibility of their absolute values. Require their prime supports pairwise disjoint; this is an actual retained selection, not a condition that the full neighbors be coprime. None includes p. Put

    U=rad(∏ V_a ∏ W_d) ≤ R^γ,   M=∑ log V_a +∑ log W_d.

If M≥(2+η)y for a fixed η>0, then the number of native exponent rows in the dyad with any such actual owner is

    R^(γ+2ρ+o(1)).                                (1)

In particular for exponential-height primes (ρ=0) this is R^(γ+o(1)), and any γ<1 gives relative-density zero on prime exponents. At subexponential heights it is relative-density zero whenever γ+2ρ<1. The bound does not require smoothness of p−1 or the cofactor itself. For example at log C>(2+η')log p (owner below about the fourth root of the whole row), a single cofactor neighbor C−a with retained small-radical part occupying a sufficiently large fraction of its logarithmic mass qualifies. At higher owner heights multiple neighbors or a mixture of prime and cofactor neighbors can qualify. If prime-neighbor mass alone exceeds log p there are simpler CRT restrictions; the new useful cases have substantial cofactor-neighbor mass, and may entirely omit prime neighbors.

Within the cofactor menu one can automatically assign overlapping retained primes to their strongest valuation at cost O_menu(1), since pairwise overlap valuations bounded by v_q(a−a'). The same is true within the prime menu. Between the two menus differences are not fixed, so one must use an actually disjoint selection, e.g. count each prime at its greatest retained valuation. At a nonzero C−a, if p divides the retained divisor it may be removed at some cost; the theorem only claims the stated disjoint p-free mass. If C equals a fixed offset, this is already in a fixed cofactor graph and is handled separately below.

## 2. Trimming and grouping actual data

Use geometrically short logarithmic height slices L≤log p≤(1+ε)L, for sufficiently small fixed ε>0 depending on η, with L≥cδ R^(1−ρ). There are O(log R) slices. Partition n∈(R,2R] into intervals of length at most ε L/log b (up to rounding), so within a block x_max−x_min≤2ε L where x=n log b. There are O(1+R/L)=O(R^ρ) blocks per height slice (when L much larger than R, no candidates by p²|X+c and the trivial size bound).

Fix radical U and assign each q|U to its retained offset/type, at cost O_menu(1)^ω(U); the same prime cannot belong to two assigned subsets. One can first trim the retained divisors down by single prime factors until their total log mass lies between (2+η/2)L and (2+η/2)L+log U. This is possible from M≥(2+η)y and the upper overshoot bound at each prime step; zeroed primes are simply omitted from the new radical. Since log U≤γ log R=o(L), the trimmed total log mass is O_η(L). Thus after trimming one need not pay a grid count depending on the whole potentially much larger cofactor log height.

For each retained q choose absolute log-valuation mesh τ=ε L/(1+ω(U)); round v_q(V_a)log q or v_q(W_d)log q downward to a nonnegative multiple of τ. The total rounded mass is still ≥(2+η/2−ε)L. The grid indices are nonnegative integers with sum O_η((1+ω(U))/ε), so their number is O_{η,ε}(1)^ω(U), by the stars-and-bars binomial bound. Primorial growth ω(U)=O_γ(log R/loglog R) makes all assignment and grid factors R^o(1), even without a fixed support cardinality. The set of radicals U≤R^γ has at most R^γ elements. Candidates in a fixed grid have the rounded lower mass simultaneously valid at their respective assigned primes.

## 3. Three-coordinate determinant with actual local forms

Use integer vectors

    z=(1, p², X+c) = (1,p²,p² C).

Assume three candidate vectors in the same fixed height slice, exponent block, radical/assignment/valuation grid are independent over Q. Let Δ be their nonzero integer determinant. The archimedean Leibniz expansion gives (for large R)

    log |Δ| ≤ 2y_max+x_max+O_{b,c}(1).

At each q|b choose rows 1,p²,(X+c)−c=X. This is unimodular. The last row contains values divisible q^(n_min v_q(b)), so v_q(Δ)log q≥n_min v_q(b)log q. At an assigned cofactor-neighbor prime q for offset a, choose instead last row (X+c)−a p²=p²(C−a), first two unchanged. Again unimodular; q-adic divisibility includes the fixed rounded valuation of V_a. At an assigned prime-neighbor q for offset d, replace middle row p² by p²−d²=(p−d)(p+d), leaving first/last unchanged; this includes the fixed rounded valuation of W_d. All coordinates remain integers; no issues at q dividing offsets or c.

If q|b is also an assigned neighbor prime, both needed valuations appear in distinct rows of one local basis. For a prime-neighbor assignment use rows 1,p²−d²,X, with unimodular transformation. For a cofactor-neighbor assignment use rows 1,X,(X+c)−a p². The transformation determinant is ±a, nonzero since offsets a are nonzero. Thus the local determinant lower bound includes BOTH n_min v_q(b) and the rounded cofactor-neighbor valuation, with only fixed loss v_q(a). Over the finitely many q|b and fixed offsets this loss is O_menu,b(1) in logarithmic mass. No restriction on overlaps with b is needed.

Thus the product of local divisibilities gives

    log |Δ| ≥ x_min + (2+η/2−ε)L − O_menu,b(1).

But arch gives log |Δ| ≤ x_min+2(1+ε)L+2ε L+O(1), a contradiction for ε sufficiently small compared with η. Hence all z in the grid span a proper rational subspace.

The graph-production argument only uses the actual cofactor identity and actual retained divisibilities; it neither presumes a rational profile nor invokes the previous graph-counting theorem. Covering by these three-coordinate subspaces is R^(γ+ρ+o(1)).

## 4. Counting each resulting actual graph

A proper subspace gives a nontrivial relation α+β p²+ζ(X+c)=0. Choose integer coefficients α,β,ζ as bounded cofactors of at most two independent actual rows, or direct relation if rank one. Since all coordinates are ≤exp(O_b(R)), log coefficient magnitude is O_b(R). If ζ=0, at most one prime p is permitted (and hence at most one native row). Otherwise set

    X+c=A+B p²,  A=−α/ζ, B=−β/ζ.

If A≠0, actual p² contact implies p²|α as an integer (since ζ(X+c)+βp²=−α). Thus every actual p divides the nonzero coefficient α, giving O(R/L)=O(R^ρ) distinct primes, hence rows, in this graph. If A=0, the exact cofactor C=B is fixed and is a positive integer whenever there is any actual point. Thus b^n=B p²−c is an integer-polynomial graph with two distinct roots (c≠0), and the uniform two-root S-unit bound of the independently audited rational graph theorem applies: B is arbitrary, but the content of this polynomial divides b^n, and outside b it is primitive at each prime. Equivalently directly use Beukers–Schlickewei's rank bound after Gauss norm equality at the two roots, as in actual-squareowner-rational-graph-uniform-unit-resonance-0900.md. It gives O_b(1) possible integer p regardless B. This includes the separately omitted zero neighbor value C=a. The homogeneous native restriction is only used to turn a distinct-prime bound into a distinct-row bound in the nonresonant branch.

Multiplying R^(γ+ρ+o(1)) graphs by O(R^ρ) proves (1). For exp-height primes the bound becomes R^(γ+o), substantially stronger than the 3/4 exponent loss for arbitrary rational graphs; it comes from exact linearity in p² and the actual contact. This remains a smooth-neighbor condition on the actual prime/cofactor pair, not a generic native-owner exclusion or fixed-shift closure.
