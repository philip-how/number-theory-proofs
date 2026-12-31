# Disjoint residual-index palettes for genuine prime-row native owners

This unconditional companion to the weighted support-entropy screen gives arbitrarily many fixed power shifts whose surviving moderate-index actual contacts cannot share primes across shifts in specified tame-order bands. It concerns even first-power contacts and applies to unknown common Wieferich primes without a distribution assumption.

Fix odd B>1, integer R>=2, C_0,C,theta>0, 0<eta<1/2, epsilon>0 and partial-moderate menu parameters 1/2<lambda<=1, A>1 as in the preceding support-entropy proof. (On rank block Z<d<=2Z a selected index i admits h|i, h>=i^lambda, h<=log Z/(loglog Z)^A and h log(2ih)=o(log Z) uniformly.) Then there are fixed distinct positive exponents k_1,...,k_R and pairwise disjoint finite sets T_1,...,T_R of odd primes, all above some fixed U_0, so that for every sufficiently large X a bank of at least (1−epsilon)Pi_X prime rows r∈[X,2X] has:

* simultaneous small-prime and ordinary square clearance p<=C_0 X for every shift B^(k_s), in the sense of the earlier theorem;
* each actual contact p|2^r+B^(k_s), at any positive depth, whose base order d=ord_p2 lies in [X^eta,X^(1−eta)] or [theta X,CX], and whose residual index i=(p−1)/d belongs to the selected partial-moderate menu, has ALL prime factors of i in S_0∪T_s, where S_0={primes<=U_0}, and at least one prime factor in T_s.

In particular no such prime can have actual contacts in two DIFFERENT colors s (even on different prime exponent rows of the same bank), because its actual residual index i is intrinsic to p. Indeed we can force omega_{T_s}(i)>(1−sigma)sum_{l∈T_s}1/l for any fixed 0<sigma<1, arbitrarily many fixed distinct factors from its designated palette. This is not merely an arbitrary labeling or partition of primes: the labels are determined by actual index divisibility.

## 1. Fixed baseline and disjoint tests

Take U_0>=3, later chosen sufficiently large depending on the displayed parameters. Set K_0=product_(odd primes q<=U_0) q(q−1); all its prime factors lie in S_0. Select disjoint finite sets T_s of odd primes greater than U_0, each with very large H_s=sum_(l∈T_s)1/l. This is possible for every fixed R and arbitrarily large desired H_s because the reciprocal prime series diverges; take successive finite disjoint intervals sufficiently long. Put
    k_s=K_0 product_(l∈T_s) l.
These are distinct fixed exponents. One may freely enlarge their exponents on S_0∪T_s if wanted; no other prime support is introduced.

For each s, an actual p at prime r>max(T_s,U_0) lies in the same finite Chebotarev support as before, using only the tests in T_s: when p≡1 mod l and l∈T_s, the contact implies 2 is an l-th power. The exact density is delta_s=product_(l∈T_s)(1−1/l)≍exp(−H_s), with absolute comparison constants. Small square orders at p<=U_0 are excluded by the baseline K_0; larger ordinary prime squares use the identical proof as Section 1 of the published power-shift-prime-row-support-thinning-cover.md. For each color their excluded relative fraction is at most
    8 R_pr(U_0)+ C_0 delta_s +o(1).
Thus by taking U_0 large and H_s large the union loss over R colors is arbitrarily small.

## 2. Exact weighted candidate coefficient

The weighted finite-index Chebotarev proof of the support-entropy note applies with T_s replacing all odd primes<=U and k_s replacing k. Specifically put i'=i/gcd(i,2k_s), E=Q(zeta_lcm(is',product_(l∈T_s)l)) where s' is the auxiliary squarefree divisor of d in f(d)'s expansion. The independent Kummer degree over E is >= i i'/(4 v_q(B)) for a fixed odd q|B; the tests at l∈T_s not dividing i are independent by coprime relative degrees. The density upper bound for s'|d is C_B delta_s f_{T_s}(i)/[phi(is') i i']; when l|s' but l∤i, the conditional test cost only improves. Truncating the f(d) expansion and bounding its omitted part by Brun--Titchmarsh and then the elementary arithmetic-progression integer count gives exactly as in the preceding note
    limsup_(Z→∞) (log Z/Z) sum_(Z<d<=2Z,index=i) f(d)
      <= C_B delta_s f(i)^2 gcd(i,2k_s)/i².           (1)
The candidate superset includes all actual contacts in this color. Constants in the weighted main are independent of U_0, T_s, i and k_s. No growing-field asymptotic is used.

Write S_s=S_0∪T_s. The numerical factor is bounded by
    f(i)^2 gcd(i,2k_s)/i² <= f(i)^2/[i_{S_s} i_{S_s^c}²].
The corresponding Euler factors for positive powers at a prime l are a_l=l²/(l−1)^3 when l∈S_s, b_l=(l/(l−1))²/(l²−1) otherwise.

## 3. Incompatible index support

First remove the numerical sector with ANY prime factor outside S_s. Its total weighted coefficient divided by C_B is at most
    delta_s product_(l∈S_0)(1+a_l) product_(l∈T_s)(1+a_l)
       [product_(l∉S_s)(1+b_l)−1].
By Mertens the baseline product is O(log U_0). The T_s normalized product is bounded absolutely, because (1−1/l)(1+a_l)=1+O(1/l²) uniformly for all odd primes. The bracket is O(1/U_0), since primes outside S_s exceed U_0. Thus the entire coefficient is O((log U_0)/U_0), uniformly in the shapes and heights of the T_s. Choose U_0 large initially to suppress this contribution, for all colors at once.

For the sector with all factors in S_s but omega_{T_s}(i)<=(1−sigma)H_s, use z=1−sigma in (0,1). As in the support-entropy proof, the normalized numerical sum is at most
    delta_s product_(l∈S_0)(1+a_l) z^(−(1−sigma)H_s)
           product_(l∈T_s)(1+z a_l)
     <<_sigma (log U_0) exp([−1+z−(1−sigma)log z] H_s).
The exponent is strictly negative; take each H_s large enough. This is a numerical infinite sum dominating *every finite index truncation*, not an infinite Chebotarev interchange. In particular it includes all indices with omega_{T_s}(i)=0.

## 4. Pass to actual rows, accounting for the growing selected menu

After U_0 and all T_s, k_s are fixed, take I_0 arbitrarily large so that the selected partial-Kummer weighted tail for i>I_0 is as small as desired in each color. This uses the published equation (5) with the fixed independent bases 2 and B^(2k_s); its tail bound is O_(B,k_s,...)(I_0^(1−2lambda) Z/log Z). All I_0 choices are finite constants, and we may use a common maximum across the colors.

For i<=I_0, take finite Chebotarev asymptotics (1) and sum the bad index sectors of Section 3. Their coefficient was made small independently of I_0, so the order of choices is noncircular. The rank-bin weighted candidate count for both bad sectors and the growing tail is at most an arbitrarily small constant times Z/log Z, uniformly for Z>=X^eta/2 and sufficiently large X. The actual prime-row count uses Brun--Titchmarsh in the polynomial bulk and the elementary bound 1+1/theta rows per contact in the macroscopic rank band, exactly as in the previous proof. Choosing the coefficients small depending on all the fixed parameters, and adding the baseline ordinary/small-prime loss, leaves >=(1−epsilon)Pi_X prime rows simultaneously for all R colors.

Now if a surviving selected prime p had contacts in colors s≠t, its index would be supported both in S_0∪T_s and S_0∪T_t, hence in S_0. But it has at least one factor in T_s, contradiction. This proves the cross-color separation.

## Scope

The theorem concerns arbitrary actual contact depths, including native W plateaus. The intervals C,theta,eta are fixed BEFORE the shifts are selected; we do not assert that this covers every simultaneously shared owner under property P (the determinant-based upper order bound for such owners may depend on the chosen exponents k_s). It does not exclude contacts sharing the same color, low/upper-intermediate-rank contacts, or indices outside the selected partial-Kummer menu. In the bounded-index case the selected menu includes all fixed indices eventually. For p<=C_1 X and d>=theta X with fixed C_1, all indices are bounded, so cross-color separation also applies there as an unrestricted actual native-prime statement, provided d<=CX as specified. No fixed-shift squarefree-infinitude claim is made.