# No shared factorial prime-power owner in a fixed-gap endpoint cone

Fix an integer \(h\ge3\), a depth \(2\le e\le h-1\), a nonzero integer shift \(c\), and \(\eta>0\). Set \(d=h-e+1\). For all sufficiently large \(s\), no prime \(p\ge\eta s^d\) can satisfy
\[
p^e\mid (p-1-s)!+c,\qquad
p^e\mid (p-1-s-h)!+c .
\tag{1}
\]
In particular \(h=3,e=2\) excludes the same actual prime square on two rows three apart when \(p\) is at least a fixed constant times the complement squared. No condition on the rows' parity is imposed. This is a shared-owner exclusion, not a bound on isolated prime squares.

The more general criterion in the proof treats different shifts. At the quadratic scale (d=2), the exclusion in fact holds for any two fixed nonzero shifts, without a factor-degree hypothesis (see below). If the shift on the earlier row is \(c_0\) and that on the later row is \(c_1\), write \((-1)^h c_1/c_0=B_0/A_0\) in lowest terms, \(A_0>0\). The same exclusion holds whenever \(A_0\prod_{i=1}^h(s+i)-B_0\) has no factor of degree \(d\) over \(\mathbb Q\); in particular it holds if \(h\ge 4|B_0|+2\).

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


## A lower cone for \(d\ge3\) for the same shift

For the same fixed shift, one can take \(p\ge C_h s^{d-1}\) when \(d\ge4\), or \(p\ge C_h s^{7/3}\) when \(d=3\), for a sufficiently large fixed \(C_h\). Thus for actual square owners at gap four the last exclusion is valid above the \(s^{7/3}\) scale, but not in the entire quadratic cone.

Continue with (2), \(A_0=1\), and \(x=s+(h+1)/2\). For \(d\ge4\) the weaker cone gives \(k=O_h(x/C_h)\). Put \(c_0=\binom h{d+1}/\binom hd\) and \(V=h(h^2-1)/12\). The same first substitution gives
\[
p=\frac{E_d}{k}-\frac{E_{d+1}}{E_d}+O_h(kx^{2-d}),\qquad
\frac{E_{d+1}}{E_d}=c_0 x-\frac{c_0 d V}{h(h-1)x}+O_h(x^{-3}).
\]
The denominator of \(E_d/k-c_0x\) is \(O_h(k)\). Its difference from \(p\) has absolute value \(O_h(x^{-1}+k x^{2-d})\), less than the spacing of that rational lattice for sufficiently large \(C_h\). But the difference is nonzero: the explicit \(1/x\) term dominates \(O_h(k x^{2-d}+x^{-3})\) for such \(C_h\). This is impossible.

For \(d=3\) write \(B=\binom h3,\ C=\binom h4,\ D=\binom h5,\ F=\binom h6\), with nonexistent sums treated as zero. Now \(k=O_h(x^{2/3}/C_h)\). Put \(y=x^{-2}\), \(Z=k/x^2\), \(q=k p/E_3\); equation (2) gives \(q\to1\) and
\[
q=1-a(y) Z/q+b(y) Z^2/q^2-f(y) Z^3/q^3
     +O_h(Z^4+k^j/x^{3j+3}),
\]
where \(a(y)=E_4x^2/E_3^2\), \(b(y)=E_5x^4/E_3^3\), \(f(y)=E_6x^6/E_3^4\), analytic near zero by the centered symmetric expansions. Substituting a cubic in \(Z\) into this equation (the derivative of the difference of its two sides in \(q\) is \(1+O_h(Z)\)) gives
\[
q=1-aZ+(b-a^2)Z^2+(-2a^3+3ab-f)Z^3+
 O_h(Z^4+k^j/x^{3j+3}).
\]
Consequently there are rational constants \(u,v,w\) depending only on \(h\) such that
\[
p=\frac{E_3}{k}-\frac CB x+\frac{u+vk}{x}+\frac{w k^2}{x^3}
   +O_h\!\left(\frac{1+k}{x^3}+\frac{k^3}{x^5}\right).
\]
Here \(w=B(-2a(0)^3+3a(0)b(0)-f(0))\ne0\): after multiplying by \(B^5\) it is \(-2C^3+3BCD-B^2F\), which divided by \(B^3\) is \(-(h-3)(h-1)(h+1)/480\). The terminal \(B_0\) term contributes \(O_h(k^{j-1}/x^{3j})=O_h(x^{-3})\), already covered.

The candidate retaining all terms through \(1/x\) has denominator \(O_h(kx)\), and the error after that truncation is \(O_h((1+k^2)/x^3)\). For sufficiently large \(C_h\), their product is below one, forcing equality with the candidate. A sequence of solutions with bounded \(k\) is already ruled out because it has \(p\asymp_h x^3\). Along a sequence with \(k\to\infty\), however, the omitted term \(w k^2/x^3\) strictly dominates the remaining error. This rules out equality and proves the \(s^{7/3}\) cutoff.


## Mixed shifts at the quadratic scale: no exceptional ratio

For \(d=2\), no factor-degree condition is needed even when \(c_0\ne c_1\). Suppose there are infinitely many solutions and use the exact quadratic \(P(s)=T x^2+U x+W\) already obtained, with \(x=s+(h+1)/2\). The term from the fixed \(B_0\) does not enter the coefficient of \(x^{-1}\) in (2), because \(j=h-2\ge1\) and \(p\asymp x^2\). After dividing (2) by \(A_0\), compare this coefficient. With \(D=\binom h5\), the centered expansions give
\[
0=\frac{V(h-2)}{3T}
+\frac{-2B^3/A^2+3BC/A-D}{T^3}
=\frac{V(h-2)}{3T}-\frac{A(h-2)(2h-1)(h+1)}{270T^3}.
\]
The calculation expands \(E_3/p,E_4/p^2,E_5/p^3\); absent terms have zero binomial coefficient. Thus \(T^2=(2h-1)/15\). Since \(T>0\) is rational and 15 is squarefree, \(T\) is an odd positive integer, \(h=(15T^2+1)/2\), and the quadratic in \(x\) has roots
\[
x_\pm=\frac{5T^2-1}{4T}\ \pm\ \frac{\sqrt{15T^2-2}}{2}.
\]
This follows by substituting \(U=-(h-2)/3\) and \(W=-(h+1)(T/12+(h-2)/(36T))\).

Writing \(Q_0(x)=\prod_{i=1}^h(x+i-(h+1)/2)\), the necessary divisibility by \(P\) would imply \(Q_0(x_+)=Q_0(x_-)\); both values would have to be \(B_0/A_0\). When \(T=1\) one has \(h=8\), \(P(s)=s^2+7s+9\), and \(Q_0(s+(h+1)/2)\) has remainder \(-72s-423\) modulo \(P(s)\), from the four paired factors \((1,6),(2,5),(3,4),(7,8)\). No constant \(B_0/A_0\) can cancel this linear term.

When \(T>1\), choose an odd prime \(\ell\mid T\) and any valuation over \(\ell\) in the field containing \(x_\pm\). The midpoint \(x_*=(5T^2-1)/(4T)\) has strictly negative valuation, while \(y=\sqrt{15T^2-2}/2\) is a unit. All coefficients of \(Q_0\) are integral at \(\ell\), since their denominators are powers of 2. The difference quotient
\[
\frac{Q_0(x_*+y)-Q_0(x_*-y)}{2y}
\]
has leading term \(h x_*^{h-1}\) as a polynomial in \(x_*\), with all lower terms integral at \(\ell\) after evaluating \(y\). Since \(h=(15T^2+1)/2\) is a unit at \(\ell\), this leading term has strictly smaller valuation than all the others. The difference quotient is nonzero, as desired. This excludes every remaining fixed ratio at depth \(h-1\) in the quadratic cone.


## Depth \(h-1\) also below the quadratic cone

For any two fixed nonzero shifts, fixed \(h\ge3\) and depth \(e=h-1\), the exclusion holds under the weaker condition \(p\ge C_{h,c_0,c_1}s^{5/3}\) for a sufficiently large constant. Thus this lower cone also applies at square depth and gap three.

Use \(A_0,B_0,k,x\) from (2), with \(d=2\), \(A=\binom h2,B=\binom h3,C=\binom h4,D=\binom h5\), and nonexistent sums set to zero. Equation (2) now gives \(k=O(x^{1/3}/C_{h,c_0,c_1})\), positive, with \(p\sim A_0 E_2/k\) uniformly. Define \(Q=kp/(A_0E_2)\), \(Z=k/(A_0x)\), and
\[
a=\frac{E_3x}{E_2^2},\qquad b=\frac{E_4x^2}{E_2^3},\qquad f=\frac{E_5x^3}{E_2^4}.
\]
Then (2) gives
\[
Q=1-aZ/Q+b Z^2/Q^2-f Z^3/Q^3+
O_{h,c_0,c_1}(Z^4+k^j/x^{2j+2}).
\]
As \(Q\to1\), substituting the cubic and comparing the derivative in \(Q\) yields
\[
Q=1-aZ+(b-a^2)Z^2+(-2a^3+3ab-f)Z^3+
O_{h,c_0,c_1}(Z^4+k^j/x^{2j+2}).
\]
Each of \(a,b,f\) has its limiting value \(B/A^2,C/A^3,D/A^4\) plus \(O_h(x^{-2})\). Expanding \(p=A_0 E_2 Q/k\) therefore gives
\[
p=\frac{A_0E_2}{k}-\frac BA x+u k+\frac{w k^2}{x}
+O_{h,c_0,c_1}\!\left(\frac1x+\frac{k}{x^2}+\frac{k^3}{x^2}\right)
\]
with \(u\) rational and \(w=\big(-2B^3+3ABC-A^2D\big)/(A_0^2 A^5)\ne0\). The nonvanishing follows from the centered coefficient computation in the quadratic branch, which gives \((-2B^3+3ABC-A^2D)/A^2=-A(h-2)(2h-1)(h+1)/270\). The constant correction from \(B_0\) costs at most \(O(k^{j-1}/x^{2j})\), within the error.

The candidate retaining the first three terms has denominator \(O_{h,c_0,c_1}(k)\), while its error is \(O_{h,c_0,c_1}((1+k^2)/x)\). Their product is less than one for sufficiently large \(C_{h,c_0,c_1}\), forcing equality. If \(k\) is bounded along a sequence, that sequence is already excluded by the quadratic cone. If \(k\to\infty\), the nonzero term \(w k^2/x\) dominates the remaining error because \(k=O(x^{1/3})\). Thus equality is impossible also in the lower cone.


## Square depth at gap four in thin quadratic bands

Fix a positive rational \(K\) and fixed nonzero shifts with ratio as in the mixed-shift criterion. Put
\[
t=2s+5,\qquad y=(t^2-5)/4=s^2+5s+5 .
\]
For sufficiently large \(s\), there is no common square owner at gap four in
\[
|y-Kp|\le \epsilon_{K,A_0,B_0}s^{3/2}
\tag{3}
\]
for a sufficiently small fixed \(\epsilon_{K,A_0,B_0}>0\), except possibly the opposite-shift case \(B_0=-A_0\) at the exact equality \(y=Kp\). For \(K=4\) even that exception is impossible because \(y\) is odd. This is a thin-band result; it does not cover all \(p\asymp s^2\).

For the proof write \(A=A_0,\ B=B_0,\ R=y-Kp\). The identity for the transfer polynomial is
\[
H(p)=A\big((y-tp+p^2)^2-1\big)-B .
\]
Thus \(p^2\mid H(p)\) implies the two quantities
\[
a=\frac{A R^2-A-B}{p},\qquad
b=\frac{a+2A R(K-t)}{p}
\]
belong to a fixed rational lattice: if \(K=u/v\) in lowest terms, both denominators divide \(v^2\) for \(p\nmid v\). This follows by clearing \(v^2\) in the congruence. Put \(T=2AK\) and \(\rho=K+b/T\). From the definitions,
\[
R(-Tt+T\rho)=\frac b4(t^2-5)-Ka .
\tag{4}
\]
In (3), \(p\asymp s^2\). Set \(u=-b/(4T)\), so \(\rho=K-4u\), and \(J=R-u(t+\rho)\). Division in (4) gives the exact identities
\[
J=\frac{u(\rho^2-5)+a/(2A)}{t-\rho},
\qquad
a=\frac{4K(AR^2-A-B)}{t^2-5-4R}.
\tag{4a}
\]
Here \(|u|\ll 1+|R|/s\ll 1+\epsilon_{K,A,B}\sqrt t\), and conversely \(R=O((1+|u|)t)\) because the defining equation for \(b\) has a term of size \(\asymp |R|/t\) and a smaller error \(a/p\). Thus \(a=O(1+u^2)\) and \(J=O((1+|u|)^3/t)\). Put \(a_0=4AKu^2\). Expanding (4a) with \(R=u(t+\rho)+J\) yields
\[
\begin{aligned}
a-a_0&=\frac{4AKu^2(2K-4u)}{t}
       + O_{K,A,B}\!\left(\frac{(1+|u|)^4}{t^2}\right),\\
J&=\frac{16u^3-6Ku^2+(K^2-5)u}{t}
       + O_{K,A,B}\!\left(\frac{(1+|u|)^4}{t^2}\right).
\end{aligned}
\]
In the first expansion use \(R/t=u+u\rho/t+J/t\) and \((1-(5+4R)/t^2)^{-1}=1+4u/t+O((1+u^2)/t^2)\); the second then follows from the first identity in (4a). The cubic terms cancel in their combination:
\[
a-a_0+AKJ=
\frac{2AK^2u^2+AK(K^2-5)u}{t}
+O_{K,A,B}\!\left(\frac{(1+|u|)^4}{t^2}\right).
\]
The left side lies on a fixed rational lattice. Its magnitude is less than the lattice spacing if \(\epsilon_{K,A,B}\) is small enough, so it is zero. If \(|u|\) were unbounded, divide by \(u^2/t\); the nonzero constant \(2AK^2\) dominates both the lower-order term and the error \(O(u^2/t)\), again by taking \(\epsilon_{K,A,B}\) small. Consequently \(u\), \(b\), and \(a\) are bounded. Then \(J=o(1)\), and its fixed lattice forces \(J=0\), so \(R=u(t+\rho)\) and \(Ka=b(\rho^2-5)/4\) exactly.

If there were arbitrarily large such \(s\), pass to fixed \(a,b\). Write \(R=u(t+\rho)\), \(u=-b/(4T)\). Inserting this into \(A R^2-A-B=a(y-R)/K\) gives a polynomial identity in \(t\). If \(u=0\), then \(b=a=R=0\) and \(B=-A\), the stated exception. Otherwise the leading and linear terms give \(a=4AKu^2\) and \(\rho=-2u\). Together with \(\rho=K-4u\) this gives \(u=K/2,\rho=-K\), so \(a=AK^3\) and \(b=-4AK^2\). The remainder condition \(Ka=b(\rho^2-5)/4\) then gives \(K^2=5/2\), impossible for rational \(K\).
