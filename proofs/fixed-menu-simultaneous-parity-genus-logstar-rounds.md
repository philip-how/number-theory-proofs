# Simultaneous actual parity-genus log-star growth for any fixed shifted-power menu

2 January 2027. AI-assisted proof note. The simultaneous exact-depth freezing improvement of the actual parity-genus construction. This unconditional result applies to any finite menu of fixed integer bases b_i≥2 and nonzero signed shifts c_i, i=1,...,r. No ERH, no ordinary-prime distribution and no EffectiveABC/Subspace input. It concerns parity kernels of true fixed-shift integer rows, not prime exponents or generic square-owner rarity.

Write D_i(n)=sf(b_i^n+c_i) for sufficiently large n so all entries are positive, and define λ_i=0 if b_i is a prime power or if b_i is odd and coprime to c_i, λ_i=1 otherwise. Then for every sufficiently large X there are X^(1−o(1)) actual integer exponents n∈[X,2X] which satisfy simultaneously for all i
    ω(D_i(n)) ≥ log^* X−O_menu(1),
    D_i(n) ≫_menu n² 4^(log^* X) / ((log n)^(2λ_i)(loglog X)^2).       (1)
Here log^* uses iterated natural logarithms to reach ≤1. Importantly there is no factor 1/r loss in the log-star coefficient: each tower growth step freezes a new odd-depth prime for every index from the same actual row. For a common fixed base and pairwise distinct shifts, the selected banks can also be made disjoint across shifts by excluding primes dividing their pairwise differences. No squarefree-infinitude claim is made.

## 1. Local exact freezing and full-menu rounds

Use the prior unconditional fixed-base parity-kernel theorem (https://github.com/philip-how/number-theory-proofs/blob/main/proofs/shifted-powers-pointwise-square-kernel.md). At each label i it gives
    n 2^ω(D_i(n)) ≪_menu sqrt(D_i(n)) L(1,χ_{i,n}) (log n)^λ_i,
where the primitive quadratic character has conductor comparable to D_i(n) up to fixed factors and bounded field multiplicity on the actual integer rows. In particular the trivial L bound yields D_i(n)≫_menu n²/(log n)^(2+2λ_i), and hence D_i(n)≫_menu n²/(log n)^4 in all cases. The prime-power case follows from the prime-base result at exponent gn, with fixed base-prime stripping if necessary; the λ_i=0 odd coprime fixed-base case uses its rank-one valuation direction. All other fixed bases use the stated λ_i=1 bound.

Fix a finite set of excluded primes consisting of 2 and all prime factors of the bases and shifts. For the optional disjoint banks with a common base and distinct shifts, also exclude every prime dividing a nonzero pairwise difference of shifts. Let H be the product of all excluded primes. Every squarefree parity kernel whose prime support is contained in these excluded primes and previously frozen ones divides H times the product of the previous primes.

Start with a fixed sufficiently large integer modulus M_0≥2 and any residue a_0. At round j maintain a full residue class n≡a_j mod M_j and for each i a set of j distinct selected nonexcluded primes which occur at fixed exact odd positive valuations in b_i^n+c_i on every sufficiently large row of this progression. Require all selected primes to divide M_j (this is automatic after the first inclusion). Choose the actual representative m in [M_j,2M_j) of the current residue class. The pointwise kernel lower bound gives, once M_0 is sufficiently large depending on the menu,
    D_i(m)>H M_j
for every i. Indeed m≥M_j→large and m²/(log m)^4≫m. Since all prior selected primes divide M_j, each D_i(m) contains a nonexcluded prime q_i new to its own bank. It may be shared with another bank for different bases; this causes no conflict. For a common base and distinct shifts with the stated finite exclusions, any common q_i would divide their shift difference, impossible.

Put d_i=ord_{q_i}(b_i) and h_i=v_{q_i}(b_i^m+c_i), a positive odd integer. Refine to
    M_(j+1)=lcm(M_j, d_1 q_1^h_1,..., d_r q_r^h_r),
    a_(j+1)=m mod M_(j+1).
All new prime factors q_i divide M_(j+1). For any n in this refined progression, n−m is divisible by d_i q_i^h_i. LTE gives
    v_{q_i}(b_i^(n−m)−1) ≥ h_i+1,
since v_{q_i}(b_i^d_i−1)≥1 and q_i∤d_i; negative differences use inversion by the unit b_i, and difference zero is immediate. Consequently b_i^n+c_i≡b_i^m+c_i mod q_i^(h_i+1), so exact odd valuation h_i is frozen for every such n. Old congruence requirements survive because the modulus is a multiple of M_j and the base m was in the old class. This completes one full round for all labels, with no exceptional residues. We did not need to bound h_i individually, only its exact contribution h_i log q_i.

One may in fact select every new nonexcluded odd-depth prime of every D_i(m) in the same round, if desired. Their simultaneous order-depth modulus is defined in exactly the same way and the next bound remains valid, since sums of h log q for all such exact prime factors of one row are at most log|b_i^m+c_i|. The theorem only needs one per label per round.

## 2. One tower step per simultaneous round

The new primes q_i are actual divisors and d_i≤q_i. Therefore
    log(d_i q_i^h_i)≤(h_i+1)log q_i≤2 log|b_i^m+c_i|=O_menu(m).
If freezing all new primes in a label, the same bound on the total follows by summing exact positive valuations; h≥1 permits the factor two. Thus
    log M_(j+1)≤log M_j+O_menu(m)≤C_menu M_j.
Writing A_j=log M_j gives A_(j+1)≤exp(C A_j) for an enlarged fixed C≥1. This is one tower step per full r-label round, not r separate tower steps.

At least one distinct prime per label is frozen each round, so M_j→∞. Choose a fixed T0 sufficiently large that A0≤T0/(2C) and exp(T/2)≤exp(T)/(2C) for T≥T0. With T_(j+1)=exp(T_j), induction gives A_j≤T_j/(2C), hence M_j≤T_(j+1). Choose fixed C0 with T0≤exp^{∘C0}(1). Then M_j≤exp^{∘(j+1+C0)}(1). For large X with L=log^*X, choose k=max(0,L−C0−5). Since X>exp^{∘(L−1)}(1), we obtain M_k≤exp^{∘(L−4)}(1)<loglog X. In [X,2X] the entire class n≡a_k mod M_k has at least floor(X/M_k)−1=X^(1−o(1)) actual integer rows. All have ω(D_i(n))≥k≥log^*X−O_menu(1) simultaneously.

## 3. Simultaneous genus lower bounds

At any label i, consider only its candidate rows with D_i(n)≤X³, so the conductor of χ_{i,n} is at most C_menu X³. Granville–Soundararajan Proposition 2.2, as verified in the earlier parity-genus proof, with truncation exponent 100 gives the Euler-product approximation except O_menu(X^.1) primitive characters. The prior actual-field bounded multiplicity transfers this exception count to at most O_menu(X^.1) rows per label. Mertens then bounds L(1,χ_{i,n})≪_menu loglog X for every surviving character in this polynomial range. Applying the genus-refined pointwise inequality with ω(D_i(n))≥k gives
    D_i(n) ≫_menu n² 4^k / ((log n)^(2λ_i)(loglog X)^2).
If D_i(n)>X³ the same lower bound holds automatically for large X, since n≤2X and 4^k=exp(O(log^*X))=X^{o(1)}. Take the union of the finitely many label exclusions, deleting O_menu(X^.1) rows from the common progression. This is negligible compared to X^(1−o(1)). Thus every survivor simultaneously satisfies (1).

The proof gives actual exact odd valuation banks, not just divisibility by q or a predicted prime density. The no-round-loss feature comes from selecting all new contacts at a single actual exponent and freezing their exact depths by one lcm, whose logarithmic size is controlled by the logarithms of the actual shifted-power values. It is independent of the earlier more economical polynomial modulus construction, which was needed for the much stronger near-root logarithmic limsup on selected subsequences but is unnecessary for this log-star theorem.

## 4. Stronger simultaneous near-root logarithmic gain on an unbounded sequence

For every fixed 0<β<log 4/(r log 5), there are infinitely many actual integer rows n with
    D_i(n) > n² (log n)^(β−2λ_i)   for every i=1,...,r.           (2)
This strengthens the all-scale log-star genus lower bound on a subsequence. For r=1, the sharper product-sensitive single-label endpoint is established separately in the earlier parity-genus note; here we use a simple simultaneous deficient-label selection argument. It does not require all labels to be deficient at once, or control of a generic square owner.

Suppose (2) fails: for all sufficiently large n at least one label i is deficient, meaning D_i(n)≤n²(log n)^(β−2λ_i). Choose a fixed C>1 sufficiently close to 1 that
    r β log(1+4C) < log 4.
For the contradiction construct the progression with one forbidden residue per selected prime as in the earlier cheap odd-depth construction, rather than the exact-freezing full-menu rounds above. At every stage j keep a residue n≡a mod M_j, a bank of j globally distinct nonexcluded primes allocated to the labels, and at most one forbidden free-parameter residue modulo each selected q. Every admissible row has that selected q at positive odd valuation in its assigned label. Also require the product P of all selected q to divide M_j. This invariant is preserved exactly by the earlier local proof: after selecting q in a true deficient row m for label i, put d=ord_q b_i, ℓ=lcm(M,d), H0=v_q(b_i^ℓ−1). If actual depth h<H0, freeze it by modulus lcm(ℓ,q). If h≥H0 and H0 odd, choose a nonbad residue and modulus ℓq. If h≥H0 even, retain the unique cancellation residue modulo q and then forbid its one deeper bad lift inside the refined free parameter. This guarantees odd depth H0+1. As in that proof, old excluded residues freeze at the admissible m whenever M'/M gains their q, since the new q is distinct and any shift by ℓ preserves their old values in that case. Otherwise their excluded class pulls back with invertible slope. All old selected q remain allocated to their original labels, and the argument is unaffected by different bases because it uses only the refinement of the exponent parameter. The modulus always obeys
    M' ≤ M q²,   Pq | M'.
This is the precise local invariant previously proved for +3 and equally valid for any fixed b_i with q∤b_i c_i.

At stage j choose X_j=M_j^C; replacing by an integer cutoff if needed changes no estimates. By CRT inclusion-exclusion there are ≫(X_j/M_j)2^(−j)−2^j admissible rows in [X_j,2X_j]. Since P|M_j and j distinct primes give log M_j≥log((j+1)!), these candidates number X_j^(1−1/C−o(1)) as j→∞. Start with M0 sufficiently large that pointwise D_i(m)>H M_j for every m in this interval and every label, and that the assumption about a deficient label applies throughout. Among the candidate characters of each *deficient* label, the conductor is ≤O_menu(X_j³) for large X_j. Take a fixed Euler truncation exponent sufficiently large in Granville–Soundararajan Proposition 2.2 to make the exceptional count O(X_j^ε), with 0<ε<1−1/C, and transfer by bounded field multiplicity. For all sufficiently large j we can select an admissible row m which avoids the union of these exceptional deficient-label rows. For finitely many initial j, any admissible row and deficient label can be used instead (the forthcoming asymptotic bounds absorb finitely many initial choices). In every stage choose some deficient label i at m. For the large stages L(1,χ_{i,m})≪loglog m by Mertens. If k_i(j) is the number of primes already allocated to label i, the genus inequality and deficiency imply
    4^k_i(j) ≪ (log m)^β(loglog m)^2.                         (3)

The fresh prime q∈D_i(m) can be selected outside the whole global bank and the fixed excluded primes, because D_i(m)>H M_j and P|M_j. From deficiency q≤D_i(m)≤m²(log m)^β, and log m≤C log M_j+O(1). Writing A_j=log M_j, the cheap local modulus growth gives
    A_(j+1)≤A_j+2 log q≤(1+4C) A_j+O(log(A_j+2)).
First solve the crude fixed-base recurrence to get log(A_j+2)=O(j+1); substituting this back and summing the geometric weighted errors gives
    A_j ≪ (1+4C)^j.
Hence for every large stage loglog m≤j log(1+4C)+O(1), and (3) implies
    k_i(j) log4 ≤ β j log(1+4C)+O(log(j+2)).                (4)
The constants are uniform over this finite menu.

After k stages, exactly k allocations have occurred, so ∑_i k_i(k)=k. For each label with nonzero allocation, let j_i<k be the last stage at which it was chosen. Its count at time k is k_i(j_i)+1, to which (4) applies if j_i is sufficiently large, and finitely many early allocations contribute only a fixed constant. Thus uniformly for all labels
    k_i(k) ≤ [β log(1+4C)/log4] k+O(log(k+2)).
Summing over i gives k≤[r β log(1+4C)/log4]k+O_menu(log(k+2)), impossible as k→∞ by the choice of C. This contradiction proves (2). The construction never needed the polynomial small-kernel upper bound for the nondeficient labels; Euler exceptions were removed only in the actual deficient-label conductor range.

## 5. Sharper sorted-coordinate growth potential

Retain its notation for a menu of r fixed shifted powers, and use precisely the local progression/deficient-row argument of §4. Let a=4C, where the scale parameter C>1 can be fixed arbitrarily close to one. For each label i write B_i=log P_i for its selected parity-prime product. With A=log M≤A0+2ΣB_i, selecting a fresh prime from a deficient label gives
    B_i'≤ 2C A+O(log(A+2))≤ a ΣB_i+O(log(ΣB_i+2)+1).
Other coordinates are unchanged (the global P|M invariant stays valid). Fix any a'>a, absorb the additive error into (a'−a)ΣB_i+O(1), and replace each B_i by the positive coordinate x_i=B_i+L for a sufficiently large fixed L, so x_i'≤a'Σx_i, with other coordinates unchanged. Here all constants depend only on the fixed menu, deficiency parameters and initial state.

Sort x_1≤...≤x_r. Whatever coordinate is replaced, the new sorted vector is bounded coordinatewise by
    G(x)=(x_2,...,x_r,a' Σ_i x_i).
Indeed removing the smallest coordinate gives the largest sorted r−1 remaining coordinates; the new coordinate is at most a'Σx_i≥max x_i. The map G is monotone on the positive cone and has positive exact eigenvector (1,ρ,...,ρ^(r−1)), with ρ>1 the unique positive root of
    ρ^r = a' (1+ρ+...+ρ^(r−1)).
Existence/uniqueness follows after dividing by ρ^r, as the right side is strictly decreasing from infinity to zero. Initial sorted x is bounded by a fixed multiple of that eigenvector. Induction therefore gives A_k≪ρ^k under the deficient label construction.

At each label's last selection, the genus lower estimate and its deficiency upper estimate at that actual nonexceptional row m (from the exact same GS/CRT count as published §4) give k_i log4≤β loglog m+O(log_3 m+1), where k_i now counts selected primes after the increment (absorb log4). The bound A_k≪ρ^k and m≍M_j^C for j≤k yield k_i≤β k logρ/log4+O(log(k+2)). Summing r inequalities contradicts Σ k_i=k as k→∞ if β< log4/(r logρ). Choose C>1 close to 1 then a'>4C close to 4; continuity of unique positive root gives allowable
    β < log4/(r log ρ_r),  ρ_r^r=4(1+ρ_r+...+ρ_r^(r−1)).
For r=1 ρ_1=4 (the exact single-shift logarithmic exponent); for r=2 ρ_2=2+2√2≈4.828, yielding β<0.4402 rather than log4/(2log5)≈0.4307. Every finite r has ρ_r<5. The actual CRT and GS inputs are unchanged. No new squarefree conclusion.
