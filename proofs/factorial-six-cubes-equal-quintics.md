# Equal quintic centres cannot realize the six-factorial cube pattern

AI-assisted proof note, 22 December 2026. Use the [additive-class grouping criterion](factorial-polynomial-carry-grouping.md) and the [six-factor reduction](factorial-six-cubes-degree-lower-bound.md). After removing base factorial cubes, two groups of three give centres \(P,Q\) with consecutive integer targets, sizes \(H,K\ge2\), weights 1 followed by 2. A root is visible when its multiplicity times its weight is nonzero modulo 3; the two visible sets must match with complementary residues. Positive-affine-related centres are impossible by ordered weights. This note proves equal quintic rigidity, including the hidden cases required for reflecting a quintic against a quadratic centre.

If both have full visible preimage sets, [Pakovich, Corollary 1](https://arxiv.org/pdf/math/0603452) gives affine relation. We now consider invisible roots, which at degree five are necessarily triple roots. Each hidden root is rational (a rational polynomial at a rational target cannot have two conjugate triple roots). A visible-degree loss is the full multiplicity removed minus its visible contribution. No hidden root gives loss \(0,\ldots,4\); exactly one hidden gives \(3,4,5\) and two hidden give \(6\). Thus visible count is \(5H-\text{loss}\).

## 1. Equal hidden losses and equal target lengths

Here the conclusion is actually affine relation or impossibility for identical **or** complementary visible profiles, without any assumption on the signs of the leading coefficients. Normalize the centres to monic polynomials \(p,q\). The visible radical of a full target product of \(P\) is obtained by dividing it by the repeated-root correction \(C_P\). Equality of radicals up to a constant implies equality of their normalized formal logarithmic Laurent expansions at infinity. The first four negative-power coefficients from the full target product are \(H\) times the corresponding coefficients of \(\log p\): translation by a fixed target first affects order five.

### Two hidden triples (loss 6)

The derivative of \(p\) is \(5(t-\alpha)^2(t-\beta)^2\); the correction is \((t-\alpha)^3(t-\beta)^3\). The first coefficient of the radical logarithm is \((-5H/2+3)(\alpha+\beta)\), determining their sum. The coefficient of \(\alpha\beta\) in the second coefficient is \(10H/3-3\), nonzero. Both symmetric functions are therefore determined by the radical. The monic centres differ by a constant, giving affine relation.

### One hidden triple, loss 3

If the hidden root coincides in the two polynomials then the corrections coincide, so the first four log coefficients give affine relation. Otherwise normalize their respective rational hidden roots to 0 and 1 using a common affine variable. Write \(p=t^5+bt^4+ct^3+\text{constant}\). The first four coefficients of \(q\) are forced by
\[
     q(t)=p(t)(1-1/t)^{3/H}+O(1).
\]
The equations \(q'(1)=q''(1)=0\) are linear in \(b,c\), with determinant \(-3(H-1)^2(2H-3)(4H-3)/(2H^4)\ne0\). Their solution is
\[
 b=-(5H-3)/(2H),\quad c=(5H-3)(4H-3)/(12H^2),
                \qquad q(t)=-p(1-t)+\text{constant}.
\]
The hidden fibre of \(P\) has the two visible partner roots of \(t^2+bt+c\); its discriminant is \((5H-3)(3-H)/(12H^2)\). At \(H=3\) the double partner contradicts loss 3. At \(H=2\) the discriminant \(7/48\) is nonsquare, and at \(H\ge4\) it is negative. The two conjugate roots must both have rational \(Q\)-values, but the coefficient of \(t\) in the remainder of \(-p(1-t)\) modulo their quadratic is
\[
              -\frac{3(H-3)(H-1)(2H-3)}{8H^4}\ne0,
\]
a contradiction.

### One hidden triple, loss 5

The correction is \((t-\alpha)p'/5\), since every remaining derivative root is selected. Coincident hidden roots again give affine relation by triangular comparison of the log coefficients (the coefficient at index \(j\) is \(H-(5-j)/5\)). For distinct roots 0 and 1, use the same monic \(p=t^5+bt^4+ct^3+\text{constant}\). Compare normalized Laurent coefficients through order four of
\[
                   \frac{p^H}{t p'},\qquad
                   \frac{q^H}{(t-1)q'} .
\]
After determining the four nonconstant coefficients of \(q\), eliminate \(c\) from \(q'(1)=q''(1)=0\). The resultant has a linear factor \((10H-8)b+25H-25\) and a quadratic factor in \(b\) whose discriminant has strictly negative coefficients as a polynomial in \(H-2\). The scalar factors are nonzero for \(H\ge2\). Thus the real solution requires
\[
 b=\frac{25(1-H)}{2(5H-4)},\quad
 c=\frac{25(H-1)(1500H^3-3875H^2+3145H-768)}
           {12(5H-4)^2(75H^2-115H+36)}.
\]
The coefficient of \(c\) in the second derivative equation after substituting \(b\) is \(2(75H^2-115H+36)/((5H-4)(5H-2))\ne0\). Again \(q=-p(1-t)+\text{constant}\). The discriminant of the partner quadratic is negative; the linear remainder coefficient is nonzero (its numerator and denominator have strict signs after substituting \(H=2+z,\ z\ge0\)). Both statements, and the displayed elimination identities including the discriminant test, are checked exactly in [the reproducible symbolic checker](../checks/factorial-equal-quintic-check.py). The conjugate visible partners cannot both have rational \(Q\)-values.

### One hidden triple, loss 4

There is one additional selected double root on each side; it is rational since it is the unique double root of its rational target fibre. We first bound \(H\). For non-affine quintics, the field index \([\mathbb C(t):\mathbb C(P,Q)]\) divides 5, and index 5 would imply affine relation. Thus the two divided differences have no common curve component. Subtract the leading multiple of one centre from the other; their divided differences have degrees at most 4 and 3. Bézout gives at most 12 ordered pairs of distinct points with the same values of both centres. Each nonreal visible root yields such an ordered pair with its complex conjugate. A quintic with one hidden triple has at most two remaining simple critical points; every other selected fibre has at least two distinct nonreal visible roots (also when the two other critical roots form a conjugate pair). Therefore \(2(H-1)\le12\), or \(2\le H\le7\).

If the hidden roots coincide, normalize them to 0 and the first selected double to 1. Write \(p=t^5+bt^4+ct^3+\cdots\) with \(c=-(5+4b)/3\). Let the other selected double be \(y\). Expand
\[
                   q=p((t-y)/(t-1))^{1/H}+O(1).
\]
The two resultants in \(b\), from \(q'(0),q''(0)\) and from \(q'(0),q'(y)\), have polynomial gcd proportional to \((y-1)^2\) for each \(H=2,\ldots,7\). Hence \(y=1\), corrections coincide and affinity follows.

If the hidden roots are distinct, normalize them to 0,1 and the selected double roots to rational \(x,y\). They are not 0 or 1: a root visible on one side cannot be hidden on the other. If \(x=y\), the loss-3 expansion applies; its exceptional \(H=3\) partner double occurs at 1, hidden on the other side, also impossible. Otherwise put \(c=-x(5x+4b)/3\) and use
\[
       q=p\left(\frac{(t-1)^3(t-y)}{t^3(t-x)}\right)^{1/H}+O(1).
\]
The series coefficients \(A_i\) of the parenthesized factor raised to \(1/H\) are exact polynomials in \(x,y\) for each fixed \(H\), computed by \(A_0=1\), \(jA_j=\sum_{\ell=1}^j(x^\ell-y^\ell-3)A_{j-\ell}/H\). Use them for the first four leading coefficients of \(q\). From \(q'(1)=q''(1)=q'(y)=0\) eliminate \(b\) pairwise and then \(y\). Removing only factors \(x,y,x-1,y-1,x-y\), which cannot vanish, the exact rational roots in \(x\) are: \(0,1\) for \(H=2\); \(1,4\) for \(H=3\); none for \(H=4,5,6,7\). At \(H=3,x=4\), the only rational common root in \(y\) is 1, forbidden. These finite eliminations are checked in the same [symbolic checker](../checks/factorial-equal-quintic-check.py), using exact rational polynomial resultants and rational-root calculations.

This completes equal hidden-loss cases, independently of how visible residues are matched.

## 2. One hidden centre, one full visible centre

The common visible count and the possible losses force equal lengths and loss 3 or 4, or hidden-side length one larger and losses respectively \((5,0)\) or \((6,1)\). The Bézout bound above gives hidden-side length at most 7, or at most 4 when both triples are hidden (then each other fibre has four nonreal roots). The full-side length is at most 7 as well.

Apply the [exact signed real-root profile filter](../checks/factorial-signed-real-profile-filter.cjs), described in the unequal-degree proof. Its input bounds and complementary-profile conditions yield only \((H,K)=(2,2),(3,3),(4,4)\). The first is the already excluded two-consecutive-triple pattern. For the latter two, every hidden centre has one triple and one additional double (loss 4), and every full visible centre has either a single quintuple fibre or two nonreal conjugate double pairs at distinct selected levels.

The second alternative is impossible by a direct Chebyshev identity. If \(Q-A=\lambda(t-r_1)U^2,\ Q-B=\lambda(t-r_2)V^2\) with two double roots each and simple real partners \(r_1,r_2\), then \(Q'=5\lambda UV\) and \((Q-A)(Q-B)=(t-r_1)(t-r_2)(Q')^2/25\). Differentiation and real affine normalization of \(r_1,r_2\) to the endpoints of \([-1,1]\) give the Chebyshev differential equation of degree five; coefficient comparison gives a multiple of \(T_5\), whose critical roots are real. This contradicts both double pairs being nonreal.

In the quintuple case the full visible set is invariant under rotation of order five about a rational centre; normalize that centre to 0. In the hidden polynomial let \(\alpha\) be the triple root, \(\beta,\gamma\) its partner pair, \(\delta\) the selected double. Rotational invariance gives vanishing visible power sums through index 4:
\[
 3(H-1)\alpha^j+H(\beta^j+\gamma^j)-\delta^j=0,\quad j=1,2,3,4.
\]
With the zeroth moment add mass \(-(5H-4)\) at 0. This is a signed measure on at most five distinct complex nodes with all moments of orders 0 through 4 zero, so its weights vanish by the Vandermonde determinant. A positive weight at a nonzero node, at least \(H>1\), cannot be cancelled by the single negative mass of size 1 at \(\delta\). Thus all nodes would have to equal 0, contrary to the distinct critical roots. No one-hidden/full pair exists.

Together these cases prove the equal quintic exclusion. The symbolic and profile checks are finite exact algebra, not numerical tests. The proof is AI-assisted and does not assert independent human or Lean verification.
