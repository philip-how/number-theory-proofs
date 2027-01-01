# Unbalanced semiprime exponents: almost no inherited repeat owners, unconditionally

1 January 2027. Direct fixed +3 recurrence theorem. Unlike the balanced semiprime all-source density gap (where the native private critical branch could not be made density-zero without extra input), a polynomially large separation between the two prime factors gives enough room for ordinary Brun–Titchmarsh. No ABC, GRH or native count assumption. This avoids the balanced critical obstruction rather than solving it.

Fix L>1 and a constant A>2, say A=4. Put Z=X^A. Let r range over primes in (X,LX] (count M∼(L−1)X/logX) and s over primes in (Z,LZ] (count Q∼(L−1)Z/logZ). Target n=rs runs over M Q distinct actual semiprime exponents because the intervals disjoint. Inherited means p²|2^n+3 and p² also divides either 2^r+3 or 2^s+3. For an old prime row u write d=ord_p(2), D=ord_(p²)(2), and call private when u|d. The actual old quotient target order is f=d/u=ord_p(−3) in this case. Inheritance to u v requires
    v≡1 mod D/gcd(D,u).
Here p≠u for old large prime rows since 2^u+3≡5 modu; consequently effective period is f p for ordinary private, f for native private, and D for reciprocal old owner. Fixed p's native squarecontact forces native to both 2 and3; p² then lies in the primitive Φ_f(−3) in private stratum.

## 1. All private inheritance from the larger prime factor s is negligible

For ordinary private old p at s the effective period f p≥s f²>X L for large X; r>1 and r≡1 modfp impossible over the small interval. In fact f≥3 (f=1,2 impossible for p odd). For common-native private old p, necessary f|r−1, so f≤LX. Such p² lies in Φ_f(−3) and p≥s f+1>Z, so for each f possible old p at most O(φ(f)/logZ)≤O(f/logZ) by elementary cyclotomic log size. Each p,f determines unique supposed old s=d/f. Summing f≤LX yields O(X²/logZ) possible old sources, a generous overcount of old s. Even allowing any of the M small r for each, relative incidence ≤O(X²/(Q logZ))=O(X²/Z)=o(1). Thus all private inherited from larger factor vanish on density-one rows, unconditionally.

## 2. All private inheritance from the smaller prime factor r is negligible

An ordinary private source at r has d=r f, p≥r f+1, effective period f p≥X f². The elementary target-order inventory at prime rows shows for density-one small r every private old supporting p has f>X^(1/2−ε) for any fixed ε>0: p|(−3)^f−1, p≥X, each p,f identifies r, so candidates f≤X^(1/2−ε) count O(X^(1−2ε)/logX)=o(M). (Or use the stronger ordinary square-lift rank theorem.) Thus every such old ordinary owner on good r has effective period F=f p>X^(2−2ε)>X^(1+δ) for fixed δ>0. Old repeated owner incidents (r,p) here total O(M²), because p≥X and log(2^r+3)=O_L(X), each repeat consumes at least 2log p. For each owner, residual s lies in one integer class mod F, at most O(Z/F+1) options. Relative to M Q this contributes
    O(M (Z/X^(1+δ)+1)/Q)=o(1)
using logZ=A logX and A>2. Exceptional small r lift to o(M Q) target rows.

For native private old p from r, F=f and p²|Φ_f(−3), p≥r f+1≥X. Set H=X/√logX. For f≤H count candidate p per f O(φ(f)/logX) by primitive cyclotomic size; each determines unique r. Residual s≡1 modf, Brun–Titchmarsh valid since f≤H≪Z, at most O(Q/φ(f)) primes. Sum f≤H gives total O(Q H/logX), relative O(H/X)=o(1). For H<f≤Z^(1/2), elementary old incidence total O(M²), BT per residual gives relative upper O(M/φ(f))≪M loglogZ/H=o(1). For f>Z^(1/2), integer spacing per s≤O(Z^(1/2)+1) and old total O(M²), relative O(M Z^(1/2)/Q)=O(X/Z^(1/2))=o(1) since A>2. Thus all private native inherited from smaller factor vanish density-one, again no relative abc or native sparsity.

## 3. Reciprocal inherited tail, both directions

For reciprocal old owner at u, gcd(u,d)=1 and p≠u, so gcd(u,D)=1. Inheritance requires old u in its actual square phase modD and residual v≡1 modD. Fix a growing height cutoff W(X) or first a fixed W, count p>W.

Low D≤√X: two BT bounds on both r,s in known unit classes modD, relative O(1/φ(D)^2) per supporting p. Both variables exceed D, so nonreduced classes absent. Since actual supporting primes rank-two logmass through d≤T is O(T^(3/2)) and d≤D, dyadic D~T count O(T^(3/2)/log W) for p>W. The weighted sum 1/φ(D)^2 gives O(1/logW) as prior semiprime reciprocal tail.

Intermediate √X<D≤C X (constant C≥L): count r in its required residue (square phase if old r, or 1 if residual r), integer spacing O_L(X/D+1)≤O_{L,C}(X/D). For large s use BT with class modD (D≪Z), O(Q/φ(D)). Rank-two support count at D~T≤C X is O(T^(3/2)/log(2T)) independent W, since d≤D and p≥√D/constant (D≤p²), hence log p≫logT. Relative to M Q the dyadic contribution is
    O((X/M) T^(3/2)/[T φ_min(T) logT])
      ≪ (logX) loglog(3T)/(√T logT),
summable to o(1) from T≥√X. This applies both directions.

If D>C X with C≥L, old larger s cannot inherit because required residual r≡1 modD with r>1 and r≤LX. For old smaller r, all such old p≥√D≫√X, so total old incidents O(M²) by elementary logmass of old values. If C X<D≤Z^(1/2), BT for residual s gives relative ≤O(M loglogZ/X)=o(1). If D>Z^(1/2), integer s spacing and same old total give relative O(X/Z^(1/2))=o(1). Thus higher period reciprocal inheritance is negligible. Take fixed W→∞ or any W(X)→∞, obtain density-zero inherited reciprocal sources of any growing height cutoff. No native count or abc.

Combining sections 1–3: on density-one unbalanced semiprime rows, every inherited private source absent and every inherited reciprocal source of growing prime height absent. Only a finite/slowly growing small reciprocal recurrence bank remains.

## 4. Fixed seed AP removes all inheritance up to arbitrary small loss

Let any η>0 be desired. Choose a sufficiently large finite Y0≥5 and let L0=lcm_{5≤p≤Y0 prime} ord_(p²)(2). Now sample BOTH prime factors r,s in their respective unbalanced intervals, restricted to −1 modL0; prime counts M0∼M/φ(L0) and Q0∼Q/φ(L0), fixed positive factors. For each p≤Y0 old rows r,s have the negative seed valuation 2^(−1)+3=7/2 modulo p², no repeat; target rs≡1 modL0 has positive seed value5, also no repeat. Small 2,3 never divide.

Private absence and reciprocal intermediate/higher period absolute o(MQ) remain relative o(1) in fixed AP. For reciprocal low D≤√X inheritance requires residual prime≡1 modD but that prime is also −1 modL0. Hence gcd(D,L0)|2 and φ(lcm(D,L0))=φ(D)φ(L0). The two adjusted BT bounds relative to M0,Q0 thus each give O(1/φ(D)) with constants independent of the fixed L0 once X sufficiently large, as log denominators remain positive fixed fractions of respective log scales. The previous reciprocal tail sum over p>Y0 bounded in relative terms O(1/logY0) uniformly in L0. Choose Y0 large first, then freeze AP. Consequently at least 1−η−o(1) of the ACTUAL unbalanced semiprime exponent rows in this fixed AP have NO inherited squareowner from either prime factor, and no squareowner≤Y0. Entirely unconditional: unlike balanced semiprime almost-full AP refinement, no named relative abc needed.

Under eventual nonsquarefreeness of original 2^n+3, all these rows must be covered by divisor-new squareowners exceeding any chosen finite Y0 (positive divisor1 has no repeat). The new-owner branch remains possible; no squarefree-infinitude theorem.

AI-assisted research note, internally checked; not externally refereed.
