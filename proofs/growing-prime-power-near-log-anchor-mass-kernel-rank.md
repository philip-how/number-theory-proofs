# Growing prime-power bank: nearly logarithmic anchor, actual nonprivate mass, parity kernel and native rank

1 January 2027. Combines the independently checked growing prime-power nonprivate mass theorem with a stronger inverse/forward character anchor. Fixed odd C>1, A=−2, B=2+C. Write N_{r,i}=2^{r^i}+C=D_{r,i}y² (D parity kernel), prime r, and M_{r,i} full nonprivate product (Q_p=ord of A in F_p^*/<C>=1), with M=k_non w² and D=k_non k_priv. Fix c_*<1/2. There exist fixed small κ,κ'>0 and fixed K>0 such that, writing
  L_X=log X, beta=log_3 X/log_2 X, U=κ' L_X beta, I=floor(κ/beta),
on at least X exp(−O_C(U))/log X actual prime r∈[X,2X], simultaneously for every 1<=i<=I:
- exact native valuation v_p(N_{r,i}) for every odd p<=U equals v_p(1+2C) for odd i, and v_p(B) for even i;
- D_{r,i} >>_C r^{2i} 4^{ω(D_{r,i})}/i²;
- M_{r,i}=B or M_{r,i}>r exp(c_* log r log_3 r/log_2 r), and the first alternative is impossible for odd i;
- every private actual first-power contact p has Q_p=r^t with 1<=t<=i, and D_p=ord_p(A)=r^t f_p, f_p=ord_p(C)>sqrt X exp(−K U). In particular p and D_p both exceed r^t sqrt X exp(−K U);
- whenever M_{r,i}≠B, M_{r,i} k_non >r² exp(−K U).
For C=3 both 1+2C=7 and B=5 are squarefree, so there are no actual squareowners p<=U in the entire growing menu. All statements unconditional; no assertion of generic isolated p² rarity.

## 1. Full anchor and prime count

Take L0=lcm(1,...,floor U)^2 times fixed bounded extra prime powers if needed, so for every odd p<=U it contains ord_{p^{h_p}}(2), where h_p=max(2,1+v_p(B),1+v_p(1+2C)). This is possible because ord_{p^h}(2)|p^{h−1}(p−1), and h>2 occurs only at fixed primes. Then log L0=O_C(U)=o(log X). Choose the reduced AP r≡−1 modL0. For such prime r, r^i≡−1 modL0 if i odd, and +1 if even. Thus at each odd p<=U, if i odd, 2N≡1+2C modp^{h_p}; if i even N≡B modp^{h_p}. This gives exact valuation equality, all i. No Page deletion required.

Use the primary quantitative prime-in-progression theorem of Thorner–Zaman, arXiv:2108.10878, Theorem 1.1 and (1.7). For x=2X,h=X, q=L0=X^o(1), the effective exceptional lower gap (1.2) gives λ≫q^{−1/2} (even when a near-real zero exists), so λh/phi(q)≥X^{1−o(1)} meets threshold; relative error=o(1) since logq=o(logX). Thus #anchor primes≫X exp(−C0 U)/log X with fixed C0, effectively if all fixed data explicit. This estimate holds at all large X.

## 2. Growing menu mass

The exact growing-index weighted Kim theorem ([proof](prime-power-row-nonprivate-mass-weighted-kim.md)) proves the M dichotomy simultaneously for i<=κ/beta outside O(X exp(−b L_X beta)) prime rows for some b>0. This quantitative rate follows directly from its smoothness screens and weighted main exponent c−alpha/2<0, with all remaining counts polynomial-saving and union I subpoly. Select κ small enough for that theorem and κ' so small that C0κ'<b/2. Then the absolute exceptions are o(anchor). For odd i the anchor gives 2N≡1+2C modB once U covers B primes and depths. M=B would imply B|1+2C=2B−3, impossible. The even-index dichotomy is retained without pretending mismatch.

## 3. Uniform L-values up to a linear menu-index factor

Let C=s w² with s positive odd squarefree. For each row K_{r,i}=Q(sqrt(s D_{r,i})) is the quadratic field of the published pointwise kernel theorem (proofs/shifted-powers-pointwise-square-kernel.md). That theorem gives
  r^i 2^{ω(D_{r,i})} <<_C sqrt(D_{r,i}) L(1,χ_{K_{r,i}}),
and injectivity of the fields for sufficiently large distinct exponents (all r^i here distinct across prime r and index i). Its discriminant is sD, with sD≡1 mod8. For odd p<=U outside the fixed primes dividing 2C B(1+2C), the character satisfies
  χ_{K_{r,i}}(p)=(s N_{r,i}/p)
    = (2s(1+2C)/p) for odd i,
    = (s B/p) for even i.
The first fixed squareclass is nontrivial since its 2-adic valuation is exactly1. The second is also nontrivial: if s>1 then any odd p|s has v_p(sB)=1 as p∤B; if s=1, C=w² and B=w²+2 strictly between w² and (w+1)². Thus both fixed primitive quadratic characters are nonprincipal, and by PNT in fixed progressions their Euler products through U are bounded above uniformly; the fixed exceptional primes and p=2 cost a bounded factor. This bounds the head for every row of the growing menu.

For each i<=I, only D<= (2X)^(3i) needs testing. Put Q_i=s(2X)^(3i), A_i=100i, so 1<=A_i<=log_2 Q_i for all large X uniformly (I<=κ log_2X/log_3X). Granville–Soundararajan, arXiv:math/0206031, Prop.2.2 states
  L(1,χ)=(1+O(1/loglog Q_i)) ∏_{p<=(log Q_i)^{A_i}} (1−χ(p)/p)^−1
except at most Q_i^{2/A_i+5 log_3 Q_i/log_2 Q_i} primitive characters of conductor <=Q_i. The log of this exceptional bound is <=(.06+15κ+o(1)) L_X uniformly. Choose κ<1/200 so this is <.2 L_X. Injectivity (already per fixed i suffices), and union I, delete only X^.2 I=o(anchor) rows. The head bound and Mertens tail give
  L(1,χ_{K_{r,i}}) <<_C log((log Q_i)^{A_i})/log U = O_C(i),
uniformly in i since log_2 Q_i=(1+o(1))log_2X and log U=(1+o(1))log_2 X. Therefore D>>_C r^{2i}4^{ω(D)}/i². For D>(2X)^(3i) this inequality is automatic: 4^{ω(D)}<=D^{o(1)} uniformly as D→∞, and r<=2X. The linear-i L-value loss is explicit, not a uniform constant across growing i; for each fixed i it is a constant. No GRH.

## 4. Simultaneous private rank and parity tradeoff

For every private p, Q_p=r^t divides r^i, t>=1. Then D_p=ord_p(A)=r^t ord_p(C) since A^{r^i}=C modulo p. Each such p has p>=2r+1>X and determines r uniquely from intrinsic Q_p (a prime power) independent of i. If f_p=ord_p(C)<=H, then p divides C^{f_p}−1, and over f<=H the total possible p>X is O_C(H²/logX), by summing log magnitudes. Set H=sqrt X exp(−K U). Choose K large relative C0; inventory o(anchor). This eliminates all small-f contacts simultaneously for ALL i (no union needed), including actual p of arbitrarily high height or native status. Because D_p|p−1, the height lower follows too.

For parity product, fix i and M≠B. Write M=k_non w²; if M k_non<=r² exp(−K U) then M<X² for large X, and r→M injective on such mismatched prime rows since r|M−B>0. Here (k_non w)²=M k_non, so count at most number of integer pairs k_non,w>0 with k_non w<=2X exp(−K U/2), namely O(X logX exp(−K U/2)). Union I costs negligible if K large relative C0. Thus all properties survive simultaneously after o(anchor) loss. If k_priv>1 and has a private prime with Q_p=r^t, then also D M=M k_non k_priv>r^{t+5/2}exp(−O_C(U)), an actual mixed parity/mass inequality (not necessarily stronger numerically than the genus bound when i large).

## 5. Optional shared-owner clique inside menu

For +3 the separately verified all-status prime-power clique transfer applies to any finite index set with differences dividing both endpoints. The CRT offset construction gives max i_s<=exp(exp(O(K0 logK0))) for K0 indices. Hence choose K0≈small constant log_4 X/log_5 X to ensure max i_s<=I≈κ log_2 X/log_3 X for sufficiently large X. All rows in this growing clique retain the anchor properties above. Any shared p^k (k>=2) necessarily transfers to the single fixed rational ratio A/C=−2/3 with exact tame and depth-k order r^t and p^k|Φ_{r^t}(A,C), since bilateral would require p^k|A−C=−5. Such shared owners are strictly above U; all other actual squareowners are pairwise disjoint. This is a structural multi-row relation, not a claim of one squarefree member.

## Scope

The menu concerns fixed shifted powers with exponents r^i, not moving shifts. For odd i actual nonprivate magnitude is controlled at scale r and for all i actual parity kernel at full exponent r^i. The new near-log cutoff U=κ' log X log_3 X/log_2 X is stronger than any fixed log^δ X, while allowing all indices i up to κ log_2 X/log_3 X simultaneously. No upper bound on arbitrary large first-hit squareowners, no fixed-shift squarefree-infinitude conclusion.
