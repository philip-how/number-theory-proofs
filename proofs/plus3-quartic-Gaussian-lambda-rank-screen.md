# A second Gaussian λ-descent rank screen on the exact actual +3 quartic Rédei kernels

2 Jan 2027, 09:30 pass. Independent follow-on to the [exact rational composite 2-isogeny Selmer matrices](plus3-composite-kernel-exact-quartic-isogeny-Selmer-Redei.md). Uses CM on Q(i), the norm of a rational point's squareclass and a second explicit *alternating Gaussian quadratic-symbol matrix* on the deficient rational Rédei kernel. Supplies genuine additional rank upper bounds, not a claim that actual T always has small rank. It does not resolve the inert-prime b contribution or arbitrary isolated owners.

## 1. Retained notation and Gaussian rank theorem

Fix an actual sufficiently large N=2^n+3=Tz², n=4k+r, D=2^r. The rational quartic curve is E:y²=x³−B T² x, B=12,24,3,6 for r=0,1,2,3. Keep plus primes p_1,...,p_l≡1 mod4 and minus primes q_1,...,q_b≡3 mod4 dividing T; b odd. Keep A,C,A_*,C_*,H=[A_*; C_*^T], R=rank H exactly as defined in the preceding Selmer note. Write W=ker H⊂F2^l, w=dim W, and u=u_+=([2/p_i]) the plus-prime bits (defined here in even colors too), u_−=([2/q_j]) minus bits.

In K=Q(i) choose for each plus prime a primary Gaussian prime π_i of norm p_i (π_i≡1 mod(1+i)^3), and its conjugate barπ_i, also primary. Denote by [γ/π_i] the bit of the Gaussian quadratic residue character (finite field F_{p_i}). Define the l×l matrix G by
   G_ij=[π_j/π_i]  (i≠j),
   G_ii=A_ii+[barπ_i/π_i].
Put h=([1+i/π_i])∈F2^l. Given a basis matrix Z whose columns form a basis of W, set
   J_even=Z^T (G+u u^T) Z,
   J_1=Z^T (G+h u^T+u h^T) Z.
For r=3 let W_0=W∩u^⊥, let Z_0 be any basis matrix of W_0, and set J_3=Z_0^T G Z_0. These restricted matrices are alternating; their ranks are independent of the chosen kernel bases and the chosen orientations π_i versus barπ_i (orientation independence is proved at the end).

**Rank screen.** The rational rank satisfies the following upper bounds, to be intersected with the exact first-descent bounds in (3) of the preceding note:
   even r:  rank E(Q) ≤ b+2w−rank J_even;
   r=1:     rank E(Q) ≤ b+2w−rank J_1;
   r=3, u restricted to W nonzero:
             rank E(Q) ≤ b+2w−1−rank J_3;
   r=3, u restricted to W zero:
             rank E(Q) ≤ b+2w+1−rank J_3.                (1)
Thus nonzero alternating rank improves some deficient-Rédei first-descent upper bounds by an even number. No claim about the distribution of this Gaussian matrix across actual T is made.

## 2. Actual K-rational squareclasses, and the rational norm constraint

Over K the curve has CM by O=Z[i]. The endomorphism λ=1+i has kernel S=(0,0) of order2, and gives the same image as the rational dual 2-isogeny E′→E after identifying E′ with E over K by scaling using (1+i)^4=−4. Hence the x-coordinate squareclass map α_K:E(K)→K^*/K^{*2} identifies E(K)/λE(K) with its image. The rank of E(K) as an O-module equals the rational rank of E(Q): over Q the free rational vector space E(K)⊗Q splits into conjugation-plus and conjugation-minus, and multiplication by i is an isomorphism between them, with the plus part exactly E(Q)⊗Q (trace). Also the torsion part of E(K)/λE(K) has order2 because on the finite torsion subgroup the kernel and cokernel sizes of λ agree and its entire kernel is {O,S}. Consequently
   |α_K(E(K))|=2^(rank E(Q)+1).
We only bound the actual image, not an assumed equality with a Gaussian Selmer upper set.

Since O is a PID, the squareclasses d of this image can be represented by
   d=i^ε (1+i)^δ 3^ζ Π π_j^{x_j} barπ_j^{bar x_j} Π (−q_j)^{y_j},
all exponents binary. At primes not dividing 2·3·T there can be no odd x-valuation: for positive valuation the term x²−BT² is a unit, for negative valuation x² dominates, so y²=x(x²−BT²) forces parity even. This accounts for the finite support; odd inert primes −q_j are primary. Multiply by the known torsion class B_0=−BT² to choose ζ=0 as a representative modulo torsion. In K its class is 3 in even colors and i·3 in odd colors (2=(1+i)²/i). The torsion squareclass is nontrivial because the factor3 is inert with valuation1.

Let s=x+bar x and h_0=bar x (column vectors of length l). The rational norm of d is the squareclass 2^δ Π p_j^{s_j}: the inert primes and 3 have square norms and i unit norm1. Because α_K is a group homomorphism compatible with conjugation, this norm is exactly α_Q(R+bar R) for a representative R∈E(K), in the rational image and hence in the exact rational Selmer table of the previous note. The equality initially follows in K*/K*² by the homomorphism; both norm classes are positive: the trace map E(C)→E(R), P↦P+bar P, has connected image containing O, hence lies in the real identity component. A positive rational number square in Q(i) is a rational square, which removes any sign ambiguity. Equivalently the isogeny connecting homomorphism commutes with corestriction (norm) on H¹. It is positive and has no 3 factor and no minus primes. That table implies:
   even r: δ=0, s∈W;
   odd r: δ=u^T s, s∈W.                                (2)
For clarity in odd r, with t=u^Ts, the rational E odd representative is (−3)^t, additionally times 3^j if r=3. Multiplying by the torsion class −6 gives all possibilities. The requirement that this particular norm is positive with no3 selects only d_0=1 if t=0 and d_0=2 if t=1; in r=3 it forces j=0. Hence the exact same modified H kernel W applies, not an extra column from color3.

## 3. Local plus-prime equations over the Gaussian field

At a primary Gaussian prime π_i over p_i the coefficient B_0=−BT² has valuation2 and the unit part is a square, since the literal congruence gives (−B/p_i)=1. The same local quartic argument as in the rational Selmer note therefore requires d to be square-residue if π_i is unselected; if selected, the quadratic bit of d/π_i is that of T/π_i plus the quartic character (B/p_i)_4=(D/p_i) from the actual congruence. Thus the diagonal coefficient for selection is
   [D/p_i]+[barπ_i/π_i]+Σ_(s|T prime,s≠p_i)[s/p_i] = G_ii,
and the offdiagonal coefficients are the appropriate Gaussian quadratic bits. In terms of s and h_0 and ζ=0, these necessary equations at the designated orientations π_i become
   A h_0+C y+G s+ ε u+δ h=0.                            (3)
Indeed the combined coefficient of h_0 for another pair is [π_j/π_i]+[barπ_j/π_i]=[p_j/p_i]; for the same pair it is G_ii+[barπ_i/π_i]=A_ii. The rational minus-prime generator contributes C. The class i has character [i/π_i]=u_i since p_i≡1 mod4. We need no additional conditions at conjugate or inert primes for an upper bound.

In odd colors replace A,C in (3) by A_*,C_* and absorb the scalar correction via u:
   ε' = ε+u^T h_0+u_−^T y.
Thus the remaining equation is
   H^T (h_0,y)+G s+ ε' u+δ h=0.                         (4)
In even colors (4) holds with ε'=ε, since then A,C already starred. The leftmost map in (4) has rank R and fiber dimension l+b−R=w+b whenever soluble.

## 4. Explicit local λ image over Q_2(i), all four colors

Put π=1+i in K_2=Q_2(i). The unit squares are {±1}U_5, where U_j=1+π^j Z_2[i]. To see this, U_1/U_2 is generated by i with i²=−1; U_2²⊂U_5 since (1+π² a)²−1=π⁴(a²−ia) has valuation≥5; and U_3²=U_5 by the integral logarithm isometry above depth2. Since residue field is F_2 the whole unit group is U_1. Thus primary U_3 has squareclass group U_3/U_5 of dimension2. It is generated by the squareclass3 (representative −3∈U_4\U_5) and p_0=−1+2i∈U_3\U_4. The full unit classes are generated by i,3,p_0. A primary unit has p_0-coordinate equal to the quadratic bit of 2 on its rational norm: N(3)=9 square, N(p_0)=5. The remaining bit is its 3-coordinate.

For each primary π_i the 3-coordinate is exactly h_i=[1+i/π_i]. This is a direct Hilbert reciprocity computation: for a primary odd Gaussian prime π_i, the local Hilbert symbol (π_i,π)_{K_2} equals the quadratic bit of π modulo π_i, since other finite odd places contribute trivially except π_i, and complex places are trivial. For 3 the associated quadratic extension K_2(sqrt3)=K_2(sqrt(−3)) is unramified (adjoining a primitive cube root), so (3,π)_{K_2} is nontrivial. For p_0 the same global reciprocity gives (p_0,π) trivial, since p_0 has norm5 and i≡3,1+i≡4 mod p_0. This proves the coordinate identity. Conjugating p_0 changes its squareclass by 5, which is class3 over K_2 (5/3 is −1 times a rational square over Q_2); therefore the conjugate primary π_i has 3-coordinate h_i+u_i. For an inert generator −q_j its p_0-coordinate is zero and 3-coordinate u_{−,j} by its rational residue modulo8. It follows that with global ζ=0, the d class locally equals
   π^δ i^ε p_0^t 3^j,
   t=u^T s, j=h^T s+u^T h_0+u_−^T y.                  (5)
The norm bit t correctly ignores the fixed π^δ factor (whose norm is2) in this stripped primary class.

The local image α(E(K_2)) has dimension EXACTLY 2. Indeed under the CM identification it is E(K_2)/λE(K_2); choose a sufficiently small formal subgroup H_0 on which λ is multiplication by 1+i in the formal logarithm. Then [H_0:λH_0]=2, and [λE:λH_0]=[E:H_0]/2 because ker λ has order2 and meets H_0 trivially. Thus [E:λE]=4. It suffices to exhibit the following independent pair of local squareclasses. Since T≡3 mod8, T/3 is a square in Q_2, so by scaling x by a square we may take T=3 for this computation. Use the same homogeneous equation V²=d U⁴+(B_0/d)W⁴ with B_0=−9B; note that scaling x by a square doesn't change the image classes.

* **Even r=2:** B_0=−27. Torsion class3 belongs. For d=i p_0=−2−i, take U=W=1; RHS is 4(11−8i)/5. This is square in K_2 since 11/5 is negative a square in Q_2 (squareclass−1), −1 is square in K_2, and the relative correction −8i/11 has valuation≥6>4 and gives a square principal unit.
* **Even r=0:** B_0=−108. For same d take U=π, W=1; RHS divided by the square4 is 2(32−11i)/5. It is square because 2i has squareclass1, −11/5≡1 mod8, and the relative correction has valuation≥10. Thus in both even colors the local image is exactly span{3,i p_0}. Equations (2),(5) imply ε=t.
* **Odd r=1:** B_0=−216. The torsion class is i·3. For d=π p_0=−3+i take U=π,W=1. Dividing RHS by the square −4π² gives −(11−48i)/5, square in K_2 because −11/5≡1 mod8 and the relative correction has valuation≥8. Thus the exact local image is span{i·3, π p_0}; using δ=t from (2), equation (5) imposes ε=j.
* **Odd r=3:** B_0=−54. Torsion class i·3 belongs; d=i with U=π,W=1 gives RHS 50i=(5π)². Thus local image is span{i,3}. This forces δ=t=0 and puts no restriction on ε,j.

All displayed squareclasses in each pair are independent by the unit and valuation description, so no unseen local candidates remain.

## 5. Matrix restrictions, counting rank, and alternating forms

For even colors, δ=0 and ε=t=u^T s, and (4) is therefore H^T(h_0,y)+(G+u u^T)s=0. It is soluble only if the latter vector annihilates W under dot product, i.e. Z^T(G+u u^T)Z kills the kernel coordinates of s. Thus s has at most w−rank J_even free bits and (h_0,y) at most w+b additional bits. We already removed one torsion bit by ζ=0; by §2 this gives the first rank bound in (1).

For odd r=1 substitute ε=j from (5), so ε'=h^T s, δ=u^T s in (4). Apply precisely the same solvability test to G+h u^T+u h^T. This yields the second bound in (1). For r=3 use s∈W_0 (δ=t=0). Equation (4) is H^T(h_0,y)+G s+ε' u=0 with ε' a free bit after the indicated bijective variable change. If u annihilates W, then s∈W and the condition on s is G restricted to W; ε' remains free. If not, W_0 has codimension1; apply the necessary annihilation test only to W_0, giving s kernel dimension w−1−rank J_3, and the remaining row in W determines ε' uniquely. Counting the same fiber w+b gives the two last bounds of (1).

For completeness G is symmetric. The offdiagonal symbols of two primary Gaussian primes satisfy quadratic reciprocity: one can also see this directly from global Hilbert reciprocity as above, since the local pairing of two primary units at K_2 is trivial (their classes generated by p_0 and3; (3,unit)=1 by unramifiedness, and (p_0,p_0)=(p_0,−1)=1). Moreover [barπ_i/π_i]=u_i: writing primary π_i=a_i+i b_i with integer a_i odd, b_i even, mod π_i the conjugate is 2a_i, and (a_i/p_i)=1 by rational quadratic reciprocity, as p_i≡b_i² mod |a_i| with gcd(a_i,b_i)=1 and p_i≡1 mod4 (sign of a_i irrelevant). Thus diag G=diag A+u. For s∈W, in even colors s^T A s=0, so s^T G s=u^T s, cancelled by s^T u u^T s. In odd colors A_*=A+u u^T and A_*s=0, so already s^T G s=0; adding h u^T+u h^T preserves this. Hence all the restricted matrices specified are alternating, and their rank deficits improve in even increments relative to the indicated baseline.

Orientation choices cause no ambiguity: swapping π_i and barπ_i changes G by E_i A+A E_i (where E_i is the i-th diagonal-coordinate projection; its diagonal cancels), and changes h by E_i u (since conjugating 1+i gives −i(1+i)). In even colors the restriction of this change to W vanishes because A kills W. In odd r=1 the relation A s=u (u^T s) on W shows the changes in G and in h u^T+u h^T cancel upon restriction. In odd r=3 A kills W_0, so the restricted change again vanishes. Thus the stated ranks are intrinsic to the given rational kernel in this calculation.

This Gaussian CM descent can reduce the first rational Selmer upper bound when a restricted alternating form has positive rank. It gives no universal bound on w, its own alternating rank, or the inert-prime count b. In particular b=1,w=0 still gives rank one in r=0,1,2 and rank ≤2 in r=3 exactly as before; for w>0 the new bounds can be stronger but need not reach rank one. Any additional computed rank-one sector inherits the actual weighted owner-image exclusion already audited. No squarefree-infinitude or isolated arbitrary-owner claim.

## 6. The counted groups are in fact exact Gaussian λ-Selmer groups

The preceding local tests suffice at all places, so the right-hand bounds in (1) equal dim_F2 Sel^(λ)(E/K)−1, not only upper bounds for the rank. This strengthens the structural result (it still does not automatically identify rational rank with Selmer rank).

First, the norm constraint (2) is necessary for ANY Gaussian isogeny Selmer class: its norm in Q*/Q*² lies in the rational isogeny Selmer group. Indeed the isogeny is defined over Q before making the CM identification, so the connecting homomorphism of the exact Galois-module sequence commutes with restriction and corestriction. Under Kummer identification H¹(μ2)=squareclasses, corestriction is the multiplicative norm, while on points the transfer is trace. At each completion the trace (including the sum of the two points at a split place) of local covering representatives supplies a rational local point with exactly that squareclass. This is the standard cohomological norm property of isogeny descent, not merely comparison after base change where a sign could be lost. Thus (2) follows from the already exact rational local table for all Gaussian Selmer classes, and conversely we impose those conditions as part of the following sufficient system.

At our designated prime π_i over each plus p_i, the necessary fourth-power/square tests deriving (3) are also sufficient by the same local argument as in the rational descent: if selected lift the unit fourth root and let V=0 in the homogeneous quartic; if unselected choose either square coefficient with the other variable zero. At the conjugate Gaussian prime the row is the same with x,bar x interchanged and h replaced, componentwise, by h+u (conjugating 1+i gives −i(1+i)); i,3 and rational minus-prime characters are unchanged. Adding the two rows gives precisely A s+δ u=0, already true by (2) and Hs=0 (in odd colors A_*s=0, so As=u(u^Ts)). Thus both oriented local rows hold.

At an inert q_j|T, all rational units are fourth powers in the residue field F_{q_j²}: since q_j≡3 mod4, (q_j²−1)/4 is a multiple of q_j−1. Whether selected or not, the corresponding local test is then that the product of the OTHER generators be a square residue (the unit part of B_0 is square, and the fourth-power character of the rational coefficient B is trivial). Its bit is C^T s+δ u_−: norm from F_{q_j²} to F_{q_j} sends either selected orientation of π_i to p_i, sends π=1+i to2, and sends rational inert generators and 3,i to squares. This row is also already satisfied by (2), Hs=0. Hensel or the square-coefficient argument again gives local sufficiency.

At the Gaussian prime3, the coefficient valuation is exactly1 (T coprime3). The local necessary/sufficient condition is that the unit part of d (after removing the uniformizer3 if selected) be a square residue, because the unit part of the curve coefficient is rational and hence square in F_9; for selected d the unit square comes from the other coefficient. The norm to F_3 is 1 automatically: in even colors every selected rational plus-prime norm p_i is 1 mod3 and δ=0, while in odd colors p_i≡(−1)^{u_i} mod3, producing the bit t=u^Ts which cancels the factor2^δ because δ=t. Inert rational factors contribute square norms. This proves the local3 test without hidden extra equations. All remaining finite primes outside 2,3,T have both coefficients units and smooth genus-one quartic reductions; over their odd residue fields of size at least5 they have a point by Hasse and hence a smooth local lift. The complex archimedean place is automatic. The local2 image has already been computed exactly in §4.

Thus the linear-algebra parameter counts in §5 are exact for Gaussian λ Selmer classes, modulo the one free torsion bit restored at the end. In particular:
   even r: dim Sel^(λ)(E/K) = 1+b+2w−rank J_even;
   r=1: dim Sel^(λ)(E/K) = 1+b+2w−rank J_1;
   r=3 with u|W≠0: dim Sel^(λ)(E/K) = b+2w−rank J_3;
   r=3 with u|W=0: dim Sel^(λ)(E/K) = 2+b+2w−rank J_3.
The exact dimensions are distinct from the proven rational ranks, and the associated Selmer defects are not assumed zero.

For comparison in r=3 when u does not annihilate W, the rational R_3 of the first-descent note necessarily equals R+1: choose w_0∈W with u^T w_0=1; then (w_0,0)∈ker H^T has nonzero pairing with the extra column v. Thus the Gaussian bound in that case improves the exact rational first-descent capacity by precisely rank J_3 (not by an additional two). No claim of a new rank-two sector from w=1 alone is needed.
