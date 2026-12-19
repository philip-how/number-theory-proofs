# Formal division for repeated prime-power witnesses of shifted factorials

This refines the [endpoint aperture argument](factorial-endpoint-averaged-prime-aperture.md) when the depth is comparable to \(X^{1/4}\). The fixed-depth square-divisor problem is not settled. Unlike a direct height argument applied to the physical ratio separately at each prime, the division below produces a common integer constraint on a whole packet of primes.

## A common divisibility constraint

Fix a nonzero shift \(c\). Let \(s,s+h\) be two fixed Wilson complements with \(h>0\) even. Suppose distinct primes \(p_1,\ldots,p_m\) near \(X\) witness both corresponding rows at depth \(e\). Thus for each \(p_i\) the rows are \(p_i-1-s\) and \(p_i-1-s-h\), and both factorials are \(-c\bmod p_i^e\). Comparing these two physical factorials and using even \(h\) gives
\[
p_i^e\mid H(p_i),\qquad H(t)=\prod_{\ell=1}^h(s+\ell-t)-1 .
\]
Put \(R(t)=\prod_i(p_i-t)\) and \(M=R(0)=\prod_i p_i\). The coefficients of \(H(t)/R(t)\) through degree \(e-1\) are integers. In fact, \(M\mid H(0)\), since \(p_i\mid H(p_i)\). Inductively suppose an integral polynomial \(Q(t)\) cancels coefficients of \(H-QR\) below degree \(j<e\). The polynomial \(t^{-j}(H-QR)\) takes a value divisible by \(p_i\) at \(t=p_i\), so each \(p_i\) divides its constant coefficient. Divide that coefficient by \(M\) and add it times \(t^j\) to \(Q\). This proves the claim.

Write \(\alpha_\ell=s+\ell\), \(E_j\) for the elementary symmetric sum of order \(j\) in the \(\alpha_\ell\), and \(P=\min_i p_i\). For \(1\le j\le h\), the main term of \(M[t^j](H/R)\) is \((-1)^j E_{h-j}\). The absolute sum of its corrections is at most
\[
E_{h-j}\big((1-u)^{-m}-1\big),\qquad
u=\frac{j(s+h)}{(h-j+1)P}<1 .
\tag{1}
\]
Indeed the successive symmetric sums satisfy \(E_{k+1}/E_k\le (h-k)(s+h)/(k+1)\), by counting each term of \(E_{k+1}\) once for each of its \(k+1\) factors. In \(M/R=\prod(1-t/p_i)^{-1}\), the degree-\(a\) coefficient is at most \(\binom{m+a-1}{a}P^{-a}\). Combine these estimates; the constant coefficient \(H(0)=E_h-1\) is also bounded by \(E_h\).

In the endpoint regime \(s\sim2\sqrt X\) and \(p_i\sim X\), the integrality at degree zero gives \(m=O(h)\). For \(h=O(X^{1/4})\), take
\[
j=\min\{e-1,\lfloor(1-X^{-1/8})h\rfloor\}.
\]
When \(j\ge1\) the relative error in (1) is \(o(1)\), uniformly, since \(mu\ll h/(X^{-1/8}\sqrt X)=o(1)\). Thus the integer coefficient is nonzero and \(M\le(1+o(1)) E_{h-j}\). The \(j=0\) conclusion follows directly from \(M\le H(0)\). Therefore
\[
m\le \frac{h-j}{2}+O(h/\log X+1)
\]
using \(E_{h-j}\le2^h(s+h)^{h-j}\). If \(h\le e\), the packet is empty by physical spacing: the consecutive product minus one is positive and less than \(p_i^h\). In terms of same-parity bucket distance \(v=h/2\), this gives the uniform overlap cap
\[
m\le(v-e/2)_++o(X^{1/4})
\qquad(v=O(X^{1/4})).
\tag{2}
\]
One can remove the trim in this regime. If \(e-1\) reaches the trimmed endpoint, its bound already yields \(m=O(X^{-1/8}h+h/\log X+1)=o(X^{1/4})\). Now for every \(j\le h\), \(u=O(h/\sqrt X)\), so again \(mu=o(1)\). Hence for \(j=\min(e-1,h)\) one has the sharper packet inequality
\[
M\le (1+o(1))E_{h-j}\le (1+o(1))\binom{h}{h-j}(s+h)^{h-j}.
\]
For instance \(e=h-1\) permits at most one prime in this regime: the bound with \(j=h-2\) is \(O(h^2X)=O(X^{3/2})<P^2\). At fixed square depth there is a small exact gain: if \(h=2v\le(1/(2\log 2)-\delta)\log X\) for fixed \(\delta>0\), then \(m\le v-1\) for large \(X\). Use \(j=1\) (the spacing rule handles \(h=2\)). The bound \(M\le(1+o(1))h(s+h)^{h-1}<P^v\) follows on taking logarithms, since \(s\sim2\sqrt X\), \(P\sim X\), and \(h\log2\) stays below \(\tfrac12\log X\) by a fixed multiple of \(\log X\). This gain alone does not change the leading fixed-depth bound.

## A larger aperture at intermediate depths

Use one fixed shift and a parity without a zero marker, or the adjusted baseline in the [zero-marker section](factorial-endpoint-averaged-prime-aperture.md#including-a-parity-with-a-zero-wilson-marker). Let \(e=e_X\) with \(e_X/X^{1/4}\to E\) for a fixed \(E>0\). Retain the scale \(G_*(n)+\kappa n^{1/4}\log n\) from the fixed-depth aperture. Define
\[
f_0(x)=\tfrac12\cos x\ \ (|x|\le\pi/2),\qquad f_0(x)=0\ \ (|x|>\pi/2),
\]
\[
a=\pi/8,\qquad B(z)=\iint (|x-y|-z)_+ f_0(x)f_0(y)\,dx\,dy,\qquad b=B(0)=\pi/4.
\]
Put \(t_0=\sqrt2/\pi\), \(y_t=(t/t_0)^{2/3}\) and \(w_t=\sqrt{a y_t/b}\) for \(0<t\le t_0\). Let \(Y_t(E)\) be the largest nonnegative root of
\[
Y^2=2t\big(aY/w_t+w_t B(E/(2w_t))\big).
\]
Then for every fixed \(\kappa\) with positive coefficient, the clean-row lower bound is
\[
\left(C(E)-\frac{\kappa}{2}+o(1)\right)X^{3/4}\log X,\qquad
C(E)=\int_0^{t_0}(1-Y_t(E))\,dt .
\tag{3}
\]
In particular \(C(E)>C(0)=2\sqrt2/(5\pi)\) for every \(E>0\).

For the proof repeat the aperture averaging and the cosine convolution in the earlier note, with lattice smoothing scale \(w_tX^{1/4}\). At fixed \(t\) away from zero, the diagonal is unchanged. For nonzero shifts, (2) changes the moment in the Cauchy bound from \(b w_t\) to \(w_t B(E/(2w_t))\) after normalization; the uniform \(o(X^{1/4})\) error times the mass of the autocorrelation is negligible. Jensen on the resulting positive root gives the stated mean incidence bound. Integrate over \(t\in[\delta,t_0]\), then let \(\delta\downarrow0\); the trivial savings outside these blocks remain nonnegative. The logarithmic budget excess is still \((\kappa/2+o(1)) X^{3/4}(\log X)^2\), giving (3). Since \(B(z)<B(0)\) for all \(z>0\), \(Y_t(E)<y_t\) at every \(t>0\).

There is an explicit right derivative:
\[
C(E)=\frac{2\sqrt2}{5\pi}+\frac{E}{\pi^2}+o(E)\qquad(E\downarrow0).
\]
Indeed \(B(z)=b-z+o(z)\), since the two continuous weights coincide on a set of product measure zero. At \(E=0\), the root derivative is \(-2t/(3y_t)\), because \(2ta/w_t=y_t/2\). The difference quotient has an integrable majorant \(2t/y_t\) by subtracting the two quadratic equations and using \(0\le b-B(z)\le z\). Integrate \(\int_0^{t_0}2t/(3y_t)\,dt=t_0^2/2=1/\pi^2\).

All these estimates use the actual prime-power contacts. The proportional and still larger growing-depth regime can also be handled by [direct physical spacing](factorial-high-depth-endpoint-packing.md); no extra squarefreeness conclusion is inferred here.


## An explicit larger-depth smoothing profile

The cosine is not required. For \(E\) large enough the same cap (2) yields another explicit constant:
\[
C_{\rm new}(E)=E/8+\xi/5,\qquad
\xi=2(\tan r-r),\quad \tan r\,\tanh r=1,\quad 0<r<\pi/2,
\tag{4}
\]
valid for \(E\ge4r\). Numerically \(4r\approx3.7502\) and \(\xi/5\approx0.16987\). It is a valid lower bound for the clean coefficient before subtracting \(\kappa/2\); optimality is not claimed.

Use normalized bucket coordinate \(x=j/X^{1/4}\) for the smoothing kernel. Put \(a_0=E/2\) and \(K(x)=(|x|-a_0)_+\). A nonnegative normalized density \(f\) of compact support gives, in place of the previous root equation,
\[
Y^2=2t\left(Y\int f^2+\iint K(x-v)f(x)f(v)\,dx\,dv\right).
\tag{5}
\]
This follows by the same lattice convolution, Jensen and passage to the limit; no sign-changing weights are used.

For a proposed root \(0<y\le1\), set \(\ell=2r\sqrt y\le a_0\), \(L=a_0+\ell\). Construct a symmetric density supported on \([-L/2,L/2]\) with plateau on \([-(a_0-\ell)/2,(a_0-\ell)/2]\). Parameterize the right edge by \(x=L/2-u\), \(0\le u\le\ell\), and use
\[
g(u)=\frac{A}{2}\left[
\cos\!\left(\frac{u-\ell/2}{\sqrt y}\right)
+\frac{\cos r}{\sinh r}\sinh\!\left(\frac{u-\ell/2}{\sqrt y}\right)
\right].
\]
This is nonnegative (on the lower half compare the cosine with \(\cos r\) and the absolute hyperbolic sine with \(\sinh r\)); \(g(0)=0\), \(g(\ell)=A\cos r\), and \(g'(\ell)=0\) by the defining equation for \(r\). The plateau has height \(A\cos r\). On the edge, \(y g''(u)=-g(\ell-u)\). Since \(K''=\delta_{a_0}+\delta_{-a_0}\), this identity means \(y f+K*f\) has zero second derivative on the edge, and also on the plateau because both shifted points there lie outside the support. Symmetry and continuity of the first derivative across the plateau boundary give a constant throughout the support (including the case when the plateau has length zero). At zero that constant is \(y f(0)\), because \(L/2\le a_0\). Finally each edge has integral \(A\sqrt y\sin r\), so normalization gives
\[
f(0)=\frac1{a_0-\ell+2\sqrt y\tan r}=\frac1{a_0+\xi\sqrt y}.
\]
Integrating the constant identity against \(f\), the expression in parentheses in (5) at \(Y=y\) is \(y/(a_0+\xi\sqrt y)\). Choose the profile tuned to the unique solution \(2t=a_0 y+\xi y^{3/2}\), \(0<y\le1\). The integral of the saving \(1-y\) through \(t=(a_0+\xi)/2\) is \(a_0/4+\xi/5\), proving (4) by the same budget subtraction as in (3).


## Product budgets for one fixed pair of parent complements

Fix \(s,h\ge1\), set \(U=\prod_{j=1}^{h}(s+j)\) and \(P(T)=\prod_{j=1}^{h}(s+j+T)-1\). For any set \(\mathcal P\) of distinct primes with the common transfer condition \(p^e\mid P(-p)\), put \(M=\prod_{p\in\mathcal P}p\) and \(Q(T)=\prod_{p\in\mathcal P}(p+T)\). Then the first \(e\) coefficients of the formal quotient \(P(T)/Q(T)\) at zero are integers, not merely those of a single-prime quotient.

Indeed, suppose the coefficients through order \(i-1\) were matched by \(A(T)\in\mathbb Z[T]\), so \(P-QA=T^i F_i(T)\) with integral coefficients. For each selected prime, substituting \(-p\) shows \(p^{e-i}\mid F_i(-p)\). As \(i<e\), this gives \(p\mid F_i(0)\). Thus \(M\mid F_i(0)\), so the next coefficient \(F_i(0)/M\) is integral as well.

Assume \(p\asymp Y\) throughout the selected primes, with \(Y\) sufficiently large compared with \(r(s+h)\), for an integer \(1\le r\le\min(e-1,\lfloor h/2\rfloor)\). Then the unused factor \(K=(U-1)/M\) satisfies
\[
                         K\gg r!(s/h)^r. 
\]
To see this put \(E_i=e_i(1/(s+1),\ldots,1/(s+h))\), the elementary symmetric sums with \(E_0=1\). The \(r\)-th coefficient of the quotient is \(K\) times the convolution of the coefficients of \(P(T)/(U-1)\) and \(\prod_{p\in\mathcal P}(1+T/p)^{-1}\). Its main coefficient before the factor \(K\) is \(U E_r/(U-1)\). Since \(M\mid U-1\) and \(Y\gg s+h\), there are \(O(h)\) selected primes. The absolute degree-\(j\) inverse coefficient, for \(j\le r\), is at most \((C h/Y)^j/j!\) for an absolute constant \(C\) (count multisets with repetition). Also
\[
 \frac{E_{r-j}}{E_r}\le\left(\frac{2r(s+h)}{h}\right)^j
\]
by extending each subset of size \(i\) with one of at least \(h-i\) omitted entries: \((i+1)E_{i+1}\ge(h-i)E_i/(s+h)\). Thus the ratio of all nonmain terms in absolute value to the main coefficient is at most \(\exp(C' r(s+h)/Y)-1<1/2\), for a sufficiently large constant. The quotient coefficient is a positive integer at most \(O(K E_r)\); use \(E_r\le(h/s)^r/r!\).

For same-shift owners across an even gap, the fixed transfer is exactly of this form, by comparing the two factorial congruences and reflecting the factors. This is a product-budget constraint on multiple primes transferring between the same two parents. At square depth \(r\le1\), and there is no fixed transfer polynomial for an isolated owner; this argument gives no endpoint squarefreeness conclusion.
