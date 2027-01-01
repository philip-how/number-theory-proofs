# Fixed-anchor prime-color amplification for actual high ordinary/private square banks

1 January 2027. This combines the [anchor-ratio uniform relative sieve](anchor-ratio-ordinary-high-relative-density-common-W.md), [true-native-rank private cutoff](dyadic-actual-private-owner-polynomial-rank-cutoff.md), and a new fixed-modulus multi-color argument. The finite menu may become arbitrarily large AFTER the anchor modulus is chosen; each application takes X to infinity with that menu fixed. Hence there is no uniform eventual-badness assumption in a growing menu. The conclusion is a conditional superlinear-log distinct source-bank necessity, not closure of #1102.

Let C>1 be odd and assume 2+C is squarefree (e.g. C=3). Put A=-2. For p not dividing 2C define
    D=ord_p(A), E=ord_p(C), F=ord_(p²)(A), e=ord_p(C/A),
    Q=ord_(F_p^×/<C>)(A).
Let K(Y) count p<=Y in the fixed reciprocal square bank, i.e. p²|C^v+2 for some positive integer v. Let P_o(Y) count primes p<=Y ordinary for A with Q>1; let P(Y) count all p<=Y with Q>1. Assume global eventual badness P_C: for each fixed positive integer u, 2^r+C^u is nonsquarefree for all sufficiently large positive integer r (it suffices to assume this only along odd prime r). The threshold may depend arbitrarily on u.

We prove two implications.

(A) Under P_C and the explicit hypothesis W_both(Y)=O_C((log Y)^gamma), 0<=gamma<1, counting primes Wieferich for BOTH 2 and C,
    liminf_(Y→∞) [K(Y)+P_o(Y)] / [log Y/loglog Y] = infinity.
In particular, if additionally K(Y)=O(log Y/loglog Y), then P_o(Y)/(log Y/loglog Y) tends to infinity.

(B) Under P_C and K(Y)=O_C((log Y)^gamma), 0<=gamma<1, with NO independent common-W hypothesis, P(Y)/(log Y/loglog Y) tends to infinity.

In both implications the lower bounds are witnessed by distinct ACTUAL prime square owners of fixed-power shifts at prime row exponents, not merely possible congruence classes. In (A) all counted squares are ordinary for 2; in (B) private common-W owners may occur.

## 1. Intrinsic subgroup and color dichotomy

Fix a finite menu of distinct prime exponents u, and odd prime rows r∈(X,2X] with X larger than the menu. For an actual owner p²|2^r+C^u, the signed congruence A^r=C^u mod p² gives Q|r, hence Q∈{1,r}. On these rows p=r is impossible for large X because r would divide the nonzero fixed integer 2+C^u. If Q=1, D|E. The tame equality gives
    D/gcd(D,r)=E/gcd(E,u).
If r|D, then E/D=gcd(E,u)/r is not an integer since r>u; contradiction. Therefore gcd(D,r)=1 and
    h:=E/D=gcd(E,u)∈{1,u}.
Here h is intrinsic to p, not the row or color. Thus every source with Q=1 and h>1 can occur only in the ONE prime color u=h. For Q=1, an actual square recurs in the fixed reciprocal family C^v+2 (exact7198b, Section 3), so p∈K. This fact holds also when p divides u.

If Q=r, the known private inventory gives D>X^(3/2-epsilon) for every actual private contact, on a density-one prime-row bank for the entire finite menu. Choose any fixed 0<epsilon<1/2. D and d=ord_p(2) differ by at most factor 2; absorb constants by slightly decreasing epsilon. Hence E>=D/r≫X^(1/2-epsilon), because ord_p(C^u)=D/r. A high private p occurs for at most one menu label: Q determines the prime row r, and two distinct colors in that row would give E|u-u', impossible for X large with the menu fixed.

## 2. One fixed anchor modulus independent of the number of prime colors

Let eta>0 be small, say 1/10. We choose a fixed modulus L depending on C, eta, and the assumed W or K envelope, but NOT on any menu size or its maximum prime exponent. Restrict both row and color to
    r≡1 mod L, u≡1 mod L.
At p with Q=1, h=1, the groups <A> and <C> have the same order D=E. The actual congruence implies
    A^(r-1) C^(1-u) = C/A mod p.
Since r-1 and u-1 are multiples of L, the right side belongs to the unique cyclic subgroup of order D/gcd(D,L). Thus
    e | q:=D/gcd(D,L).
This is the KEY uniform anchored color fact: the order of the FIXED ratio C/A, not an order depending on u, bounds the residual modulus. Since e≫_C log p, the sum over all odd p of 1/((p-1)phi(e)) converges.

For ordinary p, choose finite U and include in L BOTH orders ord_(p²)(A), ord_(p²)(C) for all p<=U. Any such p is cleared in all anchored colors and rows because A^r-C^u≡A-C=-(2+C) mod p² and the anchor is squarefree. These orders divide p(p-1), so all added prime factors are <=U.

For W removal, in case (A) use the bank W_both; in case (B) use just the members of K that are A-W. Either bank has the stated log^gamma envelope. Because e≫log p and D≫log p, both sums of 1/phi(e) and of 1/phi(D) over that bank converge by geometric grouping of e or D (count up to T=O(T^gamma), phi(T)≫T/loglog T). Choose fixed threshold e0 so the tail sum of 1/phi(e) over e>e0 is arbitrarily small. There are only finitely many p with e<=e0 (each divides a numerator of a fixed (C/A)^e-1). Include both lifted base orders for each such bank prime in an initial modulus L*. Then choose U containing all its prime divisors and large enough that the ordinary sum over p>U is arbitrarily small. Finally enlarge L* by both lifted orders for all p<=U as above; we'll call the result L. Every p>U is prime to L. This order of choices is legitimate even if L is enormous.

Now choose any number M of distinct prime colors u≡1 mod L, all above an additional fixed lower cutoff specified below; infinitely many exist by Dirichlet. This menu is fixed before sending X to infinity. Denote its maximum by R. Let N_L(X) count the prime rows r∈(X,2X] in the anchor AP; N_L(X)~X/(phi(L)log X).

## 3. Uniform ordinary incidence and exceptional-color losses

For any p actual square phase, intersection with the anchor AP is at most one class modulo LJ, J=F/gcd(F,L). For J<=X^beta (fixed max(gamma,1/2)<beta<1), its relative prime-row prevalence is O_beta(1/phi(J)), uniformly in fixed L for large X, by Brun--Titchmarsh and phi(LJ)/phi(L)>=phi(J). A nonreduced class contains no large prime rows.

Ordinary p>U has F=pD, J=pq. For Q=1,h=1 compatibility gives e|q; its relative loss at any color is O_beta(1/((p-1)phi(e))). Summed over p>U, this is uniformly arbitrarily small (say eta/10 per color) by the choice of U. For Q=1,h>1, p occurs only in the single color u=h. Its relative loss in that color is bounded by
    O_(beta,L)(1/((p-1)phi(D))),
since phi(D)/phi(D/gcd(D,L))<=L. As D≫log p, this sum over ALL ordinary primes converges. Thus the TOTAL relative row loss, summed over the M colors and over all such h>1 sources at small residual periods, is at most a fixed constant B_o(C,L,beta), independent of M and R. Dividing by M makes it arbitrarily small. For Q=r any actual D>=r>X, so these private sources do not belong to the low-rank target.

Fix alpha∈(1/2,2/3), so T=X^alpha=o(X^(2/3)). For ordinary sources with J>X^beta and D<=T, F>sqrt X. The verified large-lifted-period native-rank screen for each fixed shift C^u removes only o(Pi_X) prime rows, because D=ord_p(C^u) on such rows and the rank-two inventory for the independent bases A,C^u is O(T^1.5/log T). For the fixed finite menu and fixed L this is o(M N_L(X)). This step does not require uniformity in color sizes.

Therefore at least (1-eta/10-B_o/M-o(1)) of the Cartesian labels consisting of anchor prime rows and prime colors are free of ALL ordinary square owners with D<=X^alpha.

## 4. W removals, differing in the two cases

On actual square rows r large, the Fermat-quotient identity r q_p(A)=u q_p(C) forces A-W to imply C-W unless p=u. In case (A), all A-W actual owners except these finitely many possible per-color mismatches belong to W_both. In case (B), restrict in this step to Q=1 owners, which belong to K by Section 1 and hence its A-W subbank counted above. We only need remove nonprivate W in case (B).

For Q=1,h=1 W sources, F=D and J=q. Their small residual period relative loss is O_beta(1/phi(e)), and summing e>e0 makes this uniformly small per color, say eta/10, by our choice of L*. For Q=1,h>1 W sources, their only possible prime color is u=h. The total relative loss summed over M colors is at most B_w(C,L,beta)<infinity from the convergent sum of O_(L,beta)(1/phi(D)) over the relevant bank. Again B_w/M→0. All these estimates hold for J<=X^beta. When J>X^beta, the p height of a square owner is <=sqrt(2^(2X)+C^R)<=exp(O_C(X)) for X large with fixed R. There are O(X^gamma) W sources in the bank; each hits at most 1+X/(LJ) rows per color. The resulting relative loss per color is O_L(X^(gamma-1)log X + X^(gamma-beta)log X)=o(1).

In case (A) only, an actual A-W owner p=u not common-W is possible because u is zero modulo p. For each prime color u it is just one prime source. If its square phase is compatible, its relative prevalence for large X is O_L(1/phi(D)), from the same anchor BT bound with J<=X^beta eventually for this fixed prime. Since D≫log u, pick all menu primes u above a fixed cutoff depending on L and eta; each such exceptional source loses at most eta/10 relative. (An ordinary p=u cannot be actual on r≠p, by the same Fermat quotient identity.) In case (B) this mismatch is already in K when Q=1; no extra handling is needed.

It remains, in case (A), to exclude private W in W_both. By Section 1 the density-one private high-rank screen gives D>X^(3/2-epsilon), so each private p is unique to a menu label. Total W_both height count O(X^gamma)=o(N_L(X)) removes all remaining private W, after the p=u case handled earlier. In case (B) private W should be retained, not removed.

Consequently, choose M arbitrarily large with (B_o+B_w)/M<eta/2, taking prime colors above the fixed lower cutoff. On at least (1-eta-o(1)) of the M N_L(X) actual Cartesian labels, case (A) has removed all A-W owners of any order plus all ordinary low-order owners D<=X^alpha; case (B) has removed all Q=1 A-W owners plus all ordinary low-order owners.

## 5. Distinctness and amplification under eventual badness

Under P_C, all sufficiently large rows in each fixed menu color have some square owner. Case (A) therefore assigns to each retained label an ordinary p with D>X^alpha. Such a prime can serve at most ONE retained label, even if Q=1: if A^r=C^u and A^s=C^v modulo p² then
    F | r v - s u.
Here F=pD>D²>X^(2alpha), whereas |r v - s u|<=2XR, which is smaller for fixed R and alpha>1/2. Thus r v=s u, and since r,s>R are primes, the primitive pairs must coincide. This is a full actual square-order determinant uniqueness, not a probability model. By Section 1 each such p is either in K or has Q>1 and is ordinary (in P_o). Therefore
    K(exp(BX))+P_o(exp(BX)) >= (1-eta-o(1)) M X/(phi(L)log X)
with an absolute constant B (say B=2) valid for X sufficiently large in each fixed menu. Since L is FIXED independent of M, choose M arbitrarily large, and then take the liminf in X (equivalently logY/B). This proves (A). If K(Y)=O(logY/loglogY), subtract its bounded normalized contribution; P_o still has normalized liminf infinity.

Case (B) has no nonprivate W on the retained labels. Its nonprivate ordinary high-rank owners have the preceding determinant uniqueness; each belongs to K and total count O(X^gamma)=o(N_L(X)). Remove their labels. All remaining labels must carry private owners; the density-one high-rank private screen from Section 1 makes every such source unique across the finite menu, even if W. Thus
    P(exp(BX)) >= (1-eta-o(1)) M X/(phi(L)log X).
Taking arbitrary M after fixed L proves (B).

## Scope

Both conclusions are conditional necessary growth statements for genuinely actual square tails under global eventual badness of a family of fixed shifts. The common-W and/or reciprocal-square sparsity assumptions are not known. Even if they are granted, a sufficiently large private ordinary bank could exist; the superlinear-log conclusion alone is no contradiction. The result deliberately does not claim that one fixed shift is squarefree infinitely often, nor that an increasing color menu is uniformly eventually bad.

Refinement of definitions: P_o(Y) and P(Y) may throughout be restricted to primes with Q an odd prime AND an actual square relation A^Q=C^u modulo p² for some prime u. All witnesses in Section 5 satisfy this stronger requirement; no prime outside the actual prime-row/prime-color square bank was needed. This strengthens the conclusion if the larger unqualified Q>1 bank is already known to be large.