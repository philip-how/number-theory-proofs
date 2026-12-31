# Exponentially large excluded root windows for actual shifted-power owners

AI-assisted mathematical note, 31 December 2026. Unconditional classical Ridout; ineffective in the irrational phase. This improves the repository's earlier polynomial-width root-window result, while remaining a specific owner-shape restriction.

## Theorem
Fix an integer A≥2, a signed nonzero integer c, an integer k≥3, positive rational r, a real 0<ε<1/2, and a fixed C>0. For all sufficiently large n there is no positive integer B with
B^(k−1) | A^n+c,    J=(A^n+c)/B^(k−1)>0,
such that
|J−r B|≤C B^(1/2−ε).
In particular, letting P_n=(A^n/r)^(1/k), every actual (k−1)-st power divisor B lies outside
|B−P_n|≤C P_n^(1/2−ε)
for all sufficiently large n. A fixed finite menu of r is allowed uniformly. For k=3 this is an exponentially wide root exclusion at actual square owners B=p, including ordinary and Wieferich prime owners and arbitrary composite removed square divisors, without requiring the ordinary cofactor J squarefree. On exponent scale the excluded window has width ≍A^{(1/2−ε)n/k}, rather than only a polynomial in n.

The result is not an exclusion of all actual square owners: their cofactors need not be close to any member of the fixed rational linear menu.

## Proof by completing the root
Set d=J−r B, a rational whose denominator divides the fixed denominator of r. The hypothesized relation makes d=o(B), and
A^n+c = B^(k−1)J = r B^k + d B^(k−1).
For sufficiently large n, B→∞: otherwise J→∞ while |J−rB| bounded along a bounded B subsequence. Consequently B≍A^(n/k).

Put w=B+d/(k r), a positive rational with denominator bounded by an integer depending only k,r. Expand exactly by the binomial theorem:
r w^k = A^n+c+[(k−1)/(2k r)] B^(k−2)d² + E,
where |E|≪_{k,r} B^(k−3)|d|³ for |d|/B sufficiently small. (The first two terms of the binomial expansion are precisely rB^k+d B^(k−1), and higher terms give the indicated error.) The mean-value theorem for the kth power, between w≍B and P_n≍B, gives
|w−P_n| ≪_{A,c,k,r} [1+B^(k−2)d²]/B^(k−1)
           ≪_{A,c,k,r,C} B^{-2ε}.
The c term is absorbed as k≥3 and 2ε<1.

Write n=k m+j, 0≤j<k, and α_j=(A^j/r)^(1/k)>0, so P_n=α_j A^m. The rational x=w/A^m has reduced denominator Q dividing D A^m for a fixed integer D depending only k,r; its part Q_* coprime to the prime support S of A divides D. Also x remains bounded away from zero and infinity. For irrational α_j, classical Ridout's theorem (D. Ridout, Rational approximations to algebraic numbers, Mathematika 4 (1957), 125–131, DOI 10.1112/S0025579300001182) gives, for every fixed ξ>0 and x≠α_j,
|x−α_j| ≫_(α_j,S,ξ) Q^{-1−ξ}/Q_*.
Indeed the S-adic product in Ridout's inequality is at most Q_*/Q, and any finitely many exceptions can be absorbed in the constant since α_j irrational. Hence
|w−P_n| = A^m |x−α_j| ≫ A^{-mξ} ≍ B^{-ξ}.
Choosing ξ<2ε contradicts the preceding upper bound. Constants are uniform across the finite j and rational r menus, though Ridout is generally ineffective. If α_j is rational, then unequal w and P_n are rationals with fixed bounded denominators, so |w−P_n|≫1, also impossible. Thus only exact equality w=P_n could survive the estimates.

Equality gives
0=c+[(k−1)/(2k r)] B^(k−2)d²+E.
If d=0 this forces c=0, forbidden. Otherwise d has fixed bounded denominator, so |d|≫1. The displayed positive leading term tends to infinity because k≥3; E is o(B^(k−2)d²) since d=o(B). Therefore it cannot cancel either the higher terms or fixed c. This contradiction proves the cofactor assertion.

For the owner-center version, suppose |B−P_n|≤C P_n^(1/2−ε). Then B≍P_n and
J−rB=(A^n+c)/B^(k−1)−rB.
As a function of B near P_n, its derivative is −(k−1)(A^n+c)B^{-k}−r=O_{k,r}(1). Its value at P_n is c/P_n^(k−1). Hence the mean-value theorem gives |J−rB|≪_{k,r,c,C}P_n^(1/2−ε)≍B^(1/2−ε), contradicted by the cofactor assertion (which allows any fixed constant C). This proves the window result.

## Overlap and scope
The preceding [root-window exclusion](shifted-power-root-window-exclusion.md) uses bounded-degree class-number/regulator and logarithm estimates to exclude p^(k−1)|A^n+c with p within c_* n^{2/k}/log² n of a fixed root center. The present root-completion/Ridout argument reaches exponentially larger windows, though not effectively; it does not claim a new general Ridout theorem. The preceding [rational near-power cofactor gap](shifted-power-rational-near-power-cofactor-gap.md) imposes rth-root approximation with r dividing removed depth e; here the root degree k is one larger than the removed depth k−1 and the cofactor variable equals the actual removed divisor, so its statement does not directly cover this completion. The moving polynomial cofactor rigidity note mostly treats subexponential B and a separate free variable Y; the present window explicitly occurs at full exponential B and uses bounded-denominator shift completion.

There is no assumption that arbitrary actual cofactor J lies near a fixed multiple of B. For singleton p²J, squarefree J does not itself impose that condition. No generic square-owner exclusion or fixed-shift squarefree-infinitude conclusion follows. The earlier near-cubic perfect-power ratio theorem does not supply a direct further singleton restriction when the parity kernel is fresh; no such claim is made.
