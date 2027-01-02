# Diagonal determinant on individual cyclotomic layers, with private cofactor divisibility

A generalization of the independently audited three-coordinate actual factorization determinant. The key archimedean/base cancellation survives for every fixed monic polynomial by adding its lower monomials; irreducible cyclotomic factors then give exact resultant-divisor locks. This works on an individual primitive polynomial layer, not merely the whole shifted power, and so excludes specified repeated owners that may be genuinely intermediate in the entire original power because other layers are much larger.

## 1. Main cyclotomic theorem

Fix integer b≥2 and positive integer D. Let h∈(R,2R], B=b^h, N=F(B) with F=Φ_D monic irreducible of fixed degree d. Write any actual positive integer factorization N=P C, with log C∈[Z,2Z], Z=R^β, fixed 0<β<1. Choose finite fixed menus of nonzero signed integer offsets d0 for P and a0 for C, and actual retained divisors of the nonzero neighbors P−d0 and C−a0. Let U be their combined retained support radical, with U≤R^γ for fixed γ≥0. Within each menu assign an overlapping prime to one offset of greatest retained valuation (loss from other offsets bounded by the fixed differences); across the two menus allow the simultaneous overlap credit described below. At primes dividing b cap P-neighbor contributions as in §2. Let M be the effective retained logarithmic mass.

If M≥(1+η) log C for a fixed η>0, then the count of actual exponents h is

    R^(γ+2−2β+o(1)).                                   (1)

In particular this is density zero whenever β>(1+γ)/2. It applies to each fixed D, and to arbitrary integer factors P, not only prime powers. If P=A^e is an actual integer power with arbitrary e≥2 and the retained neighbors instead use A−d0 for d0∈{−1,+1}, the same conclusion holds with A-neighbor valuations and only a parity split for e. Treat all selected P,C choices as actual; the count concerns rows where at least one qualifies.

For D>1 and fixed b, Φ_D(b^h) is an actual factor of b^(Dh)−1, and in the appropriate cyclotomic plus family an actual factor of the corresponding b^(D h/2)+1 where defined. For D with φ(D)<D, an owner near the maximal power height of this layer (C subexponential) can be far intermediate in the full power. The theorem detects the stated actual neighbor mass of this layer; it makes no claim that every layer owner has that much smooth neighbor mass.

## 2. Exact determinant for any fixed monic polynomial

It suffices here that F(T)=T^d+Σ_(j<d) a_j T^j is monic, of fixed positive degree d, with fixed coefficients and F(0)≠0. Its values F(B)>0 naturally for large h. Use the d+2 monomial vector

    v=(1,B,…,B^(d−1), PC,C).

The total logarithmic infinite coordinate sum is [d(d+1)/2]h log b+log C+O_F(1), because PC=F(B)=B^d(1+O_F(1/B)). At each base prime q|b, replace PC by PC−Σ_(j<d)a_j B^j=B^d, a unimodular integral transformation. The guaranteed summed valuation gains [d(d+1)/2] h v_q(b), so their logarithmic sum over q|b cancels the entire leading infinite sum.

At a nonbase retained prime, if it divides a P-neighbor P−d0, use PC−d0 C in place of PC. If it divides a C-neighbor C−a0, use C−a0 in place of C. Both changes may be made simultaneously at a prime assigned to one offset in each menu: retain the lower monomials, and replace the last two by PC−d0 C, C−a0 (order unimportant). This has determinant ±1, since the transformation is triangular in PC,C over the earlier coordinates including 1. It gains the sum of both actual retained valuations without double-counting any nonexistent local condition. If uses occur only in one menu, keep the other coordinate unchanged as appropriate.

At a base prime q|b retain the higher monomial basis including B^d. For a C-neighbor assignment, replace C by C−a0, gaining its full retained valuation. For a P-neighbor assignment with positive retained q valuation, q∤P is needed to ensure d0 is a q-unit. In the cyclotomic case D≥1, F(0)=±1, so F(B) is a q-unit and P,C are units, hence this holds automatically. More generally omit base primes where P or d0 is not a unit. Then the identity

    d0(C−F(0)/d0)=F(B)−F(0)−(P−d0)C

gives v_q(C−F(0)/d0)≥min(h v_q(b), v_q(P−d0)), since F(B)−F(0) is divisible by B. The change of C coordinate is q-adically integral and determinant one. Count the P-neighbor retained valuation only up to h v_q(b). If both menus assign the same base prime, use whichever of the two available capped/uncapped C-coordinate translations yields the larger retained valuation; one cannot credit both in this one remaining coordinate. This defines the effective M: full sum at nonbase primes, max of capped P and full C contributions at base primes.

For P=A^e with root offsets d0=±1, replace every occurrence of the offset on P by d0^e. The identity P−d0^e divisible by A−d0 supplies the actual retained valuation. Since d0^e depends only on exponent parity, splitting into two parity choices fixes all forms in a bin, regardless of the size or compositeness of e and A.

The total infinite upper sum minus the finite valuation lower sum is now ≤log C−M+O_F(1). This is the same sharp cofactor height threshold as in the original three-coordinate case. It does not depend on d beyond fixed constants and the number of coordinates.

## 3. Short-bin grid and fixed-resultant divisor lock

Choose exponent bins of width H0=floor(Z exp(−K log R/loglog R)) with a sufficiently large absolute K for the uniform divisor bound τ(Dh) (fixed D). Thus H0=Z R^−o, grows, and there are R/Z·R^o bins. Choose a fixed number of log C bins of width εZ within [Z,2Z]. Trim the useful actual retained mass to O(Z) while preserving M≥(1+η/2) log C: split overlapping assignments if needed, deleting individual prime factors of each retained divisor until the target reached, with any overshoot at most O(log U) because base max and caps change by at most the deleted prime log at each step. At base prime caps one may first decrease the retained exponent to its credited value; when both assignments occur retain only the one credited maximum. The fixed overlaps then pose no issue. Fix U and all retained prime menu assignments, and mesh retained logarithmic valuations downward with step εZ/(1+ω(U)). The grid count is constant^ω(U) by stars-and-bars; downward losses and arch/base extrema variations are O_F(εZ+H0). With sufficiently small ε all have strict gap ≫Z. If d+2 vectors were independent in a bin, their nonzero integer determinant's infinite upper bound and local bounds after the displayed q-unit basis changes would give product of absolute values over selected places <1, contradicting the product formula (omitted primes see integer coordinates). Therefore each bin spans a proper rational subspace. There are R^(γ+o(1)) times O(R/Z·R^o(1)) such subspaces.

Choose an integer relation from actual independent vectors in the bin: if row rank s<d+2, choose s pivot columns and one nonpivot, solve their linear dependence by Cramer's rule. Integer coefficients can be taken as signed s×s minors, with logarithmic height O_F(R) since all coordinates have log O_F(R). (The first coordinate 1 ensures s≥1.) This gives

    A(B)+V C=0,  deg A≤d,

where A(T)=u_d F(T)+Σ_(j<d)u_j T^j and the polynomial coefficient heights as well as V have logarithm O_F(R). The nontrivial vector relation cannot have A identically zero, V zero simultaneously, since F monic degree d. If V=0, at most d roots B occur and hence at most d exponent rows, unless A≡0 (excluded). If A≡0,V≠0, no positive C occurs.

Now assume F irreducible. If F divides A, then A=kF for a nonzero integer k (degree bound and monicity). Hence P=−V/k is fixed in the bin. If F does not divide A, then gcd(F,A)=1 over Q, and Res(F,A) is a nonzero integer with log absolute value O_F(R) by its fixed Sylvester determinant. The actual C divides both F(B) and A(B)=−V C, and hence divides this resultant by the integral polynomial Bézout identity. Thus

    C | Res(F,A),   log|Res(F,A)|=O_F(R).               (2)

This is an exact divisor lock valid at arbitrary retained support, not a rational graph approximation.

## 4. Private high-order mass for every cyclotomic layer row in a short bin

Return to F=Φ_D. Every actual N=Φ_D(b^h) divides b^(Dh)−1. For odd prime q|N, r_q=ord_q b divides Dh. The prime q has full native exact valuation v_q(b^r_q−1) in Φ_{r_q}(b), since it divides no smaller-index factor. LTE gives v_q(N)≤v_q(b^r_q−1)+v_q(Dh). Prime 2 contributes at most O_b,D(log R) when b odd, otherwise is absent. Consequently the total log mass of all prime powers dividing N with r_q≤D H0 is at most

    Σ_(r|Dh, r≤D H0) log Φ_r(b) + log(Dh) + O_b,D(log R)
       ≪_b,D H0 τ(Dh)+log R = o(Z),

using log Φ_r(b)≤r log b, uniformly in h. Thus every actual C with log C≥Z has a selected high-order divisor C_hi of log mass at least (1−o(1))Z, all whose primes have order >D H0.

For two distinct exponents h,h′ in the same bin, any shared prime q dividing both F(b^h), F(b^h′) satisfies r_q|Dh and r_q|Dh′, hence r_q|D(h−h′), impossible if r_q>D H0. Thus all selected C_hi are pairwise coprime across distinct rows within one bin. In (2) their product divides the fixed resultant, giving O(R/Z) such rows per bin. If P is fixed instead, log P=log N−log C≍R, so P also contains a prime of order>D H0 by the identical low-order mass bound. Fixed P can therefore occur at most once in the bin. These arguments apply even with arbitrary composite P,A^e and do not require a native or ordinary owner uniqueness assumption. Multiplying O(R/Z) row count by R^(γ+o(1)) support/grid count and R/Z·R^o exponent bins proves (1).

## 5. Noncyclotomic irreducible polynomials, with explicitly stronger hypotheses

The determinant and resultant lock in §§2–3 apply to any fixed irreducible monic F with F(0)≠0. A weaker private-order count is possible without assuming roots of unity. Suppose F(b^s)≠0 for every integer s≥0 (automatic for irreducible degree≥2, or exclude the dependent linear case). Take H0=floor(Z^(1/2) exp(−√logR)), giving R/Z^(1/2)·R^o bins. For an odd q∤b with order r≤H0 dividing F(b^h), q divides F(b^(h mod r)), a nonzero integer of log absolute size O_F(r). At fixed h, summing over all r≤H0 bounds the logarithmic RADICAL mass of all low-order q by O_F(H0²)=o(Z). Base primes contribute only bounded radical mass (and may be removed from this selection).

Assume the actual C has log rad C≫Z, and also that P contains at least one prime of order>H0, or that log rad P≫Z, which by the preceding low-order bound guarantees such a prime. For instance actual prime power P=p^e with fixed e≥2 and log C=O(R^β) has log p≍R, so q=p cannot have order r≤H0 by its divisibility in F(b^(h mod r)). These are explicit hypotheses, not claims about arbitrary variable depths/noncyclotomic roots.

Select from each C its squarefree high-order radical part, of log mass ≫Z. Each prime q of order>H0 can occur in at most d distinct rows in a bin, because the residues b^h modq are distinct for any two h of gap≤H0 and at most d roots of F exist modulo q (F is monic). Thus the product of selected parts over all rows divides |Res(F,A)|^d in the nonzero-resultant case, proving O(R/Z) rows. If P fixed, one of its selected high-order primes restricts its occurrence to ≤d rows. Therefore, under these extra radical/high-root hypotheses on actual factorizations, the count is

    R^(γ+2−3β/2+o(1)),

density zero for β>2(1+γ)/3. No low-order high-valuation claim is made for general F. This optional noncyclotomic extension covers fixed-depth prime owners and cofactor radicals of comparable logarithmic size.

## 6. Growing cyclotomic D with scaled relation coefficients

The cyclotomic theorem remains uniform when d=φ(D)≤R^κ for fixed κ≥0, assuming β>2κ and the same fixed retained-margin and support parameters. Here D≪d loglog(3d) and D/(d+1)^2 is bounded absolutely. Replace the exponent-bin width by

    H0=floor(Z/(d+1)^2 · exp(−K log R/loglog R)).

It grows for β>2κ. Variation in the infinite/base sums is O_b(d² H0), negligible relative Z. The arch estimate log Φ_D(B)=d log B+O(1) is uniform in D and integer B≥2 by Möbius inversion and the convergent sum of |log(1−b^(−j))| over j≥1. Unit-circle roots also give coefficient maximum ≤2^d, logarithmic height O(d). All local forms in §2 are unchanged. Grid loss still O(εZ) because each retained prime contributes to at most two nonbase coordinate forms or one extra base form; determinant factorial loss O(d log d)=o(Z). Low-order mass remains o(Z), since D H0 τ(Dh)=o(Z) uniformly using D/(d+1)^2 bounded and τ(Dh)≤exp(O_κ(log R/loglog R)).

For the relation-height bound, globally subtract the lower monomials from PC to obtain columns (1,B,…,B^d,C), then scale each B^j column by b^(−j h0) where h0 is the first exponent in its bin. Rank deficiency is unchanged, and the scaled entries are integers (1,T,…,T^d,C) with T=b^(h−h0)≤b^H0. A Cramer-minor relation has coefficient log height O_b(d² H0+Z+d log d): the C-column occurs at most once in each product of a minor, its size exp(O(Z)); the polynomial columns cost O(d² H0). Replace T by B/b^h0 and multiply the entire relation by b^(d h0) to get A(B)+V C=0 with integer coefficients of log height O_b(dR). For a nonzero resultant, log|Res(F,A)|=O_b(d² R) by its Sylvester determinant (degree≤d and coefficient log bound O(dR)). If V=0 there are at most d exponent rows; the private-component argument for fixed P is unchanged.

There are O(R/Z · d² R^o(1)) exponent bins, R^(γ+o(1)) support/grids per bin, and O(d² R/Z) rows per resultant lock; hence for each D the total count is

    R^(γ+4κ+2−2β+o(1)).

If D=R^o(1), all degree losses are subpowers and the original exponent γ+2−2β remains valid (also across any menu of R^o(1) such D). For all D with φ(D)≤R^κ the additional menu cardinality R^(κ+o(1)) can be summed if desired. No new smoothness or height assumption on the cyclotomic coefficients is necessary.

## 7. Unrestricted full-valuation cofactor lock for arbitrary fixed irreducible F

The radical condition in §5 can be avoided entirely in the density-zero range by shortening exponent bins and using the least common multiple of several actual cofactors. Assume F fixed monic irreducible with F(0)≠0. For any distinct positive exponents h1<h2, put s=h2−h1. Both F(b^h1) and F(b^h2) equal evaluations at T=b^h1 of the polynomials F(T) and F(b^s T). Their resultant is nonzero: if the two polynomials shared a factor, irreducibility of F and equality of degrees would force F(b^s T)=k F(T), and comparing their nonzero constant terms gives k=1, contradicting the leading coefficient b^(ds)>1. The resultant's log absolute size is O_F,b(s+1) by the fixed-size Sylvester determinant. The integral Bézout identity therefore gives

    log gcd(F(b^h1), F(b^h2)) ≪_F,b s+1.              (3)

For F(T)=T+c this is also immediate by subtraction, since gcd(b^h1+c,b^h2+c) divides |c|(b^s−1). Equation (3) counts **full** valuations, not merely the radical.

Keep the same determinant margin M≥(1+η)log C with log C∈[Z,2Z], Z=R^β; choose 2/3<β<1 for the useful density result. Mesh exponent bins instead at width

    H0=floor(c_* Z²/R),

for sufficiently small fixed c_*>0 depending on b,F and the coefficient-height constant in §3. These bins grow, H0=o(Z), and determinant losses remain smaller than before. The number of bins is O(R²/Z²). Fix one resulting relation A(B)+V C=0 as in §3 with nonzero resultant integer K=Res(F,A), log|K|≤C0 R uniformly.

For any k distinct candidate exponents in this bin, their actual C_i all divide |K| and have log C_i≥Z. For arbitrary positive integers the valuation-by-valuation inequality
    log lcm(C_1,…,C_k) ≥ Σ_i log C_i − Σ_{i<j} log gcd(C_i,C_j)
holds, since for a prime with valuations sorted descending the pair sum contains every nonmaximum valuation at least once. Apply (3) to bound each pair gcd by O_F,b(H0+1) logarithmically. Thus
    C0 R ≥ log lcm(C_i) ≥ k Z − C1 k²(H0+1).
If there are at least k=ceil(C2 R/Z) candidate rows, choose exactly that many, with C2>C0+2 fixed. For c_* sufficiently small, the right side exceeds C0 R for all large R, since k² H0≤(C2+1)^2 c_* R and k²=o(R) when β>1/2. Contradiction. Hence each nonzero-resultant relation supplies O(R/Z) rows.

If A is proportional to F then P fixed. Since log P≍R and any pair of original N rows in the bin has logarithmic gcd O(H0)=o(R), such fixed P occurs at most once, with no native/ordinary/prime-root condition. A fixed C cannot occur in two rows either, because log C≥Z≫H0. The remaining V=0 root cases give O_F(1) rows. Multiplying the support/grid count and O(R²/Z²) bins by O(R/Z) yields

    R^(γ+3−3β+o(1)),

density zero for β>(2+γ)/3. This handles ALL positive integer factorizations F(b^h)=P C under the actual neighbor-mass condition, arbitrary full valuations in C and P, and arbitrary e≥2 with P=A^e for root offsets ±1, with no radical-mass, order, or uniqueness assumption. At base primes q where offsets are not units simply omit the affected P-neighbor contributions as specified in §2.

An alternative private-mass proof for the shorter bins H0≪sqrt Z uses the common integer ∏_{s≤H0}|Res(F(T),F(b^s T))| of log size O(H0²). From each actual C remove at most its valuation at each prime in this common integer; their total removed log mass is O(H0²)=o(Z) if the bin width is sqrt Z·o(1). Remaining selected divisors from two distinct rows are pairwise coprime, because a shared prime of higher valuation in both would exceed the valuation in the appropriate gap resultant. The same divisor lock gives O(R/Z) per bin and exponent γ+2−3β/2+o(1), now without the prior radical/high-root hypotheses. For β>2/3 the wider lcm-subset argument above is stronger. Neither method asserts any global small-order mass restriction for independent shifts.
