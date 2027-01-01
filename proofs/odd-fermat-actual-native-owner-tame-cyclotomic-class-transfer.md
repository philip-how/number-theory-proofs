# Actual odd Fermat split singleton: tame ring-class/cyclotomic transfer to dyadic and source ideal classes

1 January 2027. This takes the r-primary component of the ramified real quadratic companion's exact erased-prime conductor plateau, proved in the [ramified companion conductor plateau](odd-fermat-ramified-companion-actual-conductor-plateau.md). It is a tame rank-prime class transfer (r is the source exponent), not a p-primary wild division theorem. The initial argument requires splitting in a real companion; Sections 4–5 provide natural real/imaginary or opposite-row alternatives for all native colors. No class-number upper bound or generic owner exclusion is asserted.

## 1. Actual data and full tame inertia

Let r≥5 be an odd prime, and assume an actual isolated exact square owner p>3 satisfies

    2^r+1=p² D,      D positive squarefree, p∤D,
    ord_p(2)=2r.

Thus p≡1 mod 2r, p is Wieferich to base2, and all other row prime factors occur to the first power. Put K=Q(sqrt(2D)), whose maximal order is Z[sqrt(2D)]. Assume p splits in K, equivalently χ=(2D/p)=+1. Write h=(p−1)/(2r), and a_r=v_r(p−1)≥1. Let O_p=Z+p O_K.

The earlier exact plateau proof shows that the kernel of Pic(O_p)→Cl(O_K) is cyclic of order p−1, arising as the quotient of the two p-residue multiplicative factors by rational scalars, with no global unit quotient: the fundamental unit's residue is scalar −1. Hence its r-primary subgroup I is cyclic of order r^a_r. There exists a character of the finite abelian group Pic(O_p) of cyclic r-power order whose restriction to I is injective. Indeed characters separate points, so choose a character nontrivial on the unique order-r subgroup of I, then project to its r-primary component; a nontrivial kernel on cyclic I would contain that order-r subgroup. Let L/K be the cyclic extension corresponding to the kernel of such a character, with degree r^s (s≥a_r). It is an ordinary ring class subextension, real, and genuinely conductor p, because its restriction to the relative kernel is nontrivial.

At each of the two primes of K above p the local unit quotient maps onto I in this r-primary extension. Explicitly, under the split local CRT, local units at either p-place map to the ratio of the two residue units in (O_K/p O_K)^×/(Z/p)^×; taking the other component 1 realizes the full quotient F_p^×, with reciprocal character at the conjugate place. Unit scalars are killed. Therefore each local inertia subgroup of L/K has exactly order r^a_r, and no other finite prime ramifies in L/K.

Every ordinary row prime q|D ramifies in K/Q, since q divides the squarefree D and q odd. Its ramified prime ideal P_q in K, prime to p, has ordinary ring-class order dividing two because P_q²=(q), also after contraction to O_p. Thus its class is killed in the odd-degree extension L/K and P_q splits completely there. The ramified dyadic prime P_2 is principal in O_p by the earlier α norm−2 generator and local scalar condition, so P_2 also splits completely in L. All these primes over rational q|2D have residue degree one over Q in L: they ramify in K/Q with residue degree one and split in L/K.

## 2. Cyclotomic compositum is unramified

Let F be the unique degree r^a_r subfield of Q(zeta_p); its Galois group is the r-primary cyclic quotient of (Z/pZ)^×, and it is real (odd degree). The odd-degree ring-class extension L/K is generalized dihedral over Q: the quadratic involution stabilizes the ring order and acts by inversion on its Picard group, since for every invertible ideal prime to the conductor the product with its conjugate is a rational principal ideal. Every subgroup defining the cyclic quotient is stable under inversion, so L/Q is Galois with group C_(r^s) semidirect C_2, inversion action. As r is odd, its maximal abelian subfield over Q is exactly K (the commutator subgroup is the full C_(r^s)). Since F/Q is abelian of odd degree, L∩F=Q. Thus L F/L is cyclic of degree r^a_r.

At any finite prime away from p, F/Q is unramified; unramified extensions remain unramified after arbitrary local base change. At p, K is split, so its completion is Q_p. For a chosen prime of L above either split p-place, the completion L_v/Q_p is tame (its degree is an r-power and r≠p) with inertia order r^a_r as proved above. The completion F_w/Q_p is totally ramified of tame degree r^a_r, because the full cyclotomic Q_p(zeta_p) has ramification degree p−1 and F is its degree r^a_r subfield. In the compositum of these two tame Galois local extensions, inertia is cyclic and injects into the product of the two inertia groups by restriction; its image maps surjectively to each factor. Therefore its order is exactly r^a_r: the order divides the lcm of the two inertia orders because it is cyclic, and is at least each of them by surjectivity. Thus ramification index over L_v is one. The local extension LF/L is unramified at every p-place, even if L_v has an additional residue degree. Both fields are real, so no infinite-place ramification is introduced. This shows LF/L is everywhere unramified in the ordinary sense.

By Hilbert class field theory this gives an exact cyclic quotient of Cl(O_L) of order r^a_r, with natural surjective Artin map to Gal(LF/L)≅Gal(F/Q). This is a class transfer, not a principalization claim.

## 3. Exact classes of actual source primes

For every rational q|2D, each prime Q of L above q has residue degree one over Q by §1. As F is unramified at q (q≠p), the Frobenius of Q in LF/L corresponds to the image of q in the r-primary quotient of (Z/pZ)^×, not q². Therefore the image order of its ideal class is exactly the r-part of ord_p(q). In particular ord_p(2)=2r implies every dyadic prime class of L has image of exact order r. Thus every such ideal class order is divisible by r, despite P_2 being principal in each companion order.

For the ordinary row primes q|D, choose any prime Q_q of L above each q. The product of their class images is the image of D, because D squarefree and their Frobenius elements are rational q. Write

    W_p=(2^(p−1)−1)/p².

At the actual singleton p², expanding (2^r)^(2h)=(-1+p²D)^(2h) modulo p³ gives W_p≡−2hD≡D/r mod p. Hence the product of source class images equals the image of r W_p. If this is not an r-th power in F_p^×, its image has exact order r^a_r in the r-primary cyclic quotient. Consequently at least one actual ordinary row prime q|D has its prime-ideal class in L of order divisible by the FULL r^a_r. More generally the maximum r-primary image order among those source ideals is at least the r-primary order of D modulo p. This is an actual source-prime consequence of the second digit, not a synthetic companion.

The split hypothesis itself can be evaluated as χ=(2r W_p/p), as in the earlier companion plateau theorem. Neither χ=+1 nor non-r-power of r W_p is forced in general. For nonsingleton rows, the same unramified compositum and dyadic class conclusion hold if the actual erased native p splits in K and p∤D; the ordinary-source product then concerns the squarefree parity kernel D only, and the exact singleton second-digit formula need not hold without incorporating remaining square factors.

No upper bound on these class orders conflicting with r or r^a_r is known here. In particular the extension is explained by a tame cyclotomic compositum, and cannot be construed as an exclusion of the original p². It gives an explicit arithmetic relation between the actual rank-prime r, the ordinary source primes, their exact second digit, and a natural ring-class tower.


## 4. Complementary natural imaginary field for p≡3 mod8

The split-companion condition can be removed in the p≡3 mod8 color by choosing the sign of the natural ramified quadratic field. Keep the same actual singleton p² and kernel D. If (2D/p)=−1 but p≡3 mod4, then (−2D/p)=+1. Use K_−=Q(sqrt(−2D)) instead of K. This is an imaginary quadratic field with maximal order Z[sqrt(−2D)] (−2D≡2 mod4) and units ±1, since D is divisible by3 and D>1. Its conductor-p Picard kernel at a split p is again the full cyclic group F_p^× of order p−1: the units ±1 are rational scalars and have trivial quotient image. Thus one chooses the same type of cyclic odd r-power ring class extension L_− with full r-primary inertia at p, by a character faithful on that cyclic relative subgroup.

Every rational prime q|2D ramifies in K_−, and its ramified prime class in the order of conductor p has order dividing2 because its square is (q), prime to the conductor. Consequently all those ideals, including dyadic prime2, split in the odd-degree L_−. The dyadic ideal need not be principal here; its order≤2 suffices. L_−/Q is generalized dihedral, with maximal abelian subfield K_− (the same inversion proof); it is disjoint from the real cyclotomic r-primary degree r^a_r field F. The tame local inertia lcm argument in §2 works unchanged, and there are no real places of L_− to consider. Thus L_−F/L_− is everywhere unramified cyclic of degree r^a_r, and the entire §3 applies: each dyadic prime class has image of order exactly r, all actual ordinary row primes have q-image, and their product second-digit image is r W_p.

In the native odd rank r situation, ord_p2=2r gives (2/p)=(-1)^h for h=(p−1)/(2r). When h odd, p≡3 mod4 and (2/p)=−1 force p≡3 mod8. Thus this sign alternative covers every native owner in the odd-coindex branch (h odd), choosing the natural real or imaginary ramified companion according to its actual split type. If h even, then (2/p)=+1 and p≡1 mod4 force p≡1 mod8; real and imaginary signs have the same split type. The case p≡1 mod8 and (2D/p)=−1 is not covered by these two natural companions. Artificial additional prime twists could force splitting but do not impose stronger native arithmetic; no such enlargement is claimed here.

The result remains a tame class-field constraint with an explicit cyclotomic explanation, not a contradiction or a general square-owner bound.


## 5. Natural opposite Mersenne companion in the remaining p≡1 mod8 branch

Keep the same actual native p²|2^r+1, r≥5 prime, ord_p2=2r, and a_r=v_r(p−1). Even when the original natural ramified companions of §§1–4 are both inert (which can occur for p≡1 mod8), a different natural imaginary companion is always split. Write the actual opposite row

    2^r−1=D_- y_-²,  D_- positive squarefree,
    K_-=Q(sqrt(−D_-)),   t=y_- sqrt(−D_-).

Here D_-≡7 mod8, O_-=Z[(1+sqrt(−D_-))/2], units ±1, and 2 splits. The prime p does not divide the opposite row. Modulo p, t²=−(2^r−1)≡2. Thus for p≡1 mod8 the companion K_- splits at p. Its conductor-p Picard kernel is again the full cyclic F_p^× since the only units are rational ±1.

Choose a cyclic r-power ring class extension L_-/K_- of conductor p with character faithful on the r^a_r part of that kernel, exactly as in §1. It is generalized dihedral over Q, with maximal abelian subfield K_-. The cyclotomic degree r^a_r field F is disjoint, and L_-F/L_- everywhere unramified cyclic of degree r^a_r by the same tame inertia lcm proof. Every prime q|D_- (actual odd-valuation opposite source) ramifies in K_-, is unramified and split in L_-/K_- because its class order divides2, and therefore has degree-one primes in L_- whose class images in this unramified quotient are exactly Artin_F(q). This is an opposite-bank class constraint, not a claim that these q occur in the original plus row.

The dyadic behavior is now generally different and is precisely computable. Put β_-=(1+t)/2. Its trace is1 and norm is 2^(r−2), so its ideal is the (r−2)-th power of a single split dyadic prime Q. Indeed its conjugate ideals are coprime since their generators sum to1. Let d be the order of Q in Cl(O_-); d|r−2, so r∤d. (The earlier exact Mersenne ideal-order theorem gives equality d=r−2 for r≥5, but this is not needed.) Choose generator γ of Q^d in maximal order; β_-=±γ^((r−2)/d). In the conductor-p order the class order of Q is d times the order of the relative quotient class represented by γ. Since (r−2)/d is prime to r, its r-primary order is exactly the r-primary order of the quotient image of β_-.

Under the split identifications at p that quotient image is the ratio of its two residues,

    (1+t)/(1−t) = −(1+t)^2 mod p,

because t²≡2 modulo p. Choose either square root √2 of 2 in F_p. The r-primary orders of 1+√2 and 1−√2 agree since their product is −1. Put

    b_r=v_r(ord_p(1+sqrt(2))) .

Since r is odd, squaring and the sign do not change this r-primary order. Thus the r-primary part of the conductor-p class order of Q is exactly r^b_r, by the preceding ratio and prime-to-r exponent. The chosen class character is faithful on the r-primary relative kernel; its value on Q^d therefore has exact order r^b_r, and since r∤d its value on Q also has exact order r^b_r. In L_-/K_- each dyadic prime consequently has residue degree r^b_r (the conjugate ideal class has inverse character, same order), and it is unramified. The absolute residue degree over Q is also r^b_r because 2 splits in K_-.

In the unramified compositum quotient Cl(L_-)→Gal(F/Q), the image of a dyadic prime is therefore Artin_F(2^(r^b_r)). Since Artin_F(2) has exact order r, this image has exact order r when b_r=0 and is trivial when b_r≥1. This is the precise alternative: either both dyadic primes of the opposite maximal field split in L_- and their classes there have r-divisible order, or the fixed quadratic Pell unit 1+sqrt2 already has an r-primary tame order component modulo the actual Wieferich prime p, and the dyadic image in this particular cyclotomic quotient is trivial. No restriction on its other order components is inferred.

For the opposite odd-depth prime classes, denote by π the cyclotomic r-primary quotient of F_p^×. Their product image is π(D_-), and the actual opposite row identity gives

    π(D_-) π(y_-)² = π(2),

since D_- y_-²≡−2 mod p and the sign dies. Hence if the opposite row is itself squarefree (y_-=1), at least one true opposite prime q|D_- has class image divisible by r, irrespective of the dyadic alternative. More generally if all opposite odd-depth source images are trivial, then π(y_-) has exact order r (square is π(2), and the quotient has odd exponent), forcing at least one actual erased opposite prime to contribute a nontrivial r-primary residue. This last residue dichotomy also follows directly without class field theory; the new information is its explicit realization in the natural unramified class quotient.

Combining §4 and §5 covers every native odd prime rank p by a natural original sign companion or, in the p≡1 mod8 inert-original branch, the opposite Mersenne companion. The latter gives a dyadic Pell-unit alternative, not a forced original-source transfer. No class bound conflicting with these conclusions is known, and no arbitrary p² exclusion or fixed-shift squarefree-infinitude follows.
