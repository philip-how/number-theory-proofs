# Distinct prime banks compress actual factorial witnesses to squarefree residues of height p^(3e+o(1))
1 January 2027. A new positive-product residue theorem refining §5 of the [earlier residue-compression theorem](factorial-actual-owner-small-residue.md), whose earlier bound was p^(4e+o(1)) in a subcritical prime height range. The newly proved reduction is direct for actual singleton witnesses (no owner pairing), not a contradiction to their existence. A companion fixed-critical-height result is proven below. The only analytic input is the classical multiplicative large sieve for primitive Dirichlet characters.

## 1. General support-completion lemma

Let p be an odd prime and e>=1. Write G=(Z/p^e Z)^*, N=phi(p^e). For a probability measure mu on G use Fourier transform muhat(chi)=sum_r mu(r)chi(r). Suppose
    sum_{chi nonprincipal} |muhat(chi)|^2 <= delta.
By finite Parseval, sum_r |mu(r)-1/N|^2 <= delta/N. If a residue r is missing from the support, it contributes 1/N^2. Therefore at most N delta residues are missing. Any set B of strictly more than N delta distinct unit residues can complete the support multiplicatively: for every target r, the residues r/b, b in B are distinct, so one is not missing.

We will build mu as the product distribution of independent uniformly chosen primes, one from each of s disjoint prime slots. All representative products are squarefree, because the slots are disjoint. A second, disjoint multiplier bank will consist of products B of distinct primes each below X, with B<=U^e<p^e for p in a dyadic height band (U,2U]; these B are distinct positive integers and are therefore distinct modulo p^e. Combining disjoint banks preserves squarefreeness. Every residue, including -c for a true owner, has a representative AB. This saves a factor p^e over completing the support by a second large-sieve bank of height p^(2e).

## 2. Subcritical growing depth and height: all donor primes still X^o(1)

Fix a small positive epsilon<1/12. Let B>=1 be the possible prime height exponent, e>=1 an integer, D=Be=o(L/ell), L=log X, ell=loglog X; B,e may grow. Test candidate primes X<p<=(2X)^B. Split this region into dyadic intervals (U,2U], starting at U=X and extending a full last dyad. There are O(BL)=X^o(1) intervals and U may vary with X. Put Q=(2U)^e. Uniformly, log Q<=D L+O(D+e)=D L+O(D).

Choose a sufficiently large fixed constant C depending on epsilon, and put y=(log X)^(C D). Then log y=C D ell=o(L), and y>>L^C. For each U set s=ceil(2log Q/log(2y)). Partition the primes in (y,2y] into s disjoint consecutive equal-cardinality slots (sizes differ by at most one). By PNT there are asymptotically y/log y primes total, s=O(L/ell), and s tends to infinity uniformly because log Q>=L while log y=o(L). Each slot size L_i is asymptotic to the total prime count divided by s, in particular L_i>>y/(s log y). Use exactly one prime per slot with uniform independent choice. The resulting measure mu on G is the pushforward of the same normalized integer product distribution for every p in the dyad. Its Fourier transform at any Dirichlet character equals product_i (sum_{q in slot_i} chi(q)/L_i). Since donor primes q<X<p for large X, every product is a unit.

Set M=ceil((2y)^s)>=Q^2. Write this product of sums as sum_{u<=M} b_u chi(u); unique factorization through disjoint slots gives b_u in {0,1/(product_i L_i)}, and sum |b_u|^2=1/(product_i L_i). (The number of possible distinct products is exactly product L_i.) Thus the multiplicative large sieve
    sum_{d<=Q} [d/phi(d)] sum_{chi mod d}^* |sum b_u chi(u)|^2
       <= (M+Q^2) sum |b_u|^2
gives the unweighted primitive-character squared sum at most
    4 product_i (2y/L_i) << (C0 s log y)^s
for an absolute C0. The logarithm of this bound is
    <= s (log s + loglog y + O(1)) <= (4/C+o(1)) L,
since s<=(2/C+o(1)) L/ell, and log s,loglog y<=ell+o(ell) uniformly. Choose C so that this is <=epsilon L for large X.

Every nonprincipal character modulo p^e is induced by one primitive character of conductor p^h, 1<=h<=e; values on all donor primes are unchanged. The map from pairs (p,nonprincipal chi mod p^e), for p in this dyad, to primitive antecedents is injective, since the conductor determines p and induction to p^e from that antecedent is unique. Thus the sum over p in the dyad of sum_nonprincipal |muhat_p(chi)|^2 is <=X^epsilon. By Markov, outside at most X^(2epsilon) primes in that dyad, the squared sum is <=X^-epsilon. Across the O(BL)=X^o(1) dyads, the exceptional set has size X^(2epsilon+o(1)). The support lemma shows mu covers all but at most N X^-epsilon residues at every retained p.

Now choose a second sufficiently large fixed constant C2>2C, and y2=(log X)^(C2 D). Set t=ceil(e log U / log(2y2)), and choose Y by log(2Y)=e log U/t. Then (2Y)^t=U^e exactly. Uniformly t tends to infinity, since e log U>=L and log y2=o(L); the ceiling gives log Y=(1+o(1))log y2, and t<=(1/C2+o(1))L/ell. In particular Y>2y for large X and 2Y<X. Partition primes in (Y,2Y] into t disjoint consecutive slots of nearly equal cardinality. By PNT each size is >>Y/(t logY). Let B range over one prime per slot. These products are distinct squarefree integers at most U^e<p^e and coprime to p. Their count is at least
    (c0 Y/(t logY))^t
      = U^e (C3 t logY)^(-t)
      >= p^e exp(-(2/C2+o(1))L),
where the bounded dyad factor p^e/U^e<=2^e costs O(e)=o(L) in the logarithm. Here log t+loglogY<=2ell+o(ell). Choose C2 still larger to make 2/C2<epsilon/2, so for all large X the distinct residue count is >N X^-epsilon. The support-completion lemma gives an AB representation for every unit residue. The A and B prime banks are disjoint and all their primes below X.

The size bound is
    A B <= (2y)^s U^e <= Q^2 (2y) U^e <= p^(3e+o(1)),
because log(2y)=o(L)<=o(log p) and 2log Q=2e log(2U)=2e log p+O(e) with e=o(L). The last o(1) in the exponent of p is uniform even for growing e,B. Every prime factor of AB lies in one of the two explicit bands (y,2y], (Y,2Y], both of scale (log X)^(O(D)). For fixed B,e this is genuinely polylogarithmic support; for growing D in the stated range all donor primes are X^o(1).

Hence for every retained candidate p and every physical row n∈[X,2X] with n<p, there is a squarefree divisor A_total|X!|n! with A_total<=p^(3e+o(1)) and A_total≡n! mod p^e. At an actual depth-e owner of n!+c this gives p^e|A_total+c and n!/A_total≡1 mod p^e. This strengthens the previous p^(4e+o(1)) positive-product compression on its entire subcritical range. For square owners e=2 this is p^(6+o(1)) rather than p^(8+o(1)).

To transfer to actual rows, every fixed p>X owns at most O(X^(2/3)) rows at ordinary depth for fixed c≠0: between consecutive contacts gap h, monic P_h−1 vanishes modp at the start, giving at most h distinct starts for that h, and total span O(X). Sum h<=X^(1/3) and count larger gaps by length. Thus the exceptional set causes O(X^(2/3+2epsilon+o(1)))=o(X) affected actual rows (indeed a fixed power saving). This is an actual singleton result with no assumed second owner at retained rows.

## 3. Fixed critical superpolynomial height: p^(3e) and p^(4e) regimes

Fix e>=1, constants 0<beta1<beta2<1 and lambda>0, with
    3 e lambda (2/beta1+1/beta2)<1.
Set P=exp(lambda L^2/ell). Test primes X<p<=P whose log p/L tends uniformly to infinity, e.g. p>=exp(L^(3/2)); lower heights can use §2 wherever its subcritical condition applies. Again split into dyadic height bands (U,2U] covering this range, number O(log P)=X^o(1), with log U/L→∞ uniformly by the lower cutoff. Put Q=(2U)^e. Start prime donor bands at Y0=X^beta1 and take s=ceil(2log Q/(beta1 L)) consecutive disjoint dyadic bands [2^iY0,2^(i+1)Y0), i=0,...,s-1, each one slot. Then s=O(L/ell), and all q in these bands have log q=beta1 L+o(L), hence are below X. Let L_i be their prime counts. The main product length M=ceil(product_i 2^(i+1)Y0) obeys
    log M=s beta1 L+O(s^2) >=2log Q,
    log M=2log Q+O(L+s^2)=2log Q+o(log p).
For the last assertion uniformly: L=o(log p) by lower cutoff; s=O(log p/L), so s^2/log p=O(log p/L^2)=O(1/ell). Every A is a squarefree product, and A<=M=p^(2e+o(1)).

The same unique-factorization coefficient calculation and multiplicative large sieve as §2 show full primitive-character squared sum <=4 product_i(2^(i+1)Y0/L_i). Its logarithm is <=s(ell+O(1)) <=(2e lambda/beta1+o(1)) L. Choose epsilon>0 with
    e lambda/beta2<epsilon<1/3−2e lambda/beta1 ,
possible by the displayed hypothesis. Markov and union over dyads give at most X^(2e lambda/beta1+epsilon+o(1)) exceptional primes with nonprincipal squared sum >X^-epsilon. At retained p the support misses <=phi(p^e)X^-epsilon residues.

Choose multiplier t=ceil(e log U/(beta2 L)), and define Y so that product of upper endpoints of t consecutive dyadic bands [2^iY,2^(i+1)Y), i=0,...,t-1, is exactly U^e:
    log Y = (e log U - (t(t+1)/2)log 2)/t.
Then log Y=beta2 L+o(L) uniformly (t→∞, t=O(L/ell)), so these bands all lie below X and are disjoint from main bands near X^beta1. Multipliers B are squarefree products of one prime per band, distinct integers <=U^e<p^e. The PNT gives their cardinality as
    product L_i' = U^e exp(-t(ell+O(1)))
         >= p^e X^(-e lambda/beta2+o(1)),
where Q and p have bounded dyad ratio with e fixed, and every prime count L_i' is asymptotic to its band's lower endpoint divided by its logarithm. Thus there are more than phi(p^e) X^-epsilon distinct multiplier residues. Support completion gives every unit class a squarefree positive AB representation of height <=p^(3e+o(1)), with primes in two disjoint bands of log sizes beta1 L+o(L) and beta2 L+o(L). As before all products divide X!. The exceptional prime exponent is strictly below 1/3, so actual ordinary multiplicity O(X^(2/3)) gives density-one actual-row transfer at any fixed shift, for square owners too.

For every lambda<1/(9e), one can select beta1<beta2 arbitrarily close to 1 to meet the displayed condition. In particular e=2 permits lambda<1/18 and squarefree residual A_total<=p^(6+o(1)) at critical heights p<=exp(lambda log^2 n/loglog n) (take a strict margin between desired constant and the proof parameter). This is a fixed-positive-coefficient critical-height result, beyond the earlier little-o hypothesis.

A broader critical range gives the old exponent 4e but now for fixed positive height coefficient lambda<1/(6e). Choose beta1<1 with 2e lambda/beta1<1/3. Instead of the multiplier bank above, use two disjoint adjacent banks of s consecutive prime dyadic bands each starting at X^beta1 or 2^s X^beta1. Same log M=2log Q+O(L+s²) each, and each full squared sum bound X^(2e lambda/beta1+o). Discard prime exceptions where either nonprincipal squared sum>X^-epsilon, with epsilon<1/3−2e lambda/beta1. For retained p, by Cauchy the sum over nonprincipal chars of |muhat_1(chi)muhat_2(chi)| is <=X^-epsilon, so the convolution of the two probability measures gives each residue probability (1+O(X^-epsilon))/phi(p^e)>0 by character orthogonality. Products squarefree by disjoint slots and height <=p^(4e+o(1)), all q near X^beta1. This gives actual-row transfer through every strict lambda<1/(6e), e=2 <1/12, with squarefree residual p^(8+o(1)). The same upper height range has the independent carry-profile restrictions in [critical-height digit normality](factorial-critical-height-distinct-band-digit-normality.md).

Both regimes compress genuine owner congruences but do not show the residual A_total+c is too small to have the p^e divisor. The positive product height remains above p^e; no squarefree infinitude or unrestricted owner exclusion is claimed.

## 4. Same-bank support refinements (11:13 continuation)

The p^(3e) conclusions can be sharpened to all donors lying in a single tuned dyadic prime interval throughout the subcritical range, or a single contiguous X^(beta+o(1)) prime corridor in the critical range. The main/multiplier slots remain disjoint; these refinements do not change either height exponent or critical threshold.

Subcritical: retain parameters of §2 but choose just one large constant C, y=(logX)^(CD). In a p-height dyad (U,2U], set t=ceil(e log U/log(2y)) and tune log(2Y)=e log U/t, so (2Y)^t=U^e. Then t→∞, t≤(1/C+o(1)) L/ell, and log Y=(1+o(1))log y uniformly. Set s=ceil(2log Q/log(2Y)) with Q=(2U)^e. Explicitly 2logQ/log(2Y)=2t+2t log2/log U=2t+o(1), the correction strictly positive and below 1 for large X, so s=2t+1. Take all primes in the SINGLE interval (Y,2Y], and partition the sorted list into s+t=3t+1 disjoint slots of nearly equal cardinality. Use first s slots for the large-sieve probability measure and last t for the multipliers. Each slot size is >>Y/((s+t)logY), since Y≫L^{C/2} and s+t=O(L/ell). Main M=ceil((2Y)^s)>=Q² by s definition, and M<=2U^(2e)(2Y), since s=2t+1 (ceiling factor harmless). Main full squared sum is at most (C0(s+t)logY)^s<=X^(4/C+o(1)), by the same unique products/large sieve calculation. Multiplier count is at least U^e(C1(s+t)logY)^(-t)>=p^e X^(-2/C+o(1)); here e=o(L) absorbs dyad ratio 2^e. Choose C large enough that 4/C<epsilon and 2/C<epsilon/2. Then same Markov exceptional count X^(2epsilon+o), Parseval missing fraction X^-epsilon, and multiplier count exceeds missing. All representatives squarefree, size <=p^(3e+o(1)), now with every donor prime in one fixed-factor interval (Y,2Y] for the chosen dyad. It has Y=(logX)^((C+o(1))D) and is contained below X for the whole subcritical parameter range. This fully preserves the narrow-bank quality of the old 4e exponent theorem, while improving to 3e.

Critical: fix beta in (0,1), e fixed, lambda<beta/(9e). As in §3 test log p/L→∞ uniformly and log p<=lambda L²/ell. In each (U,2U], choose t=ceil(e log U/(beta L)), tune
    log Y = (e log U - [t(t+1)/2] log2)/t.
Use first t contiguous dyadic q-bands [2^iY,2^(i+1)Y), i=0,...,t-1, as multiplier slots; their upper endpoint product is exactly U^e. Use next 2t contiguous bands i=t,...,3t-1 as main slots. The main upper endpoint product has log exactly
    2t log Y + sum_{i=t}^{3t-1}(i+1)log2
      = 2e log U + 3t² log2 >=2log Q
for sufficiently large X since t→∞ and e fixed. Its height is p^(2e+o(1)), since t²=o(log p). Every band has log lower endpoint beta L+o(L) uniformly, all lie below X. The main normalized product LS full squared sum is bounded by X^(2e lambda/beta+o(1)), as there are 2t bands and each log cardinality penalty ell+O(1). The multiplier count is >=p^e X^(-e lambda/beta+o(1)), as there are t bands. Choose epsilon with e lambda/beta<epsilon<1/3−2e lambda/beta. The same support-completion and actual-row transfer apply. All donor primes now occupy the single corridor [Y,2^(3t)Y) with Y=X^(beta+o(1)) and 2^(3t)=X^o(1), rather than separate power-scale corridors in §3. No new external theorem is used. The previous critical 4e result and strict threshold remain as stated.


## 5. A polynomial saving in the positive residual (11:15 continuation)

The multiplier need not fill the full integer scale p^e; it only needs strictly more distinct residues than the missing fraction. This buys a polynomial saving in X, not a new prime-height regime.

In the entire subcritical setting of §2/§4, choose any fixed 0<=w<1/3. In the same-band construction of §4 replace multiplier ceiling U^e by T=U^e X^(-w). Since e>=1 and U>=X, log T>= (1-w)L→∞ and log(2y)=o(L). Define t=ceil(log T/log(2y)) and tune log(2Y)=log T/t. Again t→∞ uniformly, t<= (1/C+o(1))L/ell, log Y=(1+o(1))log y. For the main bank take s=ceil(2log Q/log(2Y)), so s<= (2/C+o(1))L/ell (the bound uses log Y~log y, not s=2t+1 which no longer holds). Split the same primes (Y,2Y] into s+t disjoint slots. Main M<=Q²(2Y)+1, LS bound <=X^(4/C+o(1)); multiplier count >=T(C0(s+t)logY)^(-t)>=p^e X^(-w-2/C+o(1)). Choose a fixed v with w<v<1/3 and C large enough that w+2/C<v and v+4/C<1/3. Markov now discards at most X^(v+4/C+o(1)) primes across all dyads, retaining main squared Fourier sum <=X^-v. By the ordinary contact bound this causes only o(X) affected actual rows. The multiplier count exceeds phi(p^e) X^-v, proving support completion exactly as before. Positive residual size now satisfies
    A_total <= (Q²(2Y)+1) U^e X^-w <= p^(3e) X^(-w+o(1)).
Here log(2Y)=o(L) and e=o(L) absorb all ceiling/dyad costs. Thus for every fixed B and e the original polynomial-height p<=(2X)^B residual bound can be written <=p^(3e-w/B+o(1)), for any w<1/3. All donors remain in the single tuned dyadic band at polylogarithmic scale.

A corresponding critical refinement for fixed e and constants beta1<beta2 as in §3 is available whenever
    0<=w<1/3−e lambda (2/beta1+1/beta2).
Set Q=(2U)^e, s=ceil(2log Q/(beta1 L)), and tune the starting endpoint of the s main dyadic bands by
    log Y_A = [2log Q−s(s+1)log2/2]/s,
so their upper endpoint product is exactly Q². This is harmless since log Y_A=beta1 L+o(L) uniformly by the superpolynomial lower cutoff and s=O(L/ell). Main M=ceil(Q²), LS squared sum <=X^(2e lambda/beta1+o(1)) unchanged. For the t multiplier dyadic bands set t=ceil(log T/(beta2 L)), T=U^e X^-w, and tune log Y_B=[log T−t(t+1)log2/2]/t, giving upper endpoint product exactly T. Again log Y_B=beta2 L+o(L), so disjoint from main and below X. The multiplier count is >=p^e X^(-w−e lambda/beta2+o(1)). Choose v strictly between w+e lambda/beta2 and 1/3−2e lambda/beta1. Markov at missing fraction X^-v and actual-row transfer remain valid; multipliers more numerous than missing residues. The resulting positive A_total has size <=p^(3e) X^(-w+o(1)). Fixing beta1<beta2 before taking limits suffices for any w strictly less than 1/3−3e lambda. This version uses two distinct power-scale corridors rather than §4's single contiguous critical corridor, in order to tune main height without losing a polynomial factor from a rounded number of bands. It leaves the critical coefficient and no-closure scope unchanged.

For completeness, the main near-full support by itself gives an elementary signed-rational version, distinct from the positive product statement. Since support size exceeds N/2 outside the same exceptions, for any r∈G there are main products A,B with A/B=r modp^e, both height <=M≈p^(2e+o(1)); cancel their gcd to make squarefree numerator and denominator coprime. For r=−c at an actual owner this gives p^e|(A+c B). This is nonzero for c≠−1 because every donor prime exceeds |c| and A,B are now coprime. At r=1 a distinct pair A≠B exists anyway: a main bank has K≫p^e distinct products, indeed K≥M X^(-a+o(1)) with a=4/C subcritical or 2e lambda/beta critical. Pigeonhole in N residue classes and order the products in a most-populous class; a closest consecutive pair has difference 0<|A−B|<<M N/K<=p^e X^(a+o(1)). Cancellation of gcd (a p-unit) preserves p^e divisibility and decreases the difference. This signed version is an owner-free representation of any unit target, not a diagnostic of genuine factorial ownership. The positive divisor compression is the primary theorem since it preserves the exact n!=neutral·A_total factorization.
