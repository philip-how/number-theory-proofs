# Actual same-owner source progressions have a small-neighbor-mass upper mean

This is a concrete limitation on trying to force the large retained-neighbor mass of the diagonal determinant merely from the existence of an actual repeated owner and its infinitely many same-shift source rows. It is an upper mean on physical rows, not a heuristic random-integer model. High isolated owners whose actual level period is comparable to the whole observation window remain outside its useful range.

Fix integer b≥2 and fixed c≠0. Let p∤b be a prime, e≥2, and suppose p^e|b^h0+c at one positive h0. Then p∤c. Put L=ord_(p^e)b. On the actual progression h≡h0 mod L, h>0, set C_h=(b^h+c)/p^e (positive for sufficiently large h). Let R<h≤2R, L≤R/2, and any Y≥2. Fix a nonzero integer cofactor offset a (or bounded fixed menu), omitting the at most one row per offset on which C_h−a=0. At nonbase primes q≤Y consider the full logarithmic valuation mass of C_h−a; this upper-bounds every retained divisor using such a support. Then

    E_(R<h≤2R, h≡h0 mod L) Σ_(q≤Y,q∤b) v_q(C_h−a) logq
       ≪_(b,c,a) L (1+π(Y)).                         (1)

The mean may assign zero to the omitted zero-value row (or simply omit it, adjusting constants if at least two progression rows remain). The bound is uniform in actual p,e,h0,L. Adding both root-neighbor masses at p±1 causes only O_b(L) more: p^e|b^L−1 implies log p≤L log b/e, and log(p−1)+log(p+1)≪log p+1. Any fixed weighting of these menus and finite fixed cofactor menu sums is therefore covered with a fixed multiplicative constant.

## Proof

Write h=h0+tL over the contiguous integer interval of t. Its size N_R is between R/L−1 and R/L+1, hence N_R≥R/(2L). For q∤bp and j≥1, the actual condition

    q^j|C_h−a   iff   b^h ≡ a p^e−c (mod q^j)

has no solutions if RHS nonunit, and otherwise is either empty or one residue class of t modulo D_j=ord_(q^j)(b^L). Thus its frequency is at most 1/D_j+1/N_R. The nonzero C_h−a has absolute value ≤exp(O_b,c,a(R)), so one need only sum j≤J_q=O(R/log q), uniformly in p,e. On the possible omitted zero row this finite congruence count only overcounts the artificially assigned zero mass, harmlessly.

For odd q, let r=ord_q(b^L), w=v_q((b^L)^r−1). LTE gives D_j=r q^max(0,j−w). Therefore

    log q Σ_(j≥1) 1/D_j
      = (log q/r)(w+1/(q−1))
      ≤ L log b + O(1),

since w log q≤log((b^L)^r−1)<L r log b and log q/(q−1) bounded. The boundary error from 1/N_R at J_q levels, after multiplying by log q, is O(R/N_R)=O(L). For q=2≠p,b the same bound follows by the standard two-adic order formula: if b^L≡1 mod4 use w=v_2(b^L−1) and doubling after w; if ≡3 mod4 use w'=v_2((b^L)^2−1) and the order 2 through the plateau at j≥2, then doubling. In either case w' log2≤2L logb and the remaining weighted geometric sum bounded. Thus each q∤bp contributes O_b,c,a(L) uniformly.

For q=p, the congruence is instead

    p^j|C_h−a   iff   b^h ≡ a p^e−c (mod p^(e+j)),

with RHS unit because p∤c. Its t-period is D'_j=ord_(p^(e+j))(b^L). Here b^L≡1 mod p^e, e≥2. For odd p, and also p=2 because then b^L≡1 mod4, write w_L=v_p(b^L−1)≥e and D'_j=p^max(0,e+j−w_L). Consequently log p Σ_(j≥1)1/D'_j≤(w_L−e)log p+O(1)≤L log b+O(1). The same boundary error O(L) follows from the uniform neighbor size. This proves the prime contribution O(L) and finishes (1) by summing q≤Y, omitting base primes as in the retained-cofactor condition.

## Consequence and strict scope

For any fixed actual owner p,e and progression L, with support restricted to primes ≤R^γ for fixed γ<1, the logarithmic retained root/cofactor mass is o(R) on a relative-density-one set of physical rows in that progression, by (1) and Markov. More quantitatively, if L≤R^α and Y≤R^γ for fixed α,γ with α+γ<λ, only relative O(R^(α+γ−λ)) of those actual rows can have total retained neighbor mass ≥R^λ (under any fixed positive weighting), since π(Y)≤Y. This includes varying actual owner p,e,L in those ranges and does not require p ordinary. In particular a high-margin forcing argument applied uniformly to all source rows of a low-level-order owner cannot be valid without additional hypotheses. For high isolated owners L~R or greater, (1) gives no useful mass saving; no claim is made that their actual neighbor mass is small or large, and no fixed-shift squarefree-infinitude theorem follows.

AI-generated mathematical note with independent internal checks. This does not claim an unrestricted fixed-shift squarefree-infinitude result or a refereed theorem.
