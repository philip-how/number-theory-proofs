# No shared factorial prime-power owner in a fixed-gap endpoint cone

Fix an integer \(h\ge3\), a depth \(2\le e\le h-1\), a nonzero integer shift \(c\), and \(\eta>0\). Set \(d=h-e+1\). For all sufficiently large \(s\), no prime \(p\ge\eta s^d\) can satisfy
\[
p^e\mid (p-1-s)!+c,\qquad
p^e\mid (p-1-s-h)!+c .
\tag{1}
\]
In particular \(h=3,e=2\) excludes the same actual prime square on two rows three apart when \(p\) is at least a fixed constant times the complement squared. No condition on the rows' parity is imposed. This is a shared-owner exclusion, not a bound on isolated prime squares.

The more general criterion in the proof treats different shifts. If the shift on the earlier row is \(c_0\) and that on the later row is \(c_1\), write \((-1)^h c_1/c_0=B_0/A_0\) in lowest terms, \(A_0>0\). The same exclusion holds whenever \(A_0\prod_{i=1}^h(s+i)-B_0\) has no factor of degree \(d\) over \(\mathbb Q\); in particular it holds if \(h\ge 4|B_0|+2\).

## A bounded integer from the two lifts

At large \(p\) comparing the physical factorials in the two congruences gives
\[
p^e\mid H(p),\qquad H(t)=A_0\prod_{i=1}^h(s+i-t)-B_0 .
\]
By the [formal division lemma](factorial-endpoint-formal-division.md#a-common-divisibility-constraint) applied to this prime, the coefficients of \(H(t)/(p-t)\) through degree \(e-1\) are integral. Its proof only uses divisibility of the value and works with either constant correction and any integral leading multiplier.

Let \(E_i\) be the elementary symmetric sums of the \(s+i\), \(j=e-1=h-d\), and \(k=(-1)^j[t^j](H(t)/(p-t))\). Thus \(k\) is an integer and
\[
kp=A_0(E_d-E_{d+1}/p+\cdots+(-1)^j E_h/p^j)-(-1)^jB_0/p^j .
\tag{2}
\]
Since \(p\ge\eta s^d\), the first term dominates; \(k\) is positive and bounded, and \(p\asymp s^d\). If there were arbitrarily large solutions, pass to a sequence with \(k\) fixed. Put \(x=s+(h+1)/2\). By symmetry of the centered factors,
\[
E_i=\binom hi x^i+O_h(x^{i-2}).
\]

If \(d\ge3\), then (2) first gives \(p=A_0E_d/k+O(x)\), and substitution in the second term refines this to
\[
p=\frac{A_0E_d}{k}-\frac{E_{d+1}}{E_d}+O_h(x^{2-d})
  =\frac{A_0E_d}{k}-\frac{\binom h{d+1}}{\binom hd}x+O_h(x^{-1}).
\]
In particular \(p\) differs from a rational polynomial of degree \(d\) in \(s\) by \(O(x^{-1})\).

For \(d=2\) keep one extra order. Let \(A=\binom h2,\ B=\binom h3,\ C=\binom h4,\ V=h(h^2-1)/12\). Then \(E_2=Ax^2-V/2\), \(E_3=Bx^3+O_h(x)\) and \(E_4=Cx^4+O_h(x^2)\) (omit \(E_4\) for \(h=3\)). Equation (2) gives \(p=T x^2+U x+W+O_h(x^{-1})\) successively, with
\[
T=A_0 A/k,\qquad U=-B/A,\qquad
W=(A_0/k)\big(-V/2+(BU+C)/T^2\big).
\]
Again this is a rational polynomial of degree \(d\) up to \(O(x^{-1})\).

For fixed \(h,k,A_0,B_0\), either polynomial lies on a rational lattice of fixed denominator when \(s\) is integral. Its distance to the integer \(p\) tends to zero, so for large solutions \(p=P(s)\) exactly for that rational polynomial \(P\). Multiply (2) by \(p^j\) and substitute \(P(s)\). Infinitely many solutions would give a polynomial identity, whose reduction modulo \(P(s)\) shows
\[
P(s)\ \big|\ A_0\prod_{i=1}^h(s+i)-B_0 .
\]
This proves the stated factor-degree criterion.

## Irreducibility in the needed cases

For the same shift \(A_0=1,\ B_0=(-1)^h\). For \(h\ge6\) the criterion follows directly by evaluating a putative monic integral factor \(F\) at \(-1,\ldots,-h\): the values are all \(\pm1\), and \(F(-i)\equiv F(-j)\bmod |i-j|\). Values at indices a distance at least three apart must coincide. The graph with these edges is connected (the leftmost indices attach to the right endpoint, the rightmost to the left endpoint, and the endpoints attach to each other), so \(F\) would take a constant value at \(h\) distinct inputs. That is impossible for a nonconstant proper factor. For \(h=5\) the four noncentral indices are connected; the smaller factor has degree at most two, so the same conclusion holds. For \(h=3\) the polynomial translates to \(x^3-x+1\), which has no rational root. For \(h=4\) its reduction modulo 3 is
\[
s^4+s^3+2s^2+2s+2.
\]
It has no linear factor; its remainders at the three monic irreducible quadratics \(s^2+1,s^2+s+2,s^2+2s+2\) are respectively \(s+1,2s+2,1\), all nonzero. This proves (1) in every case.

For the claimed mixed-shift range, the integer polynomial is primitive since \((A_0,B_0)=1\). By Gauss's lemma its factors, if any, can be taken in \(\mathbb Z[s]\). At each \(-i\) their nonzero values divide \(B_0\), with magnitude at most \(|B_0|\). Indices whose distance is at least \(2|B_0|+1\) therefore have the same factor value by congruence. When \(h\ge4|B_0|+2\) this graph is connected by the same endpoint argument, again contradicting any nonconstant proper factor.

Depth \(e\ge h\) is already impossible for a shared owner by the physical consecutive-product height. For square depth the new quadratic-scale statement is only for gap three; for larger gaps the power \(s^{h-1}\) in the square-depth cone grows.
