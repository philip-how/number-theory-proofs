# Actual multi-color CM opposite-bank reuse: triangular private sources and joint rank-sensitive capacity

1 January 2027. This strengthens the maximal-repeated owner ray constraint to a whole fixed collection of squarefree Fermat seed colors. It controls actual opposite contributors reused across colors using one fixed CM group order, with an additional rank gap on the total product of all owners assigned to that contributor. It also establishes why no directed cycle follows from the currently known class loss constraints. It does not prove that losses must occur or force a contradiction.

## Theorem

Fix a finite set of seed powers D_s=2^s for which 2^{D_s}+1 is squarefree. Let r→∞ through primes r≡3 mod4, and select any subset of the colors for which 2^{D_s r}+1 is nonsquarefree. In each such color choose the largest repeated prime p_s of that ACTUAL row. For large r all p_s are true native, ord_{p_s}(2)=2D_s r, and are pairwise distinct. Keep its associated E_s,Q_s and faithful connected CM torsion field L_s/K at either actual depth parity, and the exact ray modulus of the maximal-owner theorem. Let h_s be the χ-dimension lost on passing from the complete ray space to its quotient killing all actual rank-bank prime classes (other than the connected modulus place). The h_s are nonnegative; no lower bound on them is assumed.

Every possible contributor q to such a loss lies in the actual opposite row 2^{D_s r}−1, and satisfies r|ord_q(2), q≡1 modr, and q>p_s. Such a high q belongs to EXACTLY ONE of the following pairwise coprime odd-factor cohorts:
    
    central cohort: 2^r−1;
    earlier cohort j: 2^{2^j r}+1, 0≤j<s.

Consequently q can contribute only to colors STRICTLY LATER than its own earlier plus cohort (or any selected positive later color if central). The same rational q is private to THIS prime r across the entire finite color collection: it cannot contribute at another prime rank r'≠r. Within a rank r it may be reused across arbitrarily many of the allowed later colors, but the following joint capacity holds.

For each good rational q in the opposite union, let m_{s,q} be the number (0,1,2) of K-places above q that split completely in L_s/K when q belongs to that owner's opposite bank. Set m_{s,q}=0 if not on that bank. For q inert there is at most one place. Include only q for which at least one m_{s,q}>0, and put P_q=∏_s p_s^{m_{s,q}}. Then, with B_q=#E_1(F_q) for the SINGLE fixed curve E_1:y²=x³−x,

    q split:   B_q ≥ P_q max(2g(r),m_2(q)),     q≥(√(P_q max(2g,m_2))−1)²,
    q inert:   q+1=B_q ≥ (2r+2)P_q,

where g(r) is the least positive quadratic nonresidue and m_2(q)=8 or16 for q≡5 or1 mod8. In particular the joint weighted ray-dimension capacity is

    Σ_s h_s log p_s ≤ Σ_used q [log B_q − log C_q],

where C_q=max(2g(r),m_2(q)) when split and 2r+2 when inert. This bound retains source REUSE multiplicity through the product P_q, rather than assuming distinct q for distinct colors. The sum may use each actual q only once; the total opposite union is contained in 2^{2^S r}−1 where S is the largest selected color. The same inequalities hold if h_s is the ordinary class loss, or if scalar higher-layer length losses are charged using the appropriate maximal Gaussian powers (see proof).

On the earlier primorial/Linnik ray g(r)≫log r, every used split q loses at least log(2g(r)) from its group-order logarithmic capacity, and every used inert q loses log(2r+2). If p_s is the largest repeated prime across ALL the selected and preceding plus cohorts and the central cohort, every actual opposite q contributing to that owner is necessarily exact-once in its source cohort, and is an ordinary base-2 prime. More generally the graph on the selected repeated owners with edges p_s→q when a contributor equals another selected repeated owner is acyclic, increasing in rational prime height and strictly descending in color. Hence the presently available constraints cannot force a cycle by themselves.

## Proof

Native rank and maximal repeated selection are precisely the previously proved all-parity maximal Fermat owner theorem: fixed seed factors remain exact-once by LTE for large r, all repeated factors have order 2D_s r, ordinary and ray killers from the own bank vanish by the strict CM relative norm floor, and connected scalar torsion groups are full regardless of depth parity. Distinct plus colors are coprime at odd primes (their orders have distinct 2-primary parts). Actual contributing opposite q has d_q|D_s r; if r does not divide d_q then q divides the fixed 2^{D_s}−1 and cannot split as p_s grows. Thus r|d_q and q≡1 mod r. The exact factorization

    2^{2^s r}−1=(2^r−1) ∏_{0≤j<s}(2^{2^j r}+1)

shows the cohort assertion, with all factors disjoint at odd primes because their orders have disjoint 2-primary parts (central odd order). If a q contributed at distinct r and r', its order would divide gcd(2^s r,2^t r')=2^{min(s,t)} for the fixed finite colors, contradicting its r divisibility. The relative floors already give q>p_s for large r.

For every opposite q of every selected owner s, the actual good E_s over F_q is isomorphic to E_1 by the previously verified fixed fourth-power coefficient scaling (since F=2^{D_s r}≡1 and T_s z_s²≡2 modq). This scaling commutes with CM, so after choosing one K-place for a split q it gives the SAME Gaussian Frobenius α of E_1, Nα=q, for ALL owners. The other K-place has conjugate α. As before B_q=N(α−1) and the Gaussian 1+i-adic factor of α−1 has norm 2^{v_2(B_q)}≥m_2(q).

For a split owner p_s, splitting at the chosen q-place forces π_s|α−1; splitting at the other forces barπ_s|α−1, because its Frobenius is conjugate. Count one or two factors accordingly. For an inert owner p_s, splitting at either q-place forces rational p_s|α−1 and then automatically the conjugate condition, so both places split; the Gaussian factor p_s has norm p_s², matching m_{s,q}=2. Since all p_s are distinct, the product of these Gaussian factors is a divisor Δ of α−1 with NΔ=P_q. Here P_q≡1 modr by every native owner condition. Write α−1=Δβ, set m=Nβ. The odd modulus Δ is coprime to the Gaussian prime over 2, so m is divisible by m_2(q), in particular m≥8. Writing Δβ=x+iy:

    q=1+P_q m+2x,       x²+y²=P_q m.

Modulo r, q≡P_q≡1 gives \(y²≡(m/2)(2−m/2)\). If m/2<g(r), both positive m/2 and m/2−2 are smaller than g and nonzero quadratic residues; −1 is not. This contradicts the square. Hence m≥2g as well, proving B_q=P_q m≥P_q C_q. The triangle inequality gives the asserted additional q-height floor for the ENTIRE shared owner product. This is independent of the number of contributing upper colors and their relative sizes.

At inert q the K-Frobenius is −q for E_1. Every contribution of either connected type forces p_s|q+1, so their distinct product P_q divides q+1. The quotient h=(q+1)/P_q satisfies h≡2 modr and 4|h (q≡3 mod4 and P_q odd). Its smallest positive possibility is 2r+2 because r≡3 mod4. This proves the aggregate inert bound.

The classes of an actual ray prime orbit contribute at most one kχ dimension per splitting K-place orbit (faithful scalar one-dimensional character, as before). Thus h_s≤∑_q m_{s,q}, and summing with log p_s gives the stated shared weighted capacity. All q with nonzero m are true opposite factors, no projected or hypothetical prime. For scalar higher layers, an orbit of length k forces π_s^k|α−1 (or its conjugate at the other place); inert p_s gives norm p_s^{2k}, accounting both places with their equal valuation upper bounds. For inert q, p_s^k|q+1. Any product of these forced prime powers has norm ≡1 modr, so the same aggregate least-nonresidue argument applies. This is the previous scalar-length capacity with the new rank-sensitive factor, not a claim that every class group is such a scalar quotient.

Finally q>p_s on each edge and earlier-color order imply no directed cycle of repeated-owner reuse. If p_s is largest among actual repeated primes of the whole source family including the central cohort, every opposite q>p_s is exact-once in its cohort. Since its rank divides the cohort exponent and q≥r+1 (indeed r|q−1), q does not divide that exponent for large r and fixed D_s; LTE shows an exact-once contact of the native order is ordinary, i.e. q² does not divide 2^{ord_q2}−1. It cannot be an inherited depth-two owner. This handles the actual exact-once alternative when both signs or several earlier cohorts are nonsquarefree.

The right-side capacities remain in general exponentially larger in raw height than the log p_s costs from finitely many colors. More fundamentally the earlier class/Selmer results never FORCE positive loss h_s: a larger ray S-class space is not contradictory. Thus even the exact shared-product capacity, acyclicity and private actual sources leave both alternatives viable. No global fixed +1 squarefree-infinitude result follows.
