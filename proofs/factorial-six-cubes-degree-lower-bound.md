# Six distinct polynomial factorial cubes require maximal degree at least four

AI-assisted proof note, 22 December 2026. Standalone algebraic proof using the [elementary polynomial factorial grouping and residual criterion](factorial-polynomial-carry-grouping.md). It says that if a fixed product of polynomial factorials is a cube for every sufficiently large integer parameter, each nonconstant additive-shift class (polynomials differing by a constant) contains a multiple of three arguments, and after removal of class-base factorial cubes the residual polynomial times any constant factorials is a cube in Q[t]. The criterion follows from signed rational-digit carries and Schur/Hensel. This proof uses no analytic prime estimates or external abc.

## 1. Statement and reduction

Let F_1,…,F_6 be pairwise distinct rational polynomials, integer-valued with values at least 2 at all sufficiently large positive integers t, at least one nonconstant. Suppose their factorial product is a cube for all such t. We prove max_i deg F_i ≥ 4.

Each nonconstant class has size divisible by three, so there may be one class of size three, one class of size six, or two classes of three. In a class of three distinct shifts with largest argument P, write the shifts P,P-a,P-H with integers 1≤a<H. Removing (P-H)!^3 leaves
  R_P(t)=∏_{i=0}^{a-1}(P(t)-i) ∏_{i=a}^{H-1}(P(t)-i)^2.
Thus the nonzero residual levels are consecutive targets i=0,…,H−1, H≥2, with weights w_i=1 then 2, both occurring.

Any one class of three, even multiplied by fixed constant factorials, would require every distinct fibre P-i to have all root multiplicities divisible by three. Two such fibres alone cost at least 2·(2/3)deg P > deg P−1 in the derivative, impossible. A single class of six distinct shifts likewise has nonzero residual weights (modulo three) at least at its two extreme support labels; these again force two full cube fibres, impossible. Thus exactly two classes of three, all six arguments nonconstant. Let their largest arguments be P,Q, with positive leading coefficients. Residual product R_P R_Q is a cube, up to a nonzero constant.

At each root over C, define the signed visible profile as its multiplicity in R_P modulo three, retaining only residues 1 and 2; similarly for Q. Their visible root sets must coincide, with residues opposite (1 against 2). For a polynomial centre of degree ≤2, all selected roots are visible (multiplicity one or two, multiplied by a unit weight). For a cubic, only a triple root is invisible.

## 2. Positive affine relation is impossible

This lemma in fact holds for centres of any degrees. If P=λQ+μ with λ>0, use W=Q as a common polynomial coordinate. Each residual is a product of linear factors W−γ, whose ordered roots (in increasing real γ) carry weights nondecreasing from 1 to 2, each weight present. If a net exponent at some γ is nonzero modulo three, every root of W−γ must have multiplicity divisible by three. There can be at most one such γ, by the derivative budget above. Delete that possible exceptional γ from both ordered lists. The remaining sets coincide, and their weights are complementary. Because both lists are nondecreasing whereas complementary lists must go in opposite directions, both visible lists must have constant weights. They remain nonempty (each started with ≥2 labels and only one can be deleted). If one has constant weight 1 and the other constant weight 2, each had to lose its sole other-weight label at the same exceptional γ; then the first list lies strictly below γ, the second strictly above γ, impossible. This rules out positive affine relation.

## 3. A cubic-centre rigidity lemma

Let P,Q be cubic polynomials with nonzero leading coefficients (they need not both be positive in this lemma). Suppose their consecutive target profiles of lengths H,K≥2 with weights 1 then 2 have the same visible root sets and either identical or complementary visible residues. Then P,Q are affine-related.

### 3a. No selected triple-root fibre

The radical of A(P):=∏_{i=0}^{H−1}(P-i) is the entire visible set. Its degree is 3H−s_P, where s_P∈{0,1,2} is the number of selected double critical roots. (A cubic cannot have two double roots in a single fibre.) Likewise for Q. Equality of visible sets implies 3(H−K)=s_P−s_Q, hence H=K and s_P=s_Q=s. Let C_P,C_Q be monic products of their selected double roots. We have A(P)/C_P proportional to A(Q)/C_Q. Normalize P,Q to monic cubics p,q; the highest two Laurent coefficients of the logarithms of the leading-normalized expressions are unaffected by fixed target shifts, because P-i differs from P by a constant (relative error O(t^(−3))).

If s=0, write p=t³+b t²+c t+e. The coefficients of t^(−1),t^(−2) in the normalized logarithm of A(P) are H b,H(c−b²/2). Equality fixes b,c, so normalized p,q differ by a constant and P,Q are affine-related.

If s=2, C_P is proportional to P', and C_Q to Q'. The same two coefficients for A(P)/P' are (H−2/3)b and (H−1/3)c+(−H/2+2/9)b², again determining b,c; conclusion identical.

If s=1, translate the parameter to put the selected double critical root of P at 0, and let the selected double critical root of Q be z. Write monic p=t³+b t²+c t+e and q=t³+u t²+v t+f. Criticality gives c=0, 3z²+2uz+v=0. Equality of normalized log coefficients gives
  H b=H u+z,
  H(c−b²/2)=H(v−u²/2)+z²/2.
When z=0 these equations fix u=b,v=c, giving affine relation. Otherwise solve:
  b=−z(3H−1)/(2H),
  u=−z(3H+1)/(2H),
  v=z²/H.
The simple partner of the repeated root in Q's selected fibre at z is
  r=−z(H−1)/(2H),
as follows by factoring q(t)−q(z)=(t−z)²(t−r).
Both z and r are selected roots of P by equality of radicals. Thus Δ=P(0)−P(z) and E=P(0)−P(r) are integers, with |Δ|≤H−1. By the explicit p coefficients, Δ is nonzero (z≠0), and
  E/Δ=(H−1)(2H−1)/(2H²).
The reduced denominator is at least H², since numerator is coprime to H. Hence H² divides every nonzero possible Δ, impossible. This excludes z≠0 and completes the no-hidden case.

### 3b. Selected triple-root fibre

A cubic with a selected triple root is λ(t−c)^3+constant. Its triple root is invisible and all other selected fibres have only simple roots. Its visible degree has loss 3 compared with 3H. Equality of visible counts implies either both have a selected triple fibre and H=K, or one has selected triple fibre and one no selected repeated roots (loss 0) with lengths differing by one. In both cases every visible root is simple.

Match visible fibres by their weights (same weights if same profile, opposite if complementary). For either weight class with nonempty visible root set, the product of all its selected visible fibres on the P side is proportional to the corresponding product on the Q side. There are equally many such fibres because each cubic fibre has three simple roots. Comparing the two highest normalized Laurent coefficients as in s=0 gives monic cubic t²,t coefficients equal. Hence P,Q are affine-related. At least one class is nonempty since H≥2 and at most one fibre is invisible.

This completes the rigidity lemma.

## 4. Degree cases at most three

- **Both linear:** affine-related with positive slope; §2.
- **Both quadratic:** their visible root sets (all roots) are finite and invariant under reflection about their respective vertices. If the vertices differ, composition of these reflections gives a nonzero translation preserving a finite nonempty set, impossible. Same vertex implies positive affine relation; §2.
- **Both cubic:** §3 with complementary residues, then §2 (positive leading coefficients).
- **Quadratic and linear:** use linear variable V as parameter. The quadratic's entire signed residue profile is invariant under reflection around its vertex (paired roots have equal multiplicity, including the vertex if selected). Yet to cancel the linear residual profile, the quadratic visible roots, in increasing order, must carry residue 2 then 1, both present. A reflected finite ordered list with invariant residues cannot have both a 2-block followed by a 1-block. Contradiction.
- **Cubic and quadratic:** translate so quadratic vertex is c. Its signed profile invariant under t↦2c−t makes the cubic P and reflected P*(t)=P(2c−t) have identical signed profiles. Apply §3 with identical residues (leading signs immaterial in lemma): P* affine-related to P, and because their leading signs are opposite and magnitudes equal, P*=constant−P. Thus the visible target levels of P invariant under reversal about half that constant. At mirrored visible fibres, root multiplicities remain the same and are 1 or 2, so the weights must be equal mod3, hence equal. But weights nondecreasing from 1 to2 cannot be invariant under reversal if both are visible. The only chance to have one weight entirely invisible is a sole triple-root fibre at an endpoint of the full target interval; its location is at the reflection midpoint because the centre is reflected to itself, hence cannot be an endpoint when H≥2. Contradiction.
- **Cubic and linear:** use the increasing affine linear centre V as parameter, so P(V) is a cubic with positive leading coefficient. Its signed roots all must be real integer target labels of the lower linear profile, and in increasing order carry residue 2 then 1, both present. If any selected cubic fibre is squarefree, its three simple roots are real and all lie in a single plateau (right plateau if its weight is 1, left plateau if weight 2). Rolle gives two real critical points strictly between its extreme roots, with first local max above that level and last local min below it. If regular level has weight1, any selected higher weight2 level has a simple rightmost root on final increasing branch strictly farther right, requiring the opposite left plateau, contradiction. If regular level has weight2, any selected lower weight1 level has a simple leftmost root on first increasing branch strictly farther left, requiring right plateau, contradiction. Thus all selected levels critical. Since there are ≥2 distinct selected levels and cubic has at most two critical values, exactly two: the minimum then maximum, corresponding weights1,2. Both extrema real (otherwise a real selected target with conjugate repeated roots would exceed cubic degree). The minimum fibre has a double root at right and simple root left; weight1 therefore gives visible residues 1 at left and 2 at right, contrary to required decreasing profile. Contradiction.

Every max-degree ≤3 case is excluded, proving the theorem.

## Scope

The [explicit six-distinct family](factorial-polynomial-sharp-six-cubes.md) has max degree six, e.g. V=t³, N=(V+1)(V+2)/2 and upper N,N−1,N−2, lower V,V+2,V+3; direct factor expansion gives cube. Thus minimum possible maximal polynomial degree lies in {4,5,6}. No assertion about excluding all degree4/5 templates yet. The cases of maximal degree four and five remain unresolved here. This is an adjacent factorial-power result, not a solution of Erdős #1102. The case analysis and algebra were checked independently by AI reasoning; no human verification or priority claim.

