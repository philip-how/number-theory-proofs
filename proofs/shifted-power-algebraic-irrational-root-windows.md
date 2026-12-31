# Actual shifted-power owner windows at algebraic irrational centers

31 December 2026. Companion to the [exponential rational root-window result](shifted-power-exponential-root-window-ridout.md). This is genuinely a broader center family, with a smaller but still exponential width; classical p-adic Subspace theorem and Ridout, ineffective.

## Theorem
Fix integers A≥2, k≥3 and signed nonzero c, a fixed positive algebraic real r (irrational allowed), constants C>0 and 0<ε<1/3. For all sufficiently large n, no actual B^(k−1)|A^n+c with J=(A^n+c)/B^(k−1)>0 has
|J−rB|≤C B^(1/3−ε).
Equivalently every actual B lies outside
|B−(A^n/r)^(1/k)|≤C (A^n/r)^((1/3−ε)/k).
For rational r the prior stronger exponent 1/2−ε already holds. The new assertion covers all fixed positive algebraic irrational centers, with no hypothesis of algebraic degree, integrality, primality of B, or squarefreeness of the cofactor. For k=3 it is an exact actual square-owner window exclusion. Fixed finite menus of algebraic r are allowed; not a varying-height center theorem.

## Three-coordinate approximation
Assume a sequence n→∞ of counterexamples; B→∞ because otherwise J bounded. Put d=J−rB, so J=rB+o(B), and B≍P=(A^n/r)^(1/k). Completing the root over R gives w=B+d/(kr) and
r w^k=A^n+c+O(B^(k−2)d²),
hence |w−P|≪B^(1−k)+d²/B. (For d negative use the same binomial expansion; |d|/B→0.)

Pass to a subsequence with n=km+j, 0≤j<k fixed. Write Y=A^m, α=(A^j/r)^(1/k), so P=αY and B/Y→α. Consider the integer vector X=(B,J,Y), max norm ≍B, and the following three independent linear forms over algebraic numbers at the real place:
L_1(X)=((k−1)/k)B+J/(kr)−αY=w−P,
L_2(X)=J−rB=d,
L_3(X)=B.
Independence follows from α≠0 (the determinant in coordinate order B,J,Y is ±α). For each finite p|A choose the ordinary coordinate forms B,J,Y, all independent. Use the usual normalized p-adic absolute value on rational numbers. Their product over finite p is at most ∏|Y|_p=Y^-1 since B,J integers and Y=A^m. Thus the whole product of these three forms at all chosen places satisfies
∏_(v∈{∞}∪{p|A}) ∏_(i=1)^3 |L_{i,v}(X)|_v
≪ |w−P| |d| B/Y
≪ |d|³/B + |d| B^(1−k)
≪ B^(−3ε)+B^(1+1/3−ε−k)→0 as a fixed negative power of B.
For large B the bound is < B^(−δ) for some δ>0 fixed, e.g. any δ<min(3ε,k−4/3+ε).

Apply the p-adic Subspace theorem of Schlickewei (classical extension of Schmidt): for fixed linearly independent algebraic forms at a finite set of places including infinity, primitive integer vectors with product of values < max norm^(−δ') lie in finitely many proper rational linear subspaces, for every δ'>0. One statement for rational integer vectors is in J.-H. Evertse's lecture note *The p-adic Subspace Theorem* (2011), p.1, https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf ; original foundational result H.P. Schlickewei, *The p-adic Thue-Siegel-Roth-Schmidt theorem*, Arch. Math. 29 (1977), 267–270. The classical theorem is invoked, not a new proof of it.

For precision our X may not be primitive. Divide by g=gcd(B,J,Y) and set X'=X/g. Whole product scales by g^(−3)∏_(p|A)|g|_p^(−3)≤1, because the A-supported part of g is ≤g. Also ∥X'∥≤∥X∥≍B. Thus the power-saving inequality still meets the primitive theorem's condition for a smaller fixed δ' and sufficiently large B. If X' stays bounded, finitely many directions already suffice. If any form vanishes exactly, its integer solutions lie in a proper rational subspace: a nonzero algebraic linear form restricted to rational coordinates is a nonzero Q-linear map. Hence either way all counterexamples lie in finitely many rational proper subspaces. Every such subspace is contained in a rational hyperplane. Some fixed nonzero rational relation
u B+v J+w_0 Y=0
therefore holds on an infinite subsequence.

## Elimination of every rational plane
Assume r irrational (rational case already handled by stronger prior note), so α irrational as α^k=A^j/r. If v=0, then B/Y is a fixed rational (the nonzero relation cannot have u=0 alone since Y>0), contradicting limit α. Hence v≠0 and J=λ B+μ Y with fixed rationals λ,μ. Dividing actual equality B^(k−1)J=A^jY^k+c by Y^k gives
f(B/Y)=c/Y^k,
f(Z)=λ Z^k+μ Z^(k−1)−A^j.
The limit α is nonzero and f(α)=0. The derivative f'(Z)=Z^(k−2)(kλ Z+(k−1)μ) has no nonzero irrational root: λ,μ rational and not both zero, with obvious simple cases if one vanishes. Thus α is a simple root and |B/Y−α|≪Y^(−k) (mean value near root; the weaker root-multiplicity≤2 bound would also suffice for k≥3). B/Y rational never equals irrational α. Its reduced denominator divides Y=A^m, completely supported on S={p|A}. Ridout gives
|B/Y−α|≫ Q^(−1−ξ) ≥Y^(−1−ξ)
for any fixed ξ>0, since Q≤Y and outside denominator part1. Choose ξ<k−1 to contradict simple-root upper bound. This eliminates every plane subsequence and proves the theorem.

For the owner-center formulation, as in prior rational window, function (A^n+c)/B^(k−1)−rB has uniformly bounded derivative near P and value c/P^(k−1) there. The indicated B-window implies the preceding J-window with another fixed constant. This proves equivalence in the sense of exclusion up to fixed constants.

## Scope and overlap
Prior rational exponential-root-window method completed the algebraic root by w rational, and therefore required rational center coefficient r. Here w algebraic, so we keep three integer coordinates and use the S-adic Subspace theorem, then rule out every exceptional rational relation by exact equality and Ridout. This covers arbitrary fixed algebraic irrational r at a smaller but still exponential width. It says nothing about an arbitrary actual owner's location relative to irrational centers, and does not give generic singleton exclusion or fixed-shift squarefree infinitude.