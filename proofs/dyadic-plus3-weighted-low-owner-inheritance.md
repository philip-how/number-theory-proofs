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
