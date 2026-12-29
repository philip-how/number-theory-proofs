# Weighted selective inheritance at low ordinary reciprocal owners

AI-assisted partial result, 29 December 2026. This extends the [selective Pratt-closure reciprocal theorem](dyadic-plus3-reciprocal-low-prime-clean-transfer.md#6-selective-downward-closure-arbitrary-ordinary-cutoff-with-a-bounded-common-wieferich-budget) to every ordinary non-r-divisible true singleton owner, with no height assumption on p. In exchange for relaxing maximal inheritance, it gives an explicit weighted lower bound on the old exact-once bank that can still be retained, while preserving the original full low-prime cutoff and allowing arbitrary finite further ordinary exclusions. It does not establish squarefree infinitude.

## 1. Statement

Use the same pairs (a,b)=(2,3),(3,2),(4,3),(3,4) as the preceding reciprocal papers. Let r>a+b be a sufficiently large odd prime and suppose the actual source row is

    A=a^r+b = p² ∏_(q∈C) q,

with p ordinary, r∤d_p=ord_p(a), and C distinct exact-once primes. Put d_q=ord_q(a), m=min(r,p), and R0=c m² log m with the absolute small constant c of the preceding full BT reciprocal screen. Let

    C0={q∈C: r∤d_q, p∤d_q}

be the eligible old bank, and C_low={q∈C0:q≤R0}. The full old bank can be retained in the high-owner Pratt theorem when p log p has sufficient margin over r. Here p is unrestricted, including p fixed or p log p=o(r).

There is a subset S⊆C0 containing C_low and a fixed reduced reciprocal prime-index class t≡t0 mod M* with all following properties for sufficiently large primes t in this class:

* The original owner p has exact valuation one in B=b^t+a.
* Every q∈S has exact valuation one, and all originally ineligible q∈C\C0 are absent.
* No q² with q≤R0 divides B. Every noncommon-Wieferich prime divisor of M* is absent or exact once.
* Writing K for the number of allowed unit p-residues after the low BT phase exclusions and the owner's inverse residue exclusion, one has K≥p−2−p/8>0 and

    Σ_(q∈S) log q ≥ Σ_(q∈C_low) log q
                  + Σ_(q∈C0\C_low) (1−log q/(K log p))_+ log q.     (1)

More generally the same inequality holds with any chosen nonnegative weights w_q in place of log q in the outer sums (the log q inside the parentheses is unchanged), with S chosen for those weights. Here x_+=max(x,0).

For any prescribed finite X, the class can be refined to give no square contact at ANY q≤X at which a,b are not both Wieferich, while retaining all the listed old-factor and low-prime conclusions. In particular, choosing X larger than every original prime ensures every original cofactor is absent or exact once, even those not promised inherited. Indeed no q∈C can be common-Wieferich: a true tame contact between two Teichmüller units would already lift to a square contact. The unselected factors need not all be absent, and no quantitative maximal-inheritance claim for them is made.

For example, by giving weight log q only to q≤exp(η p log p) for any fixed η>0, the same construction retains at least (1−O(η)) of the log mass of every such eligible old cofactor bank, all p≥5. Or (1) guarantees the displayed weighted retention for the entire C0. High-height cofactors whose individual log exceeds K log p may receive zero guarantee. This is the price of avoiding a lower bound on the ordinary owner height.

## 2. Fixed low data and permanent tree

Keep the exact low-prime screen of the ordinary-downgrade case: at every q≤R0 assign q with r|d_q to the r-exceptional bank, and the remaining q with p|d_q to the p-exceptional bank, excluding the separately handled owner p. For each exceptional low q with a possible reciprocal tame contact, forbid its unique phase modulo its corresponding free prime r or p. There are <r/8 and <p/8 such forbidden residues, respectively, by the preceding BT count. At the other low primes impose inverse r modulo d_q if originally absent and modulo ord_(q²)(a) if originally exact once, with q=r originally absent and p separately downgraded. All low constraints are compatible with any remaining unit r and p digit and with the owner's inverse r modulo d_p. All newly involved prime factors lie ≤R0. For original eligible q≤R0 the exact inverse lift is already imposed, so C_low is always retained.

For the owner p impose inverse r mod d_p and choose t mod p nonzero, not r^(-1). Because a,b are both ordinary at p (the source square contact gives Q_p(b)=r Q_p(a) and r≠p), this makes p exact once. The permanent high dependency forest starts at prime factors of d_p, each once with multiplicity permitted. Each root is <p. Process any node v as in the selective Pratt closure: stop at v≤R0 or v|ab; if r|d_v mark it r-critical and stop; otherwise if p|d_v mark it p-critical and stop; otherwise impose inverse tame/lifted order as appropriate to the source absence or exact-once contact, and expand into prime factors of d_v. Because every descendant of a root of d_p is <p, no p-critical leaf can occur in this permanent tree. Neither owner p nor q=r requires an unexpected lifted-axis modulus; r∤d_p by hypothesis and original r is absent. Thus the only extra free-axis restrictions from the permanent tree are r-phase exclusions. If a prime equals an already-handled low or owner node, reuse its constraints.

## 3. Optional individual-root trees and the weighted selection

For every optional q∈C0\C_low construct its own separate finite forest, starting at the single root q. At q impose the inverse r mod ord_(q²)(a) so q will be inherited at exact once. The root is not critical by its eligibility. Expand into prime factors of d_q only. The extra lifted factor q, if any, is the very node being visited, so no separate child is needed. Process descendants by the same rules as the permanent tree: low/ab/owner nodes stop; a high r-critical node stops and is made absent by one forbidden r-phase if a reciprocal contact is possible; otherwise a high p-critical node stops and is made absent by one forbidden p-phase; all other high nodes get the inverse appropriate to original absence or exact one, then expand into prime factors of their tame order. All root and descendant constraints are just inverse congruences or free-axis exclusions. At an originally ineligible q with r|d_q absence is automatic, and at one with p|d_q the owner's noninverse p digit already ensures absence; counting a forbidden phase there only overestimates the cost.

Every child is strictly smaller than its parent, and the total log weight of the children is log d_v<log v. Thus the sum of terminal log weights in each optional tree is ≤log q. Repeated appearances of a node create only duplicate phase restrictions, which do not increase the count beyond the leaf bound. Each r-critical leaf has log weight≥log r, each p-critical leaf has weight≥log p. Across ALL optional roots and the permanent roots, the total root weight is

    log d_p+Σ_(q∈C0\C_low)log q ≤ log A = O(r).

Consequently the union of all high r-critical forbidden phase lists has size O(r/log r)=o(r), uniformly over the actual prime factorization. Choose one nonzero t mod r avoiding all low and high r-critical phase lists. If r>R0 and q=r is noncommon-Wieferich, additionally forbid its one nonzero wild square digit Q_r(a)/Q_r(b) if Q_r(b)≠0 (if Q_r(b)=0 and Q_r(a)≠0, a square is impossible). This ensures r itself, which will divide the final modulus, is safe whenever it is noncommon-Wieferich. If r>R0 is common-Wieferich we make no additional assertion about square contact at r; no need to lock its tame orders. If r≤R0 its low-prime treatment already protects it. There are enough r unit residues for all these choices for sufficiently large r, with an absolute threshold because the total source log height is O(r).

Let U be the nonzero p digits surviving low p-exceptional phase exclusions and the owner's inverse residue exclusion. Then |U|=K≥p−2−p/8. No permanent high p-critical leaves occur. For each optional root q let F_q⊆U be its union of high p-critical forbidden digit lists; its size is ≤log q/log p by the leaf bound, and at most K. Choose t mod p uniformly in U. Retain that optional q and its entire dependency tree exactly when t mod p does not belong to F_q. Its chance of retention is

    1−|F_q|/K ≥(1−log q/(K log p))_+.

For any chosen nonnegative weights w_q, the expectation of the retained total is at least the right side of (1) with these outer weights. Some one p digit attains this expectation. Fix such a digit and use ONLY the retained optional trees' inverse constraints. The discarded roots' dependency moduli are not added. The already chosen r digit avoids even their r-phase lists, so deleting them cannot create any conflict.

All remaining inverse moduli are prime to rp (apart from the designated axis residues themselves). Indeed critical nodes were terminal, adding a lifted modulus introduces only its own odd prime and the prime factors of d_v, and any source exact-once prime is different from r,p. The owner inverse d_p avoids r,p by assumption. Thus CRT, including parity, gives one reduced class modulo a fixed M*. Every forced noncommon-Wieferich prime divisor of M* is protected either by the low bank, an inverse-transferred node, a chosen critical phase ban, the downgraded owner, or the extra wild rule at r. For all sufficiently large prime t in that progression (in particular t larger than all fixed node/source primes), the old exact one and absence claims follow from the same equal-tame-order argument as in the preceding reciprocal theorem. The class preserves the entire full low-prime cutoff R0, regardless of selection.

## 4. Further reciprocal ordinary squares

For any odd q∤ab, a reciprocal square contact at an odd prime t≠q requires

    t Q_q(b)=Q_q(a) mod q.

At every q≤X not dividing M* and not common-Wieferich, choose a unit residue mod q different from this unique nonzero wild digit if it exists. If Q_q(b)=0≠Q_q(a), no choice is needed. These constraints are mutually independent and independent of M*. Dirichlet gives infinitely many reciprocal prime t larger than the fixed source, forests, and X. This yields the stated arbitrary finite ordinary cutoff. The exceptional common-Wieferich r>R0, if present, remains uncontrolled, as do other common-Wieferich primes outside the original low bank. If no such exceptions are present a larger all-type bank may be obtained by the separate common-Wieferich-budget theorem, not claimed here.

The weighted selection is actual: it depends only on the actual original factorization and its finite prime dependency trees, and any retained q transfers at its genuine exact depth. It gives no bound on arbitrary new ordinary squares beyond X, or on unprotected common-Wieferich contacts. The existence of a retained high-weight bank alone is not a solution of either fixed-shift squarefree-infinitude question.

## 5. Quantitative prime-index version

The fixed M* in §§2–3 is safe at every noncommon-Wieferich prime dividing it, and preserves every designated inherited factor and the complete all-type cutoff R0. Consequently the [linear ordinary height and target-order screen](dyadic-plus3-reciprocal-low-prime-clean-transfer.md#7-positive-prime-frequency-with-a-linear-ordinary-height-cutoff-and-a-square-root-target-order-cutoff) applies to this fixed class without its high-owner height assumption. Its proof needs safety only at noncommon-Wieferich prime divisors of the fixed modulus, as well as any extra finite common-Wieferich bank whose safety is asserted. Here a common-Wieferich r>R0 is deliberately not in that promised bank.

Specifically for some fixed c₁,c₂,c₃>0, depending on the actual source and the fixed class, every sufficiently large X contains at least c₃ X/log X prime t∈[X,2X] in the chosen class with every prescribed inherited/erasure and full low-prime conclusion, and with q²∤b^t+a for all noncommon-Wieferich q satisfying q≤c₁X or ord_q(−a)≤c₂√X. The proof is the same convergent exact-period tail and fixed wild sieve as in the cited screen. No growing-source uniform threshold is asserted. On these rows any residual ordinary repeated prime has q>c₁X and lifted period q ord_q(b)>2X for all sufficiently large X, since ord_q(b)≥log(q+1)/log b. Thus it is a genuine first square hit in the whole prefix [1,2X], not a recurrent earlier square contact. A common-Wieferich owner outside the protected bank or a fresh high ordinary owner may still exist.

## 6. Multiple low ordinary owners: weighted optional downgrades

The same selection argument extends to any number of actual repeated ordinary owners, without requiring any one of them to have large height. It complements the [simultaneous full-inheritance closure for high owners](shifted-power-multiple-owner-reciprocal-closure.md); the tradeoff is that an eligible ordinary owner may be erased altogether rather than guaranteed exact once, and the retained old bank is weighted rather than maximal. We state all hypotheses explicitly.

Keep (a,b), the prime r>a+b, and A=a^r+b, but allow arbitrary prime factorization. Put P={p:p²|A, r∤d_p, Q_p(a)≠0}, F={r}∪P. Assume every repeated prime outside P has d_q divisible by some s∈F. Thus every repeated prime is either a nonnative ordinary owner (in P), a native r-divisible owner, or a nonnative common-Wieferich owner whose tame order meets an ordinary repeated axis. This is the same hypothesis as the full multiple-owner closure. There are no bounds on repeated exponents, |P| or the heights of its primes. An old factor is eligible if d_q is coprime to all axes in F; write C_e for all eligible old factors, simple or repeated. Every eligible repeated root belongs to P.

Let m=min F, R0=c m² log m with the same absolute small BT constant as in the low-prime screen, C_low={q∈C_e:q≤R0}. There exists a subset S⊆C_e containing C_low and a fixed reduced class t≡t0 mod M* with the properties below for all sufficiently large primes t in that class:

* Every old ineligible prime is absent. Every p∈P is absent or exact once, and every q∈S is exact once.
* Every low q≤R0 and every noncommon-Wieferich prime dividing M* is absent or exact once.
* For any assigned nonnegative weight w_q on eligible old factors, S may be chosen so that

    Σ_(q∈S) w_q ≥ Σ_(q∈C_low)w_q
                + Σ_(q∈C_e\C_low) w_q (1−log q/B)_+,       (2)

where B=min_(p∈P)(K_p log p) and K_p is the number of allowed unit p digits after low-prime phase exclusions and the removal of r^(-1) mod p. In particular K_p≥p−2−p/8>0. If P is empty, interpret B=∞, and the entire eligible bank is retained. Thus sufficiently small eligible factors relative to the smallest free ordinary axis retain most of their chosen weight even when that smallest owner has low height and there are many other owners.

As in §§4–5, for any prescribed finite X these conclusions can be combined with absence of all ordinary squares q≤X, without a bound on X. Moreover there are constants c₁,c₂,c₃>0 depending on the final fixed class such that for every sufficiently large X at least c₃X/log X prime t∈[X,2X] have no noncommon-Wieferich square at q≤c₁X or ord_q(−a)≤c₂√X. In particular after X exceeds the fixed original support, all old factors are absent or exact once: every repeated old factor is erased or protected by an ordinary axis, and every exact-once old factor is noncommon-Wieferich and lies below the chosen ordinary cutoff. This also follows in the positive prime frequency family for sufficiently large X. The unselected eligible factors need not be absent; only their square depths are excluded. All remaining ordinary square contacts on the positive frequency family are strict first hits within [1,2X], by §5. No claim is made about arbitrary new common-Wieferich squares.

### Proof of (2) and the fixed class

The ordinary p axes give more freedom than their tame inverse need require. For any p∈P the actual original square implies Q_p(b)=rQ_p(a)≠0. Therefore choosing any unit t mod p other than r^(-1) rules out reciprocal p² regardless of its tame phase. It makes p exact once if tame contact remains, and otherwise p is absent. No tame inverse at p will be permanently required unless we explicitly retain it. Original native factors with r|d_q are impossible reciprocal contacts (orders unequal); any other originally ineligible q meets some p axis and is absent because t mod p is not inverse r. This remains true regardless of the selections below.

For the complete low cutoff, assign each q≤R0 with q∤ab and some s∈F dividing d_q to one such s. If q∈P it already has square excluded, and eligible p∈P with p≤R0 receives inverse r mod d_p to keep it exact once. Otherwise each assigned q with a possible reciprocal tame contact at prime t>q forbids one t residue mod s. By BT the number assigned to each s is <s/8, since R0≤c s² log s. For every unassigned low q originally absent impose inverse r modulo d_q, and for every such originally exact-once q impose inverse modulo ord_(q²)(a); q=r is originally absent, and an eligible repeated q belongs to P so its tame case was already specified. All these low inverse moduli are prime to every axis and have prime divisors ≤R0. This protects every low q and retains low eligible roots, with the chosen noninverse p digits as above. Let U_p be the remaining nonzero p digits excluding r^(-1); K_p=|U_p|≥p−2−p/8.

For every optional eligible old root q>R0 construct an individual finite dependency tree, starting at q. If q is simple, at its root impose inverse r modulo ord_(q²)(a); if q∈P, at its root impose inverse r modulo d_q to guarantee exact-once (this is an optional downgrade, not needed for safety). In either case expand the root into the prime factors of d_q. At a descendant already in the low bank or dividing ab, stop. At any descendant in P stop, since its square is excluded by its free noninverse p digit (if that descendant is also a separately retained optional root it is treated there). Otherwise if it is critical, meaning some axis s divides d_v, assign it one such s and stop, recording the single forbidden unit phase mod s if reciprocal tame contact is possible, or recording nothing if it is already impossible. At every remaining high descendant impose inverse r modulo d_v if originally absent, or modulo ord_(v²)(a) if originally exact once, and expand its tame prime factors. There is no other case: every repeated outside P is critical by hypothesis. As before all children are smaller, product of the prime children (with multiplicity) equals d_v<v, and the sum of terminal log weights in the individual tree is ≤log q. Lifted self-factors introduce no unvisited prime coordinate.

Choose the r digit globally: the total weight of ALL optional roots is ≤log A=O(r), so their r-critical leaf lists combined have at most O(r/logr)=o(r) possible forbidden residues. Avoid these and the low r list, plus the one possible ordinary wild digit at r if r>R0 and r is not common-Wieferich. There is a nonzero choice for all sufficiently large r, uniformly over the factorization. If r>R0 is common-Wieferich it is outside the explicitly protected common-Wieferich bank and need not be safe; this is the only possible free-axis exception to all prime divisors of M* being safe, and it never affects the noncommon-Wieferich assertion. The original prime r is not an old factor.

For each p∈P independently choose a uniform digit from U_p. For each optional root q let F_(q,p)⊆U_p be the forbidden p-digit list of its high critical leaves assigned to p. Define the root to be retained precisely if none of the chosen p digits meets its list, all p∈P. Then

    Pr(q retained) = ∏_(p∈P)(1−|F_(q,p)|/K_p)
                    ≥ (1−Σ_(p∈P)|F_(q,p)|/K_p)_+
                    ≥ (1−log q/B)_+.

The last inequality follows because every p-critical leaf weighs at least log p, the sum of all leaf weights is ≤log q, and |F_(q,p)| is at most the number of such assigned leaves. The product need not be estimated by the union bound when individual lists are known; the exact product gives a sharper finite choice guarantee. Expected total chosen weight, plus the permanently retained low roots, is therefore at least (2). Fix one tuple of digits attaining that expectation. Keep only the retained root trees' inverse constraints.

Every retained tree's critical phases are now excluded, all the retained inverse moduli are prime to the axes and agree on overlaps, and all low constraints remain fixed. CRT gives the reduced class modulo M* (including all chosen axis digits and parity). Every prime divisor of an inverse modulus appears as a visited child or the lifted node itself; all such nodes are safe as before. Any ordinary free repeated axis is safe solely by its chosen digit even if its own tame inverse tree was discarded. The free r axis was protected whenever noncommon-Wieferich, and low r is protected by the complete low screen. Exact-one inheritance at optional simple roots follows from inverse order modulo q² and true original valuation one, and at optional repeated roots follows from inverse tame order plus the owner's noninverse wild digit. The chosen class is therefore safe at every noncommon-Wieferich prime dividing M*. Ordinary square avoidance at any finite X follows by independent wild digit choices at all unforced noncommon-Wieferich primes, as in §4. The positive frequency linear and target-order extension is exactly the fixed-class argument of §5. This proves every assertion without any high-owner reserve at the ordinary axes.

The hypothesis on nonnative common-Wieferich repeated primes remains necessary to this argument: if their tame order meets none of the ordinary axes, their square depth cannot be switched off by an ordinary noninverse digit. No unrestricted singleton or multiple-owner squarefree-infinitude theorem follows.
