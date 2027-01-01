# Private actual-owner height/rank tradeoff and thin cofactor cutoffs

This is a numerical refinement of the polynomial private native-rank barrier. It allows a larger rank window when the actual cofactor belongs to a thin menu, or when its prime height is sufficiently large. It does not extend the unconditional all-height exponent beyond 3/2.

Keep the notation of the private-owner polynomial cutoff. For Q_p=r, put f=ord_p(-2)/r=ord_p(C^(u_s)). Then p>X on prime rows r in [X,2X], and p divides the homogeneous cyclotomic integer Phi_f(C^(u_s),1), since f|p-1 and the order is EXACTLY f. Indeed p∤f, so the factors of T^f-1 have disjoint roots mod p and the root C^(u_s) has exact order f. The elementary cyclotomic bound gives
    log |Phi_f(C^(u_s),1)| <= phi(f) log(C^(u_s)+1).
If such p is a common-W square owner (both 2 and C Wieferich), then the actual relation (-2)^r=C^(u_s) mod p² and the tame order D=rf imply p²|C^(u_s f)-1, and disjointness of the cyclotomic factors shows p² belongs to the single Phi_f above. This adds a factor two in the logarithmic divisor cost, but no extra exponent.

For any allowed set A_X of positive cofactors f (not necessarily an initial interval) and any real W_X>=log X, count private actual first-power contacts at prime rows with f∈A_X and log p>=W_X. Each p and f determines the unique possible row r=ord_p(-2)/f. Hence the number of incident prime rows in any fixed shift menu is at most
    O_menu((1/W_X) sum_(f∈A_X) phi(f)).
For common-W square owners the same bound holds with the cyclotomic log constant halved. Dividing by Pi_X~X/log X yields the unconditional relative deletion bound
    O_menu((log X)/(X W_X) sum_(f∈A_X) phi(f)).
The following consequences require no distribution hypothesis.

## 1. Coupled true-rank and height window

For H>=1, d<=XH gives f<=2H. Taking A_X={1,...,floor(2H)} gives relative deletion at most O(H² log X/(X W_X)). Thus for ANY H(X) and W_X>=log X with H² log X/(X W_X)=o(1), density-one prime rows have no private actual contact simultaneously satisfying d<=XH and log p>=W_X. For example for any fixed 1/2<gamma<1 and epsilon>0, take H=X^gamma, W_X=X^(2gamma-1+epsilon). On the retained bank every private actual owner with d<=X^(1+gamma) must have log p<W_X once X is large. This constrains unrestricted native high-branch primes at exponential heights, beyond the former square-root cofactor cutoff for those heights. It is compatible with the elementary lower p>=d and says nothing about all smaller-height candidates.

## 2. Explicit thin cofactor menus

Take W_X=log X. Whenever sum_(f∈A_X) phi(f)=o(X), all private contacts in A_X can be removed at density-one cost, without any upper or lower height restriction beyond p>X. For example if f is a PRIME POWER <=H, the sum of phi(f) is O(H²/log H). To see this, prime f contribute O(H*pi(H))=O(H²/log H); powers with exponent >=2 have at most O(sqrt H log H) possibilities, each of weight <=H, which is o(H²/log H). Thus one may take H=o(sqrt(X log X)) (and H→infinity), going beyond the sqrt cofactor threshold in the prime-power sector. More generally the same conclusion holds for any thin menu satisfying the displayed Euler-weight sum condition. There is no assertion that the actual cofactor f must be in such a menu.

## 3. Reciprocal interpretation and exact p-1 comparison

For square owners, Q_p=1 is always a genuine recurring square contact of the FIXED reciprocal C^v+2 by the preceding exception-free theorem. Thus these deletion estimates may equivalently be phrased as exclusions of ALL nonreciprocal square owners in the specified cofactor/height/rank sectors. They are compatible with the same-color and cross-color private label conclusions and do not require any distribution of ordinary or Wieferich primes.

The p-1 cofactor E=(p-1)/r=f j, where j=(p-1)/ord_p(-2) is the exact residual index for -2, is even. The exact E inventory p|C^(u_s E)-1 is redundant compared to f for rank counting, since E>=f; uniqueness of row via (p-1)/E gives the same height-only cutoff. Counting exact f via cyclotomic factors already removes multiplicities from smaller orders. For the full initial interval sum_(f<=H) phi(f) is of order H², so neither distinct-order counting nor this E factorization by themselves pass the all-height sqrt cofactor exponent. The native square condition improves the factor cost when common-W, but is likewise insufficient alone for an exponent gain. The large-rank lower-height isolated branch therefore remains open.