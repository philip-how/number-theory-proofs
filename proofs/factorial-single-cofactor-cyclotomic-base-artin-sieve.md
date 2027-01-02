# Cyclotomic-base Artin sieve: odd Pell indices up to near log n/loglog n at all polynomial prime-owner heights

2 January 2027. This is the strongest version of the preceding unconditional actual single-cofactor small odd-index theorem. Uses the explicitly named primary Lemke Oliver–Smith, Faithful Artin induction and the Chebotarev density theorem, arXiv:2405.08383, Theorem 5.2, now over the moving cyclotomic base with representation degree at most TWO. It improves the previous direct-rational-base cutoff sqrt(log X/loglog X) to log X/loglog X. Sections 7–9 extend the theorem to arbitrary polynomial-height compound erased bases and all odd prime index factors, with an explicitly named Ma parity-mass input for critical cube levels. No GRH and no generic squareowner exclusion.

## 1. Statement and conventions

Fix nonzero integer c, even h>=2, A,B>0, 0<=β<1. For dyad X<=n<=2X prescribe a menu S_X of signed integer s with |s|<=X^B and |S_X|<=X^β. For actual exterior PRIME P>n with P<=X^A, P^h|n!+c, put T=(n!+c)/P^h and E=T+s+sqrt((T+s)^2−1). Let m be its index in the positive norm-one unit group. For any cutoff Ecut(X)=o(log X/loglog X), all odd prime divisors ell∤h of m with ell<=Ecut(X) are excluded simultaneously over all actual P,s outside X^(β+o(1)) physical rows. More generally, at ell<=κ log X/loglog X for a sufficiently small positive fixed κ (depending fixed parameters, including β), the exception count has a fixed power saving over X. For a fixed finite set of such ell, the count is X^β times a fixed polylog.

For h=2 this gives all odd indices in the indicated range. Together with the independently audited affine-square screen (even root would make 2T+2(s±1) an exact square), even roots and norm-minus-one units are excluded generically throughout polynomial owner height. It remains possible that m is 1 (generic target), or has a larger odd prime factor up to the unconditional two-log upper bound O(log²X(loglogX)^2). No squarefree-infinitude result.

The proof uses the earlier note [the rational-base Artin sieve](factorial-single-cofactor-small-odd-index-all-height.md) for the algebraic trace setup, quadratic norm extraction and fixed-triple row fibre. We restate the essential parts here. The changed analytic heart is §§3–6 below.

## 2. Trace setup and the degree-one/two faithful characters over the cyclotomic base

Assume the indicated ell divides m. Then an integral trace k satisfies

    C_ell(k)=2T+2s,      t0=s+c/P^h,
    gamma=t0+sqrt(t0²−1),
    F=Q(ζ_ell), F0=F(gamma), L=F0(gamma^(1/ell)).

The trace polynomial C_ell is integral monic of odd degree ell, zero constant. At P>n>ell and P∤2c, C_ell(Y)-2t0 has the single Newton slope h/ell, hence is irreducible over Q_P since ell∤h. The actual owner P is therefore totally ramified in the degree-ell trace-root field. Also beta0=P^h gamma satisfies monic integer quadratic with reduction roots 0 and 2c distinct modulo P; both gamma branches in Q_P have valuations +/-h. The cyclotomic extension at P≠ell is unramified. Thus gamma is not an ellth power in F0, L/F0 is cyclic of degree ell, and P is tamely totally ramified in L/F0. L/Q is Galois (conjugates gamma or gamma^-1 and roots of unity present).

The trace roots labeled by j mod ell are

    ζ_ell^j gamma^(1/ell)+ζ_ell^(-j) gamma^(-1/ell).

They are distinct. Gal(L/F0)=N cyclic order ell acts by regular translations. Since F=Qζ_ell fixes ζ_ell and [F0:F]≤2, the group Gal(L/F) is either cyclic N (if gamma∈F), or dihedral of order 2ell: the other coset inverts gamma, fixes ζ_ell, so conjugates translations to their inverses; an element of that coset acts by j↦b−j and has order two. This follows directly on the radicals as well. The action on trace roots is faithful over F.

Choose a nontrivial character ψ of N (faithful because ell prime). If F0=F, let χ=ψ, a faithful irreducible linear character of Gal(L/F). Otherwise let χ=Ind_N^Gal(L/F) ψ. Because inversion moves ψ to distinct ψ^-1, this is a faithful irreducible monomial character of degree TWO. Its value at identity is 2, and it vanishes on reflections. In the cyclic case a nonidentity translation has no fixed trace root; in the dihedral case the same is true and every reflection has a unique fixed trace root.

At every good rational q≤X split completely in F, we have Actual C_ell(k)≡2t0 mod q from q|n! and P unit. Thus the Frobenius at every degree-one prime ideal above q acts on the trace roots with at least one fixed root. It must be either identity or reflection (only identity in cyclic case). Therefore χ(Frob) is always nonnegative, either 0 or dχ=χ(1)≤2. If q splits completely F0, the Frobenius lies in N, hence must be identity, giving dχ at EVERY ideal above that rational q. This exact positivity is the analytic gain.

## 3. Uniform conductor over F, relative prime ideals and exceptional set

Write t_F=[F:Q]=ell−1. The integral beta0 polynomial discriminant has log O(log X); cyclotomic compositum inequality gives log Δ_F0 << ell(log X+log ell). As above, in L/F0 ramification occurs only over P and ell: gamma is integral local unit away from P and polynomial X^ell−gamma has unit discriminant away from ell there. At P the extension is tame fully ramified of degree ell, so the relative discriminant exponents at primes above P equal ell−1. At ell gamma is a local unit, and its monic polynomial discriminant gives exponents at most ell v_q(ell). Hence

   log N_(F0/Q) disc(L/F0) <= (ell−1)[F0:Q]log P
                                 + ell[F0:Q]log ell.

All nontrivial characters of the prime cyclic extension L/F0 have the same conductor ideal, since local kernels coincide for every nonzero power. The conductor-discriminant formula gives disc(L/F0)=f_ψ^(ell−1). Therefore

    log N_(F0/Q) f_ψ << ell(log X+log ell).

The precise primary quantity Q_χ in Lemke Oliver–Smith (§4.1, formula before (4.3)) is Δ_F^(dχ) N_(F/Q) f_χ. By the Artin conductor induction formula for χ=Ind ψ (or equality when F0=F), this equals Δ_F0 N_(F0/Q) f_ψ. Thus

    log Q_χ << ell log X

uniformly even as ell grows in our range. The absolute discriminant of L is also bounded by exp(O(ell² log X)) using the earlier relative discriminant calculation.

We take Q=ceil(exp(C1 ell log X)), with large fixed C1 for the bounds and below. Use only rational primes q in the top bin X/2<q<=X that split completely in F, and ALL their degree-one prime ideals of F. For each realized field/candidate χ, take S_i to include all ramified prime ideals in L/F (faithful χ implies conductor positive at every ramified prime, so number <=log Qχ/log2) and every prime ideal over the finitely many BAD top-bin rational primes: divisors of 2c ell P, disc F0, or the polynomial leading coefficient/discriminant of P^h(C_ell(Y)-2t0). Their total rational log prime weight is O(ell(log X+ell+log ell))=O(ell log X), by trace polynomial coefficient growth exp(O(ell)) and Mahler discriminant bound. Hence number of bad top-bin rational primes is O(ell), and their F-ideal count O(ell²)≤O(ell log X) in the claimed range. Taking C1 larger ensures |S_i|<=log Q/log2 as required in Lemke Oliver–Smith Theorem 5.2.

We do NOT discard prime ideals over all polynomial-bad small rational primes: outside the top-bin test there is no need to assert positivity. This is important for the moving base degree. Define acceptable multiplicative f_i on squarefree integral F-ideals by χ_i(Frob) away from S_i, zero on S_i, and zero on nonsquarefree ideals. This exactly matches primary Definition 4.3; χ monomial has entire Artin L-function. On every prime ideal in the stated test support, f_i is nonnegative by §2 and equals dχ at the good rational primes split completely F0.

## 4. Split F0 abundance or small cyclic-field inventory

Use precisely the elementary ordinary Dirichlet high-moment sieve from §8.2 of the preceding note, now in the top rational bin. Write π_top=π(X)-π(X/2)~X/(2log X); let a primitive nontrivial Dirichlet character of conductor ≤Q be exceptional if

    |sum_(X/2<q<=X prime) χ(q)| >= π_top/(100ell²).

Taking j=ceil(2 log Q/log X)+1=O(ell), ordinary primitive LS on products of j primes (coefficient norm-square <=j!π_top^j, length X^j≥Q²) bounds the exceptional character count by

    O(X^j j! (100ell²)^(2j) / π_top^j)
       = exp(O(ell loglog X)).

Each character determines one cyclic Galois kernel field over Q. All characters of F0 are Dirichlet of conductor≤Δ_F0≤Q. If some nontrivial character is exceptional, its cyclic kernel field B0 cannot be contained in F=Qζ_ell: otherwise its conductor divides ell, and uniform Siegel–Walfisz in the top bin for ell<=log X gives a sum o(π_top/ell²). Hence F0=B0 F (since [F0:F]≤2). Each such B0 determines F0 and at most O(ell²) possibilities for the quadratic field Q(gamma), including rational gamma separately if needed (in fact rational gamma gives F0=F and no such exception).

For fixed signed squarefree D determining Q(gamma), actual integer u satisfies ((sP^h+c)^2−P^(2h))=D u². The norm extraction in §6 of preceding note applies: if s≠±1 then

    ((s²−1)P^h+sc)^2 − D(s²−1)u²=c²,

and if s=±1,h even then

    (2sc P^(h/2))² − 2scD u²=−2s c³.

Fixed nonzero rational integer norm, uniform ideal divisor and real/imaginary unit counting at polynomial archimedean height yields O_c(log X) P per D,s. Thus this alternative gives at most X^β exp(O(ell loglog X)) polynomial-log factors candidate (P,s) pairs.

Otherwise no nontrivial character of F0 is exceptional. Orthogonality in the abelian Galois group, ignoring ramified primes with negligible O(ell log X) error, yields

    # {X/2<q<=X split completely F0}
        >= π_top/[F0:Q] − π_top/(100ell²) − O(ell log X).

Uniform Siegel–Walfisz gives # {X/2<q<=X split F}= (1+o(1)) π_top/t_F. Let N0 be the number of all degree-one prime ideals of F over these rational primes; N0=(1+o(1))π_top. The above F0 count, multiplied by t_F ideals per rational prime and with the O(ell²) test-bad ideals removed, shows that at least N0/4 of the test prime ideals give f_i=dχ (since [F0:Q]≤2t_F). Here all errors are negligible relative to N0 uniformly.

## 5. Direct positive long-product Artin LS at small representation degree

Fix ell. Suppose there are M distinct fields L/F realized by actual owners with F0 satisfying the adequate split count, and choose one actual (P,s,n) witness for each. Attach one faithful irreducible monomial χ_i of degree 1 or2 and acceptable f_i as above. Distinct fields over the same F give orthogonal irreducible chars after inflation to their compositum (kernels differ since faithful). Thus exactly diagonal set #E=M and maximum pairing r=1 in Theorem 5.2.

In the primary Lemke Oliver–Smith arXiv:2405.08383, Theorem 5.2, use base degree n_base=t_F, character degree cap d=2, conductor cap Q, and Htest=X^k. The formula applies whenever Htest≥Q^d exp(16 t_F d⁴) and |S_i|≤logQ/log2. It gives

    sum_(Na≤Htest) |sum_i a_i f_i(a)|²
      <= Htest (2d logQ)^(50d² t_F) sum_i |a_i|²
        + Lfac Htest exp(−gap/2) (sum_i |a_i|)^2,

where gap=log(Htest/Q^d) and
    log Lfac =26 d² t_F log(2d logQ)
               +4 sqrt(t_F) d² sqrt(gap) +8 t_F d² sqrt(logQ).

Choose k as the ceiling of

    [d logQ + 2000(t_F d⁴ + t_F d² sqrt(log Q)
               + t_F d² log(2d logQ) + log M + 1)] / log X.

Then the lower gap implies log Lfac+logM<=gap/2 term by term: sqrt-gap term ≤gap/8 since gap≥2000 t_F d⁴, and the other three terms each ≤gap/8. Thus Cauchy controls the second term by Htest sum_i |a_i|² and duality implies, for any ideal coefficients b_a of norm-support ≤Htest,

    sum_i |sum_a b_a f_i(a)|²
        <= Htest[(2d logQ)^(50d² t_F)+1] sum_a |b_a|².

Take b_a=1 on squarefree products of k DISTINCT prime ideals from the full top-bin degree-one support of size N0, zero otherwise. All products are distinct ideals by unique ideal factorization, even if some selected ideals lie over the same rational prime (norms may repeat; the inequality sums ideals, NOT distinct norms). Each product has norm≤X^k=Htest. Support size N=binom(N0,k). Every f_i on the support is nonnegative. Since at least N0/4 of its prime ideals have f_i=dχ≥1,

    sum_a b_a f_i(a) >= binom(N0/4,k) >= (N0/8)^k/k! >=8^(−k) N

for k≪N0 (integer rounding harmless). The dual inequality therefore yields

    M <= 8^(2k) (Htest/N) [(2d logQ)^(50d² t_F)+1].     (*)

Since logQ=O(ell logX), d=2, t_F=ell−1, as long as ell<=logX and logM<=logX, the chosen k is O(ell+1). In fact the largest extra possible term after division by logX is t_F sqrt(logQ)/logX=O(ell^(3/2)/sqrt(logX))≤O(ell). All others satisfy the same bound; constants depend only fixed parameters. The support estimate N>= (N0/2)^k/k! and N0∼X/(2logX) now imply

    log(Htest/N) <= k log(C logX)+log k! = O((ell+1) loglogX).

The diagonal poly factor contributes O(ell loglogX) logarithm as well. Thus the entire RHS of (*) has logarithm O((ell+1)loglogX), uniformly.

If ell<=Ecut(X)=o(logX/loglogX), choose M=ceil(exp(C2(Ecut(X)+1) loglogX)) with sufficiently large fixed C2 exceeding the just-obtained constant. This is X^o(1) and (*) contradicts M distinct fields. If ell<=κ logX/loglogX, choose M=ceil(X^μ) with any fixed μ∈(0,1−β), then κ sufficiently small to make the RHS logarithm <μ logX/2. Again (*) contradicts M fields. For fixed ell choose M=(log X)^C2 to get polylogarithmic inventory. This is all uniform over the different cyclotomic fields because the PRIMARY Theorem 5.2 has the displayed explicit dependence on base degree; no implied constant uniformity in a named fixed-field Hecke sieve is assumed.

## 6. Actual prime extraction and physical rows

Each realized Kummer field L/F counted by §5 has log absolute discriminant O(ell² log X) by §3. The actual prime P ramifies in L/F (hence L/Q), so P>X is a rational prime divisor of that discriminant. There are at most O(ell²) possible such primes per field, independent of s. Even though we count fields over F, the primary theorem applies to distinct extensions inside a fixed algebraic closure of F; faithful irreducible characters of distinct fields are orthogonal on their compositum, since their kernels coincide only if the fields do. No quotient-field ambiguity affects extraction.

Combine this case with §4's quadratic bad-field norm candidate list, and multiply by prescribed |S_X|≤X^β as needed. Every retained P,s,ell accounts for only O((ell+logX)logX) actual physical rows by the independently audited fixed-P,s trace fibre of §7 of preceding note: integer separable polynomial P^h(C_ell(k)−2s)−2c=2n!, polylogarithmic discriminant budget, 2-coordinate root-label Gram, arch bound log|k|<=log((N+J)!)/ell+O(1). Sum over ell≤logX (only polylogarithmically many choices). This gives the stated X^(β+o(1)) exception count or X^(β+μ+o(1))=o(X) at the κ near endpoint. No assumption of P or s being chosen independently of n is needed.

The representation-degree-two bound is the key new gain over the rational-base Artin sieve: diagonal cost and log test length now scale like ell rather than ell². The named primary is unconditional. The result still excludes only a proper Pell-root profile of a genuine factorial cofactor, not any squareowner with arbitrary cofactor.

## 7. Compound erased bases: one nondivisible exterior exponent suffices

The same theorem extends to actual integer Z^h|(n!+c), 1<=Z<=X^A, with at least one exterior prime P>n occurring in Z to exponent e for which ell does not divide h e. There is NO restriction on the exponents at any other exterior primes (they may even all be ell-multiples). More generally it suffices for gamma=(s+c/Z^h)+sqrt((s+c/Z^h)^2−1) to be non-ellpower in F0=Q(ζ_ell,gamma), whether or not this is certified by an exterior valuation. We explain the needed changes.

The literal trace equation is C_ell(k)=2(n!+c)/Z^h+2s, exact integer. At any exterior P with exponent e violating ell-divisibility, the monic beta0=Z^h gamma quadratic has distinct simple roots 0,2c mod P; gamma's P-adic valuations are +/-h e. The cyclotomic extension at P is unramified, so non-ellpower in F0 follows. This provides [L:F0]=ell and all the affine/dihedral translation and faithful-character positivity used above. The Or statement directly assuming non-ellpower needs NO Newton irreducibility: regular translation N already acts on the ell distinct trace roots. Their distinctness follows from gamma non-torsion. At other exterior primes q|Z, gamma can be unit or have valuation +/-h v_q(Z); since q≠ell, any cyclic relative ramification is tame, so exponent at most ell−1 in the relative discriminant. At q≤n dividing Z, v_q(Z^h)<=v_q(c) for sufficiently large n (all such primes divide fixed c); hence t0=s+c/Z^h is q-integral, and gamma a local unit. Thus relative ramification outside ell and the exterior constituent primes of Z is absent, and tame log cost <=(ell−1)[F0:Q] sum_(P|Z exterior) log P <=O(ell² log X), giving the same conductor bound after division by ell−1. All actual local trace congruences at top-bin rational q remain valid because no q in (X/2,X] can divide Z for large X (such q≤n are outside the fixed c support). The same polynomial discriminant, character acceptability and SW/Artin product sieve apply.

Most importantly, in the bad-full-field case we need not extract Z from ramification at EVERY exterior constituent. We counted full fields L/F, not just trace splitting fields. The field F0 is either F itself (if L/F cyclic ell), or the unique quadratic intermediate field of the dihedral degree-2ell group (fixed field of its unique normal order-ell subgroup). Thus EACH counted field L specifies its F0, giving at most O(ell²) possible rational quadratic fields Q(gamma) inside it, or Q itself. The norm extraction of §4 (now replacing P by Z) works for every fixed signed D and s: x=(s²−1)Z^h+sc or x=2sc Z^(h/2) determines the entire Z, including any ell-divisible exponents and bounded smooth part. Its fixed nonzero RHS and polynomial height still yield O_c(log X) possibilities. The bad-cyclic-field case already extracts F0 this same way. Thus the final physical-row count holds with the same exponents for ALL compound bases in this non-ellpower scope, no counting of unknown unramified constituents needed. Fixed Z,s,ell row fibre is unchanged (trace polynomial level is not ±2, since gamma=±1 would be an ellpower for odd ell and is excluded by the hypothesis; hence the fibre is separable).

This extension does not handle gamma an ellpower in F0, a genuine possible arithmetic degeneration when all exterior exponents are ell-multiples; no blanket statement for that case is asserted. For an actual squareowner with prime base P (or a squarefree product of its exterior repeated owners), h=2 ensures the non-ellpower condition for every odd ell in the theorem.
## 8. Remove the non-ellpower degeneration for all odd ell>=5

For ell>=5 in the stated growing range, the excluded degeneration in §7 is in fact impossible at an actual row, with no extra exceptional set. Thus the compound-base theorem applies to ALL integer Z for these ell (the ell=3 degeneration alone remains).

Suppose gamma is an ellpower in F0. Taking the norm to K=Q(gamma), whose relative index [F0:K] divides ell−1 and is coprime to ell, and using Bezout exponents, gives a nonzero δ in K with δ^ell=gamma. If K is quadratic its conjugate norm satisfies (δ δ')^ell=1, so δ'=δ^-1 since ell odd and norm rational. If K is rational the same trace expression is rational directly. Hence k0=δ+δ^-1 is rational and C_ell(k0)=2t0. Its logarithmic height is O(log X), indeed h(δ)=h(gamma)/ell and h(gamma)=O(log X) for polynomial Z,s. The actual integer k with C_ell(k)=2T+2s is distinct from k0 because their polynomial values differ by 2 n!/Z^h>0.

At an odd literal prime q<=n with q∤2ell Z and q not congruent to ±1 mod ell, C_ell(k0) is q-integral, hence k0 q-integral by monicity. The ell-power map of F_(q²)^* is bijective since gcd(ell,q²−1)=1. Therefore the trace polynomial equation C_ell(Y)=2t0 mod q has a unique root in F_q (indeed every root trace comes from the unique ellth roots of the two inverse quadratic branches). This root is simple even at a critical level ±2: if z≠±1 use C'_ell(z+z^-1)=ell(z^ell−z^-ell)/(z−z^-1), whose numerator can vanish only if z^ell=±1, impossible in F_(q²)^* unless z=±1. At z=±1 the limiting derivative is ±ell², a q-unit. Thus both k and rational integral k0 reduce to the same simple root. Factoring their difference of trace polynomial values yields

    v_q(k−k0)=v_q(C_ell(k)−C_ell(k0))=v_q(n!)

because derivative at the common root is a unit and q∤2Z. No bad-level/discriminant exception is needed.

Only fixed c-primes among q<=n can divide Z, so their total factorial log weight is O_c(n). Uniform Siegel–Walfisz (mod ell<=log n) above q>=n^.05 and ordinary small prime mass below that threshold give the two congruence classes ±1 mod ell a total factorial log weight at most (.05+2/(ell−1)+o(1)) log(n!) <=(.55+o(1)) log(n!), as in the earlier fixed factorial trace proof; deleting 2,ell and c-primes costs O_c(n). Consequently the matched modulus weight from the preceding valuation identity is >=(.45−o(1))log(n!). Clear the polynomial-height denominator of k0. The resulting nonzero integer difference has log absolute value at most (1/ell)log(n!)+O(logX), because the actual k is the trace of an ellth unit root and E=O(n!), while k0 has polynomial height. For ell>=5 this is <=(.2+o(1))log(n!), contradiction.

Thus for every odd ell>=5 the theorem and compound extension do not require the non-ellpower condition or any exterior exponent restriction. For ell=3 the above broad unique-root prime set is empty, so only the previously proved non-ellpower scope is claimed. This argument is unconditional (uses only Hensel and uniform fixed-polylog PNT AP in the new degeneration step); the non-ellpower part retains the named unconditional Artin large sieve. Still no generic squareowner rarity.

For clarity in the bounded-Z compound extension, non-ellpower excludes gamma=±1 but need not imply gamma is nontorsion. The only distinct-trace-root condition needed is gamma≠gamma^-1: if two labels z+z^-1 coincide then z are equal or inverse, and the inverse case would force gamma=gamma^-1. Thus possible other torsion levels do not affect §7. In §8 their rational trace and simplicity argument also holds.


## 9. Remove the cube degeneration, with named factorial parity-mass input only for the critical levels

The remaining degenerate case ell=3 can also be removed outside X^(beta+o(1)) rows, so the compound-base theorem covers every odd prime in the stated range. In the noncritical case no additional primary theorem beyond the ordinary Dirichlet large sieve and prime number theorem is needed. The two critical levels use the named Ma Yicen preprint arXiv:2609.37460, specifically the pointwise full factorial odd-valuation log-mass result.

Suppose gamma is a cube in F0. As in §8, extract delta in K=Q(gamma), with delta^3=gamma and rational k0=delta+delta^-1 of height O(log X). Let k be the actual integer trace. First suppose t0≠±1. For q∤6Z and outside the numerator's discriminant primes, both quadratic branches are distinct and nonzero modulo q. If K=Q, put χ_K=1; otherwise take its primitive quadratic Dirichlet character. If χ_K(q)·χ_{−3}(q)=−1, the group containing the branch roots is either F_q^* when K splits and q≡2 mod3, or the norm-one group of F_(q²)^* when K is inert and q≡1 mod3. In either case cubing is an automorphism. Every possible trace root comes from these same groups: a split branch different from ±1 cannot be the cube of a nonsplit norm-one element, and an inert branch cannot be the cube of a split element. Thus the trace root is unique, and simple by the derivative identity in §8 (noncritical level modulo q). The rational k0 is q-integral by monicity and is the unique root. Hensel gives the exact high-depth divisibility v_q(k−k0)=v_q(2 n!/Z^h)=v_q(n!).

The primitive twist χ of χ_Kχ_{−3} has conductor at most X^C for fixed C. If it is trivial, K=Q(sqrt(−3)), already a fixed signed quadratic field, so the norm extraction and separable row-fibre argument of §§4,6–7 give X^beta polylog(X) rows. Otherwise divide [X^.04,2X] into geometric prime bins (Y/1.05,Y], retaining the full intervals containing the desired range and clipping only at the outer bounds. For any such bin set j=ceil(2 log Q/log Y)+1=O(1), Q=X^C. Ordinary primitive Dirichlet large sieve applied to products of j primes of this bin, length Y^j≥Q² and squared coefficient norm at most j!π_bin^j, gives at most

   O(Y^j j! 100^(2j)/π_bin^j)=polylog(X)

primitive characters of conductor at most Q with |sum_bin χ(q)|>.01 π_bin. There are O(log X) bins; the union of exceptional characters remains polylogarithmic. Each determines K uniquely (multiply back by χ_{−3}, then pass to the primitive inducing character), so norm extraction and the separable row fibre give X^beta polylog(X) exceptional rows. The rational K case is included.

Assume the actual twist is not exceptional. On every full bin wholly inside [n^.05,n], at least .49π_bin of its primes have twist −1 for all sufficiently large X, because the omitted ramified primes are at most O(log X) in total and the bins have size ≫X^.04/log X. Congruence-bad discriminant primes and q|6Z likewise have total rational log-prime weight O(log X); above n^.05 their factorial weighted contribution is O(n X^−.05 log X)=o(n). Across a full bin the weight log q/q varies by a factor at most 1.05+o(1). Thus the selected mismatch primes have at least (.49/1.05−o(1)) of the total weighted log q/q mass of the full bins. By the prime number theorem / partial summation that total mass equals (.95+o(1))log n (discarding at most two boundary bins loses O(1)); also v_q(n!)≥n/q−1 and the aggregate subtracted log q is O(n). The exact matched divisor weight is therefore ≥(.44−o(1)) log n!, contradicting the numerator archimedean bound log|numerator(k−k0)|≤(1/3+o(1))log n!. This proves the desired exclusion outside the character inventory.

Finally if t0=ε=±1, then Z^h divides c since s is integer, so Z is bounded. Here the exact trace equation reads

   (k−2ε)(k+ε)^2=C_3(k)−2ε=2 n!/Z^h.

For q∤6Z the two linear factors are coprime q-locally (their difference is 3ε). If v_q(n!) is odd, it must occur entirely in k−2ε, since the other factor has even valuation. By Ma Yicen, arXiv:2609.37460, the pointwise weighted mass sum over q with odd factorial valuation of v_q(n!) log q equals (1/2+o(1))log n! in the full band. Omitting the finite fixed set of primes dividing 6Z loses O(n). Hence log|k−2ε|≥(1/2+o(1))log n!, contrary to the cubic archimedean estimate ≤(1/3+o(1))log n!. Both linear factors are nonzero by the displayed identity. This last subcase explicitly depends on that named preprint, as in the earlier signed factorial near-square result.

Consequently §§7–9 establish the uniform small-odd-index profile exclusion for arbitrary polynomial-height actual compound erased bases, through ell=o(log X/loglog X) (or a sufficiently small fixed multiple with the power-saving exception exponent), subject only to the named Ma parity input for the bounded critical cube levels. This does not exclude arbitrary squareowners.
