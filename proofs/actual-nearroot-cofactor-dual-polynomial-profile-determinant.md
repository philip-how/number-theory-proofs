# Actual near-root cofactor dual polynomial-profile determinant

2 January 2027. This dualizes the independently audited actual polynomial-profile/resultant vertical elimination theorem from small p to small literal complementary cofactor C. It handles arbitrary fixed polynomial expressions in the actual exponential prime p, cofactor C and exponent n, not just the linear neighbors. The p-to-p² norm transfer has a separate nonzero-even-part branch to avoid losing actual divisibility when the conjugate value vanishes.

## Statement

Fix integer b≥2, nonzero signed integer c, and a finite menu of nonzero integral polynomials F_i(U,P,T) in three variables. For actual n∈[R,2R], X=b^n and prime p²|X+c, put C=(X+c)/p²>0. Assume log C≤O(R^α) with fixed 0<α<β≤1 (hence p has exponential height automatically). For each nonzero physical F_i(C,p,n), retain any positive divisor V_i of its absolute value, omitting base primes q|b. Put M=log lcm V_i, U=rad(lcm V_i). Assume M≥δR^β (δ>0 fixed), U≤R^γ. Then the number of distinct actual exponent rows is

    O(R^(1−β+γ+α+o(1))).                            (1)

In particular β>γ+α gives power-saving density zero for integer rows and relative-density zero on prime rows. No native-order, ordinary-owner, or smooth support assumption on p or C is needed. The retained mass condition is actual and not known for a generic owner. It permits p itself exponential and arbitrary mixed polynomial neighbor profiles.

## 1. Norm transfer to a nonzero polynomial in X,C,n

Write each F_i(U,P,T)=E_i(U,P²,T)+P O_i(U,P²,T), with E_i,O_i fixed integer polynomials. Its norm under P↦−P is

    N_i(U,P²,T)=F_i(U,P,T) F_i(U,−P,T)
              = E_i(U,P²,T)²−P² O_i(U,P²,T)²,

a nonzero polynomial in (U,P²,T) because F_i is nonzero. At any actual row where the original F_i(C,p,n)≠0, choose one of the following two transforms:

* If F_i(C,−p,n)≠0, use N_i(C,p²,n). It is a nonzero integer multiple of the original physical F_i(C,p,n).
* If F_i(C,−p,n)=0, then E_i(C,p²,n)=p O_i(C,p²,n), hence F_i(C,p,n)=2 E_i(C,p²,n)≠0. Use 2E_i itself, a nonzero physical value (and nonzero polynomial for any active such branch).

For each neighbor choose one transform in its active branch, with only a fixed finite number of simultaneous choices across the menu. One may group by that finite choice; inactive neighbors can be omitted. Substitute P²=(X+c)/C into the chosen polynomial and multiply by C^K, K fixed sufficiently large from all degrees. The results G_i(X,C,n) are integral polynomials, nonzero globally by injectivity of the rational substitution (inverse X=C P²−c), and at every active actual row are nonzero integers divisible by the original F_i(C,p,n). In particular all selected retained divisibilities survive, even if some retained primes divide C. No assumption q∤C or q∤p is required in this transfer. (At these exponential p heights and U≤R^γ, a retained q cannot equal p anyway.)

This step is necessary because blindly taking norms could create a zero physical value even when the original retained value was nonzero; the even-part branch removes that issue.

## 2. First determinant in small coordinates (C,n) and X

Repeat the exact grouping of actual-polynomial-cofactor-profiles-resultant-vertical-elimination.md: assign each retained q to maximal valuation, trim total mass to between L=δR^β and L+log U, round down on mesh εL/(1+ω(U)), and group n in intervals of width cL with small constant depending only fixed grids/base. This gives R^(1−β+γ+o(1)) groups. Add the fixed norm/even-part branch choices above.

Choose a fixed rectangular monomial grid X^j C^u T^v containing all transformed G_i supports. Let S0=sum j over its coordinates counted with multiplicity. Since C has logarithmic height O(R^α) and n polynomial height, the arch determinant bound is S0 x_max+O(R^α), x=n log b. At each q|b original rows give S0 x_min in total log mass. Retained primes omit b. At an assigned q, change one row to the fixed polynomial G_i, determinant multiplier a chosen fixed nonzero coefficient, so obtain the rounded retained valuation loss O_menu(1) summed over assigned primes. Thus every group has a proper subspace by the same determinant contradiction, since x_max−x_min is a sufficiently small constant times L and R^α=o(L). This gives a nonzero relation H(X,C,n)=sum_j A_j(C,n) X^j of fixed degrees.

Where some evaluated coefficient A_j(C,n)≠0, the independently audited coefficient-height-independent nonlinear graph census (bounded auxiliary integer vectors) bounds distinct n by O(R^α) because log C=O(R^α) and n polynomial height. This does not require p uniqueness or polynomial height of p.

## 3. Vertical transfer in the small (C,n) plane and second determinant

For remaining rows all A_j(C,n)=0, so choose a NEW nonzero integer polynomial V(C,T) of fixed grid degrees vanishing on all of them by minors of the small monomial matrix in (C,n) only. Its log coefficient height is O(R^α). Factor into primitive irreducibles over Q; fixed-degree factor height bounds preserve O(R^α). Components depending only on n give finitely many exponents. Components depending only on C give finitely many cofactors. For every fixed positive integer C, the polynomial graph b^n=C p²−c has at least two distinct roots (c≠0); the independently audited uniform integer-polynomial two-unit lemma in actual-squareowner-rational-graph-uniform-unit-resonance.md gives uniformly O_b(1) integer p and distinct exponents, regardless of the magnitude of C. Indeed the content of that polynomial must divide b^n when solutions exist, so outside b its Gauss norm is primitive as required. This argument does not use any ordinary period.

For a remaining irreducible V0(C,T) involving both variables, form R_i(X,C)=Res_T(V0(C,T), G_i(X,C,T)) for each transformed active neighbor. Its degrees are bounded and log coefficient height O(R^α) by fixed-size Sylvester determinant. If identically zero, primitivity and irreducibility of V0 over Q(C)[T], preserved over the purely transcendental extension Q(C,X), give V0|G_i over Q[C,X,T]. Then G_i vanishes at all actual points on this component, contradicting its nonzero physical value guaranteed in §1. Thus active R_i is nonzero.

Discard finitely many C annihilating the leading T coefficient of V0; fixed-C rows uniformly bounded as above. At every other actual row V0(C,T) has factor T−n over Z[T], its nominal degree retained. Resultant multiplication/specialization gives integer divisibility G_i(X,C,n)|R_i(X,C), even if the latter vanishes (nominal degree specialization introduces only the usual leading coefficient factor, and here V0 degree retained). If some active resultant value is zero, this already supplies a nonzero polynomial relation in X,C: coefficient-band census O(R^α) when some evaluated X coefficient nonzero, and finite C roots of a nonzero coefficient polynomial otherwise, each fixed-C uniformly bounded. Handle these zero-value branches separately.

For all remaining rows the same retained divisors divide the corresponding nonzero R_i(X,C). No new grouping, radical budget, or physical block is needed. Repeat determinant on a fixed rectangular X^j C^u grid including all possible resultant supports; choose the original n block constant small enough for both grids (bounded solely by original fixed degrees). At q|b use base mass as before; at retained q use fixed nonzero coefficient of the chosen R_i, total coefficient valuation loss O(R^α)=o(L). Arch cost O(R^α) beyond X-degree sum. Thus a second nonzero relation J(X,C)=sum_j B_j(C) X^j=0 holds. Its nonvertical rows count O(R^α) by the same census; its vertical rows have C in a fixed-degree finite set, each giving uniformly bounded actual rows by the two-root polynomial count.

Number of components and branches bounded by original fixed menu and degrees. Therefore each original group contributes O(R^α) distinct exponents. Multiplying by R^(1−β+γ+o) proves (1).

This is the direct complementary-cofactor counterpart of the earlier small-prime-height arbitrary polynomial-profile theorem. For near-root C with log C≤R^α and retained neighbor mass just R^β, any β>α+γ suffices, even if retained p-neighbor mass is a vanishing fraction of log p. No generic retained mass or fixed-shift closure is asserted.
