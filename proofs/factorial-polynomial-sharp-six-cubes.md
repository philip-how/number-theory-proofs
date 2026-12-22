# Six distinct polynomial factorials give cubes, and the polynomial minimum is six

AI-assisted proof note, 22 December 2026.

For each integer \(t\ge2\) define
\[
 V=t^3,\qquad N=\frac{(V+1)(V+2)}2.
\]
Then the six distinct factorials
\[
               V!,\ (V+2)!,\ (V+3)!,\
                    (N-2)!,\ (N-1)!,\ N!
\]
have a product which is the integer cube
\[
 \boxed{\displaystyle
 V!(V+2)!(V+3)!(N-2)!(N-1)!N!
  =\left((N-2)!V!\,
              \frac{t^2(V+1)(V+2)(V+3)}2\right)^3.}
                                                               \tag{1}
\]
In particular, the largest argument is \((t^3+1)(t^3+2)/2\).

**Sharpness, in the polynomial-template class.** Six is the exact minimum number of distinct factorials with polynomial arguments, all taking positive integral values for sufficiently large integer parameter \(t\), at least one nonconstant, whose product is a cube for every sufficiently large integer \(t\). The upper bound (1) is elementary; the lower bound is unconditional. We give a route using the [pointwise bounded-bank support theorem](factorial-short-blocks-yudin-question-8-2.md), and the independent [elementary carry grouping theorem](factorial-polynomial-carry-grouping.md) proves the same grouping step without prime equidistribution or abc. The lower bound also permits fixed constant factorial arguments.

More generally, for every integer \(r\ge3\), at least \(2r\) nonconstant factorial arguments are necessary in such a distinct polynomial template for \(r\)-th powers, even if extra constant factorial arguments are permitted. Thus (1) attains the general lower bound for cubes. For \(r=2\), a square already occurs with the two polynomial arguments \(t^2,t^2-1\); the lower bound \(2r\) is particular to \(r\ge3\).

This improves the number of factors in our [nine-factor consecutive polynomial construction](factorial-multiblock-upper-tightness.md#4-an-explicit-non-affine-nine-factor-family-and-sharp-polynomial-consecutive-triple-count) by allowing a gap in the lower triple. It is not in the affine-template class, whose [minimum for cubes is fifteen](factorial-affine-sharp-cubes.md). Context and previous constructions: Bérczes–Dujella–Hajdu–Saradha–Tijdeman, [*Products of factorials which are powers*, Acta Arith. 190 (2019), Theorems 2.1, 2.2 and 4.2](https://math.unideb.hu/sites/default/files/inline-files/bdhst_revised2.pdf), and [Yudin, Appendix A](https://arxiv.org/html/2610.01899v1#A1). The original Erdős–Graham paper raised factorial-power questions beyond squares on [p. 354](https://www.renyi.hu/~p_erdos/1976-25.pdf#page=18). We make no priority claim for the identity; the cited works provide the context and different constructions. This is not a solution to the fixed-shift squarefreeness cases of Erdős #1102.

## 1. The identity

Since \(N-1=V(V+3)/2\), stripping the cube \(((N-2)!V!)^3\) from the left-hand side gives
\[
 \begin{aligned}
 N(N-1)^2(V+1)^2(V+2)^2(V+3)
  &=\frac{V^2 (V+1)^3(V+2)^3(V+3)^3}{8}\\
  &=\left(\frac{t^2(V+1)(V+2)(V+3)}2\right)^3.
 \end{aligned}
\]
The last quantity inside the cube is an integer, since \((V+1)(V+2)\) is even. For \(V\ge8\), \(N-2>V+3\), so all six arguments are distinct, at least two, and increase without bound. Equivalently, the residual rational factors satisfy
\[
       \frac{N}{N-1}\frac{V+3}{(V+1)(V+2)}
                      =\frac1V=\left(\frac1t\right)^3.
\]
The key is that the triangular-number polynomial has two adjacent values with factorizations \(N=(V+1)(V+2)/2\) and \(N-1=V(V+3)/2\), while the exceptional leftover linear factor \(V\) is itself a cube.

## 2. A polynomial lower bound for any exponent \(r\ge3\)

Let \(A_1(t),\dots,A_k(t)\in\mathbb Q[t]\) be distinct polynomials taking integers at least two for all sufficiently large positive integral \(t\), with at least one nonconstant. Suppose their factorial product is an \(r\)-th power for every sufficiently large integer \(t\). Order the arguments by size for large \(t\). Let \(M\) be the largest argument; \(M\asymp t^D\) for some fixed degree \(D\ge1\).

Partition the nonconstant arguments into groups whose polynomials differ by a constant. Every gap between distinct such groups is a nonconstant polynomial in \(t\), so for large \(t\) it is \(\gg t\); the gap from the lowest nonconstant group to the fixed constants, or to zero if there are no constants, is likewise \(\gg t\). The pointwise bounded-bank support theorem, applied separately at each large \(t\), says that the total number of integer labels whose factorial exponent is nonzero modulo \(r\) is \(M^{o(1)}=t^{o(1)}\). Thus across each polynomial-length gap the cumulative group count must be divisible by \(r\). Subtracting successive cumulative counts shows that **each group of nonconstant arguments has cardinality divisible by \(r\)**.

If there were fewer than \(2r\) nonconstant arguments, there would be exactly one such group, consisting of \(r\) arguments \(P(t)+b_i\), where the distinct offsets \(b_i\) are constants. All offsets are integers, because differences between the integral-valued polynomials are constant. Shift \(P\) so that the minimum offset is zero. Let \(h\) be the maximum offset, so \(h\ge r-1\ge2\).

Cancelling the base factorial \(P(t)!^r\) leaves a polynomial times any constant factorial product:
\[
         C\prod_{j=1}^h(P(t)+j)^{w_j},
       \qquad 1\le w_j\le r-1,\quad w_1=r-1,\quad w_h=1 .
\]
It is an integral \(r\)-th power for every sufficiently large integer \(t\). Every nonconstant irreducible factor over \(\mathbb Q\) therefore has multiplicity divisible by \(r\). Here is an elementary justification: if such a factor had multiplicity not divisible by \(r\), clear rational denominators and use Schur's theorem to find a prime outside the finite set dividing its leading coefficient, discriminant, coefficient denominators, constant factors, and pairwise resultants, at which the factor has a simple root. Lift the root to a residue modulo the prime squared which is not a root at the second digit. There are arbitrarily large integers in that residue, and the value of the total product has precisely the unwanted prime valuation modulo \(r\), contradiction.

The different shifts \(P+j\) are coprime polynomials, since their differences are nonzero constants. Since \(w_1=r-1\) and \(w_h=1\) are both units modulo \(r\), each of \(P+1\) and \(P+h\) must be a constant times an \(r\)-th power polynomial. If \(P\) has degree \(d>0\), this alone requires \(r\mid d\). Their repeated-factor parts have degree \((1-1/r)d\) each and both divide the common derivative \(P'\). Since these two repeated-factor parts are coprime, this requires
\[
                    \deg P'\ge 2(1-1/r)d>d-1.
\]
This is impossible. Thus one nonconstant group cannot occur, proving the lower bound \(2r\) for \(r\ge3\). In particular (1) is sharp for polynomial cube templates, even allowing additional constants.

The proof uses the polynomial nature of the arguments in an essential way. We do **not** assert that fewer than six distinct factorials have only finitely many cubic representations with unrestricted integer arguments. In particular, four- and five-factor sporadic or sparse nonpolynomial cube products are not excluded by the argument.

The identity and lower-bound argument were independently checked by AI mathematical reasoning. No human peer review, Lean formalization, or priority claim is asserted.


## 3. The six-factor minimum even on arbitrary infinite parameter subsequences

There is also a stronger version of the lower bound, using the pointwise support theorem cited above and classical finiteness of integral points rather than the elementary universal-identity carry argument. The product need only be a perfect \(r\)-th power at **infinitely many** sufficiently large integral parameter values, not at every large parameter. Then the same lower bound \(2r\) nonconstant arguments holds when \(r\ge3\).

Indeed, along any such unbounded subsequence the pointwise support theorem still forces the count of every nonconstant additive-constant group to be divisible by \(r\): the gaps between distinct groups grow at least linearly in the parameter, faster than the subpolynomial support bound. If fewer than \(2r\) nonconstant arguments occur, there must be exactly one group of \(r\), with residual expression
\[
          C\prod_{j=1}^h(P(t)+j)^{w_j},
       \quad h\ge r-1,\quad w_1=r-1,\quad w_h=1
\]
as before, where \(C\) is a fixed constant factorial product. Distinct factors \(P(t)+j\) and \(P(t)+k\) have gcd dividing \(|j-k|\). Thus at every prime outside the finite set of primes dividing \(C h!\), the valuations of both extreme factors \(P(t)+1\) and \(P(t)+h\) must be multiples of \(r\), since their corresponding weights are units modulo \(r\). There exist positive integers \(A,B\) supported on this finite set with all prime exponents in \(\{0,\ldots,r-1\}\), and positive integers \(x,y\), such that
\[
              P(t)+1=A x^r,\qquad P(t)+h=B y^r.
\]
There are finitely many choices of \(A,B\). At least one pair must therefore occur infinitely often, giving infinitely many distinct positive integral solutions to
\[
                         B y^r-A x^r=h-1.
\]
For fixed nonzero \(A,B,h-1\), this is a smooth affine diagonal curve whose projective closure is the smooth degree-\(r\) plane curve \(B Y^r-A X^r=(h-1)Z^r\). Its genus is \((r-1)(r-2)/2\ge1\), so Siegel's theorem on integral points gives a contradiction. For \(r=3\) one may instead apply Thue's finiteness theorem directly if \(A/B\) is not a rational cube; if it is, the equation reduces to a fixed nonzero difference of cubes and is also finite.

Thus six distinct polynomial arguments remain necessary for cubes even if the product is required to be a cube only along an arbitrarily sparse infinite subsequence. The explicit degree-six construction meets this bound. This strengthened statement uses the pointwise support theorem and classical integral-point finiteness; it does not require the factorial identities to hold on all integers. It still does not exclude infinitely many unrestricted integer factorial tuples, since those need not lie in any single fixed polynomial template.


## 4. The displayed six-factor construction also has optimal maximal degree

The universal polynomial-template minimum is six distinct factorial arguments. Among all such six-argument configurations, the minimum possible maximum polynomial degree is **also six**. The construction in (1) realizes this value. The lower bound follows from the exact [degree-at-most-three exclusion](factorial-six-cubes-degree-lower-bound.md), [quartic exclusion](factorial-six-cubes-quartic-exclusion.md), [equal quintic exclusion](factorial-six-cubes-equal-quintics.md), and [unequal quintic exclusion](factorial-six-cubes-unequal-quintics.md). These use the additive grouping criterion, Pakovich's polynomial preimage theorem, Bézout, exact finite profiles and rational algebraic elimination. The two [profile](../checks/factorial-signed-real-profile-filter.cjs) and [symbolic](../checks/factorial-equal-quintic-check.py) checkers are reproducible. This degree refinement requires the identity for every sufficiently large integral parameter, unlike the distinct-count subsequence extension in §3.
