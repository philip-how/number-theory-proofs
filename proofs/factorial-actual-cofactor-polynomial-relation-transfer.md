# Exact polynomial relation transfer from actual erased cofactors to inverse erasures

2 Jan 2027, 08:30 pass. Elementary literal factorial modulus and integer-height argument, independent of Kummer, p-adic logarithms, and repeated-owner gap estimates. New pointwise multi-row relation constraints; no unrestricted isolated squareowner exclusion.

Let X be a large positive integer. Take any finite collection of genuine rows n_i≥X and nonzero signed shifts c_i with n_i!+c_i>0. Let a_i be ANY literal positive divisor of n_i!+c_i, and set the normalized actual erased cofactor

    Q_i=(n_i!+c_i)/(c_i a_i)=(1+n_i!/c_i)/a_i,
    R_i=1/a_i.

The a_i can be arbitrary integers, including small factors of c_i; exterior primes are only needed for the specialized linear corollary below. Let C be the lcm of |c_i| over active labels, M=X!/gcd(X!,C), a positive integer. If P∈Z[Y_1,...,Y_k] is a nonzero integer polynomial, denote by d_i the max individual degree in variable i, and ||P||_1 the sum of absolute values of all coefficients. Put A=∏ a_i^{d_i}. Then

    A P(Q_1,...,Q_k) ≡ A P(R_1,...,R_k) mod M,             (1)

where left is interpreted at each local prime power of M (a rational number integral there) and the right is an ordinary integer. Indeed for each q|M, n_i!/c_i is integral with valuation≥v_q(X!)−v_q(C)=v_q(M). Thus B_i=1+n_i!/c_i is congruent1 modulo q^{v_q M}. Expand A P(Q) as an integer-coefficient polynomial in B_i, since every monomial Q^e is multiplied by ∏ a_i^{d_i−e_i}, an integer. Subtract evaluation at B_i=1 to get (1). Importantly the a_i need NOT be units at q, since they have already been cleared exactly.

Consequently if

    P(Q)=0,   log ||P||_1 + Σ_i d_i log a_i < log M,       (2)

then P(R)=0 exactly in Q. Indeed the integer A P(R) is divisible by M from (1), and its absolute value is at most ||P||_1 A (each |R_i|≤1), strictly smaller than M by (2). The same argument works for any prescribed rational target P(Q)=b/d by clearing its denominator and subtracting constant, charging coefficient norm of resulting integer polynomial. More generally if A P(Q) itself is an integer with absolute value ≤H and A||P||_1+H<M, (1) forces equality P(Q)=P(R), not merely congruence. No coefficient independence or restriction on number of physical rows; only the explicit height budget matters.

For fixed finite shifts C is fixed. More strongly, if ALL shifts satisfy |c_i|≤X^B for fixed B, even the arbitrary lcm C loses only O_B(X) of logarithmic factorial mass: Σ_(q≤X) min(v_qX!,v_q C)log q≤B log X·π(X)=O_B(X). Thus

    log M=(1+o(1))X log X                                 (3)

uniformly in the menu cardinality and choice of polynomial-height shifts. For any fixed 0≤β<1 and log(2+|c_i|)≤X^β uniformly, one has log M≥(1−β−o(1)) X log X: restrict to q≤X^(1−β−δ) for arbitrary fixed small δ>0, whose factorial valuation mass is (1−β−δ+o(1))XlogX by PNT/Mertens and Legendre; subtract C valuations costing at most X^β π(X^(1−β−δ))=o(X). Let δ→0 after X. Hence the height budget in (2) remains of factorial scale even for enormous menus of moving shifts. This is pointwise, no discarded rows.

## Linear dissociated code for actual squareowner cofactors

Suppose active a_i=p_i^{h_i} with h_i≥2 and DISTINCT exterior primes p_i>n_i≥X. If a linear relation P(Y)=b_0+∑_(i=1)^k b_i Y_i has each active b_i a nonzero integer with p_i^{h_i}∤b_i, and

    log(|b_0|+Σ_i |b_i|) + Σ_i h_i log p_i < log M,

then P(Q)≠0. Otherwise the preceding transfer says b_0+∑ b_i/p_i^{h_i}=0 rationally. At any active p_i, its own term has negative p_i valuation while every other term is integral, impossible. It suffices that all |b_i|<p_i^{h_i}. The distinctness requirement is only for actually chosen erasure primes, not that any prime is private in the original factorial values (other physical rows may also contain it as an unchosen divisor).

For fixed A>1, ε>0, any polynomial shifts with |c_i|≤X^B, arbitrary rows n_i≥X, genuine distinct p_i≤X^A and actual square erasures a_i=p_i², this excludes every nonzero linear relation with active support k≤(1−ε)X/(2A), all |b_i|<p_i² and |b_0|≤X^C0 for any fixed C0. Since each b_i≤p_i²≤X^{2A}, their coefficient norm contributes O(log X) to the height, while erasure cost≤2Ak log X<(1−ε)X log X. Thus for arbitrary selected actual squareowners across rows (no dyadic restriction needed besides p_i cap), the associated normalized cofactors have no affine relation with these small coefficients on any such support. In particular no signed {−1,0,1} relation and all subset sums over subsets of size ≤(1−ε)X/(4A) are distinct (even allowing differences equal to a polynomial-height integer). This is a linear-scale pointwise dissociated code, much larger than the log X/loglog X support in the distinct mixed multiplicative Yu relation theorem, but for additive relations rather than multiplicative.

For general depths h_i, the exact applicable criterion is the weighted sum of h_i log p_i below log M; no uniform bound on depths or individual cap required. For overlapping prime supports, one can replace distinctness by any coordinate which has a uniquely strictly smallest p-adic valuation among the rational term evaluations, yielding the same rational contradiction. More general polynomial P is ruled out whenever its evaluation on inverse erasures has a uniquely smallest valuation term at some prime; otherwise (2) at least transfers it to an exact algebraic relation among the actual inverse erasures, which can be explicitly checked without enumerating large cofactors. No generic polynomial relation on arbitrary distinct inverse primes is asserted (such relations can indeed hold).

## Short-block stronger formal line rigidity

For actual rows n_i≥n0 := min n_i, set F0=n0!, A_i=n_i!/F0 an integer. Consider the rational affine formal line

    L_i(T)=(1+T A_i/c_i)/a_i,

so Q_i=L_i(F0) and R_i=L_i(0). For any P as above, clear denominators by D=∏ (|c_i| a_i)^{d_i}, and define ℒ(T)=D P(L_1(T),...,L_k(T))∈Z[T]. Its coefficient absolute sum satisfies

    ||ℒ||_1 ≤ ||P||_1 ∏ a_i^{d_i} (|c_i|+A_i)^{d_i}.      (4)

This follows termwise: after clearing, each monomial e contributes product a_i^{d_i−e_i}|c_i|^{d_i−e_i}(c_i+A_i T)^{e_i} up to sign. If P(Q)=0 and the logarithm of the right side of (4) is <log F0, then ℒ(F0)=0 with every integer coefficient strictly less than F0 in magnitude. Modulo F0 the constant coefficient is zero, then divide by T and repeat. Hence ℒ is identically zero, i.e.

    P(L_1(T),...,L_k(T))=0 in Q[T].                        (5)

In particular every derivative/Taylor coefficient in this formal parameter is forced exactly, stronger than just P(R)=0. The only possible relations in this height sector are those vanishing on the actual rational affine line, whose vanishing ideal is explicitly generated by the k−1 linear relations fixing ratios (a_i c_i Y_i−c_i)/A_i (all A_i≠0). For n_i∈[X,X+H], A_i≤(X+H)^H, so this becomes a concrete uniform budget Σ d_i[log a_i+O(log |c_i|+H log(X+H))] +log||P||_1 <log X!. For same row H=0 the much stronger full line criterion thus often retains linear-scale support. It handles arbitrary exact actual cofactor algebraic relations whose coefficients and degree budget are small relative to the factorial logarithmic size, without any local residue model assumptions.

Scope: these are exact actual-owner/cofactor relation obstructions. An arbitrary single actual p² owner can have an algebraically unconstrained huge cofactor, so nothing here forces a relation P or a squarefree row. The proof uses only literal divisibility of factorials, clearing denominators, integer height, and prime valuations. It does not invoke Kummer/character distribution, nor reuse a bounded-degree polynomial image assumption.


## Quantitative gap form for actual normalized integer cofactors

Assume additionally every B_i=1+n_i!/c_i is an integer (true for polynomial-height shifts |c_i|≤X^B if every prime of c_i≤X with sufficient factorial valuation, and in particular all fixed shifts), and every a_i divides B_i exactly, as for exterior prime-square erasures p_i>X which divide F_i+c_i and are coprime to c_i. Hence Q_i integers, possibly signed. For any distinct exterior erasures a_i=p_i^{h_i}, any active integer linear coefficients b_i with p_i^{h_i}∤b_i, and integer target b_0, let V=b_0+Σ b_i Q_i. Put A=∏ p_i^{h_i}, Rlin=b_0+Σ b_i/p_i^{h_i}. The prime-pole argument shows Rlin is not an integer (for any active i). In particular V≠Rlin, and (1) gives the exact nonzero multiple

    A(V−Rlin) ∈ M Z \ {0}.

Thus |V−Rlin|≥M/A, and |V|≥M/A−|Rlin|. For two rows with distinct actual squareowners p,q and normalized integer cofactors Q,Q', take b=(1,−1), b0=0, to obtain

    |Q−Q'|≥ [M−|q²−p²|]/(p² q²).

For polynomial-height actual p,q and fixed shifts, M=X!/O(1), so the gap is at least (1−o(1))X!/ (const·p²q²), uniformly across arbitrary physical rows n_i≥X in the allowed owner size range. This is already meaningful for adjacent/different rows where a tuned owner ratio might otherwise make cofactors almost equal. Likewise polynomial-height rational scaling or fixed-order finite-difference combinations cannot have a residual much smaller than M/A. This is an exact near-relation obstruction for actual erased cofactors, stronger than mere absence of zero linear combinations. No claim that the required small residual occurs for arbitrary squareowners.
