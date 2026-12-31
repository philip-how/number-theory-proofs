# Arbitrary mixed shifted-power qth ratios: simultaneous archimedean and p-adic gap

31 December 2026. **Alternative short proof, not a stronger result:** the [earlier comparable power-class theorem, §6](shifted-power-comparable-powerclass-dissociation-and-cofactor-rigidity.md#6-general-polynomial-and-higher-power-classes) already implies divergence of the height ratio for nonproportional fixed-q collisions. The inequality here is a more direct three-coordinate Subspace theorem bound, not an improvement of that theorem. It is independent of same-qth-power-class and local alignment hypotheses. Let a≥2,c,d fixed nonzero signed integers and q≥2 any fixed integer. For m>n sufficiently large suppose the positive rational ratio (a^m+c)/(a^n+d) is (x/y)^q with coprime positive integers x,y. Put g=gcd(a^m+c,a^n+d)>0, k=m−n. Apart from exact proportional pairs c=a^k d, necessarily
k − (2q−3)n − 3 log_a g ≥ −o(n).
In particular m/n≥2q−2−o(1). For q=2 this gives m≥(2−o(1))n, requiring no agreement between the shifts' rational square classes and no simultaneous local sign alignment. This is a pairwise higher-power-kernel gap, not a singleton square-owner exclusion.

## Bounded gaps

An infinite nonproportional sequence with bounded k has fixed k after subsequence. Then g divides the fixed nonzero integer c−a^k d, so g fixed on a further subsequence. We have g y^q=a^n+d. Pass to n residue j mod q, set Y=a^floor(n/q), A=a^j; then g y^q=A Y^q+d. The smooth projective Fermat-type curve (degree q with all coefficients nonzero) has at least q distinct geometric affine points over Y=0 and q distinct points at infinity; these are disjoint, all punctures of the affine torus restriction where y,Y,Y^−1 are integral outside the fixed base primes. Indeed affine smoothness follows since simultaneous partial vanishing would require y=Y=0 but d nonzero, and projective gradient cannot vanish anywhere. The line Y=0 in affine chart gives q simple nonzero y roots; infinity equation g y^q=A Y^q gives q distinct points, each pole of Y in affine expression. Thus by Siegel S-integral point theorem the sequence is finite (for q=2 genus0 with ≥4 punctures is enough). Exact proportional case has ratio a^k and is a qth power only if a^k itself is a rational qth power, and is explicitly excluded. Hence any nonproportional infinite counterexample sequence can be assumed k→∞.

## Three-dimensional fixed linear forms

Write k=qℓ+r with 0≤r<q fixed after subsequence; ℓ→∞. Let R=x/y, α=a^(r/q)>0 fixed real algebraic number, Z=a^ℓ y. Then
|R/a^ℓ−α| ≪ a^−n,
since R/a^ℓ=α[(1+c a^−m)/(1+d a^−n)]^(1/q), and for large n both parenthesized terms positive near 1. Consequently the primitive integer vector (x,y,Z) (gcd(x,y)=1) has archimedean product for independent forms X−α Z,Y,Z at most
O(a^(2ℓ) y³ a^−n).
Its height is ≪a^(m/q), since x^q=(a^m+c)/g and y^q=(a^n+d)/g.

For every p|a, v_p(R)=(v_p(c)−v_p(d))/q fixed for large rows, since v_p(a^m+c)=v_p(c) and similarly denominator. If this is nonintegral there are no such rows. Otherwise x,y coprime implies their p-valuations bounded individually. The rational R lie in a compact p-adic annulus of Q_p; by subsequences over finitely many base primes assume R converges p-adically to a fixed C_p∈Q_p with C_p^q=c/d, since R^q=(a^m+c)/(a^n+d)→c/d. Each C_p is algebraic over Q, nonzero. Factorization of R^q−C_p^q by R−C_p leaves a second factor tending to q C_p^(q−1)≠0; thus
v_p(R−C_p)≥n v_p(a)−O(1),
and equality up to O(1) if not proportional, since k→∞ gives v_p(d a^m−c a^n)=n v_p(a)+v_p(c) eventually. The independent forms X−C_p Y,Y,Z at p have product of normalized p-adic absolute values ≪_p |a|_p^(n+ℓ) (fixed x,y valuations absorbed). Multiply over all base p and use ∏_{p|a}|a|_p=a^−1. The full S-adic product over infinity and these base primes is
≪ a^ℓ y³ a^−2n
≪ g^(−3/q) a^([k−(2q−3)n]/q).
These are fixed algebraic local linear forms on rational vectors, permitted in the p-adic Subspace theorem.

If the theorem's claimed bound fails by ε n for some fixed ε>0 on an infinite sequence, the last product is ≪a^−εn/q. Also g≤a^n+|d|, so k≤(2q)n+O(1), hence m=O(n) and the primitive vector height ≤a^O(n). The inequality is a fixed strict power saving in height. Apply S-adic Subspace theorem: an infinite subsequence lies in one proper rational linear subspace, giving fixed relation A x+B y+C Z=0 with rational coefficients not all zero.

## Eliminate the exceptional relation

Divide by y to get A R+B+C a^ℓ=0. As ℓ→∞, A≠0 (otherwise B+C a^ℓ cannot vanish infinitely). Thus R=u a^ℓ+v, fixed rationals u,v. At infinity R/a^ℓ→α, so u=α≠0 (in particular α rational). At each p|a, R→v, hence v=C_p and v^q=c/d, v≠0. Compare valuations at any fixed p|a:
(R^q−v^q) = (u a^ℓ) × factor tending to q v^(q−1)≠0,
so v_p(R^q−v^q)=ℓ v_p(a)+O(1). But from exact ratio and k→∞ the same valuation is n v_p(a)+O(1). Therefore ℓ=n+O(1); pass to ℓ=n+s fixed integer difference. Then m=n+qℓ+r=(q+1)n+qs+r. Put W=a^n, u'=u a^s≠0. The exact equality
(W+d)(u' W+v)^q=a^(qs+r) W^(q+1)+c
holds at infinitely many W, so is a polynomial identity over Q. RHS is squarefree over the algebraic closure because c≠0 and its derivative vanishes only at W=0, which is not a root. LHS has a root at −v/u' of multiplicity at least q≥2. Contradiction. This eliminates the subspace and proves the bound.

All fixed finite prime local form coefficients can be selected by one subsequence; no sign matching or rational root of c/d is assumed. Cases with a nonprincipal local q-root are handled by fixed algebraic C_p directly. Fixed q only: degrees vary if q grows, so no uniform-growing-q claim. Same-class Padé theorem remains stronger where applicable (all nonproportional m/n excluded). Here arbitrary shifts, arbitrary base, and potentially multiplicatively incompatible sign choices are allowed, at the cost of a gap rather than full separation. No fixed-shift squarefree-infinitude result follows.