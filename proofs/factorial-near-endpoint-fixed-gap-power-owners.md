# No shared factorial prime-power owner in a fixed-gap endpoint cone

Fix an integer \(h\ge3\), a depth \(2\le e\le h-1\), a nonzero integer shift \(c\), and \(\eta>0\). Set \(d=h-e+1\). For all sufficiently large \(s\), no prime \(p\ge\eta s^d\) can satisfy
\[
p^e\mid (p-1-s)!+c,\qquad
p^e\mid (p-1-s-h)!+c .
\tag{1}
\]
In particular \(h=3,e=2\) excludes the same actual prime square on two rows three apart when \(p\) is at least a fixed constant times the complement squared. No condition on the rows' parity is imposed. This is a shared-owner exclusion, not a bound on isolated prime squares. The [earlier square-sieve note](factorial-endpoint-pair-square-sieve.md) gives density-one exclusions in related ranges and already gives the (7/3) pointwise exponent at gap four with fixed slack by a separate calculation. The present formulations include fixed-constant and mixed-shift results.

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
|y-Kp|\le \epsilon_{K,A_0,B_0}s^{7/4}
\tag{3}
\]
for a sufficiently small fixed \(\epsilon_{K,A_0,B_0}>0\), except possibly the opposite-shift case \(B_0=-A_0\) at the exact equality \(y=Kp\). For \(K=4\) even that exception is impossible because \(y\) is odd. This is a thin-band result; it does not cover all \(p\asymp s^2\). See also the [(9/5) band extension](factorial-gap-four-rational-band-fourth-lattice.md) and its complete near-endpoint exclusion for split shift ratios.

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
Write \(\sigma=(A+B)/A\), \(u=-b/(4T)\), \(w=K-4u\), and \(J=R-u(t+w)\). Thus \(u=O(1+\epsilon_{K,A,B}t^{3/4})\) and \(R=O((1+|u|)t)\) (in the equation defining \(b\), the quadratic error \(a/p\) is smaller than the linear term of size \(|R|/t\)). Put
\[
L_1=\frac a{AK}-4u^2+J,\qquad V=K^2-5.
\]
Equation (4) and \(a p=AR^2-A-B\) give
\[
J=\frac{u(w^2-5)+a/(2A)}{t-w},\qquad
a=\frac{4K(AR^2-A-B)}{t^2-5-4R}.
\tag{5}
\]
In particular \(a=O(1+u^2)\), \(J=O((1+|u|)^3/t)\), and \(L_1=O((1+|u|)^3/t)\) by expansion of the second formula. All the linear combinations below belong to fixed rational lattices, since \(K,A,B\) are fixed and \(R,a,b\) belong to fixed rational lattices.

There is useful exact cancellation in (5). Put
\[
E=L_1(t-3K)-2Ku^2-Vu,\quad
U=(4KL_1-2KV)u+(5-6K^2)L_1-4\sigma ,
\]
\[
G=-2K^3u^2+(16\sigma-4K^2L_1+5K^2-25)u
       +5KL_1-2K\sigma-2KL_1^2 .
\]
Then \((t+2K)E=U-G/t\). For a direct check, set \(D=t+4u-K/2\) and \(N=16u^3-6Ku^2+Vu+K L_1/2\), so (5) gives \(J=N/D\). Substituting \(a/(AK)=4u^2-J+L_1\) and \(R=u(t+w)+J\) into the second equation of (5) cancels \(J^2\); multiply the remaining identity by \(D\) and collect the powers of \(t\). The resulting cubic is
\[
0=L_1t^3-(2Ku^2+Vu+KL_1)t^2
   +(-4K^2u^2-4KL_1u-5L_1+4\sigma)t+G,
\]
which is the displayed identity for \(E\).

The cubic improves the coarse bound to \(L_1=O((1+u^2)/t)\), by isolating the term \(L_1t^3\) and absorbing all terms involving \(L_1\), including \(L_1^2\) using the coarse bound and \(u=o(t)\). In particular \(E=o(1+|u|)\) as \(t\to\infty\) when \(|u|\to\infty\). Now put \(F=(t+K)E-U-K^2L_1\). Directly from the preceding exact equations,
\[
 Ft=(V^2-16\sigma)u+2K L_1^2+(3K^3-10K)L_1+6K\sigma+K^2 E+K G/t .
\tag{6}
\]
Thus \(F=O((1+|u|)/t+L_1^2/t)=O(\epsilon_{K,A,B}^4)+o(1)\). For a sufficiently small constant in (3), the fixed lattice forces \(F=0\). If \(|u|\) were unbounded with \(|u|/t^{2/3}\to\infty\), then \(L_1\sim2Ku^2/t\) from the definition of \(E\). The \(2K L_1^2\) term of (6) would dominate all the others, a contradiction. Hence \(u=O(t^{2/3})\), and then \(E=O(1)\) by the exact identity for \(E\).

Suppose along an infinite sequence that \(|u|\to\infty\). Pass to a fixed value of \(E\), since it is bounded on a fixed lattice. If \(E=0\), an unbounded \(L_1\sim2Ku^2/t\) would make the coefficient \(4KL_1u\) dominate in \(Ut=G\), impossible. For fixed \(L_1\) one has \(L_1\ne0\), \(t=(2Ku^2+Vu+3KL_1)/L_1\), and \(F=0\) gives \(U=-K^2L_1\). Coefficient comparison forces \(L_1=V/2\) and \(4\sigma=(5-5K^2)L_1\). In \(G=Ut\) the remaining coefficient of \(u\) is \((15-11K^2)V\), nonzero for rational \(K\) (and \(V=0\) would give \(L_1=0\)). This is impossible.

If fixed \(E\ne0\), its exact identity gives \(E\sim8K^2 u^3/t^2\); in particular \(|u|\asymp t^{2/3}\) and \(L_1\to+\infty\). Divide (6) by \(u\), to obtain \(K E=16\sigma-V^2\) using \(2K L_1^2/u\to K E\). Eliminating \(t\) between the equations defining \(E\) and \(F=0\) gives the quadratic
\[
2K E u^2+(VE-4K L_1^2+2KV L_1)u
     +E^2+4KE L_1+(5K^2-5)L_1^2+4\sigma L_1=0 .
\]
Its large root is
\[
u=\frac{2L_1^2-V L_1}{E}+c_*+O(1/L_1),\qquad c_*=\frac{15-7K^2}{4K}.
\]
This follows by substitution in the quadratic, whose derivative is of magnitude \(\asymp L_1^2\) at the large root; the large root is selected by \(u\sim 2L_1^2/E\). The fixed lattice forces exact equality at large \(L_1\). Substituting into the linear and constant coefficients of the resulting polynomial in \(L_1\) gives
\[
(5/2)V(K^2-1)+4KE+4\sigma=0,\qquad
E=(5/2)c_*(K^2-1).
\]
Together with \(KE=16\sigma-V^2\), these require \(507(K^2)^2-1310K^2+675=0\), whose discriminant \(347200\) is not a square. Again rational \(K\) is impossible.

We conclude that \(u\) is bounded. Equation (5) now yields \(J=o(1)\), hence \(J=0\) by the fixed lattice. Along a sequence fix \(u,a,b\). Then \(R=u(t+w)\) and \(Ka=b(w^2-5)/4\) exactly. If \(u=0\), then \(b=a=R=0\) and \(B=-A\). If \(u\ne0\), the leading and linear coefficients in \(A R^2-A-B=a(y-R)/K\) give \(a=4AKu^2\) and \(w=-2u\), hence \(u=K/2\) because \(w=K-4u\). The remainder identity then gives \(K^2=5/2\), impossible. This proves the asserted thin-band exclusion.