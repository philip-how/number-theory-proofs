# Low joint rank exclusion and private ordinary periods for actual square contacts

AI-assisted partial result, 28 December 2026. This screens a substantially larger unrestricted-direction sector of actual ordinary square owners, including reduced phases. It does not resolve native owners or generic high private square phases.

Let fixed g,b∈Q× be multiplicatively independent modulo roots of unity (e.g. g=2, b=−3/2^n0). The private-period part below requires only b≠±1, not independence. Let U=U(R) any positive integer, possibly growing arbitrarily, and G=g^U. Assume a genuine squarefree anchor if applying to shifted integer rows, and that all tested square owners have normalized tame order m=ord_q b>K(R)→∞; this may be ensured by the finite freezing construction, independent of the sampling horizon. Test actual square contacts G^u=b mod q², odd q outside fixed supports, u≤R or prime u in [R/2,R]. Write d=ord_q(g), d′=ord_q(G), m=ord_q(b). For ordinary G at q the full period D=q d′ and m|d′.

## 1. Unconditional fixed-pair low joint-order prime inventory

For H≥2, primes q with J_q=|⟨g,b⟩ mod q|≤H must divide at least one nonzero cleared numerator of g^x b^y−1 with max(|x|,|y|)≤ceil(sqrt H), (x,y)≠(0,0). Indeed in the box 0≤i,j≤ceil(sqrt H) there are >H pairs, so two give same group element and their difference is such a vector. Multiplicative independence ensures the numerator is nonzero; its log absolute size O_{g,b}(sqrt H). There are O(H) vectors, hence total log mass of all distinct primes with J_q≤H is O_{g,b}(H^(3/2)). This is the standard elementary rank-two order inventory (the general count bound is treated in F. Pappalardi, *On the r-rank Artin conjecture*, Math. Comp. 66 (1997), 853–868, https://doi.org/10.1090/S0025-5718-97-00805-3). It is not a novelty claim by itself; the application here is to private square-contact phases.

To bound COUNT, split dyadic J_q~J≤H. Since J_q|q−1, q≥J+1, so count per dyadic band ≤O(J^(3/2)/log(2J)); summing geometric bands gives O(H^(3/2)/log(2H)). This applies to all q heights, even exponential in H. At any actual contact G^u=b modq, b belongs to ⟨g⟩, so J_q=d exactly. Thus the raw original order bank d≤H has this finite count, regardless of U or actual phase.

## 2. Universal private-period screen for ordinary square owners

For each m≥1, q with ord_q b=m divides fixed nonzero numerator W_m of b^m−1; log |W_m|=O_b(m). In particular m≥c_b log q at actual contacts, and for q≥Q0 the bank count per m is O_b(m/log Q0).

**Claim:** after low-m freezing, among prime u∈[R/2,R], all ordinary square owners with D≤R are absent on density-one rows, uniformly in U. The same holds on all integer u≤R (even simpler proof).

Proof for prime rows: split q≤R^(1/4) and q>R^(1/4). For small q, D=q d′≤q²≤R^(1/2). A square phase, if any, is one class mod D; any hit u≥R/2 prime is coprime to D (for large R). Brun–Titchmarsh bounds relative prime row loss by O(1/φ(D))≤O(1/[(q−1)φ(m)]), since m|d′ and φ is monotone under divisibility. The freeze m>K implies q>K. With m≥c_b log q and φ(m)≥c sqrt(m), the sum over q>K converges to zero: Σ_{q>K}1/(q sqrt(log q))=o(1) over primes, e.g. from PNT and dyadic summation. This is uniform U.

For q≥Q0=R^(1/4) and D≤R, bound actual INTEGER hits per q ≤R/D+1≤2R/D≤2R/(q m), with no primality assumption. Here q≤R. Split m≤M0=R^(1/8) and m>M0. For small m, sum 1/(q m) over q in its inventory is ≤C_b/(Q0 log Q0), so total ≪R^(−1/8)/log R. For large m, sum ≤M0^(−1) Σ_{q≤R}1/q≪R^(−1/8) loglog R. Multiplication by 2R gives o(R/log R), negligible also on prime rows. No subspace theorem, smoothness, q-height assumptions beyond D≤R, or fixed U assumption enters this claim.

For integer sampling u≤R, small q simple bound R/D+1 works directly: main sum over q>K of 1/(q m) tends zero, and +1 count ≤R^(1/4)=o(R). The high q proof unchanged. Hence in both samples every surviving ordinary square owner is **private in that sampling block**: D>R, and its square class can hit at most one exponent u≤R, regardless of rough direction or reduced phase.

## 3. Low raw order exclusion, and reduced-phase consequence

Let H=R^(2/3)/F(R), F→∞ slowly (e.g. F=R^o(1), so log H∼(2/3)log R). The raw joint-order inventory §1 supplies O(H^(3/2)/log H)=O(R/[F^(3/2) log R]) candidate q with d≤H. Those having ordinary G contact and D≤R were excluded on density-one rows by §2. Any remaining candidate q has D>R, hence is private and hits at most one row. Their entire count is o(R/log R), negligible on prime rows, and also o(R) on integer rows. Consequently on a common density-one subset of either sample, every actual ordinary G square owner has both
  D=q d′>R,  d=ord_q g>R^(2/3)/F(R).
This is uniform arbitrary U (provided low m frozen) and the raw rank lower bound is independent of U's magnitude because the inventory used fixed original g,b.

At a reduced phase in normalized base G, gcd(d′,u)=1 so m=d′. Since d=d′ gcd(d,U)≤U m, if U=R^o(1), the raw bound implies m>R^(2/3−o(1)) for every surviving ordinary reduced square owner on these rows. More explicitly m>R^(2/3)/(U F(R)). For fixed G (U=1) this is m>R^(2/3)/F(R) with no q-height limit and no smoothness restriction, allowing arbitrary rough target directions. For nonreduced phase, m h′=d′ with h′=gcd(d′,u), so the same raw inequality yields U m h′>R^(2/3)/F(R).

For prime sample u=r∼R, if m h′=d′ nonreduced means h′=r (or if full q divides phase, the tame h′ remains as above), then this bound alone is weak; it is principally new for reduced rough phases. Pair count argument does not require r avoid q except in BT where D≤R^(1/2) so r>D.

## 4. Combination with earlier forced quotient and semismooth projection

On the selected prime multipliers of the prior sieve, use G′=g^{U A_v}. If that total step is R^o(1), both joint rank bounds apply unchanged. By common intersection of density-one subsets, an ordinary square owner escaping all screens must simultaneously:
- have q>R^(1−ε) (prior ordinary height screen), and full D=q d′>R (this note);
- have raw order d_g>R^(2/3)/F, hence if reduced normalized phase then m>R^(2/3−o);
- have forced quotient (q−1)/gcd(U A_v,q−1)>sqrt R/F′ (prior fixed-target forced quotient inventory);
- escape the full-direction semismooth sector in the prior projection.
This is an actual rough-order condition, not merely small-S projection. Native owners still have D=d′ rather than q d′ and the private-period proof fails there: even for independent g,b, the low joint-order count O(H^(3/2)/logH) does not control the sum of native contact densities 1/d′. No conclusion of squarefree infinitude follows.

## 5. Unconditional simultaneous height and both-rank floors for ordinary owners

Once §2 has unconditionally removed all nonprivate ordinary phases on density-one samples, every additional finite candidate bank costs at most one row per prime. For the integer sample u≤R and any slowly growing F→∞ (e.g. F=R^o(1), take F=o(log R) if wanting q>R), combine:
- #primes q≤Y is O(Y/log(2Y)); take Y=R log R/F.
- Raw joint-order bank count for d≤H is O(H^(3/2)/log(2H)); take H=(R log R)^(2/3)/F.
- Target-order bank count for m≤J is O_b(J²/log(2J)), by grouping over dyadic m and fixed W_m divisibility, log q≥log m; take J=sqrt(R log R)/F.
Each count is o(R). Thus for a density-one of integer exponents, **every actual ordinary square owner** simultaneously satisfies q>R log R/F, d>(R log R)^(2/3)/F, m>sqrt(R log R)/F, and D>R. This is uniform arbitrary moving U for fixed independent original g,b (height and target floors do not require independence). For a density-one prime sample r∈[R/2,R], use thresholds R/F, R^(2/3)/F, sqrt R/F respectively so all three counts are o(R/log R).

If F=o(log R), surviving integer ordinary q>R≥u, hence q∤u. At a true square contact, ord_{q²}(b)=q d′/gcd(q d′,u)=q m. Therefore b is ordinary at q and q divides W_m with exact valuation one (LTE and m|q−1). In fact q is exact-once at its primitive homogeneous cyclotomic target value Φ_m(B,C), since the tame target order is precisely m and q∤m. So the opposite native-status branch (ordinary G, target-Wieferich b) is absent on density-one integer rows, whether or not any native owner cover exists. For prime r, a target-Wieferich ordinary square contact forces q|r, hence q=r; for fixed G, or G=g^U with U=R^o(1) and fixed original g,b, such r divide the nonzero numerator of G−b (log height R^o(1)) because G^r≡G modr. This is negligible as long as G≠b (guaranteed by independence). No q=r exclusion is claimed for arbitrary huge U.

**Overlap:** the prior [count-and-rank-spectrum criterion](dyadic-count-and-rank-spectrum-squarefree-criterion.md#5-prefix-pruning-by-independent-height-and-tame-rank-floors) already gives essentially the constant-factor integer thresholds p>κNlogN, d>κ_d(NlogN)^(2/3), q_target>κ_q sqrt(NlogN) on a positive proportion of a fixed anchor under convergent native reciprocals and sublinear native prefix growth. That proof uses the same raw-order inventory and ordinary high owner exact-once target valuation. The present improvement is unconditional removal of the entire ordinary low-floor sector on a density-one sample (with slowly vanishing prefactors), by the universal private-period screen; it is also uniform over moving progression bases and gives a prime-row version. Native reciprocal or count assumptions are not used, but consequently there need not be any ordinary surviving square owners, and one cannot conclude a lower count of them without additional hypotheses.

## 6. Conditional all-depth joint-rank radical-deficit refinement (native branch)

This section is explicitly conditional on the named rational ABC* inequality of Alpöge–Anonymous–Claude, in [AbcInequalityRationals.lean](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean), with its released proof reported independently verified by [Andrew Sutherland](https://math.mit.edu/~drew/alpoge-anon-claude/). Use precisely the deduction in [the earlier high-order height-matching note, §9](dyadic-eventual-powerfree-unconditional-high-order-height-matching.md): for a primitive positive triple with largest term logarithmic height H, logarithmic radical deficit is O(H/L(H)), L(x)=loglog(x+exp(exp(1))). No separate formalization or verification claim is made here.

For fixed independent rational g,b, every nonzero vector (x,y) of max norm ≤B gives nontrivial rational S-unit g^x b^y=A/C with coprime signed numerator A and C>0. Their prime support is fixed. The primitive sum or difference triple with |A−C| has log height O(B) and rad(|AC|) bounded in terms of g,b alone. Hence ABC* gives
  Δ(|A−C|)=log(|A−C|/rad|A−C|) ≪_{g,b} B/L(B),
including bounded B and |A−C|=1 by harmless constants. Indeed the total radical deficit of the primitive triple controls the difference between log largest term and log rad(|A−C|), up to the fixed log radical of AC; subtracting log largest term−log|A−C| only decreases the desired deficit.

Write J(q,e)=|⟨g,b⟩ mod q^e|, q outside fixed supports. For e≥2 and J(q,e)≤M, the same lattice collision in a box of side ceil sqrt M yields one nonzero vector norm O(sqrt M) with q^e dividing its numerator. This contributes at least (e−1)log q to its radical deficit. We obtain pointwise
  (e−1)log q ≪ sqrt(J(q,e))/L(sqrt(J(q,e))),
whence
  J(q,e) ≫ ((e−1)log q)^2 L((e−1)log q)^2,
uniformly e≥2 (first get sqrt J≳(e−1)log q, then compare L). For ANY assigned depths e_q≥2 with J(q,e_q)≤M, each q distinct, sum the deficits of the O(M) short numerators to get
  Σ_q (e_q−1)log q ≪_{g,b} M^(3/2)/L(M).
This strengthens the unconditional O(M^(3/2)) rank inventory at depths≥2 by an iterated-log factor. It also refines the known ineffective general joint-order ω((log q)^2) bound at fixed depth≥2 by an explicit conditional logloglog-square factor. The dependence on fixed g,b is essential, unlike the earlier moving-G period sieve.

In particular let s_q=min(v_q(g^(q−1)−1), v_q(b^(q−1)−1))≥2, at an actual tame contact b∈⟨g⟩ mod q. Reduction of the subgroup generated by g,b modulo q^{s_q} is injective (both are prime-to-q order units), hence J(q,s_q)=d_g. The pointwise inequality gives
  d_g≫((s_q−1)log q)^2 L((s_q−1)log q)^2.
For common-native actual square owners with s_q≥2 and raw d_g≤M, their aggregate (s_q−1)log q mass is ≪M^(3/2)/L(M), and count in each dyadic d_g band M~D is ≪D^(3/2)/(log D·L(D)). This is a genuine exact native-depth condition, but still too weak to sum their phase reciprocals in unrestricted ranks.

**Overlap:** the earlier unconditional [aggregate native-depth rank-two inventory](dyadic-eventual-powerfree-unconditional-high-order-height-matching.md#2-the-aggregate-native-depth-rank-two-inventory) already bounds Σ s log p≪D^(3/2) for actual contacts. Its ABC* section instead discards repeated factors of the row integers, not replacing the numerator-product inventory by the deficit sum of the short rational relations. The above conditional iterated-log saving is the specific refinement; no novelty claim for the underlying lattice pigeonhole.

A small conditional consequence for the earlier [count-and-rank-spectrum criterion](dyadic-count-and-rank-spectrum-squarefree-criterion.md#3-a-direct-small-order-drop-reciprocal-summability-criterion): assume actual native owner logarithmic-prime-height count N_W(t)=#{q: log q≤t}≪t^α, 0<α<2. In target-order band Q≤m<2Q and raw drop d_g/m≤G(Q), the improved log mass is ≪(Q G)^(3/2)/L(QG). Height-splitting against N_W(t) gives reciprocal contribution ≪[(QG)^(3/2)/L(QG)]^(α/(α+1))/Q. At critical G=Q^((2−α)/(3α)) /[(log Q)^(2(α+1)/(3α)) (loglog Q)^C], this is O(1/[log Q·(loglog Q)^((3C/2+1)α/(α+1))]), summable over dyadic Q when C>2/(3α), compared to C>2(α+1)/(3α) without the new ABC* deficit. This is merely an incremental conditional endpoint improvement, not a general reciprocal convergence theorem.
