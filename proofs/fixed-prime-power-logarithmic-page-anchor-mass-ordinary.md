# Fixed prime-power index menu on full-scale logarithmic Page anchor

1 January 2027. Companion to the growing-index near-logarithmic anchor. Fix odd C>1, A=−2, B=2+C, a fixed finite positive index menu 1<=i<=I0, c_*<1/2 and ε>0 small (e.g. ε<1/6). Take sufficiently small fixed κ>0 depending on C,I0,c_*,ε and U=κ log X. On the Page-deleted inverse-anchor prime bank r∈[X,2X], r≡−1 mod L, L≤X^κ0 (κ0 chosen arbitrarily small), of size ≫X/(φ(L)logX), the following hold simultaneously outside o(bank) rows:
1. Exact anchor valuations at every odd p<=U except those affected by Page deletion (p=ℓ or p≡1 modℓ), equal v_p(1+2C) for odd i, v_p(B) for even i. For the unbounded full-anchor scales from the peer-checked Page gap lemma, no p lost. For +3 both anchors squarefree, no small squares at unaffected primes.
2. For N=2^{r^i}+C=D_{r,i}y², parity kernel D>>_{C,I0,ε} r^{2i}4^ω(D). Every actual private first-power contact Q_p=r^t has ord_p(A)=r^t f_p, f_p=ord_p(C)>r^{1/2−ε} (hence height and rank >r^{t+1/2−ε}). For mismatched M≠B, parity product M k_non>r^{2−ε}. All with full actual valuations.
3. For every odd i, full nonprivate M_{r,i}>r exp(c_* log r log_3 r/log_2 r). No even-i mismatch claim.
4. Every actual ordinary squareowner p>U is excluded if either
   p <= X^(1−ε)/L  or  D'_p=ord_p(A)/gcd(ord_p(A),L) <= X^(2/3−ε)/L.
These are conditional-on-anchor row exclusions, not assumptions. No above-cutoff or common-W closure.

## 1. Anchor and inherited counting

Construct L as in the [logarithmic anchor proof](fixed-plusC-logarithmic-anchor-conditional-mass-screen.md), including fixed bounded multipliers so all desired depths at p|B(1+2C) hold. The Page-possible conductor's largest prime ℓ≫loglog X is removed entirely; all p<=U except p=ℓ or p≡1 modℓ retain exact anchor periods. Their harmonic weight is O(logU/ℓ)=O(1), and fixed primes unaffected eventually. Quantitative Thorner–Zaman plus Page yields anchor count ≫X/(φ(L)logX) as established in that proof; φ(L)/L≪1/logU. For the infinitely many [full Page-gap scales](logarithmic-inverse-anchor-ordinary-rank-height-page-gap.md) one may retain full L. Since r^i≡±1 modL according to parity, exact depth congruences follow.

Both fixed character squareclasses 2s(1+2C) (odd i) and sB (even i), where C=s w² signed-free positive, are nontrivial as in growing menu proof. Head Euler product bounded even with O(1) harmonic omitted weight. For D<= (2X)^(3I0), fixed GS parameter A sufficiently large depending I0 makes exceptional characters O(X^.1), negligible via field injection. Mertens tail through (logQ)^A is bounded because U≈logX. Thus pointwise class-number genus inequality gives D≫r^{2i}4^ω for all i (larger D trivial). Private f inventory independent of i: each p with Q=r^t determines unique r; p>X and p|C^f−1, number with f≤X^(1/2−ε/2) is O(X^(1−ε)/logX), negligible when κ0<ε. Converts to stated f>r^(1/2−ε). M parity count as earlier via injection per i, small M k_non≤r^(2−ε) gives O(X^(1−ε/2) logX) integer pairs k_non,w, also negligible if κ0<ε/2. Finite menu union.

## 2. Odd-index conditional mass

Fix odd i<=I0 and let M be actual nonprivate part. As before M≡B modr, and B|M would imply B|1+2C=2B−3 because fixed B factors preserve inverse anchor; in particular M≠B. Write M=jr+B,j>=1. Set J=exp(c logX log_3X/log_2X) rounded up, where c_*<c<1/2. For M<=XJ, j<=J. Actual d|M gives phase A^{r^i}=C mod d, with gcd(r,D_d)=1 and at most W=exp(O_{I0}(logX/log_2 X))=J^o(1) roots mod D_d. Since r^i≡−1 modL, T=AC=−2C lies in <A^L> mod d, so f_d=ord_d(T)|D'_d=D_d/gcd(D_d,L). Each root phase with anchor combines into at most one class mod L D'_d.

Smooth cutoff y=J^(2+ν), P1=X/(L J²) for fixed ν>0. At p∈[y,P1], p coprime L and j; p|jr+B fixes r modp independent of combined phase, so per p,j count <=W(1+X/(L pD'_p)). Fixed-base reciprocal inventory sum 1/f_p≪sqrt P/logP per dyadic P controls sums, giving O_C(W[J P/logP + (X/L)J P^(−1/2)/logP]), negligible relative X/(L logX) after sum (endpoint J factors dominate W).

For p>P1 dividing small M, h=M/p<=L J³. Exact complement A^((h−B)^i)=C^(j^i) modp (since ph=M≡h mod D_p), nonzero integer after clearing denominators of log magnitude O_{C,I0}(h^i+j^i+1). Triple inventory O_C(L^(i+1) J^(3i+4)/logX), because logp≫logX. Each triple determines r. Relative negligible if κ0<1/(I0+2). Thus all prime factors of small M <=y on surviving bank.

Inject r→M, delete rad M<X^(1−eta) or G=gcd(rad M,phi(rad M))>X^δ as in ELP proof; counts polynomial saving, choose κ0<min(eta/2,δ). Retain R=rad M/G and remove all primes <=U (cost exp(O(U))=X^small) to get R' with gcd(d,D_d)=gcd(d,L)=1 for every d|R'. Choose eta,δ,κ,κ0 small and fixed 2c<alpha<1−eta−δ−O(κ) with κ0<1−alpha. Multiply primes from R' until X^alpha, obtain d<=X^alpha y. Condition d|jr+B gives one class mod d/g0, g0|B. With combined native phase, at most W(1+BX/(L dD'_d)) rows per d,j. Additive J W X^alpha y=X^(alpha+o) negligible. Main via f_d|D'_d and Kim base 2C (ord_{2C}<=2f_d) is
  (X/L) exp[(c−alpha/2+o(1))logX log_3X/log_2X]=o(X/(L logX)).
Hence all small M deleted at negligible relative anchor loss. This proof requires fixed I0 because complement h raises L to the i-th power; growing indices were treated at near-log anchor instead.

## 3. Ordinary owner exclusion for every fixed index

Private Q=r^t automatically has p,D_p>r^{t+1/2−ε0} with ε0 small, as §1; since D'_p>=D_p/L, such contacts exceed both stated thresholds. For Q=1, if p ordinary and p²|N, lifted order pD_p and r coprime to pD_p (p=r impossible for large r since r∤B). Hence r^i square-depth phase is at most R_i(pD_p) unit residue classes, where R_i(n) counts i-th roots of unity in (Z/nZ)^*. It is <=i^(ω(n)+1); since D_p|p−1 and p∤D_p, R_i(pD_p)<=i R_i(D_p). Combining with anchor yields at most that many classes modulo L p D'_p. For p>U, p∤L.

For either parity, T_i=AC=−2C when odd, C/A=−C/2 when even, belongs to <A^L> modp because r^i±1 divisible L, so f_i=ord_p(T_i)|D'_p. Both fixed bases (one rational) have the same elementary order inventory sum 1/f_i≪sqrt P/logP, sum 1/φ(f_i)≪sqrt P loglogP/logP on dyadic p~P: p divides nonzero numerator T_i^f−1 of log magnitude O_C(f), split order sqrt P. They are multiplicatively independent of A and have unit residues at every actual p. 

For p<=X^η with κ0+2η<1, reduced classes modulo L pD'_p admit BT count O(X/(φ(L pD'_p)logX)); nonreduced classes contain no such prime r>X. Divide by anchor, include at most R_i(pD_p)<<_{I0,δ}p^δ roots for any fixed δ>0, giving summable tail
  sum_{p>U} p^δ/[(p−1)φ(f_i)] ≪ sum_{P>=U/2} P^(−1/2+δ) loglogP/logP=o(1)
for δ<1/2. For p>X^η, use integer count R_i(pD_p)(1+X/(L pD'_p)); main terms bounded by same summable tail with p^δ/(p f_i), negligible. For height Y=X^(1−ε)/L, additive count ≤Y^(1+o)/logY relative to anchor ≪X^(−ε+o), because fixed-index kernel bound is subpower in p≤Y.

For reduced-rank H=X^(2/3−ε)/L, choose κ0 so H≥L. As in GREEN anisotropic collision proof, both A^L and T_i lie in cyclic group of order D'_p≤H. Grid side lengths ceil(sqrt(H/L)),ceil(sqrt(HL)) collide, all nonzero exponent vectors give nonzero rational differences A^(La)T_i^b−1; clear denominators, log heights O_C(sqrt(HL)), O(H) vectors. Product log magnitude O_C(sqrt L H^(3/2)), hence #p>X^η of any height O(sqrt L H^(3/2)/logX). For these candidates D_p<=L H<=X^(2/3), so R_i(pD_p)<=iR_i(D_p)=X^o despite arbitrary p. Relative weighted additive count is
  X^o H^(3/2) sqrt L φ(L)/X << X^(−3ε/2+o)/logU=o(1).
This proves joint ordinary exclusion for all fixed i, all branches.

## Scope

A logarithmic anchor is feasible uniformly for fixed finite prime-power index menus, with a polynomial-loss ordinary cutoff, complementing the growing near-log result. Fixed odd i actual nonprivate lower remains c_*<1/2; even i mismatch not asserted. All actual native depths and valuations are preserved where anchor unaffected. Neither this result nor the Page-gap full scales exclude every high ordinary or common-W owner, or prove any fixed shift squarefree infinitely often.
