# Quantitative common-native private target-depth floor from the verified explicit ABC inequality

*AI-assisted research note, 1 January 2027; checked by a separate AI pass.* This is an actual private target-order census on fixed independent shifted prime rows, using the named externally kernel-verified ABC inequality with its explicit constant. It is not a result from classical unconditional elementary inputs alone, and is not a squarefree-infinitude solution. The common-native depth-two branch receives a genuine growing factor beyond its generic critical target order sqrt X.

## 1. Exact transferred input, including the iterated logarithm

Use the precise statement AbcInequalityRationals.Statement in the verified project11 release, primary
https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/AbcInequalityRationals.lean
lines 14–17, 26–29, 38:
for each integer k≥0, positive coprime integers a,b with a+b=c satisfy
  c ≤ K_k rad(abc)^(1+1/(k+1)),   K_k=tower(3,12k+90).
The tower recursion is tower(0,x)=x, tower(j+1,x)=2^(tower(j,x)), so
  K_k=2^(2^(2^(12k+90))), log K_k=(log 2) 2^(2^(12k+90)).
Independent kernel/comparator verification is documented at
https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/
lines 11, 19–25, 26–46. We use the named verified theorem; no claim that this derivation is itself Lean-formalized.

Fix integer C≥2. For integer f≥1, set R_f=C^f−1. For sufficiently large f choose
  k=floor((loglog f)/(24 log 2)).
Then 12k+90≤(loglog f)/(2 log 2)+90, hence
  2^(12k+90)≤2^90 sqrt(log f),
  log K_k≤(log 2) exp((log 2)2^90 sqrt(log f))=f^{o(1)}.
In particular log K_k=O(f/loglog f) eventually, and ε_k=1/(k+1)=O(1/loglog f). The denominator is loglog f (two iterated natural logs), NOT log_3 f: the third tower level has already been removed when taking log K_k.

Apply ABC to the coprime triple (1,R_f,C^f). The radical factors as rad(C)rad(R_f), by coprimality. Taking logs gives
  f log C ≤ log K_k +(1+ε_k)(log rad C+log rad R_f).
As log R_f≤f log C,
  E_C(f):=log(R_f/rad R_f)
   = Σ_{p|R_f}(v_p(R_f)−1) log p
   ≤ (ε_k/(1+ε_k)) f log C + (log K_k)/(1+ε_k)+log rad C
   ≪_C f/loglog(3f).
For the bounded initial range absorb the implied constant. (R_f can be 1 at C=2,f=1, then its excess is zero.) More precisely the limsup of E_C(f) loglog f/f is at most 24(log 2)(log C) using this k choice. Choosing k with 12k≈(1−η)(loglog f)/(log2) for fixed η>0 gives any constant arbitrarily close from above to 12(log 2)(log C), if desired. The O_C bound suffices.

If p∤C is odd, define the target native depth s_C(p)=v_p(C^(p−1)−1) and exact tame order f_p=ord_p(C). LTE gives s_C(p)=v_p(C^(f_p)−1), because (p−1)/f_p is coprime to p. Therefore, for every catalogue B of positive possible target orders,
  Σ_{p odd, p∤C, f_p∈B}(s_C(p)−1) log p
    ≤ Σ_{f∈B} E_C(f)
    ≪_C Σ_{f∈B} f/loglog(3f).                               (1)
This is a weighted true native-depth budget, not a sparsity assumption on Wieferich primes.

In particular for F→∞,
  Σ_{p: f_p≤F}(s_C(p)−1) log p ≪_C F²/loglog(3F).             (2)
Indeed split f≤sqrt F, whose contribution is O(F) by an elementary excess bound E_C(f)≤f log C, and f>sqrt F where loglog(3f) is comparable to loglog(3F).

## 2. Actual fixed-shift private prime rows, all native depths

Fix coprime multiplicatively independent A,C as above (A signed with |A|>1). Let source r in [X,2X] be an odd prime, actual p|A^r−C with p∤2AC, and private quotient Q_p=ord_{F_p^*/<C>}(A)=r. Put f=f_p=ord_p(C), D=ord_p(A)=r f. Then p≥r f+1>X and Q_p intrinsically identifies the unique source r. Therefore every actual prime p in any of these rows is counted at most once globally in (1)–(2), independently of p height. In particular
  Σ_{r prime∈[X,2X]} Σ_{actual private p at r, f_p≤F} (s_C(p)−1) log p
    ≪_C F²/loglog(3F).                                     (3)
This includes first-power contacts with C-native depth≥2, even if they are not squareowners. All depths are weighted at once.

Suppose the actual contact has depth h≥2, i.e. p^h|A^r−C. Since p>r, raising to p−1 and using the actual congruence gives
  min(s_A(p),h)=min(s_C(p),h),
where s_A(p)=v_p(A^(p−1)−1). This follows because quantities U=A^(p−1) and V=C^(p−1) satisfy U^r≡V mod p^h, and v_p(U^r−1)=s_A(p) by LTE since p∤r. In the common native plateau through depth h both s_A,s_C≥h. More generally the shared native depth m=min(h,s_A,s_C) has m−1≤s_C−1. Thus (3) bounds even the sum of (m−1)log p over actual owner primes, using the largest actual depth per contact or any smaller selected native depth (do not count the same owner repeatedly for multiple depth labels).

For any d=d(X)≥2, count actual private owners whose shared native depth is at least d. Their weights in (3) are ≥(d−1)log X. The number of original prime rows hit by any such owner with f≤F is at most
  O_C(F²/[(d−1) log X loglog(3F)]).                          (4)
Relative to the prime row count this is O_C(F²/[(d−1)X loglog(3F)]). In particular for actual common-W squareowners (d=2), every F=o(sqrt(X loglog X)) with loglog F comparable to loglog X is excluded on relative-density-one prime rows. This removes every fixed constant multiple K sqrt X in the common-W private squareowner branch, not just fewer than epsilon-power order exponents.

More generally one may choose d(X)≤O(X/log X) (any actual contact p>X at exponent r has depth at most O_{A,C}(X/log X) by absolute value), and F=o(sqrt((d−1)X loglog X)) in the polynomial range. This gives the depth-weighted native order floor r f on density-one prime rows. If additionally log p≥Z≥log X, replace log X in the denominator of (4) by Z, so a sufficient relative condition is
  F² log X / [(d−1) X Z loglog(3F)] → 0.
This is a native-rank bound; at a positive lifted depth the order may instead be larger by a p-power but the native mass weights here are unchanged.

For fixed odd +3 take A=-2,C=3 and r odd. The actual common-W depth-two branch is exactly A,C both native through p², with p²|2^r+3. If only C is native while A is ordinary, a square contact with r<p is impossible by the min-depth identity; ordinary genuine squareowners are not covered by the ABC excess mass of C^f−1 since s_C=1 there.

## 3. Structural catalogues inherit the same quantitative depth budget

For arbitrary catalogues B_X of target orders, replace F²/loglog(3F) in (3)–(4) by
  Σ_{f∈B_X} f/loglog(3f)                                      (5)
from (1). All previous intrinsic private target structural restrictions (smooth parts, perfect powers, factor-count normality, composite dominant component and Ford divisor gaps) therefore gain this denominator on any polynomial-scale f interval in the native branch; small f≤X^κ for any fixed κ<1/2 contribute o(X) even under the earlier crude inventory. In the native critical profile F=sqrt((d−1)X loglog X) (log X)^c for d of polynomial height, each previous relative-error calculation transfers with the same power/log-deviation margins after dividing by d−1 and using loglog f comparable to loglog X. This remains a statement about the actual native target order and the selected catalogue, not generic rare owners above the floor.

A separate elementary consequence of section 1 for any fixed positive odd shift C and coprime fixed base a is the explicit total repeated-prime excess bound O_{a,C}(n/loglog n) in a^n±C under the same named theorem: apply ABC to the coprime shifted triple, with fixed rad(a C) and log height n log a+O(1). Thus the maximum actual squareowner is at most exp(O_{a,C}(n/loglog n)), not merely exp(o(n)); more usefully the full excess sum has this ceiling. This is still superpolynomial in exponent n and leaves the generic isolated high ordinary owner untouched.

## Scope

The related [signed rank bound](shifted-powers-explicit-abc-signed-depth-ranks.md) already establishes the optimized individual excess bound, and the [relative uniform rank bound](uniform-all-rank-native-ordinary-mass-relative-abc.md) bounds primitive excess using φ(f) at a larger explicit constant. The gain here is transferring that input to the intrinsic private source row Q=r, with a weighted actual target-order census. This is a weighted actual common-native target-order obstruction, improving the critical sqrt X by an unbounded factor under the verified explicit ABC theorem, and valid at all chosen common native depths. It does not assume any Wieferich-bank sparsity, does not imply the common-W private branch is empty beyond the floor, and provides no analogous native-order gain for s_C=1 ordinary squareowners. Neither fixed-shift squarefree infinitude is established.
