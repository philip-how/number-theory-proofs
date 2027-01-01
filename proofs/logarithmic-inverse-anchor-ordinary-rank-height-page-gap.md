# Ordinary squareowner exclusion on logarithmic inverse-anchor prime rows

1 January 2027. Extends the peer-GREEN Page-deleted logarithmic inverse-anchor bank (exact6440b) with a direct conditional count of actual ordinary square contacts, both by prime height and by native order reduced modulo the anchor modulus. Fixed odd C>1 and N_r=2^r+C, prime r in [X,2X]. Write A=−2 and T=−2C. No arbitrary large ordinary or common-W exclusion.

Let U=κ log X, κ>0 a sufficiently small fixed constant, and L be the full lcm(1,...,floor U)^2 with fixed exceptional-depth factors, after removing the entire power of the largest prime ℓ of a possible Page exceptional conductor dividing the lcm, as in the preceding proof. Thus L≤X^{κ0}, with κ0 arbitrarily small; all primes ≤U except possibly ℓ divide L, and no prime >U divides L for large X. By the same Thorner–Zaman prime-count input, the anchor class B_X={prime X<r≤2X, r≡−1 mod L} has
 |B_X|≫X/(φ(L) log X).
By Mertens and the full lcm construction (omitting at most one prime), φ(L)/L ≪1/log U.

For each prime contact p|N_r, p>U, define true native D_p=ord_p(A), reduced native D'_p=D_p/gcd(D_p,L), and fixed target order f_p=ord_p(T). The contact implies A^r=C and A^(r+1)=T modp. As r+1 is divisible by L, T∈<A^L> and f_p|D'_p.

**Theorem.** Fix 0<ε<1. Outside o(|B_X|) anchor prime rows, there is no ordinary base-two actual squareowner p>U with either
 p ≤ (X/L)(log U)^(1−ε),                         (height)
 or
 D'_p ≤ (X log U/L²)^(2/3) / (log U)^ε.           (reduced native rank)
The union exclusion is simultaneous with all results of the previous Page-deleted bank, including strongest Kim nonprivate mass, genus-refined kernel and private first-power rank, since those also delete only o(|B_X|). Actual p can be arbitrarily large in the second exclusion. This does not rule out p≤U whose native congruence was affected by Page conductor deletion, nor base-two Wieferich squareowner plateaux.

## 1. Native prime-lift modulus and reciprocal-order inventory

For p>U, p∤L. Suppose p is ordinary for 2, i.e. q_p(2)≠0 modp. Then ord_{p²}(A)=pD_p (A=−2 has same Fermat quotient since p odd). The true square congruence A^r=C modp² fixes r in a single class modulo pD_p if solvable. Combining with the anchor congruence gives one class modulo
 lcm(L,pD_p)= L p D'_p.
Here gcd(p,L)=1, p∤D_p. So in [X,2X] the integer count per p is ≤1+X/(L pD'_p).

For every dyadic P<p≤2P, ignoring all contact restrictions, the fixed base T integer order inventory satisfies
 sum_{P<p≤2P, p∤T} 1/f_p ≪_C sqrt P/log P,
 sum_{P<p≤2P, p∤T} 1/φ(f_p) ≪_C sqrt P loglog(3P)/log P.
Indeed for each f≤sqrt P, p divides the nonzero T^f−1, giving O_C(f/log P) such primes. Sum 1/f (or use 1/φ(f)≪loglog(3f)/f). For f>sqrt P the same estimates follow from π(2P)≪P/log P and f≤2P. Here no prime p dividing 2C can be an actual contact; p|C,p|2^r+C would imply p=2 impossible. Also f_p|D'_p implies φ(f_p)|φ(D'_p), so the inventory majorizes reciprocal reduced-order weights on actual contacts.

## 2. Small prime portion via Brun–Titchmarsh

Fix η>0 with κ0+2η<1, and consider U<p≤X^η. Then native lift modulus L pD'_p ≤ L p²≤X^{κ0+2η}. If its phase is nonreduced, any prime r in it must divide this modulus, impossible for r>X. Otherwise Brun–Titchmarsh on the interval of length X gives at most
 O(X/[φ(L pD'_p) log X])
prime rows per actual p. The implied constant depends only on κ0+2η<1. Divide by |B_X|≫X/[φ(L)log X]. Since φ(ab)≥φ(a)φ(b) and p∤D'_p, the relative total is bounded by a constant times
 sum_{p>U, p∤T} 1/[(p−1)φ(f_p)]
 ≪ sum_{P dyadic≥U/2} P^(−1/2) loglog(3P)/log P = o(1).
This excludes all ordinary actual square contacts in this lower portion of the anchor bank, with no finite-head subtraction.

## 3. Large prime portion: summable main, height additive term

For p>X^η use the integer count 1+X/(L pD'_p). Its main terms over all candidate p (no upper height/rank bound) sum to at most
 (X/L) sum_{p>X^η,p∤T} 1/(p f_p) ≪_C (X/L) X^(−η/2)/log X
by the same dyadic inventory. Relative to |B_X| this is o(1).

Now for the height cutoff Y=(X/L)(log U)^(1−ε), there are at most O(Y/log Y) additive terms. Since logY≫logX, their relative ratio is
 O(Y φ(L)/X) ≪ (log U)^(−ε)=o(1).
This proves the stated height exclusion for every p>U. The actual rank of p can be arbitrary.

## 4. Large prime portion: reduced-rank collision additive term

Let H=(X log U/L²)^(2/3)/(log U)^ε. Since κ0<1/2, H→∞. Every possible p>X^η with D'_p≤H and some actual anchor contact has T∈<A^L> modulo p, and that group has order D'_p≤H. Let m=ceil(sqrt H). Among (m+1)^2>H monomials (A^L)^i T^j, 0≤i,j≤m, two coincide mod p. Hence p divides a difference A^(L a) T^b−1 for a nonzero integer vector (a,b), |a|,|b|≤m, after clearing negative exponents. The resulting integer is nonzero: A^L and T are multiplicatively independent because A has only prime 2 and T also has an odd prime dividing C. Its logarithmic absolute height is O_C(Lm) (allowing the trivial height of ±1). The product over O(m²) nonzero vectors therefore has log absolute value O_C(Lm³)=O_C(L H^(3/2)), and contains every such prime p. Their number for p>X^η is
 O_C,η(L H^(3/2)/log X).
The additive term relative to the actual anchor bank is thus
 O(L H^(3/2) φ(L)/X) ≪ L² H^(3/2)/(X log U) = O((log U)^(−3ε/2)) = o(1).
The summable main term was already bounded in §3. This proves the stated rank exclusion without any prime-height restriction.

## Scope
The genuine native-rank cutoff is expressed as D'_p (the order of A^L), not D_p. It may exclude high true rank D_p whenever the anchor captures a large divisor of that rank. For a private first-power row Q=r, r>L and r|D'_p, so the earlier stronger private-rank inventory remains the main restriction there. This theorem addresses ordinary owners of all branches and simultaneously preserves all prior anchor properties. It leaves ordinary squareowners above both stated thresholds, all unknown common-W plateaux, and potentially affected small primes p≤U. No fixed-shift squarefree-infinitude claim.


## Part II: Anisotropic native collision inventory

1 January 2027. Companion to Part I logarithmic inverse-anchor actual ordinary squareowner exclusion. The prime-height part is unchanged. In reduced-order counting, optimize rectangle for the differing fixed/large base heights, and optionally stratify by exact gcd of true rank with the anchor modulus.

Notation as in Part I: anchor L≤X^κ0, U=κ log X or fixed log-power, r prime in [X,2X] with r≡−1 mod L and prime count ≫X/(φ(L)log X), φ(L)/L≪1/log U. A=−2,T=−2C, C>1 fixed odd. For actual p>U, D=ord_p(A), g=gcd(D,L), D'=D/g=ord_p(A^L), f=ord_p(T)|D'. Ordinary means q_p(2)≠0. The native square congruence has conditional modulus L p D'. The main-term summation and BT part of Part I show all p≤X^η, p>U and all integer-count main terms for p>X^η cost o(anchor), without reduced-rank restriction.

**Theorem.** For any fixed ε>0, all ordinary actual square owners p>U with
 D' ≤ X^(2/3)(log U)^(2/3−ε)/L
are excluded outside o(anchor) rows, provided κ0<1/3 (in fact H≥L suffices below). This improves the previous rank threshold by L^(1/3). In a true rank stratum gcd(D,L)=L, the same exclusion is D≤X^(2/3)(log U)^(2/3−ε), despite the sparse progression.

Proof. Put H=X^(2/3)(log U)^(2/3−ε)/L. Then H≫L for κ0<1/3. At every candidate p>X^η with D'≤H, both A^L and T lie in a group of order D'≤H. Choose integer m=ceil(sqrt(H/L)), n=ceil(sqrt(HL)); then (m+1)(n+1)>H, so two monomials (A^L)^i T^j, 0≤i≤m,0≤j≤n, coincide modulo p. A nonzero vector (a,b) with |a|≤m, |b|≤n gives p dividing A^(La)T^b−1 after clearing negative exponents. The integer difference never vanishes, by multiplicative independence (T contains odd C-prime). Its log absolute height is O_C(Lm+n)=O_C(sqrt(HL)); the number of vectors is O(mn)=O(H). Thus product log collision bound O_C(H^(3/2) sqrt L), giving at most O(H^(3/2) sqrt L/log X) distinct p>X^η. Relative to the anchor prime count, the additive terms total
 O(H^(3/2) sqrt L φ(L)/X) ≪ H^(3/2)L^(3/2)/(X log U)
 = O((log U)^(−3ε/2))=o(1).
No upper bound on p. The remaining main term and lower-p screen are unchanged, proving theorem.

**Optional exact-gcd stratification.** For g|L, T∈<A^L>=<A^g>, and ord_p(A^g)=D'=D/g. For H_g≥g the same anisotropic collision using A^g has log product O_C(H_g^(3/2) sqrt g). Thus for any menu of thresholds H_g with every relevant H_g≥g and
 sum_{g|L} H_g^(3/2) sqrt g = o(X log U/L),
the corresponding reduced-rank strata are simultaneously excluded. For example put
 H_g = [X log U/(L τ(L))]^(2/3) g^(−1/3)/(log U)^ε,
where τ(L) is the number of divisors. Here τ(L)=X^o(1) by the elementary maximal divisor bound; uniformly H_g≥g for κ0<1/3 and large X. The summed bound is X log U/L times (log U)^(−3ε/2). In each stratum the true native rank screen is
 D≤g H_g = [X log U/(L τ(L))]^(2/3) g^(2/3)/(log U)^ε.
The uniform theorem is stronger in largest-g strata (no τ loss), while this menu can improve many small-g strata. One may intersect both exclusion banks.

The fixed shifted sequence remains open, and ordinary owners above both height/reduced-rank screens and common-W plateaux remain possible. All results concern genuine actual prime contacts and true lifted square periods, not moving candidate shifts.


## Part III: Page gap and full logarithmic anchor on unbounded scales

1 January 2027. Elementary refinement of the [Page-deleted logarithmic inverse-anchor](fixed-plusC-logarithmic-anchor-conditional-mass-screen.md) and Part I's conditional ordinary-owner screen. It restores every small prime congruence, including all exact native depths, on arbitrarily large scales without any assumption on existence or absence of Siegel zeros.

Use Landau–Page uniqueness: there is absolute c0>0 such that for any Q sufficiently large, there is at most one exceptional real zero β>1−c0/log Q among primitive Dirichlet L-functions of conductor q≤Q; if present it is simple and comes from a real character. Define a tighter exceptional window by replacing c0 by c0/2.

**Lemma.** Arbitrarily large real Q have no primitive real zero of conductor ≤Q in the tighter exceptional window.

If the set of characters/zeros that ever occur in the tighter window as Q varies is finite, take Q greater than all their terminal scales exp(c0/[2(1−β)]). No tighter exceptional zero remains. If infinitely many occur, their conductors q→∞ along a subsequence, with β→1 (because each qualifies at Q≥q); put
 Q*=exp(3c0/[4(1−β)]).
Then Q*>q because qualification in the tighter window at some Q≥q gives (1−β)log q<c0/2. At Q* the selected zero qualifies in the original Page window since (1−β)log Q*=3c0/4<c0, but not in the tighter c0/2 window. By Page uniqueness no other zero of conductor ≤Q* qualifies in the tighter window either. Since β→1, these Q* are arbitrarily large. This proves the lemma under either alternative. Real Q may be replaced by nearby integer scales without altering strict margins if desired.

**Application.** Fix small κ0>0 and choose the unbounded scales X=Q*^(1/κ0) from the lemma. For U=κ log X, κ sufficiently small depending on fixed κ0, take the full growing inverse-anchor modulus
 L=lcm(1,...,floor U)^2 × fixed bounded extra depth multiplier
as in the linked logarithmic anchor proof. Then L≤X^κ0=Q*, and NO prime-power factor is removed. Every primitive real conductor dividing L is ≤Q*, so every potentially exceptional zero in the Thorner–Zaman convention has 1−β≥c0/(2logQ*), or is absent. In their Theorem1.1 with x=2X,h=X, equation1.7 gives λ≫1, uniformly. Choose κ0 small so relative error ≤1/2 and λh/φ(L)≫X^{1−κ0} meets their threshold; hence at least const X/(φ(L)log X) prime r∈[X,2X], r≡−1 mod L.

All subsequent arguments of the linked logarithmic anchor proof hold unchanged without Page deletion: every small-prime depth through U matches v_p(2C+1) exactly, fixed nonprincipal Euler product bounded, GS genus gain, true private first-power rank and strongest Kim mass c_*<1/2 retained, as well as the parity tradeoff. Since Part I also holds for the full L, ordinary square contacts p>U with p≤(X/L)(log U)^(1−ε) or D'_p≤(X log U/L²)^(2/3)/(log U)^ε are excluded on relative-density-one anchor rows. For C=3, all p≤U are squarefree (2N≡7 modp²) so the height threshold clears ALL ordinary base-two square owners up to that polynomial bound, plus all small-prime common-W owners through U. Arbitrary higher common-W and ordinary owners remain.

This yields the full logarithmic anchor at infinitely many scales, not a claim of uniform good scales for all X. The all-X Page-deleted version remains applicable when needed; its only local loss is the omitted prime and primes whose orders have that prime factor. No new assumption on exceptional zeros is introduced.

