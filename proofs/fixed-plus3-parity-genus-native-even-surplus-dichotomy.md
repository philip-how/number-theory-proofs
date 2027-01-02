# Parity-genus amplification with a native-even-surplus obstruction

2 January 2027. AI-assisted proof note. Unconditional dichotomy for fixed +3 integer rows, building on the independently checked actual odd-depth progression construction. No ERH or named EffectiveABC/Subspace input. The conditional stronger near-square-root cutoff below is not generic ordinary-singleton rarity or squarefree infinitude.

Let D_n=sf(2^n+3), w_q=v_q(2^(ord_q2)−1) for odd q∤6. Let E be the set of actual primes q such that w_q is positive even (so w_q≥2) and there is a positive integer n with
    W_q(n)=v_q(2^n+3)>w_q, and W_q(n) odd.
Thus E is the set of even-native-depth Wieferich primes with a true odd above-native contact, not merely arbitrary native plateaus. Write E(Y)=#{q≤Y:q∈E}, and κ=log 4/log 3≈1.26186.

**Theorem.** (i) If E is finite, then
    limsup_(n→∞) D_n (loglog n)^2 / [n²(log n)^κ] > 0.         (1)
Consequently on infinitely many actual integer rows every square divisor b²|2^n+3 satisfies b≪2^(n/2)loglog n/[n(log n)^(κ/2)].

(ii) Without any finiteness assumption, for every fixed 1<α<κ, either the same positive limsup holds with α in place of κ, or
    E(Y) ≥ (δ_α/log 4−o(1)) loglog Y  as Y→∞,                (2)
where
    δ_α=(log 4/α−log 3)/(log 4−log 3)>0.
In particular E(Y)=o(loglog Y) implies the stronger parity-kernel limsup at every α<κ. This is a quantitative necessary alternative, not an upper bound for E(Y).

## 1. Cheaper progression invariant, without requiring P|M

Retain the progression state and odd-valuation invariant from the earlier parity-genus proof, but do not require P=∏selected q to divide M. Each selected q is either guaranteed odd valuation on the full progression or has at most one forbidden free-parameter residue modulo q, off which odd valuation is guaranteed. All selected primes are odd and distinct from 3. All refinements below have modulus a multiple of M and choose their base residue from an already admissible actual row m.

Suppose q is new and divides D_m, and write h=W_q(m) odd, d=ord_q2, ℓ=lcm(M,d), w=w_q, H0=w+v_q(M). As in the earlier proof, v_q(2^ℓ−1)=H0, and on n=m+ℓu the valuation of the change 2^n−2^m is H0+v_q(u).
* If h<H0, the valuation remains h everywhere on this ℓ-progression. Choose M'=ℓ and base m, no new exclusion.
* If h≥H0 and H0 is odd, the linear first-digit congruence modulo q^(H0+1) shows valuation exactly H0 off a single free-parameter residue modulo q. Choose M'=ℓ and base m, retaining that one forbidden residue. The inclusion of q in M' is not needed here.
* If h≥H0 and H0 is even, then oddness of h gives h≥H0+1. Thus m itself lies in the unique first-digit cancellation residue, which is u=0 mod q. Choose M'=ℓq and base m. Now v_q(2^M'−1)=H0+1, and the same first-digit congruence gives exact odd valuation H0+1 off one new forbidden residue modulo q.

The last extension is called expensive, the first two cheap. They obey respectively
    M'≤M d q≤M q²,     M'≤M d≤M q.                        (3)
If expensive and q∤M then H0=w is even≥2, and the actual original h>w was odd; hence q∈E. If expensive and q|M, then log q≤log M. These are exact facts about actual chosen primes.

For old selected primes q_i, the old free parameter on the new progression is t_old=t_m+(M'/M)t_new. If q_i|M'/M it freezes at the admissible value t_m of m; otherwise it pulls back the single forbidden residue to one residue with invertible slope. Reducing the new base modulo M' merely translates the free parameters. Thus the invariant survives, even when some selected q_i do not divide M'.

## 2. Fresh prime existence and remaining-product size

Let A=log M, B=log P, V=A+B. At stage j there are j selected primes. Use CRT inclusion-exclusion as before: any interval of L consecutive free parameters has at least L2^(−j)−2^j admissible choices. So we may choose m in the current progression satisfying the exclusions and
    m ≥ max(M, T0, sqrt(P)(log(2P))²),
    m ≤ max(M, T0, sqrt(P)(log(2P))²)+M(3+2·4^j),
where T0 is a sufficiently large fixed number. This implies
    log m ≤ max(A,B/2)+O(j+1+log(B+2)).                     (4)
The pointwise D_m≫m²/(log m)^2 then gives D_m>P: for large P evaluate the increasing function x²/(log x)^2 at x=sqrt(P)(log(2P))², which is ≫P(log P)^2, and choose T0 large enough for bounded P. Thus there is a new q dividing D_m. The odd-depth invariant still gives P|D_m, which is the only divisibility by P required here.

To prove either assertion, suppose the relevant positive limsup fails. Then all large n satisfy D_n≤C0 n²(log n)^α, using α=κ in part (i), and enlarge the finite C0 to cover the initial rows. (The assumed zero limsup actually gives a stronger bound divided by (loglog n)^2.) Run the construction indefinitely. If t=log q for the chosen new prime, P|D_m gives q≤D_m/P, whence
    t ≤ max(0,2A−B)+O_(C0,α)(j+1+log(V+2)).                (5)
The estimate follows by taking logarithms, substituting (4), and noting loglog m≤O(log(V+j+2)) while B≥log((j+1)!) implies j=O(B+1). Put A_j=log M_j, B_j=log P_j, V_j=A_j+B_j. Since every modulus growth in (3) is at most q², one always has A_j≤A0+2B_j for the fixed initial A0.

## 3. Potential growth: base three except for genuine even-native odd surplus

For a cheap extension, V'≤V+2t. If A≥B/2, (5) gives
    V' ≤ 5A−B+O(err) ≤ 3V+2A0+O(err),
using A≤A0+2B. When A<B/2, t is absorbed into the error and this inequality also holds.

For an expensive extension with q|M, t≤A, so
    V' ≤ V+3A = 4A+B ≤ 3V+A0.
For an expensive extension with q∤M, use (5). If A≥B/2,
    V' ≤ 7A−2B+O(err) ≤ 4V+3A0+O(err),
and again if A<B/2 the small t bound suffices. By §1 this last type always selects a distinct prime in E.

Write c_j=4 for the expensive q∤M case and c_j=3 otherwise. Let e_k be the number of c_j=4 among the first k extensions. Combining the three estimates,
    V_(j+1) ≤ c_j V_j + O(A0+j+1+log(V_j+2)).
The constants may depend on the finite fixed C0,α and initial state. First use log(V+2)≤V+2 for a crude fixed-base exponential recurrence, giving log(V_j+2)=O(j+1). Substitute back to get
    V_(j+1) ≤ c_j V_j + C(j+1).
Since c_j≥3, summing after division by the successive products gives
    V_k ≪ 3^(k−e_k) 4^e_k,                                  (6)
because ∑_(j≥0)(j+1)/3^(j+1)<∞. Also V_k≥B_k≥log((k+1)!), hence V_k→∞ and k=o(V_k). Each of the e_k costly-new stages contributes a different member of E, by distinctness of selected primes.

## 4. Final actual rows and necessary count alternative

Take X=ceil(exp(4 V_k)) (the ceiling has no asymptotic effect). Then M_k=exp(A_k)≤X^(1/4), and the actual refined progression contains at least a constant times (X/M_k)2^(−k)−2^k admissible rows in [X,2X], by inclusion-exclusion. Since k=o(V_k), this is X^(3/4−o(1)). All these actual rows have ω(D_n)≥k.

The conductor is 3D_n≤X³ for all these rows by the assumed global polynomial upper bound on D_n. The named prior pointwise theorem gives n2^ω(D_n)≪sqrt(D_n)L(1,χ_n) and actual-field injectivity. Granville–Soundararajan Proposition 2.2, as used in the earlier parity-genus proof, with Q=X³ and truncation exponent 100 removes at most X^0.1 exceptional characters and hence rows. The remaining characters have L(1,χ_n)≪loglog X by Mertens. Thus there exists an admissible nonexceptional n in [X,2X] with
    D_n (loglog n)^2/n² ≫ 4^k.
By (6) and log n ≍ V_k,
    D_n (loglog n)^2/[n²(log n)^α]
      ≫ 4^k/[3^(k−e_k)4^e_k]^α.                         (7)
The implied constant is positive and independent of k. The n tend to infinity because V_k→∞.

For part (i), finiteness of E implies e_k=O(1); taking α=κ gives 3^α=4, so the right side of (7) is bounded below by a positive constant. This contradicts the assumed zero limsup, proving (1).

For part (ii), zero limsup means the left side of (7) tends to zero along the chosen final rows. Taking logarithms implies
    e_k ≥ δ_α k−O(1)
for all sufficiently large k, where δ_α is as in the statement (in fact the excess over δ_α k must tend to infinity). Every selected prime at stage ≤k is at most P_k≤exp(V_k)≤exp(C'4^k), with a fixed finite C'>0 from (6). Given arbitrary sufficiently large Y, take k=floor(log(log Y/C')/log 4), which tends to infinity and ensures all selected primes are ≤Y. There are at least e_k distinct actual members of E among them. Hence
    E(Y)≥ e_k≥ (δ_α/log 4) loglog Y−O(1).
This proves (2), in the stronger O(1) additive form (with ineffective constants inherited from the contradiction argument).

The exact square-divisor corollary follows from b²|D_n y² and squarefree D_n, so b|y and b²≤(2^n+3)/D_n. No step uses an upper bound on ordinary or native Wieferich-prime counts, and nothing excludes a generic intermediate-height square owner. The arithmetic content is the improved base-three potential except when a genuinely even-native, above-native, odd-depth prime must be selected.

## 5. Stronger conditional exponent by unselected rank-prime inventory

The base-three potential in §3 can be improved substantially by accounting for rank prime factors not yet selected. Define
    λ_* = sqrt(23)/2 ≈ 2.39792,   κ_* = log 4/log λ_* ≈ 1.586.
The conclusions (1) and (2) sharpen as follows:
* If E is finite, the positive limsup (1) holds at κ_* in place of κ.
* For every 1<α<κ_*, if the positive limsup fails at α then
      E(Y) ≥ (δ'_α/log 4) loglog Y−O(1),
  where δ'_α=(log 4/α−log λ_*)/(log 8−log λ_*)>0.
  For α<κ the original stronger count lower in (2) also remains available, and one may take the maximum of the two coefficients.

The progression construction and global polynomial assumption are unchanged. Let A_j,B_j,V_j and t be as in §§2–3, and introduce
    L_j=max(0,2A_j−B_j),
    R_j=sum_(p|M_j, p not selected) log p.
Thus R_j is the logarithm of the unselected radical of the current modulus. It is nonnegative, and an expensive already-present q|M_j has t≤R_j. Bound (5) is t≤L_j+error_j, where error_j=O(j+1+log(V_j+2)). By the already proved coarse fixed-base recurrence for V_j, error_j=O(j+1) throughout the sequence (all constants may depend on the fixed contradiction hypothesis and initial state).

A cheap step has A'−A≤t, B'−B=t; hence L'≤L+t≤2L+error. The newly introduced unselected prime factors of M' divide d (any q factor already selected is excluded), so their total log mass is ≤log d≤t. Thus R'≤R+L+error. An expensive step with q|M has A'−A≤2t,B'−B=t, giving L'≤L+3t≤L+3R. It also removes q from the unselected radical, which costs exactly t, while the new unselected prime factors divide d with log mass ≤t. Hence R'≤R. In the expensive step with q∤M the same argument without the removal gives L'≤4L+3error and R'≤R+L+error. The extra q in M' is itself selected, so never adds to R. This last case remains a distinct member of E.

Dominate the vector (L,R) by an auxiliary nonnegative vector (Z,U) in the cone Z≥U. Initially take Z=max(L0,R0) and U=R0. For a cheap step apply C, an expensive already-present step apply F, and an expensive new step apply G, adding a common error vector (e_j,e_j) with e_j=O(j+1), nonnegative and large enough:
    C=[[2,0],[1,1]], F=[[1,3],[0,1]], G=[[4,0],[1,1]].
All these linear maps have nonnegative entries and preserve the cone: the new first coordinate dominates the second whenever Z≥U. Adding equal nonnegative coordinates also preserves the cone. The preceding inequalities prove by induction that Z≥L,U≥R at every step.

We now give a uniform product bound for any sequence of C and F on this cone, with no assumption on their frequency. If Z=0 then U=0 and the assertion is trivial. Otherwise use r=U/Z∈[0,1]. A run C^c has Z growth 2^c and U changes to U+(2^c−1)Z. A run F^e then increases that first coordinate by 3e times the unchanged second coordinate. After any nonempty F-run the ratio r is at most 1/4, because it becomes r/(1+3e r) for an incoming ratio≤1. Therefore, after the first such run, every maximal block C^c F^e, c≥1,e≥1, has first-coordinate growth at most
    2^c+3e(2^c−1+r) ≤ 2^c(1+3e)−9e/4,
using incoming r≤1/4.
This is at most λ_*^(c+e). For e=1 the expression is 4·2^c−9/4: at c=1 it equals 23/4=λ_*², and at c=2 it equals 55/4<λ_*³ (squaring gives 12100<12167 in denominator 64). For c≥2, the ratio from c to c+1 is 2+(9/4)/(4·2^c−9/4)≤2+9/55<λ_*. For fixed c the ratio from e to e+1 is less than 2, hence also less than λ_*, establishing all remaining e≥1. The possible initial C^c F^e block, now allowing c≥0 and incoming r≤1, grows by at most 2^c(1+3e)≤2λ_*^(c+e): the ratio (1+3e)/λ_*^e is maximized at e=1 among e≥1 and is then <2; e=0 is immediate. A terminal C-run costs at most λ_* per step. Thus **every** pure C/F sequence of length s sends the first coordinate to at most 2 λ_*^s times its initial value, uniformly over the cone. This argument works for arbitrary finite products, not only periodic sequences.

A G step multiplies the first coordinate by 4 and keeps the cone. Split any sequence with e bad G steps into e+1 good subsegments. The previous bound gives total first-coordinate growth≤2^(e+1) λ_*^(k−e)4^e = 2 λ_*^(k−e)8^e. The same bound applies to any subproduct. Expand the additive error recurrence: every initial cone vector or added vector (e_j,e_j) is propagated by a subsequent subproduct, whose bound is ≤2 times the corresponding product of per-step factors λ_* for C/F and 8 for G. Divide all terms by the full product. Remaining weighted errors sum absolutely since each prefix factor product is ≥λ_*^j and e_j=O(j+1). Hence
    Z_k ≪ λ_*^(k−e_k) 8^e_k.
From t≤L+error≤Z+error, the cumulative B_k is bounded by the sum of these Z_j and errors, which is also O(λ_*^(k−e_k)8^e_k) by the geometric lower factor λ_*>1. Finally A_k≤(B_k+L_k)/2≤(B_k+Z_k)/2 (also if raw 2A−B is negative). Thus
    V_k ≪ λ_*^(k−e_k) 8^e_k.                        (8)

Repeat the final GS-typical row argument in §4 with X=ceil(exp(4V_k)). It gives D_n(loglog n)^2/n²≫4^k, and now division by (log n)^α is bounded below by a positive constant times 4^k/[λ_*^(k−e_k)8^e_k]^α. If E is finite then e_k=O(1), so α=κ_* contradicts zero limsup. Otherwise, under zero limsup at α<κ_*, taking logarithms gives e_k≥δ'_α k−O(1). To convert this to E(Y), retain the earlier universal bound (6), V_k≪4^k, for this same construction. Therefore all selected primes through k are ≤exp(C4^k), and the choice k=floor(log(log Y/C)/log 4) again gives E(Y)≥(δ'_α/log 4)loglog Y−O(1) on all sufficiently large Y.

This strengthens the conditional near-root exponent and the genuine native-even-surplus alternative. The use of the unselected radical is essential: it charges the reuse of a modulus prime against the rank factors which can replenish that inventory, rather than allowing a worst-case base-three expansion independently at every stage.

## 6. The exceptional bank consists of simultaneous Wieferich primes

Every q in E is Wieferich to both bases 2 and 3, and actually has v_q(3^(q−1)−1)≥w_q. Indeed choose an actual odd W_q(n)>w_q witnessing q∈E. The congruence 2^n≡−3 mod q^(w_q+1) implies, on raising to q−1,
    3^(q−1) ≡ 2^(n(q−1)) mod q^(w_q+1).
Since ord_q2 divides q−1 with quotient a q-unit, LTE gives v_q(2^(q−1)−1)=w_q and v_q(2^(n(q−1))−1)≥w_q. Therefore v_q(3^(q−1)−1)≥w_q≥2. The same conclusion follows without any ordinary assumption or restriction on q|n. If q∤n, LTE gives exactly w_q on the right even modulo q^(w_q+1), so v_q(3^(q−1)−1)=w_q. Thus the absence of infinitely many simultaneous base-2/base-3 Wieferich primes would imply the κ_* positive-limsup conclusion. Conversely failure at any α∈(1,κ_*) forces the explicit growing simultaneous-Wieferich bank (indeed the stricter E bank) from the preceding dichotomy. No finiteness of such simultaneous primes is assumed unconditionally.
