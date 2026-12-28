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

No external publication performed.